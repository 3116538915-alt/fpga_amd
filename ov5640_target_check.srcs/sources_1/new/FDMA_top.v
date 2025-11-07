//*************************************FDMA顶层模块************************************//
module FDMA_top #(
    parameter   H_CNT      =  640 ,       //摄像头每行像素点个数
                V_CNT      =  480 ,       //摄像头像素点行数
                DDR_WR_LEN =  32  ,       //突发写长度
                DDR_RD_LEN =  32          //突发读长度
)
(
    input wire ddr3_clk          , //ddr3 ip核时钟325M
    input wire sys_rst_n         , //外部复位
    //ddr3物理接口
    inout               [31:0]      ddr3_dq          , //数据线
    inout               [3:0]       ddr3_dqs_n       , //数据选取脉冲差分信号
    inout               [3:0]       ddr3_dqs_p       , //数据选取脉冲差分信号
    output              [13:0]      ddr3_addr        , //地址线
    output              [2:0]       ddr3_ba          , //bank线
    output                          ddr3_ras_n       , //行使能信号，低电平有效
    output                          ddr3_cas_n       , //列使能信号，低电平有效
    output                          ddr3_we_n        , //写使能信号，低电平有效
    output                          ddr3_reset_n     , //ddr3复位
    output              [0:0]       ddr3_ck_p        , //ddr3差分时钟
    output              [0:0]       ddr3_ck_n        , //ddr3差分时钟
    output              [0:0]       ddr3_cke         , //ddr3时钟使能信号
    output              [0:0]       ddr3_cs_n        , //ddr3片选信号
    output              [3:0]       ddr3_dm          , //ddr3掩码
    output              [0:0]       ddr3_odt         , //odt阻抗

    input                           rgb_vsync        ,
    input                           lcd_vsync        ,

    input                           data_valid       ,
    input               [15:0]      rgb_data         ,
    input                           user_wr_clk      , //写FIFO写时钟
    input                           user_rd_clk      ,
    input                           rd_fifo0_rd_en   , //读FIFO0读使能
    input                           rd_fifo1_rd_en   , //读FIFO1读使能
    input                           wr_fifo_wr_en    , //写FIFO写使能
    output              [15:0]      rd_fifo0_rd_data , //读FIFO0读数据
    output              [15:0]      rd_fifo1_rd_data , //读FIFO0读数据
    output  wire                    ui_clk           , //输出时钟125m
    output  wire                    ui_rst           , //输出复位，高有效
    output  wire                    calib_done         //ddr初始化完成

);


//wire  define
 //axi写通道写地址
wire [3:0] M_AXI_WR_awid;   //写地址ID，用来标志一组写信号
wire [31:0]M_AXI_WR_awaddr; //写地址，给出一次写突发传输的写地址
wire [7:0] M_AXI_WR_awlen;  //突发长度，给出突发传输的次数
wire [2:0] M_AXI_WR_awsize; //突发大小，给出每次突发传输的字节数
wire [1:0] M_AXI_WR_awburst;//突发类型
wire [0:0] M_AXI_WR_awlock; //总线锁信号，可提供操作的原子性
wire [3:0] M_AXI_WR_awcache;//内存类型，表明一次传输是怎样通过系统的
wire [2:0] M_AXI_WR_awprot; //保护类型，表明一次传输的特权级及安全等级
wire [3:0] M_AXI_WR_awqos;  //质量服务QoS
wire       M_AXI_WR_awvalid;//有效信号，表明此通道的地址控制信号有效
wire       M_AXI_WR_awready;//表明“从”可以接收地址和对应的控制信号                           
//axi写通道读数据           
wire [63:0]M_AXI_WR_wdata;  //写数据
wire [7:0] M_AXI_WR_wstrb;  //写数据有效的字节线
                            //用来表明哪8bits数据是有效的
wire       M_AXI_WR_wlast;  //表明此次传输是最后一个突发传输
wire       M_AXI_WR_wvalid; //写有效，表明此次写有效
wire       M_AXI_WR_wready; //表明从机可以接收写数据
//axi写通道读应答           
wire [3:0] M_AXI_WR_bid;    //写响应ID TAG
wire [1:0] M_AXI_WR_bresp;  //写响应，表明写传输的状态
wire       M_AXI_WR_bvalid; //写响应有效
wire       M_AXI_WR_bready; //表明主机能够接收写响应
 //axi读通道写地址          
wire [3:0] M_AXI_RD_arid;   //读地址ID，用来标志一组写信号
wire [31:0]M_AXI_RD_araddr; //读地址，给出一次写突发传输的读地址
wire [7:0] M_AXI_RD_arlen;  //突发长度，给出突发传输的次数
wire [2:0] M_AXI_RD_arsize; //突发大小，给出每次突发传输的字节数
wire [1:0] M_AXI_RD_arburst;//突发类型
wire [0:0] M_AXI_RD_arlock; //总线锁信号，可提供操作的原子性
wire [3:0] M_AXI_RD_arcache;//内存类型，表明一次传输是怎样通过系统的
wire [2:0] M_AXI_RD_arprot; //保护类型，表明一次传输的特权级及安全等级
wire [3:0] M_AXI_RD_arqos;  //质量服务QOS
wire       M_AXI_RD_arvalid;//有效信号，表明此通道的地址控制信号有效
wire       M_AXI_RD_arready;//表明“从”可以接收地址和对应的控制信号
//axi读通道读数据
wire [3:0] M_AXI_RD_rid;    //读ID tag
wire [63:0]M_AXI_RD_rdata;  //读数据
wire [1:0] M_AXI_RD_rresp;  //读响应，表明读传输的状态
wire       M_AXI_RD_rlast;  //表明读突发的最后一次传输
wire       M_AXI_RD_rvalid; //表明此通道信号有效
wire       M_AXI_RD_rready; //表明主机能够接收读数据和响应信息

//axi主机用户写控制信号
wire        wr_burst_req   ;
wire [31:0] wr_burst_addr  ;
wire [7:0]  wr_burst_len   ; 
wire        wr_ready       ;
//axi写数据与使能fifo接口
wire        wr_fifo_re     ;
wire [63:0] wr_fifo_data   ;
wire        wr_burst_finish;
//axi主机用户读控制信号
wire        rd_burst_req   ;
wire [31:0] rd_burst_addr  ;
wire [7:0]  rd_burst_len   ; 
wire        rd_ready       ;
//axi读数据与使能fifo接口
wire        rd_fifo_we     ;
wire [63:0] rd_fifo_data   ;
wire        rd_burst_finish;



FDMA_V4#(
.H_CNT      (H_CNT     ),            //摄像头每行像素点个数
.V_CNT      (V_CNT     ),            //摄像头像素点行数
.DDR_WR_LEN (DDR_WR_LEN),            //突发写长度
.DDR_RD_LEN (DDR_RD_LEN)             //突发读长度
) FDMA_V4_inst
(
. axi_clk        (ui_clk),
. axi_rst        (ui_rst),
//传入的RGB原始图像以及相应的同步信号
. rgb_vsync      (rgb_vsync),       //帧场同步信号
. lcd_vsync      (lcd_vsync),       //LCD场同步信号
//写FIFO端口
. wr_fifo_clk    (user_wr_clk),       //写FIFO写时钟
. wr_fifo_wr_en  (wr_fifo_wr_en),       //写FIFO写使能
. wr_fifo_wr_data(rgb_data),       //写FIFO写数据
. data_valid     (data_valid),       //coms像素数据有效
//读FIFO端口
. rd_fifo_clk     (user_rd_clk),       //读FIFO0读时钟
. rd_fifo0_rd_en  (rd_fifo0_rd_en),    //读FIFO0读使能
. rd_fifo0_rd_data(rd_fifo0_rd_data),
. rd_fifo1_rd_en  (rd_fifo1_rd_en),
. rd_fifo1_rd_data(rd_fifo1_rd_data),     //读FIFO0读数据
//DDR3 AXI4接口
. wr_burst_start   (wr_burst_req),     //写突发开始信号
. wr_burst_addr    (wr_burst_addr),     //写地址
. wr_burst_len     (wr_burst_len),     //长度
. wr_ready         (wr_ready),     //写主机写空闲
. mig_fifo_ren     (wr_fifo_re),     //写主机传出写FIFO读使能
. wr_fifo_mig_data (wr_fifo_data),     //写FIFO读出数据，传入写主机
. wr_burst_end     (wr_burst_finish),     //一次突发写操作完成

. rd_burst_start   (rd_burst_req),     //读突发触发信号
. rd_burst_addr    (rd_burst_addr),     //地址
. rd_burst_len     (rd_burst_len),     //长度
. rd_ready         (rd_ready),     //读主机读空闲
. mig_fifo_wen     (rd_fifo_we),     //读主机传出读FIFO写请求
. rd_fifo_mig_data (rd_fifo_data),     //读FIFO写数据，由读主机传入
. rd_burst_end     (rd_burst_finish)      //一次突发读操作完成
);

//------------- axi_master_write_inst -------------
axi_master_write axi_master_write_inst
(
  .ACLK         (ui_clk),          //axi时钟
  .ARESETN      (~ui_rst),         
  
  .M_AXI_AWREADY(M_AXI_WR_awready), //握手信号awready
  .M_AXI_AWID   (M_AXI_WR_awid   ), //写地址ID
  .M_AXI_AWADDR (M_AXI_WR_awaddr ), //写地址
  .M_AXI_AWLEN  (M_AXI_WR_awlen  ), //突发长度 
  .M_AXI_AWSIZE (M_AXI_WR_awsize ), //突发大小  
  .M_AXI_AWBURST(M_AXI_WR_awburst), //突发类型  
  .M_AXI_AWLOCK (M_AXI_WR_awlock ), //总线锁信号 
  .M_AXI_AWCACHE(M_AXI_WR_awcache), //内存类型
  .M_AXI_AWPORT (M_AXI_WR_awprot ), //保护类型
  .M_AXI_AWQOS  (M_AXI_WR_awqos  ), //质量服务QoS     
  .M_AXI_AWVALID(M_AXI_WR_awvalid), //有效信号
  
  .M_AXI_WREADY(M_AXI_WR_wready  ), //表明从机可以接收写数据 
  .M_AXI_WDATA (M_AXI_WR_wdata   ), //写数据
  .M_AXI_WSTRB (M_AXI_WR_wstrb   ), //写数据有效的字节线
  .M_AXI_WLAST (M_AXI_WR_wlast   ), //表明此次传输是最后一个突发传输
  .M_AXI_WVALID(M_AXI_WR_wvalid  ), //写有效

  .M_AXI_BID   (M_AXI_WR_bid     ), //写响应ID TAG
  .M_AXI_BVALID(M_AXI_WR_bvalid  ), //写响应有效
  .M_AXI_BRESP (M_AXI_WR_bresp   ), //写响应
  .M_AXI_BREADY(M_AXI_WR_bready  ), //表明主机能够接收写响应  
  
  .WR_START    (wr_burst_req     ), //写突发触发信号
  .WR_ADDR     (wr_burst_addr    ), //地址  
  .WR_LEN      (wr_burst_len     ), //长度
  .WR_FIFO_DATA(wr_fifo_data     ), //连接到fifo的读数据
  .WR_READY    (wr_ready         ), //写空闲
  .WR_FIFO_REN (wr_fifo_re       ), //连接到写fifo的读使能
  .WR_DONE     (wr_burst_finish  )  //完成一次突发              
);
 
//------------- axi_master_read_inst -------------    
axi_master_read axi_master_read_inst
(
  . ACLK         (ui_clk),
  . ARESETN      (~ui_rst ),
  
  . M_AXI_ARREADY(M_AXI_RD_arready), //握手信号arready
  . M_AXI_ARID   (M_AXI_RD_arid   ), //读地址ID
  . M_AXI_ARADDR (M_AXI_RD_araddr ), //读地址
  . M_AXI_ARLEN  (M_AXI_RD_arlen  ), //突发长度
  . M_AXI_ARSIZE (M_AXI_RD_arsize ), //突发大小
  . M_AXI_ARBURST(M_AXI_RD_arburst), //突发类型
  . M_AXI_ARLOCK (M_AXI_RD_arlock ), //总线锁信号
  . M_AXI_ARCACHE(M_AXI_RD_arcache), //内存类型
  . M_AXI_ARPORT (M_AXI_RD_arprot ), //保护类型
  . M_AXI_ARQOS  (M_AXI_RD_arqos  ), //质量服务QOS
  . M_AXI_ARVALID(M_AXI_RD_arvalid), //有效信号
  
  . M_AXI_RID   (M_AXI_RD_rid   ), //读ID tag
  . M_AXI_RDATA (M_AXI_RD_rdata ), //读数据
  . M_AXI_RRESP (M_AXI_RD_rresp ), //读响应，表明读传输的状态
  . M_AXI_RLAST (M_AXI_RD_rlast ), //表明读突发的最后一次传输
  . M_AXI_RVALID(M_AXI_RD_rvalid), //表明此通道信号有效
  . M_AXI_RREADY(M_AXI_RD_rready), //表明主机能够接收读数据和响应信息

  . RD_START    (rd_burst_req   ), //读突发触发信号
  . RD_ADDR     (rd_burst_addr  ), //地址  
  . RD_LEN      (rd_burst_len   ), //长度
  . RD_READY    (rd_ready       ), //读空闲
  . RD_FIFO_WEN (rd_fifo_we     ), //连接到读fifo的写使能
  . RD_FIFO_DATA(rd_fifo_data   ), //连接到读fifo的写数据
  . RD_DONE     (rd_burst_finish)  //完成一次突发
);

//------------- u_axi_ddr -------------
//xilinx提供的mig ip核，开启axi4接口
axi_ddr3 u_axi_ddr
(
  .ddr3_dq   (ddr3_dq   ),     //数据线
  .ddr3_dqs_n(ddr3_dqs_n),     //数据选取脉冲差分信号
  .ddr3_dqs_p(ddr3_dqs_p),     //数据选取脉冲差分信号
  .ddr3_addr (ddr3_addr ),     //地址线
  .ddr3_ba   (ddr3_ba   ),     //bank线
  .ddr3_ras_n(ddr3_ras_n),     //行使能信号，低电平有效
  .ddr3_cas_n(ddr3_cas_n),     //列使能信号，低电平有效
  .ddr3_we_n (ddr3_we_n ),     //写使能信号，低电平有效
  .ddr3_reset_n(ddr3_reset_n), //ddr3复位
  .ddr3_ck_p (ddr3_ck_p ),     //ddr3差分时钟
  .ddr3_ck_n (ddr3_ck_n ),     //ddr3差分时钟
  .ddr3_cke  (ddr3_cke  ),     //ddr3时钟使能信号
  .ddr3_cs_n (ddr3_cs_n ),     //ddr3片选信号
  .ddr3_dm   (ddr3_dm   ),     //ddr3掩码
  .ddr3_odt  (ddr3_odt  ),     //odt阻抗
  
  .sys_clk_i(ddr3_clk),        //ip核时钟
  .clk_ref_i(ddr3_clk),        //ip核参考时钟
  .ui_clk   (ui_clk),          //用户端口时钟
  .ui_clk_sync_rst(ui_rst),    //复位
  .mmcm_locked(),
  .aresetn    (sys_rst_n),    //异步复位
  .app_sr_req ('b0),
  .app_ref_req('b0),
  .app_zq_req ('b0),
  .app_sr_active(),
  .app_ref_ack(),
  .app_zq_ack(),
  //axi写通道地址与控制信号
  .s_axi_awid    (M_AXI_WR_awid   ), //写地址ID 
  .s_axi_awaddr  (M_AXI_WR_awaddr[28:0] ), //写地址
  .s_axi_awlen   (M_AXI_WR_awlen  ), //突发长度
  .s_axi_awsize  (M_AXI_WR_awsize ), //突发大小
  .s_axi_awburst (M_AXI_WR_awburst), //突发类型
  .s_axi_awlock  (M_AXI_WR_awlock ), //总线锁信号
  .s_axi_awcache (M_AXI_WR_awcache), //内存类型
  .s_axi_awprot  (M_AXI_WR_awprot ), //保护类型
  .s_axi_awqos   (M_AXI_WR_awqos  ), //质量服务QoS
  .s_axi_awvalid (M_AXI_WR_awvalid), //有效信号
  .s_axi_awready (M_AXI_WR_awready), //握手信号awready
  //axi写通道数据
  .s_axi_wdata   (M_AXI_WR_wdata  ), //写数据
  .s_axi_wstrb   (M_AXI_WR_wstrb  ), //写数据有效的字节线
  .s_axi_wlast   (M_AXI_WR_wlast  ), //表明此次传输是最后一个突发传输
  .s_axi_wvalid  (M_AXI_WR_wvalid ), //写有效，表明此次写有效
  .s_axi_wready  (M_AXI_WR_wready ), //表明从机可以接收写数据
  //axi写通道应答                    
  .s_axi_bid     (M_AXI_WR_bid    ), //写响应ID TAG
  .s_axi_bresp   (M_AXI_WR_bresp  ), //写响应，表明写传输的状态
  .s_axi_bvalid  (M_AXI_WR_bvalid ), //写响应有效
  .s_axi_bready  (M_AXI_WR_bready ), //表明主机能够接收写响应
  //axi读通道地址与控制信号          
  .s_axi_arid    (M_AXI_RD_arid   ), //读地址ID
  .s_axi_araddr  (M_AXI_RD_araddr[28:0] ), //读地址
  .s_axi_arlen   (M_AXI_RD_arlen  ), //突发长度
  .s_axi_arsize  (M_AXI_RD_arsize ), //突发大小
  .s_axi_arburst (M_AXI_RD_arburst), //突发类型
  .s_axi_arlock  (M_AXI_RD_arlock ), //总线锁信号
  .s_axi_arcache (M_AXI_RD_arcache), //内存类型
  .s_axi_arprot  (M_AXI_RD_arprot ), //保护类型
  .s_axi_arqos   (M_AXI_RD_arqos  ), //质量服务QOS
  .s_axi_arvalid (M_AXI_RD_arvalid), //有效信号
  .s_axi_arready (M_AXI_RD_arready), //握手信号arready
  //axi读通道数据，包括应答          
  .s_axi_rid     (M_AXI_RD_rid    ), //读ID tag
  .s_axi_rdata   (M_AXI_RD_rdata  ), //读数据
  .s_axi_rresp   (M_AXI_RD_rresp  ), //读响应，表明读传输的状态
  .s_axi_rlast   (M_AXI_RD_rlast  ), //表明读突发的最后一次传输
  .s_axi_rvalid  (M_AXI_RD_rvalid ), //表明此通道信号有效
  .s_axi_rready  (M_AXI_RD_rready ), //表明主机能够接收读数据
                                     
  .init_calib_complete(calib_done) , //ip核初始化完成
  .sys_rst(sys_rst_n)                //ip核复位
);

endmodule
