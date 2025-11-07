//************************AXI主机读模块*************************//
module axi_master_read(
        input               ACLK            ,
        input               ARESETN         ,
        //axi读地址通道
        input               M_AXI_ARREADY   ,
        output      [3:0]   M_AXI_ARID      ,
        output      [31:0]  M_AXI_ARADDR    ,
        output      [7:0]   M_AXI_ARLEN     ,
        output      [2:0]   M_AXI_ARSIZE    ,
        output      [1:0]   M_AXI_ARBURST   ,
        output      [0:0]   M_AXI_ARLOCK    ,
        output      [3:0]   M_AXI_ARCACHE   ,
        output      [2:0]   M_AXI_ARPORT    ,
        output      [3:0]   M_AXI_ARQOS     ,
        output              M_AXI_ARVALID   ,
        //axi读数据通道
        input       [3:0]   M_AXI_RID       ,
        input       [63:0]  M_AXI_RDATA     ,
        input       [1:0]   M_AXI_RRESP     ,
        input               M_AXI_RLAST     ,
        input               M_AXI_RVALID    ,
        output              M_AXI_RREADY    ,
        //用户FIFO接口
        input               RD_START        ,
        input       [31:0]  RD_ADDR         ,
        input       [9:0]   RD_LEN          ,
        output              RD_READY        ,
        output              RD_FIFO_WEN     ,
        output      [63:0]  RD_FIFO_DATA    ,       //连接到读FIFO的写数据
        output              RD_DONE                 //完成一次突发

);
//parameter
localparam      S_RD_IDLE  = 6'b000001;  //读空闲
localparam      S_RA_WAIT  = 6'b000010;  //读地址等待
localparam      S_RA_START = 6'b000100;  //读地址
localparam      S_RD_WAIT  = 6'b001000;  //读数据等待
localparam      S_RD_PROC  = 6'b010000;  //读数据循环
localparam      S_RD_DONE  = 6'b100000;  //读结束
//reg define
reg     [5:0]      state;
reg     [31:0]     axi_araddr;
reg     [31:0]     rd_cnt;
reg                axi_arvalid;

//************************************************************************//
//********************************Main Code*******************************//
//************************************************************************//
assign  RD_DONE = (state == S_RD_DONE) ? 1'b1 : 1'b0;
assign  M_AXI_ARID = 4'b0001;
assign  M_AXI_ARADDR = axi_araddr;
assign  M_AXI_ARLEN[7:0] = RD_LEN - 1;
assign  M_AXI_ARSIZE = 3'b011;      //64bit位宽的总线
assign  M_AXI_ARBURST = 2'b01;      //INCR
assign  M_AXI_ARLOCK = 1'b0;
assign  M_AXI_ARCACHE = 4'b0011;
assign  M_AXI_ARPORT = 3'b000;
assign  M_AXI_ARQOS = 4'b0000;
assign  M_AXI_ARVALID = axi_arvalid;
assign  M_AXI_RREADY = M_AXI_RVALID;
assign  RD_READY = (state == S_RD_IDLE) ? 1'b1 : 1'b0;
assign  RD_FIFO_WEN = M_AXI_RVALID;
assign  RD_FIFO_DATA[63:0] = M_AXI_RDATA[63:0];

//读状态机
always@(posedge ACLK) begin
    if(ARESETN == 1'b0) begin
        state <= S_RD_IDLE;
        axi_araddr <= 0;
        rd_cnt <= 0;
        axi_arvalid <= 1'b0;
    end
    else begin
        case(state)
            S_RD_IDLE: begin
                if(RD_START) begin
                    state <= S_RA_WAIT;
                    axi_araddr <= RD_ADDR;
                    rd_cnt <= RD_LEN - 1;
                end
                axi_arvalid <= 1'b0;
            end
            S_RA_WAIT: state <= S_RA_START;
            S_RA_START: begin
                if(M_AXI_ARREADY) begin
                    axi_arvalid <= 1'b1;
                    state <= S_RD_WAIT;
                end
            end
            S_RD_WAIT: begin
                if(axi_arvalid && M_AXI_ARREADY) begin //地址写入成功
                    state <= S_RD_PROC;
                    axi_arvalid <= 1'b0;
                end
            end
            S_RD_PROC: begin
                if(M_AXI_RVALID && M_AXI_RLAST) begin
                    state <= S_RD_DONE;
                end
            end
            S_RD_DONE: state <= S_RD_IDLE;
            default: state <= S_RD_IDLE;
        endcase
    end
end

endmodule
