//***************************3x3卷积滑动窗口产生模块*******************************//
module matrix_3x3_1bit(
    input               lcd_clk             ,
    input               async_rst_n         ,
    input               per_vsync           ,
    input               per_data_vld        ,
    input               per_data            ,
    
    output              matrix_vsync        ,
    output              matrix_data_vld     ,
    //输出3x3矩阵的9个元素
    output reg          matrix_p11          ,
    output reg          matrix_p12          , 
    output reg          matrix_p13          ,
    output reg          matrix_p21          , 
    output reg          matrix_p22          , 
    output reg          matrix_p23          ,
    output reg          matrix_p31          , 
    output reg          matrix_p32          , 
    output reg          matrix_p33
);

//reg define
reg                per_vsync_r    ;    //同步信号打两拍
reg                per_data_vld_r ;
//reg              h_data_3 ;          //第三行数据
//wire define
wire             h_data_1 ;          //第一行数据
wire             h_data_2 ;          //第二行数据
wire             h_data_3 ;          //第三行数据

//----------------------------------------------//
//-----------------Main Code--------------------//
//----------------------------------------------//
assign  matrix_vsync = per_vsync_r;
assign  matrix_data_vld = per_data_vld_r;
assign  h_data_3 = per_data_vld ? per_data : 1'b0;

//将同步信号延迟两拍，用于同步化处理
always@(posedge lcd_clk or negedge async_rst_n) begin
    if(!async_rst_n) begin
        per_vsync_r <= 1'b0;
        per_data_vld_r <= 1'b0;
    end
    else begin
        per_vsync_r <= per_vsync ;
        per_data_vld_r <= per_data_vld ;
    end
end



//3x3像素矩阵输出
//在同步处理后的控制信号下，输出图像矩阵
always@(posedge lcd_clk or negedge async_rst_n) begin
    if(!async_rst_n) begin
        {matrix_p11, matrix_p12, matrix_p13} <= 3'h0;
        {matrix_p21, matrix_p22, matrix_p23} <= 3'h0;
        {matrix_p31, matrix_p32, matrix_p33} <= 3'h0;
    end
    else if(per_data_vld) begin
        {matrix_p11, matrix_p12, matrix_p13} <= {matrix_p12, matrix_p13, h_data_1};
        {matrix_p21, matrix_p22, matrix_p23} <= {matrix_p22, matrix_p23, h_data_2};
        {matrix_p31, matrix_p32, matrix_p33} <= {matrix_p32, matrix_p33, h_data_3};
    end
    else begin
        {matrix_p11, matrix_p12, matrix_p13} <= 3'h0;
        {matrix_p21, matrix_p22, matrix_p23} <= 3'h0;
        {matrix_p31, matrix_p32, matrix_p33} <= 3'h0;
    end
end

shift_2h shift_2h_inst(
. lcd_clk           (lcd_clk),
. data_in           (per_data),      //输入的1bit二值化数据
. clk_en            (per_data_vld),  //时钟使能
. data_h1           (h_data_1),      //第一行数据输出
. data_h2           (h_data_2)       //第二行数据输出
);

endmodule
