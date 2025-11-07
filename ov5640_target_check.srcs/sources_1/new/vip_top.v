//**********************图像处理顶层模块**********************//
module vip_top #(
    parameter   H_PIXEL     = 800 ,
                V_PIXEL     = 480 ,
                Thold_value = 60
)
(
    input                   lcd_clk      ,
    input                   async_rst_n  ,
    //同步信号和相邻两帧图像输入
    input                   lcd_vsync    ,
    input                   lcd_data_req ,
    input       [15:0]      pre_rgb_data ,
    input       [15:0]      aft_rgb_data ,
    //包围盒坐标
    output      [10:0]      left_pos_h   ,
    output      [10:0]      left_pos_v   ,
    output      [10:0]      right_pos_h  ,
    output      [10:0]      right_pos_v  ,
    output                  pos_vsync
);

wire                        gray_pos_vsync     ;
wire                        gray_pos_data_vld  ;
wire      [7:0]             gray_pre_gray_data ;
wire      [7:0]             gray_aft_gray_data ;

wire                        two_vsync;
wire                        two_data_vld;
wire      [7:0]             two_value_data;

wire                        eros_pos_vsync   ;
wire                        eros_pos_data_vld;
wire                        eros_1bit;
 
wire                        dilate_pos_vsync    ;
wire                        dilate_pos_data_vld ;
wire                        dilate_data  ;


rgb2grary rgb2grary_inst(
. lcd_clk               (lcd_clk),              //LCD驱动时钟
. async_rst_n           (async_rst_n),          //同步时钟
. lcd_vsync             (lcd_vsync),            //输出源场同步信号
. lcd_data_req          (lcd_data_req),         //输出源数据请求信号
. pre_rgb_data          (pre_rgb_data),         //前一帧图像数据
. aft_rgb_data          (aft_rgb_data),         //后一帧图像数据
. pos_vsync             (gray_pos_vsync    ),   //灰度转换完成同步信号
. pos_data_vld          (gray_pos_data_vld ),   //灰度转换完成同步信号
. pre_gray_data         (gray_pre_gray_data),   //前一帧灰度图像数据
. aft_gray_data         (gray_aft_gray_data)    //前一帧灰度图像数据
);

two_value #(
.Thold_value (Thold_value)
) two_value_inst
(
. lcd_clk               (lcd_clk),              //LCD驱动时钟
. async_rst_n           (async_rst_n),          //同步复位
. gray_vsync            (gray_pos_vsync),       //灰度图像场同步信号
. gray_vld              (gray_pos_data_vld),    //灰度图像有效信号
. pre_gray_data         (gray_pre_gray_data),   //前一帧灰度图像
. aft_gray_data         (gray_aft_gray_data),   //后一帧灰度图像
. two_vsync             (two_vsync     ),       //二值化处理后的场同步信号
. two_data_vld          (two_data_vld  ),       //二值化处理后的数据有效信号
. two_value_data        (two_value_data)
);

dilate dilate_inst(
. lcd_clk           (lcd_clk),
. async_rst_n       (async_rst_n),
    //腐蚀结束的同步信号和数据
. per_vsync         (two_vsync),
. per_data_vld      (two_data_vld),
. per_data          (two_value_data[0]),
    //膨胀结束的同步信号和数据
    //消耗3个时钟周期
. pos_vsync         (dilate_pos_vsync   ),
. pos_data_vld      (dilate_pos_data_vld),
. dilate_data       (dilate_data )
);


erosion erosion_inst(
. lcd_clk               (lcd_clk),
. async_rst_n           (async_rst_n),
. per_vsync             (dilate_pos_vsync),
. per_data_vld          (dilate_pos_data_vld),
. two_value_1bit        (dilate_data),         //1bit的二值图像
. pos_vsync             (eros_pos_vsync   ),   //输出同步信号落后输入信号3拍
. pos_data_vld          (eros_pos_data_vld),
. eros_1bit             (eros_1bit   )         //腐蚀之后的1bit二值图像
);


rect_box #(
. H_PIXEL (H_PIXEL) ,
. V_PIXEL (V_PIXEL)
) rect_box_inst
(
. lcd_clk       (lcd_clk),
. async_rst_n   (async_rst_n),
    //膨胀后的同步信号和数据
. per_vsync     (eros_pos_vsync),
. per_data_vld  (eros_pos_data_vld),
. dilate_data   (eros_1bit),
    //包围盒坐标输出
. left_pos_h    (left_pos_h ),     //矩形盒左上角行坐标
. left_pos_v    (left_pos_v ),     //矩形盒左上角场坐标
. right_pos_h   (right_pos_h),     //矩形盒右上角行坐标
. right_pos_v   (right_pos_v),     //矩形盒右上角场坐标
. pos_vsync     (pos_vsync)        //处理后的场同步信号
);

endmodule
