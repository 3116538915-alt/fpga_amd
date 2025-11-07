module lcd_driver(
    input                            clk_rgb       ,
    input                            rst_n         ,
    input               [15:0]       rgb_data_in   ,   
    output              [10:0]       pix_x         ,
    output              [10:0]       pix_y         ,
    output                           hsync         ,
    output      reg                  vsync_out     ,
    output                           vsync         ,
    output                           lcd_de        ,
    output                           lcd_clk       ,
    output                           lcd_bl        ,
    output              [23:0]       rgb_data_out  ,
    output                           data_req
);

//4.3' 800*480
parameter   H_SYNC      = 11'd128  ,
            H_BACK      = 11'd88   ,  
            H_VALID     = 11'd800  ,
            H_FRONT     = 11'd40   ,
            H_TOTAL     = 11'd1056 ;

parameter   V_SYNC      = 11'd2    ,
            V_BACK      = 11'd33   ,  
            V_VALID     = 11'd480  ,
            V_FRONT     = 11'd10   ,
            V_TOTAL     = 11'd525  ;

parameter   NUM_DATA_REQ = 11'd1;       //提取多久请求数据



reg     [10:0]      h_cnt        ;
reg     [10:0]      v_cnt        ;

wire                vsync_out_tmp;     //LCD场同步信号

//==========RGB_LCD采用DE模式时，行场同步信号需要拉高=========//
assign  hsync = 1'b1;
assign  vsync = 1'b1;
assign  vsync_out_tmp = (v_cnt  <=  (V_SYNC - 2)) ? 1'b1 : 1'b0  ;
//背光亮度控制，通过占空比不同的pwm信号输出调节屏幕亮度，此处之间让其置为高电平，屏幕亮度最大
assign  lcd_bl  = 1'b1        ; 
assign  lcd_clk = clk_rgb     ;
assign  lcd_de  = data_req    ;

//使能RGB565数据输出
//lcd_en为高电平时输出的色彩信息等于输入色彩信息，否则为黑色                  
assign rgb_data_out = (lcd_de == 1'b1) ? {rgb_data_in[15:11],3'b000,rgb_data_in[10:5],2'b00,rgb_data_in[4:0],3'b000} : 24'h0000 ;

assign data_req = ((h_cnt >= (H_SYNC + H_BACK - NUM_DATA_REQ)) && (h_cnt < (H_SYNC + H_BACK + H_VALID - NUM_DATA_REQ))
                  && (v_cnt >= (V_SYNC + V_BACK)) && (v_cnt < (V_SYNC + V_BACK + V_VALID))) ?
                  1'b1 : 1'b0 ;

//vsync_out
always@(posedge clk_rgb)
    if(~rst_n)
        vsync_out <= 1'b0;
    else
        vsync_out <= vsync_out_tmp;

//======pix_x,pix_y=======//
assign pix_x = (data_req == 1'b1) ? (h_cnt - H_SYNC - H_BACK + 1'b1) : 11'd0 ;                  
assign pix_y = (data_req == 1'b1) ? (v_cnt - V_SYNC - V_BACK + 1'b1) : 11'd0 ; 

//============h_cnt,v_cnt============//
always@(posedge clk_rgb)
    if(~rst_n)
        h_cnt <= 11'd0 ;
    else if(h_cnt == H_TOTAL - 1'b1)
        h_cnt <= 11'd0 ;
    else
        h_cnt <= h_cnt + 1'b1 ;

always@(posedge clk_rgb)
    if(~rst_n)
        v_cnt <= 11'd0 ;
    else if((v_cnt == V_TOTAL - 1'b1) && (h_cnt == H_TOTAL - 1))
            v_cnt <= 11'd0 ;
    else if(h_cnt == H_TOTAL - 1)
            v_cnt <= v_cnt + 1;
    else
            v_cnt <= v_cnt ;
endmodule