//************************显示像素数据模块***********************//
module pixel_data_pro #(
    parameter       H_PIXEL = 800 ,
                    V_PIXEL = 480
)
(
    input               lcd_clk       ,
    input               async_rst_n   ,
    input               lcd_vsync     ,
    input               rgb_data_req  ,
    input      [15:0]   fifo_rgb_data ,
    //包围盒坐标
    input      [10:0]   left_pos_h    ,
    input      [10:0]   left_pos_v    ,
    input      [10:0]   right_pos_h   ,
    input      [10:0]   right_pos_v   ,
    input               pos_vsync     ,
    //LCD接口
    output     [15:0]   lcd_rgb_data
);

localparam      BOX_COLOR    =   16'hF800;        //包围盒颜色：红色
localparam      LINE_WIDTH   =   8'd2 ;           //包围盒边框线条宽度：2个像素

//reg define
reg     [10:0]      h_cnt ;
reg     [10:0]      v_cnt ;
reg     [10:0]      left_pos_h_r ;
reg     [10:0]      left_pos_v_r ;
reg     [10:0]      right_pos_h_r;
reg     [10:0]      right_pos_v_r;
reg     [1:0]       lcd_vsync_r;

reg     [15:0]      lcd_rgb_data_r;

//wire define
wire                lcd_vsync_pos;

//--------------------------------------------------------//
//------------------------Main Code-----------------------//
//--------------------------------------------------------//
assign  lcd_vsync_pos = ~lcd_vsync_r[1] && lcd_vsync_r[0];
//同步信号打拍
always@(posedge lcd_clk or negedge async_rst_n) begin
    if(!async_rst_n)
        lcd_vsync_r <= 2'b00;
    else
        lcd_vsync_r <= {lcd_vsync_r[0],lcd_vsync};
end

//寄存坐标
always@(posedge lcd_clk or negedge async_rst_n) begin
    if(!async_rst_n) begin
        left_pos_h_r <= 0;
        left_pos_v_r <= 0;
        right_pos_h_r <= 0;
        right_pos_v_r <= 0;
    end
    else if(lcd_vsync_pos) begin
        left_pos_h_r  <= left_pos_h ;
        left_pos_v_r  <= left_pos_v ;
        right_pos_h_r <= right_pos_h;
        right_pos_v_r <= right_pos_v;
    end
    else begin
        left_pos_h_r  <= left_pos_h_r ;
        left_pos_v_r  <= left_pos_v_r ;
        right_pos_h_r <= right_pos_h_r;
        right_pos_v_r <= right_pos_v_r;
    end
end

//计数像素位置
always@(posedge lcd_clk or negedge async_rst_n) begin
    if(!async_rst_n) begin
        h_cnt <= 0;
        v_cnt <= 0;
    end
    else if((h_cnt == H_PIXEL - 1) && rgb_data_req) begin
        h_cnt <= 0;
        if(v_cnt == V_PIXEL - 1)
            v_cnt <= 0;
        else
            v_cnt <= v_cnt + 1;
    end
    else if((h_cnt != H_PIXEL - 1) && rgb_data_req) begin
        h_cnt <= h_cnt + 1;
        v_cnt <= v_cnt;
    end
    else begin
        h_cnt <= 0;
        v_cnt <= v_cnt;
    end
end

//lcd_rgb_data_r
always@(posedge lcd_clk or negedge async_rst_n) begin
    if(!async_rst_n) begin
        lcd_rgb_data_r <= 16'h0000;
    end
    else if(((v_cnt == left_pos_v_r) || (v_cnt == right_pos_v_r)) && (h_cnt > left_pos_h_r) && (h_cnt < right_pos_h_r)) begin
            lcd_rgb_data_r <= BOX_COLOR;
    end
    else if((v_cnt > left_pos_v_r ) && (v_cnt < right_pos_v_r) && ((h_cnt == left_pos_h_r) || (h_cnt == right_pos_h_r))) begin
            lcd_rgb_data_r <= BOX_COLOR;
    end
    else
        lcd_rgb_data_r <= fifo_rgb_data;
end



assign  lcd_rgb_data = lcd_rgb_data_r;

endmodule
