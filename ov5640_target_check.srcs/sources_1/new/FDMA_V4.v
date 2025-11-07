`timescale 1ns / 1ps
//***********************************FDMA模块********************************//
/*
在DDR3中开辟3块区域,每块区域的大小可以存储一帧图像,读取相邻两帧图像
架构：一个写FIFO + 2个读FIFO
*/
module FDMA_V4#(
    parameter   H_CNT      =  640 ,            //摄像头每行像素点个数
                V_CNT      =  480 ,            //摄像头像素点行数
                DDR_WR_LEN =  32  ,            //突发写长度
                DDR_RD_LEN =  32               //突发读长度
)
(
    input               axi_clk        ,
    input               axi_rst        , 
//传入的RGB原始图像以及相应的同步信号
    input               rgb_vsync      ,       //帧场同步信号
    input               lcd_vsync      ,       //LCD场同步信号
//写FIFO端口
    input               wr_fifo_clk    ,       //写FIFO写时钟
    input               wr_fifo_wr_en  ,       //写FIFO写使能
    input      [15:0]   wr_fifo_wr_data,       //写FIFO写数据
    input               data_valid     ,       //coms像素数据有效
//读FIFO端口
    input               rd_fifo_clk     ,       //读FIFO0读时钟
    input               rd_fifo0_rd_en  ,       //读FIFO0读使能
    output     [15:0]   rd_fifo0_rd_data,       //读FIFO0读数据
    input               rd_fifo1_rd_en  ,       //读FIFO1读使能
    output     [15:0]   rd_fifo1_rd_data,       //读FIFO1读数据
//DDR3 AXI4接口
//写主机接口
    output              wr_burst_start   ,     //写突发开始信号
    output     [31:0]   wr_burst_addr    ,     //写地址
    output     [7:0]    wr_burst_len     ,     //长度
    input               wr_ready         ,     //写主机写空闲
    input               mig_fifo_ren     ,     //写主机传出写FIFO读使能
    output     [63:0]   wr_fifo_mig_data ,     //写FIFO读出数据，传入写主机
    input               wr_burst_end     ,     //一次突发写操作完成
//读主机接口
    output              rd_burst_start   ,     //读突发触发信号
    output     [31:0]   rd_burst_addr    ,     //地址
    output     [7:0]    rd_burst_len     ,     //长度
    input               rd_ready         ,     //读主机读空闲
    input               mig_fifo_wen     ,     //读主机传出读FIFO写请求
    input      [63:0]   rd_fifo_mig_data ,     //读FIFO写数据，由读主机传入
    input               rd_burst_end           //一次突发读操作完成
);
//-----------------------Parameter Definition--------------------------//
localparam          BURST_ADDR_INCR = DDR_WR_LEN*8; //地址增量

localparam          IDLE          =   4'b0001;
localparam          S_RST         =   4'b0010;
localparam          S_DATA1       =   4'b0100;
localparam          S_DATA2       =   4'b1000;

//计算一帧图像在当前突发长度和总线位宽下需要的突发次数
localparam          MAX_WR_BURST_CNT = (H_CNT*V_CNT)/(DDR_WR_LEN*4);
localparam          MAX_RD_BURST_CNT = (H_CNT*V_CNT)/(DDR_RD_LEN*4);

//----------------------------Reg Definition--------------------------//
reg            [clogb2(MAX_WR_BURST_CNT)-1:0]   wr_burst_cnt ;        //写突发计数器
reg            [20:0]                           wr_addr;
reg                                             wr_burst_start_r;
reg            [2:0]                            rgb_vsync_r;
reg            [2:0]                            lcd_vsync_r;

reg            [clogb2(MAX_RD_BURST_CNT)-1:0]   rd0_burst_cnt    ;    //读通道0突发计数器
reg            [clogb2(MAX_RD_BURST_CNT)-1:0]   rd1_burst_cnt    ;    //读通道1突发计数器
reg                                             rd_burst_start_r ;
reg            [20:0]                           rd_addr0 ;            //读FIFO0正在读取的地址
reg            [20:0]                           rd_addr1 ;            //读FIFO1正在读取的地址

reg            [15:0]                           wr_fifo_rst_cnt;      //rgb场同步信号到来时,复位写FIFO
reg            [15:0]                           rd_fifo_rst_cnt;      //lcd场同步信号到来时,复位写FIFO

reg            [3:0]                            w_state;
reg            [3:0]                            r_state;
reg                                             wr_fifo_rst;
reg                                             rd_fifo_rst;

reg            [1:0]                            wr_bank  ;
reg            [1:0]                            rd0_bank ;
reg            [1:0]                            rd1_bank ;

reg                                             wr_req ;
reg                                             rd0_req;
reg                                             rd1_req;
reg                                             rgb_vsync_pos_r;
reg                                             lcd_vsync_pos_r;
reg                                             rd_chanel_sel;       //读通道选择信号 0：读通道0 1：读通道1

//----------------------Wire Definition--------------------------//
wire                                            rgb_vsync_pos;       //提取场同步信号上升沿
wire                                            lcd_vsync_pos;
wire           [9:0]                            wr_fifo_rd_count  ;  //写FIFO可读计数器
wire           [9:0]                            rd_fifo0_wr_count ;  //读FIFO0中已写入数据个数
wire           [9:0]                            rd_fifo1_wr_count ;  //读FIFO1中已写入数据个数

wire                                            rd_fifo0_wr_en;      //读FIFO0写使能
wire           [63:0]                           rd_fifo0_wr_data;    //读FIFO0写数据
wire                                            rd_fifo1_wr_en;      //读FIFO1写使能
wire           [63:0]                           rd_fifo1_wr_data;    //读FIFO1写数据



//---------------------------------------------------------------------//
//------------------------------Main_Code------------------------------//
//---------------------------------------------------------------------//
//此函数计算数据对应二进制位数
function integer clogb2 (input integer bit_depth);
begin
  for(clogb2=0; bit_depth>0; clogb2=clogb2+1)
    bit_depth = (bit_depth >> 1);
  end
endfunction

assign  rgb_vsync_pos  = ~rgb_vsync_r[2] && rgb_vsync_r[1];
assign  lcd_vsync_pos  = ~lcd_vsync_r[2] && lcd_vsync_r[1];
assign  wr_burst_addr  = {wr_bank,wr_addr};
assign  wr_burst_start = wr_burst_start_r;
assign  wr_burst_len   = axi_rst ? 8'd0 : DDR_WR_LEN;

assign  rd_burst_addr    = (rd_chanel_sel == 1'b0) ? {rd0_bank,rd_addr0} : {rd1_bank,rd_addr1};
assign  rd_burst_start   = rd_burst_start_r;
assign  rd_burst_len     = axi_rst ? 8'd0 : DDR_RD_LEN;
assign  rd_fifo0_wr_en   = (rd_chanel_sel == 1'b0) ? mig_fifo_wen : 1'b0;
assign  rd_fifo0_wr_data = (rd_chanel_sel == 1'b0) ? rd_fifo_mig_data : 64'd0;
assign  rd_fifo1_wr_en   = (rd_chanel_sel == 1'b1) ? mig_fifo_wen : 1'b0;
assign  rd_fifo1_wr_data = (rd_chanel_sel == 1'b1) ? rd_fifo_mig_data : 64'd0;


//rgb_vsync_r lcd_vsync_r rd_fifo_rst_vld_r
always@(posedge axi_clk) begin
    if(axi_rst == 1'b1) begin
        rgb_vsync_r <= 3'b000;
        lcd_vsync_r <= 3'b000;
        rgb_vsync_pos_r <= 1'b0;
        lcd_vsync_pos_r <= 1'b0;
    end
    else begin
        rgb_vsync_r <= {rgb_vsync_r[1:0],rgb_vsync};
        lcd_vsync_r <= {lcd_vsync_r[1:0],lcd_vsync};
        rgb_vsync_pos_r <= rgb_vsync_pos;
        lcd_vsync_pos_r <= lcd_vsync_pos;
    end
end

//写状态机
always@(posedge axi_clk) begin
    if(axi_rst) begin
        w_state <= IDLE;
        wr_addr <= 0;
        wr_burst_start_r <= 1'b0;
        wr_fifo_rst <= 1'b1;
        wr_fifo_rst_cnt <= 0;
        wr_burst_cnt <= 0;
        wr_bank <= 0;                //从buffer0开始写
    end
    else begin
        case(w_state)
            IDLE: begin
                wr_addr <= 0;
                wr_fifo_rst_cnt <= 0;
                wr_burst_cnt <= 0;
                if(rgb_vsync_pos_r)   //写帧复位到来
                    w_state <= S_RST;
            end
            S_RST: begin
                if(wr_fifo_rst_cnt > 630)
                    w_state <= S_DATA1;
                wr_fifo_rst <= (wr_fifo_rst_cnt < 70);
                wr_fifo_rst_cnt <= wr_fifo_rst_cnt + 1;
            end
            S_DATA1: begin
                if(wr_req && wr_ready) begin
                    wr_burst_start_r <= 1'b1;
                    w_state <= S_DATA2; 
                end
            end
            S_DATA2: begin
                wr_burst_start_r <= 1'b0;
                if(wr_burst_end && (wr_burst_cnt == MAX_WR_BURST_CNT - 1)) begin
                    w_state <= IDLE;
                    wr_burst_cnt <= 0;
                    wr_addr <= 0;
                    wr_fifo_rst_cnt <= 0;
                    if(wr_bank == 2'd2)
                        wr_bank <= 2'd0;
                    else
                        wr_bank <= wr_bank + 1;
                end
                else if(wr_burst_end) begin
                    w_state <= S_DATA1;
                    wr_burst_cnt <= wr_burst_cnt + 1;
                    wr_addr <= wr_addr + BURST_ADDR_INCR;
                end
            end
            default: begin
                w_state <= IDLE;
                wr_addr <= wr_addr;
                wr_burst_start_r <= 1'b0;
                wr_fifo_rst <= 1'b0;
                wr_fifo_rst_cnt <= 0;
                wr_burst_cnt <= 0;
                wr_bank <= 0;
            end
        endcase
    end
end

//读通道状态机
always@(posedge axi_clk) begin
    if(axi_rst) begin
        r_state <= IDLE;
        rd_addr0 <= 0;
        rd_addr1 <= 0;
        rd_burst_start_r <= 1'b0;
        rd0_bank <= 2'd1;                 //初始状态下，读通道0读取bank1，读通道1读取bank2
        rd1_bank <= 2'd2;
        rd_fifo_rst <= 1'b1;              //读FIFO复位
        rd_fifo_rst_cnt <= 0;             //读FIFO复位计数器
        rd0_burst_cnt <= 0;
        rd1_burst_cnt <= 0;
        rd_chanel_sel <= 1'b0;
    end
    else begin
        case(r_state)
            IDLE:begin    //0001          //初始读取和读完一帧状态变量设置
                rd_addr0 <= 0;
                rd_addr1 <= 0;
                rd_fifo_rst_cnt <= 0;
                rd0_burst_cnt <= 0;
                rd1_burst_cnt <= 0;
                if(lcd_vsync_pos_r)
                    r_state <= S_RST;
            end
            S_RST: begin  //0010           //读完一帧等待帧同步信号到来
                if(rd_fifo_rst_cnt > 450)
                    r_state <= S_DATA1;
                rd_fifo_rst <= (rd_fifo_rst_cnt < 50);
                rd_fifo_rst_cnt <= rd_fifo_rst_cnt + 1;
            end
            S_DATA1: begin      //0100
                if((rd0_burst_cnt == MAX_RD_BURST_CNT) && (rd1_burst_cnt == MAX_RD_BURST_CNT)) begin    //两个读通道均读取完毕，进入帧复位状态
                    r_state <= IDLE;
                    if(wr_bank == 2'd0) begin
                        rd0_bank <= 2'd1;
                        rd1_bank <= 2'd2;
                    end
                    else if(wr_bank == 2'd1) begin
                        rd0_bank <= 2'd2;
                        rd1_bank <= 2'd0;
                    end
                    else begin
                        rd0_bank <= 2'd0;
                        rd1_bank <= 2'd1;
                    end
                end
                
                else if(rd0_req && rd_ready && (rd0_burst_cnt != MAX_RD_BURST_CNT)) begin  //读通道0发起请求
                    rd_burst_start_r <= 1'b1;
                    rd_chanel_sel <= 1'b0;
                    r_state <= S_DATA2;
                end
                else if(rd1_req && rd_ready && (rd1_burst_cnt != MAX_RD_BURST_CNT)) begin  //读通道1发起请求
                    rd_burst_start_r <= 1'b1;
                    rd_chanel_sel <= 1'b1;
                    r_state <= S_DATA2;
                end
            end
            S_DATA2: begin  //1000
                rd_burst_start_r <= 1'b0;
                if(rd_burst_end && ~rd_chanel_sel) begin            //读通道0读结束更新地址
                    r_state <= S_DATA1;
                    rd0_burst_cnt <= rd0_burst_cnt + 1;
                    rd_addr0 <= rd_addr0 + BURST_ADDR_INCR;
                end
                else if(rd_burst_end && rd_chanel_sel) begin        //读通道1读结束更新地址
                    r_state <= S_DATA1;
                    rd1_burst_cnt <= rd1_burst_cnt + 1;
                    rd_addr1 <= rd_addr1 + BURST_ADDR_INCR;
                end
            end
            default: begin
                r_state <= IDLE;
                rd_addr0 <= rd_addr0;
                rd_addr1 <= rd_addr1;
                rd_burst_start_r <= 1'b0;
                rd0_bank <= rd0_bank;
                rd1_bank <= rd1_bank;
                rd_fifo_rst <= 1'b0;     
                rd_fifo_rst_cnt <= 0;    
                rd0_burst_cnt <= 0;
                rd1_burst_cnt <= 0;
            end
        endcase
    end
end

//wr_req rd0_req rd1_req

always@(posedge axi_clk) begin
    if(axi_rst) begin
        wr_req <= 1'b0;
        rd0_req <= 1'b0;
        rd1_req <= 1'b0;
    end
    else begin
        wr_req <= ((wr_fifo_rd_count + 2) >= DDR_WR_LEN);
        rd0_req <= (rd_fifo0_wr_count <= 10*DDR_RD_LEN);
        rd1_req <= (rd_fifo1_wr_count <= 10*DDR_RD_LEN);
    end
end



//------------------------------FIFO例化---------------------------------//
//写FIFO例化
wr_fifo wr_fifo_inst (
.rst                    (axi_rst || wr_fifo_rst),
.wr_clk                 (wr_fifo_clk),
.rd_clk                 (axi_clk),
.din                    (wr_fifo_wr_data),
.wr_en                  (wr_fifo_wr_en),
.rd_en                  (mig_fifo_ren),
.dout                   (wr_fifo_mig_data),
.full                   (),
.empty                  (),
.rd_data_count          (wr_fifo_rd_count),
.wr_data_count          ()
);
//读FIFO0例化
rd_fifo rd_fifo0_inst (
.rst                    (axi_rst || rd_fifo_rst),
.wr_clk                 (axi_clk),
.rd_clk                 (rd_fifo_clk),
.din                    (rd_fifo0_wr_data),
.wr_en                  (rd_fifo0_wr_en),
.rd_en                  (rd_fifo0_rd_en),
.dout                   (rd_fifo0_rd_data),
.full                   (),
.empty                  (),
.rd_data_count          (),
.wr_data_count          (rd_fifo0_wr_count)
);
//读FIFO1例化
rd_fifo rd_fifo1_inst (
.rst                    (axi_rst || rd_fifo_rst),
.wr_clk                 (axi_clk),
.rd_clk                 (rd_fifo_clk),
.din                    (rd_fifo1_wr_data),
.wr_en                  (rd_fifo1_wr_en),
.rd_en                  (rd_fifo1_rd_en),
.dout                   (rd_fifo1_rd_data),
.full                   (),
.empty                  (),
.rd_data_count          (),
.wr_data_count          (rd_fifo1_wr_count)
);

endmodule


