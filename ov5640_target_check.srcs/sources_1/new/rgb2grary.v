//***************************RGB转灰度模块*******************************//
module rgb2grary(
    input               lcd_clk         ,       //LCD驱动时钟
    input               async_rst_n      ,      //异步复位
    input               lcd_vsync       ,       //输出源场同步信号
    input               lcd_data_req    ,       //输出源数据请求信号
    input     [15:0]    pre_rgb_data    ,       //前一帧图像数据
    input     [15:0]    aft_rgb_data    ,       //后一帧图像数据
    output              pos_vsync       ,       //灰度转换完成同步信号
    output              pos_data_vld    ,       //灰度转换完成同步信号
    output    [7:0]     pre_gray_data   ,       //前一帧灰度图像数据
    output    [7:0]     aft_gray_data           //前一帧灰度图像数据
);
//parameter define

//reg define
reg      [2:0]         pos_vsync_r;
reg      [2:0]         pos_data_vld_r;

//RGB888乘积分量寄存器
reg      [15:0]   pre_mul_r , pre_mul_g , pre_mul_b;
reg      [15:0]   aft_mul_r , aft_mul_g , aft_mul_b;
//累加寄存器
reg      [15:0]   pre_y_sum;
reg      [15:0]   aft_y_sum;
//Yr分量寄存器:对累加寄存器的值除以256(右移8位)
reg      [7:0]    pre_gray_data_r;
reg      [7:0]    aft_gray_data_r;

//wire define
wire     [4:0]    pre_rgb_red  ;   //前一帧RGB颜色数据红色分量
wire     [5:0]    pre_rgb_green;   //前一帧RGB颜色数据绿色分量
wire     [4:0]    pre_rgb_blue ;   //前一帧RGB颜色数据蓝色分量
wire     [4:0]    aft_rgb_red  ;   //后一帧RGB颜色数据红色分量
wire     [5:0]    aft_rgb_green;   //后一帧RGB颜色数据绿色分量
wire     [4:0]    aft_rgb_blue ;   //后一帧RGB颜色数据蓝色分量

//RGB565转RGB888
//前一帧
wire     [7:0]    pre_rgb888_r ;
wire     [7:0]    pre_rgb888_g ;
wire     [7:0]    pre_rgb888_b ;
//后一帧
wire     [7:0]    aft_rgb888_r ;
wire     [7:0]    aft_rgb888_g ;
wire     [7:0]    aft_rgb888_b ;

//-----------------------------------------------------------//
//-------------------------Main Code-------------------------//
//-----------------------------------------------------------//
assign  pos_vsync     = pos_vsync_r;
assign  pos_data_vld  = pos_data_vld_r;
assign  pre_gray_data = pre_gray_data_r;
assign  aft_gray_data = aft_gray_data_r;

assign  pre_rgb_red   =  pre_rgb_data[15:11];
assign  pre_rgb_green =  pre_rgb_data[10:5] ;
assign  pre_rgb_blue  =  pre_rgb_data[4:0];

assign  aft_rgb_red   =  aft_rgb_data[15:11];
assign  aft_rgb_green =  aft_rgb_data[10:5] ;
assign  aft_rgb_blue  =  aft_rgb_data[4:0]; 
//RGB565转RGB888
//前一帧
assign  pre_rgb888_r = {pre_rgb_red,pre_rgb_red[4:2]};
assign  pre_rgb888_g = {pre_rgb_green,pre_rgb_green[5:4]};
assign  pre_rgb888_b = {pre_rgb_blue,pre_rgb_blue[4:2]};
//后一帧
assign  aft_rgb888_r = {aft_rgb_red,aft_rgb_red[4:2]};
assign  aft_rgb888_g = {aft_rgb_green,aft_rgb_green[5:4]};
assign  aft_rgb888_b = {aft_rgb_blue,aft_rgb_blue[4:2]};
//RGB888转YCbCr
//乘积项
always@(posedge lcd_clk or negedge async_rst_n) begin
    if(!async_rst_n) begin
        pre_mul_r <= 0;
        pre_mul_g <= 0;
        pre_mul_b <= 0;
        aft_mul_r <= 0;
        aft_mul_g <= 0;
        aft_mul_b <= 0;
    end
    else begin
        pre_mul_r <= pre_rgb888_r*8'd77;
        pre_mul_g <= pre_rgb888_g*8'd150;
        pre_mul_b <= pre_rgb888_b*8'd29;
        aft_mul_r <= aft_rgb888_r*8'd77;
        aft_mul_g <= aft_rgb888_g*8'd150;
        aft_mul_b <= aft_rgb888_b*8'd29;
    end
end
//乘积项相加
always@(posedge lcd_clk or negedge async_rst_n) begin
    if(!async_rst_n) begin
        pre_y_sum <= 0;
        aft_y_sum <= 0;
    end
    else begin
        pre_y_sum <= pre_mul_r + pre_mul_g + pre_mul_b;
        aft_y_sum <= aft_mul_r + aft_mul_g + aft_mul_b;
    end
end
//乘积累加结果除以256
always@(posedge lcd_clk or negedge async_rst_n) begin
    if(!async_rst_n) begin
        pre_gray_data_r <= 0;
        aft_gray_data_r <= 0;
    end
    else begin
        pre_gray_data_r <= pre_y_sum[15:8];
        aft_gray_data_r <= aft_y_sum[15:8];
    end
end
//灰度数据相较于进入的RGB数据延迟3拍
always@(posedge lcd_clk or negedge async_rst_n) begin
    if(!async_rst_n) begin
        pos_vsync_r <= 3'b000;
        pos_data_vld_r <= 3'b000;
    end
    else begin
        pos_vsync_r <= {pos_vsync_r[1:0],lcd_vsync};
        pos_data_vld_r <= {pos_data_vld_r[1:0],lcd_data_req};
    end
end

endmodule

