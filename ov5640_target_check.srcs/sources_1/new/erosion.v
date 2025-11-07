//***********************二值图像腐蚀模块***************************//
/*将二值化的图像数据进行腐蚀操作：滤去孤立噪声点
*/
module erosion(
    input           lcd_clk         ,
    input           async_rst_n     ,
    input           per_vsync       ,
    input           per_data_vld    ,
    input           two_value_1bit  ,       //1bit的二值图像
    output          pos_vsync       ,       //输出同步信号落后输入信号3拍
    output          pos_data_vld    ,
    output          eros_1bit               //腐蚀之后的1bit二值图像
);
//-----------------------reg define------------------------//
reg     [1:0]       per_vsync_r;
reg     [1:0]       per_data_vld_r;
reg                 eros_1bit_r;
reg                 l_data_1 ;                   //第一列数据相与结果寄存
reg                 l_data_2 ;                   //第二列数据相与结果寄存
reg                 l_data_3 ;                   //第三列数据相与结果寄存

//-----------------------wire define----------------------//
wire           matrix_vsync    ;
wire           matrix_data_vld ;
wire           matrix_p11;
wire           matrix_p12;
wire           matrix_p13;
wire           matrix_p21;
wire           matrix_p22;
wire           matrix_p23;
wire           matrix_p31;
wire           matrix_p32;
wire           matrix_p33;

//----------------------Main Code--------------------------//

matrix_3x3_1bit matrix_3x3_1bit_inst(
.lcd_clk             (lcd_clk),
.async_rst_n         (async_rst_n),
.per_vsync           (per_vsync   ),
.per_data_vld        (per_data_vld),
.per_data            (two_value_1bit),
    
.matrix_vsync        (matrix_vsync   ),
.matrix_data_vld     (matrix_data_vld),
    //输出3x3矩阵的9个元素
.matrix_p11          (matrix_p11),
.matrix_p12          (matrix_p12), 
.matrix_p13          (matrix_p13),
.matrix_p21          (matrix_p21), 
.matrix_p22          (matrix_p22), 
.matrix_p23          (matrix_p23),
.matrix_p31          (matrix_p31), 
.matrix_p32          (matrix_p32), 
.matrix_p33          (matrix_p33)
);

always@(posedge lcd_clk or negedge async_rst_n) begin
    if(!async_rst_n) begin
        l_data_1 <= 1'b0;
        l_data_2 <= 1'b0;
        l_data_3 <= 1'b0;
    end
    else if(matrix_data_vld) begin
        //l_data_1 <= matrix_p11 & matrix_p21 & matrix_p31;
        l_data_1 <= matrix_p21;
        //l_data_2 <= matrix_p12 & matrix_p22 & matrix_p32;
        l_data_2 <= matrix_p32 & matrix_p22 & matrix_p12;
        //l_data_3 <= matrix_p13 & matrix_p23 & matrix_p33;
        l_data_3 <= matrix_p23;
    end
    else begin
        l_data_1 <= 1'b0;
        l_data_2 <= 1'b0;
        l_data_3 <= 1'b0;
    end
end

always@(posedge lcd_clk or negedge async_rst_n) begin
    if(!async_rst_n) begin
        eros_1bit_r <= 1'b0;
    end
    else if(matrix_data_vld) begin
        eros_1bit_r <= l_data_1 & l_data_2 & l_data_3;      //3x3模板求解结果
    end
    else begin
        eros_1bit_r <= 1'b0;
    end
end

always@(posedge lcd_clk or negedge async_rst_n) begin
    if(!async_rst_n) begin
        per_vsync_r <= 2'b00;
        per_data_vld_r <= 2'b00;
    end
    else begin
        per_vsync_r <= {per_vsync_r[0],matrix_vsync};
        per_data_vld_r <= {per_data_vld_r[0],matrix_data_vld};
    end
end

assign  eros_1bit = per_data_vld_r[1] ? eros_1bit_r : 1'b0;
assign  pos_vsync = per_vsync_r[1];
assign  pos_data_vld = per_data_vld_r[1];

endmodule
