//----------------------------axi写主机模�?------------------------------//
/*Description:
此模块包�?
1：写FIFO接口用于读取写数�?
2：axi写�?�道的写地址、写数据和写响应。这些信号传向MIG AXI ip�?
*/
module axi_master_write(
    input                       ACLK    ,       //AXI总时�?
    input                       ARESETN ,       //AXI Reset:Low active
    //AXI4写地�?通道
    input                       M_AXI_AWREADY , //从机可准备接收写地址
    output          [3:0]       M_AXI_AWID    , //写地�?ID
    output          [31:0]      M_AXI_AWADDR  , //写地�?
    output          [7:0]       M_AXI_AWLEN   , //突发长度
    output          [2:0]       M_AXI_AWSIZE  , //突发大小
    output          [1:0]       M_AXI_AWBURST , //突发类型
    output                      M_AXI_AWLOCK  , //总线锁信�?
    output          [3:0]       M_AXI_AWCACHE ,
    output          [2:0]       M_AXI_AWPORT  ,
    output          [3:0]       M_AXI_AWQOS   ,
    output                      M_AXI_AWVALID , //写数据有效信�?
    //AXI4写数据�?�道
    input                       M_AXI_WREADY  , //从机可以接收写数据准备信�?
    output          [63:0]      M_AXI_WDATA   , //写数�?
    output          [7:0]       M_AXI_WSTRB   , //写数据线总线掩码
    output                      M_AXI_WLAST   , //�?轮突发传输最后一次传输标�?
    output                      M_AXI_WVALID  , //写数据有效信�?
    //AXI4写响应�?�道
    input           [3:0]       M_AXI_BID     , //写响应ID，需要与写地�?ID匹配
    input                       M_AXI_BVALID  , //从机写响应有效信�?
    input           [1:0]       M_AXI_BRESP   , //从机发出的写响应信号
    output                      M_AXI_BREADY  , //主机可以接收写响应标志信�?
    //FIFO用户端信�?
    input                       WR_START      , //�?轮写突发�?始信�?
    input           [31:0]      WR_ADDR       , //�?轮突发写首地�?
    input           [7:0]       WR_LEN        , //长度
    input           [63:0]      WR_FIFO_DATA  , //写FIFO缓冲器传入的写数�?
    output                      WR_READY      , //写空�?
    output                      WR_FIFO_REN   , //写FIFO读使�?
    output                      WR_DONE         //完成�?轮写突发标志
);
//--------------------------------Parameter Definition-------------------------------//
//状�?�参�?
localparam          S_WR_IDLE  = 7'b0000001;       //写空�?
localparam          S_WA_WAIT  = 7'b0000010;       //写地�?等待,由于写地�?数据位宽�?,�?要等待稳�?
localparam          S_WA_START = 7'b0000100;       //写地�?
localparam          S_WD_WAIT  = 7'b0001000;       //写数据等�?
localparam          S_WD_PROC  = 7'b0010000;       //写数据循�?
localparam          S_WR_WAIT  = 7'b0100000;       //等待接收写应�?
localparam          S_WR_DONE  = 7'b1000000;       //写结�?

//----------------------------------Reg Definition----------------------------------//
reg                 [6:0]               state ;       //状�?�寄存器

reg                 [31:0]              axi_awaddr;     //写地�?寄存�?
reg                                     axi_awvalid;    //写地�?有效信号寄存�?
reg                                     axi_wvalid;     //写数据寄存器
reg                                     axi_wlast;      //写突发最后一次传输标志信号寄存器
reg                 [7:0]               axi_awlen;      //写突发长度寄存器
reg                 [7:0]               axi_strb;       //写数据�?�线掩码寄存�?

reg                 [7:0]               wr_cnt ;        //突发次数计数�?

//************************************Main Code*************************************//

//-------------------------------------组合逻辑-------------------------------------//
assign  WR_DONE = (state == S_WR_DONE) ? 1'b1 : 1'b0;               //写结束状态持续一个CYCLE
assign  WR_FIFO_REN = (axi_wvalid && M_AXI_WREADY) ? 1'b1 : 1'b0;   //握手成功读取�?个数�?
assign  M_AXI_AWID = 4'b0001;
assign  M_AXI_AWADDR = axi_awaddr;
assign  M_AXI_AWLEN[7:0] = WR_LEN - 1;
assign  M_AXI_AWSIZE = 3'b011;                                      //总线位宽64,对应8个字�?
assign  M_AXI_AWBURST = 2'b01;      //Burst类型：INCR
assign  M_AXI_AWLOCK = 1'b0;
assign  M_AXI_AWCACHE = 4'b0010;
assign  M_AXI_AWPORT = 3'b000;
assign  M_AXI_AWQOS = 4'b0000;

assign  M_AXI_AWVALID = axi_awvalid;
assign  M_AXI_WVALID = axi_wvalid;
assign  M_AXI_BREADY = M_AXI_BVALID;
assign  M_AXI_WDATA[63:0] = WR_FIFO_DATA[63:0];
assign  M_AXI_WSTRB = 8'hff;
assign  M_AXI_WLAST = axi_wlast;

assign  WR_READY = (state == S_WR_IDLE) ? 1'b1 : 1'b0;            //状�?�机空闲标志信号

//-------------------------------------时序逻辑-------------------------------------//
//axi写过程状态机
always@(posedge ACLK) begin
    if(ARESETN == 1'b0) begin
        state <= S_WR_IDLE;
        axi_awaddr <= 0;
        axi_awvalid <= 1'b0;
        axi_wvalid <= 1'b0;
        axi_wlast <= 1'b0;
        wr_cnt <= 0;
    end
    else begin
        case(state)
            S_WR_IDLE: begin
                if(WR_START == 1'b1) begin
                    state <= S_WA_WAIT;
                    axi_awaddr <= WR_ADDR;
                end
                axi_awvalid <= 1'b0;
                axi_wvalid <= 1'b0;
                wr_cnt <= 0;
            end
            S_WA_WAIT: //持续�?个时钟周�?,等待地址稳定
                state <= S_WA_START;
            S_WA_START: begin
                state <= S_WD_WAIT;
                axi_awvalid <= 1'b1;
                axi_wvalid <= 1'b1;
            end
            S_WD_WAIT: begin
                if(axi_awvalid && M_AXI_AWREADY) begin
                    state <= S_WD_PROC;
                    axi_awvalid <= 1'b0;
                    wr_cnt <= WR_LEN - 1;
                end
            end
            S_WD_PROC: begin
                if(axi_wvalid && M_AXI_WREADY) begin
                    if(wr_cnt == 1) begin
                        axi_wlast <= 1'b1;
                        wr_cnt <= wr_cnt - 1;
                    end
                    else if(wr_cnt == 0) begin
                        state <= S_WR_WAIT;
                        axi_wlast <= 1'b0;
                        axi_wvalid <= 1'b0;
                        wr_cnt <= wr_cnt;
                    end
                    else
                        wr_cnt <= wr_cnt - 1;
               end
            end
            S_WR_WAIT : begin
                if(M_AXI_BVALID) begin
                    state <= S_WR_DONE;
                end
            end
            S_WR_DONE: state <= S_WR_IDLE;
            default: state <= S_WR_IDLE;
        endcase
    end
end


endmodule
