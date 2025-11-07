//**************************三行数据缓存模块****************************//
//此模块用来缓存两行数据
module shift_2h(
    input           lcd_clk  ,
    input           data_in  ,  //输入的1bit二值化数据
    input           clk_en   ,  //时钟使能
    
    output          data_h1  ,  //第一行数据输出
    output          data_h2     //第二行数据输出
);

line_shift_ram_0 line_shift_ram_0_h1 (
.D              (data_h2),
.CLK            (lcd_clk),
.CE             (clk_en),
.Q              (data_h1)
);

line_shift_ram_0 line_shift_ram_0_h2 (
.D              (data_in),
.CLK            (lcd_clk),
.CE             (clk_en),
.Q              (data_h2)
);


endmodule
