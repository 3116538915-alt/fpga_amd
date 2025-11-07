module  ov5640_lcd(
    input   wire            sys_clk           ,  //绯荤粺鏃堕挓
    input   wire            sys_rst_n         ,  //绯荤粺澶嶄綅锛屼綆鐢靛钩鏈夋晥
//鎽勫儚澶存帴鍙?
    input   wire            coms_pclk         ,  //鎽勫儚澶存暟鎹儚绱犳椂閽?
    input   wire            coms_vsync        ,  //鎽勫儚澶村満鍚屾淇″彿
    input   wire            coms_href         ,  //鎽勫儚澶磋鍚屾淇″彿 
    input   wire    [7:0]   coms_data         ,  //鎽勫儚澶存暟鎹?
    output  wire            coms_rst_n        ,  //鎽勫儚澶村浣嶄俊鍙?
    output  wire            coms_pwdn         ,  //鎽勫儚澶翠綆鍔熻?椾俊鍙?
    output  wire            sccb_scl          ,  //鎽勫儚澶碨CCB_SCL绾?
    inout   wire            sccb_sda          ,  //鎽勫儚澶碨CCB_SDA绾?

//HDMI鎺ュ彛
    output                  tmds_clk_p        ,  // TMDS 鏃堕挓閫氶亾
    output                  tmds_clk_n        ,
    output  [2:0]           tmds_data_p       ,  // TMDS 鏁版嵁閫氶亾
    output  [2:0]           tmds_data_n       ,
//DDR3鎺ュ彛
    inout         [31:0]    ddr3_dq           ,   //鏁版嵁绾?
    inout         [3:0]     ddr3_dqs_n        ,   //鏁版嵁閫夊彇鑴夊啿宸垎淇″彿
    inout         [3:0]     ddr3_dqs_p        ,   //鏁版嵁閫夊彇鑴夊啿宸垎淇″彿
    output        [13:0]    ddr3_addr         ,   //鍦板潃绾?
    output        [2:0]     ddr3_ba           ,   //bank绾?
    output                  ddr3_ras_n        ,   //琛屼娇鑳戒俊鍙凤紝浣庣數骞虫湁鏁?
    output                  ddr3_cas_n        ,   //鍒椾娇鑳戒俊鍙凤紝浣庣數骞虫湁鏁?
    output                  ddr3_we_n         ,   //鍐欎娇鑳戒俊鍙凤紝浣庣數骞虫湁鏁?
    output                  ddr3_reset_n      ,   //ddr3澶嶄綅
    output        [0:0]     ddr3_ck_p         ,   //ddr3宸垎鏃堕挓
    output        [0:0]     ddr3_ck_n         ,   //ddr3宸垎鏃堕挓
    output        [0:0]     ddr3_cke          ,   //ddr3鏃堕挓浣胯兘淇″彿
    output        [0:0]     ddr3_cs_n         ,   //ddr3鐗囬?変俊鍙?
    output        [3:0]     ddr3_dm           ,   //ddr3鎺╃爜
    output        [0:0]     ddr3_odt          ,    //odt闃绘姉
    input         key,
    input         key_pwm,
    output        beep ,           //蜂鸣器
    output        reg        pwm1,
    output        reg        pwm2,
    input         uart_rxd ,   //UART接收端口
    output        uart_txd     //UART发送端口
);
//********************************************************************//
//****************** Parameter and Internal Signal *******************//
//********************************************************************//

//HDMI鏄剧ず鍒嗚鲸鐜囧弬鏁?
parameter  V_PIXEL = 11'd768;                  //CMOS鍒嗚鲸鐜?--琛?
parameter  H_PIXEL = 11'd1024;                 //CMOS鍒嗚鲸鐜?--鍒?	
parameter  H_TOTAL = H_PIXEL + 12'd1216;       //CMOS鍒嗚鲸鐜?--琛?
parameter  V_TOTAL = V_PIXEL + 12'd504;   
parameter  CNT_MAX = 20'd100_0000;  
parameter       TIME_20MS   = 100_0000; 
parameter       pwm_0d5ms   = 2_5000;
parameter       pwm_1ms     = 5_0000;
parameter       pwm_1d25ms   = 8_7500;
parameter       pwm_2ms     = 10_0000;
parameter       pwm_2d5ms   = 12_5000;
parameter CLK_FREQ = 50000000;    //定义系统时钟频率
parameter UART_BPS = 115200  ;    //定义串口波特率
parameter COUNT_MAX = 2500000;
reg [16:0]          cnt_pwm1;
reg [19:0]          cnt1;
reg [16:0]          cnt_pwm2;
reg [19:0]          cnt2;
wire                add_cnt1;
wire                end_cnt1;
wire                add_cnt2;
wire                end_cnt2;
//wire  define
wire            async_rst_n       ;     //寮傛澶嶄綅
wire            locked;
wire            clk_65m           ;     //HDMI涓婦VI鎺ュ彛棰戠巼
wire            clk_325m          ;     //HDMI椹卞姩棰戠巼 = DVI鎺ュ彛棰戠巼*5
wire            clk_200m          ;
wire            ddr3_init_done    ;     //DDR3鍒濆鍖栧畬鎴愪俊鍙?
wire            wr_en             ;     //sdram鍐欎娇鑳?
wire    [15:0]  wr_data           ;     //sdram鍐欐暟鎹?
wire            rd_en             ;     //sdram璇讳娇鑳?
wire    [15:0]  rd0_data          ;     //sdram璇绘暟鎹?
wire    [15:0]  rd1_data          ;     //sdram璇绘暟鎹?
wire            ddr_init_done     ;     //绯荤粺鍒濆鍖栧畬鎴?(SDRAM鍒濆鍖?)
wire            sys_init_done     ;     //绯荤粺鍒濆鍖栧畬鎴?(SDRAM鍒濆鍖?+鎽勫儚澶村垵濮嬪寲)
wire            coms_cfg_done     ;     //鎽勫儚澶村垵濮嬪寲瀹屾垚
wire            coms_wr_en        ;
wire            ddr_wr_en         ;     //DDR鍐欎娇鑳?
wire   [15:0]   coms_wr_data      ;     //DDR鍐欐暟鎹?
wire            coms_rd_en        ;     //DDR璇讳娇鑳?
wire   [15:0]   coms_rd_data      ;     //DDR璇绘暟鎹?
wire            ui_clk            ;     //DDR3鐨勮鍐欐椂閽?
wire            ui_rst            ;     //ddr浜х敓鐨勫浣嶄俊鍙?
//鎽勫儚澶村嚭鏉ョ殑鍚屾淇″彿鍜屾暟鎹?
wire            cmos_frame_vsync  ;
wire            cmos_frame_href   ;
wire            cmos_frame_valid  ;
wire   [15:0]   cmos_frame_data   ;

wire            vsync_out;
wire   [10:0]   left_pos_h  ;
wire   [10:0]   left_pos_v  ;
wire   [10:0]   right_pos_h ;
wire   [10:0]   right_pos_v ;
wire            vip_pos_vsync ;

wire   [15:0]   lcd_rgb_data;
wire key_filter ; 
wire         uart_rx_done;    //UART接收完成信号
wire  [7:0]  uart_rx_data;    //UART接收数据
reg          pwm_key;
reg          ms;
reg [22:0] cnt; 
reg[1:0]      ys;
wire         pwm_key1;
//********************************************************************//
//***************************** Main Code ****************************//
//********************************************************************//
assign  async_rst_n = sys_rst_n && locked;
assign  ddr3_init_done = async_rst_n && ddr_init_done && (~ui_rst);
assign  sys_init_done = ddr3_init_done && coms_cfg_done;
key_debounce #(
    .CNT_MAX    (CNT_MAX)  
)u_key_debounce(
    .sys_clk       (sys_clk),
    .sys_rst_n     (sys_rst_n),
    .key           (key),
    .key_filter    (key_filter)
    );

//例化按键控制蜂鸣器模块
key_beep  u_key_beep(
    .sys_clk       (sys_clk),
    .sys_rst_n     (sys_rst_n),
    .key_filter    (key_filter),
    .beep          (beep),
    .right_pos_h   (right_pos_h)
  
    );

//ov5640_rst_n:鎽勫儚澶村浣?,鍥哄畾楂樼數骞?
clk_wiz_0 clk_wiz_inst
(
.clk_200m   (clk_200m   ),           //DDR3 200MHz鏃堕挓
.clk_65m    (clk_65m    ),           //LCD椹卞姩鏃堕挓 65MHz
.clk_325m   (clk_325m   ),           //HDMI涓茶浆骞舵椂閽燂細5鍊嶅儚绱犳椂閽?
.resetn     (sys_rst_n  ),
.locked     (locked     ),
.clk_in1    (sys_clk    )
);

ov5640_dri ov5640_dri_inst(
. clk             (sys_clk),         //鏃堕挓
. rst_n           (async_rst_n),     //澶嶄綅淇″彿,浣庣數骞虫湁鏁?
//鎽勫儚澶存帴鍙? 
. cam_pclk        (coms_pclk),       //cmos 鏁版嵁鍍忕礌鏃堕挓
. cam_vsync       (coms_vsync),      //cmos 鍦哄悓姝ヤ俊鍙?
. cam_href        (coms_href),       //cmos 琛屽悓姝ヤ俊鍙?
. cam_data        (coms_data),       //cmos 鏁版嵁  
. cam_rst_n       (coms_rst_n),      //cmos 澶嶄綅淇″彿锛屼綆鐢靛钩鏈夋晥
. cam_pwdn        (coms_pwdn),       //cmos 鐢垫簮浼戠湢妯″紡閫夋嫨淇″彿
. cam_scl         (sccb_scl),        //cmos SCCB_SCL绾?
. cam_sda         (sccb_sda),        //cmos SCCB_SDA绾?
    
//鎽勫儚澶村垎杈ㄧ巼閰嶇疆鎺ュ彛
. cmos_h_pixel    (H_PIXEL),         //姘村钩鏂瑰悜鍒嗚鲸鐜?
. cmos_v_pixel    (V_PIXEL),         //鍨傜洿鏂瑰悜鍒嗚鲸鐜?
. total_h_pixel   (H_TOTAL),         //姘村钩鎬诲儚绱犲ぇ灏?
. total_v_pixel   (V_TOTAL),         //鍨傜洿鎬诲儚绱犲ぇ灏?
. capture_start   (ddr3_init_done),  //鍥惧儚閲囬泦寮?濮嬩俊鍙?
. cam_init_done   (coms_cfg_done),   //鎽勫儚澶村垵濮嬪寲瀹屾垚
    
    //鐢ㄦ埛鎺ュ彛
. cmos_frame_vsync (cmos_frame_vsync),//甯ф湁鏁堜俊鍙?    
. cmos_frame_href  (cmos_frame_href), //琛屾湁鏁堜俊鍙?
. cmos_frame_valid (cmos_frame_valid),//鏁版嵁鏈夋晥浣胯兘淇″彿
. cmos_frame_data  (cmos_frame_data)  //鏈夋晥鏁版嵁  
);

//------------- ddr_rw_inst -------------
//DDR璇诲啓鎺у埗閮ㄥ垎

FDMA_top #(
 .H_CNT     (H_PIXEL) ,                      //鎽勫儚澶存瘡琛屽儚绱犵偣涓暟
 .V_CNT     (V_PIXEL) ,                      //鎽勫儚澶村儚绱犵偣琛屾暟
 .DDR_WR_LEN(64) ,                           //绐佸彂鍐欓暱搴?
 .DDR_RD_LEN(64)                             //绐佸彂璇婚暱搴?
) FDMA_top_inst
(
    .ddr3_clk         (clk_200m),            //ddr3 ip鏍告椂閽?200M
    .sys_rst_n        (async_rst_n),         //澶栭儴澶嶄綅
    //ddr3鐗╃悊鎺ュ彛
    .ddr3_dq          (ddr3_dq     ),        //鏁版嵁绾?
    .ddr3_dqs_n       (ddr3_dqs_n  ),        //鏁版嵁閫夊彇鑴夊啿宸垎淇″彿
    .ddr3_dqs_p       (ddr3_dqs_p  ),        //鏁版嵁閫夊彇鑴夊啿宸垎淇″彿
    .ddr3_addr        (ddr3_addr   ),        //鍦板潃绾?
    .ddr3_ba          (ddr3_ba     ),        //bank绾?
    .ddr3_ras_n       (ddr3_ras_n  ),        //琛屼娇鑳戒俊鍙凤紝浣庣數骞虫湁鏁?
    .ddr3_cas_n       (ddr3_cas_n  ),        //鍒椾娇鑳戒俊鍙凤紝浣庣數骞虫湁鏁?
    .ddr3_we_n        (ddr3_we_n   ),        //鍐欎娇鑳戒俊鍙凤紝浣庣數骞虫湁鏁?
    .ddr3_reset_n     (ddr3_reset_n),        //ddr3澶嶄綅
    .ddr3_ck_p        (ddr3_ck_p   ),        //ddr3宸垎鏃堕挓
    .ddr3_ck_n        (ddr3_ck_n   ),        //ddr3宸垎鏃堕挓
    .ddr3_cke         (ddr3_cke    ),        //ddr3鏃堕挓浣胯兘淇″彿
    .ddr3_cs_n        (ddr3_cs_n   ),        //ddr3鐗囬?変俊鍙?
    .ddr3_dm          (ddr3_dm     ),        //ddr3鎺╃爜
    .ddr3_odt         (ddr3_odt    ),        //odt闃绘姉
    .rgb_vsync        (cmos_frame_vsync),
    .lcd_vsync        (vsync_out),
    .data_valid       (1'b1),
    .rgb_data         (cmos_frame_data),
    .user_wr_clk      (coms_pclk),           //鍐橣IFO鍐欐椂閽?
    .user_rd_clk      (clk_65m),             
    .rd_fifo0_rd_en   (rd_en),               //璇籉IFO璇讳娇鑳?
    .rd_fifo1_rd_en   (rd_en),
    .wr_fifo_wr_en    (cmos_frame_valid),    //鍐橣IFO鍐欎娇鑳?
    .rd_fifo0_rd_data (rd0_data),
    .rd_fifo1_rd_data (rd1_data),
    .ui_clk           (ui_clk),              //杈撳嚭鏃堕挓100MHz
    .ui_rst           (ui_rst),              //杈撳嚭澶嶄綅锛岄珮鏈夋晥
    .calib_done       (ddr_init_done)        //ddr鍒濆鍖栧畬鎴?

);

vip_top #(
.H_PIXEL     (H_PIXEL),
.V_PIXEL     (V_PIXEL),
.Thold_value (55)
) vip_top_inst
(
. lcd_clk           (clk_65m),
. async_rst_n       (async_rst_n),
    //鍚屾淇″彿鍜岀浉閭讳袱甯у浘鍍忚緭鍏?
. lcd_vsync         (vsync_out),
. lcd_data_req      (rd_en),
. pre_rgb_data      (rd0_data),
. aft_rgb_data      (rd1_data),
    //鍖呭洿鐩掑潗鏍?
. left_pos_h        (left_pos_h ),
. left_pos_v        (left_pos_v ),
. right_pos_h       (right_pos_h),
. right_pos_v       (right_pos_v),
. pos_vsync         (vip_pos_vsync)
);

pixel_data_pro #(
.H_PIXEL (H_PIXEL),
.V_PIXEL (V_PIXEL)
) pixel_data_pro_inst
(
. lcd_clk               (clk_65m),
. async_rst_n           (async_rst_n),
. lcd_vsync             (vsync_out),
. rgb_data_req          (rd_en),
. fifo_rgb_data         (rd0_data),
    //鍖呭洿鐩掑潗鏍?
. left_pos_h            (left_pos_h ),
. left_pos_v            (left_pos_v ),
. right_pos_h           (right_pos_h),
. right_pos_v           (right_pos_v),
. pos_vsync             (vip_pos_vsync),
    //LCD鎺ュ彛
. lcd_rgb_data          (lcd_rgb_data)
);


//HDMI椹卞姩椤跺眰
hdmi_top hdmi_top_inst(
.pixel_clk          (clk_65m),
.pixel_clk_5x       (clk_325m),    
.sys_rst_n          (async_rst_n),
//hdmi鎺ュ彛        
.tmds_clk_p         (tmds_clk_p ),       // TMDS 鏃堕挓閫氶亾
.tmds_clk_n         (tmds_clk_n ),
.tmds_data_p        (tmds_data_p),       // TMDS 鏁版嵁閫氶亾
.tmds_data_n        (tmds_data_n),    
//鐢ㄦ埛鎺ュ彛 
.video_vs           (vsync_out),         //HDMI鍦轰俊鍙?      
.h_disp             (),                  //HDMI灞忔按骞冲垎杈ㄧ巼
.v_disp             (),                  //HDMI灞忓瀭鐩村垎杈ㄧ巼     
.pixel_xpos         (),                  //鍍忕礌鐐规í鍧愭爣
.pixel_ypos         (),                  //鍍忕礌鐐圭旱鍧愭爣           
.data_in            (lcd_rgb_data),      //CMOS浼犳劅鍣ㄥ儚绱犵偣鏁版嵁
.data_req           (rd_en)              //璇锋眰鍍忕礌鐐归鑹叉暟鎹緭鍏?   
);
uart_rx #(
    .CLK_FREQ  (CLK_FREQ),
    .UART_BPS  (UART_BPS)
    )    
    u_uart_rx(
    .clk           (sys_clk     ),
    .rst_n         (sys_rst_n   ),
    .uart_rxd      (uart_rxd    ),
    .uart_rx_done  (uart_rx_done),
    .uart_rx_data  (uart_rx_data)
    );
    
uart_quadrant_tx(
 .sys_clk          (sys_clk     ),// 系统时钟
 .sys_rst_n        (sys_rst_n   ),// 系统复位，低有效
 .right_pos_h      (right_pos_h),// 水平坐标
 .right_pos_v      (right_pos_v),// 垂直坐标
 .uart_txd         (uart_txd)// 串口发送端口
);

//串口发送模块

 always @(posedge  sys_clk or negedge  sys_rst_n) begin
    if (!sys_rst_n) begin
        cnt <= 23'd0;      // 复位时计数清零
        ys <= 1'b0;        // 输出信号清零
    end else begin
        if (cnt < COUNT_MAX - 1) begin
            cnt <= cnt + 1'b1;  // 增加计数
            ys <= 1'b0;         // 计时未完成时，保持输出为0
        end else begin
            cnt <= 23'd0;       // 计数到达最大值时清零
            ys <= 1'b1;         // 置位100ms信号
        end
    end
end
always @(posedge  sys_clk or negedge  sys_rst_n)begin
    if(! sys_rst_n)begin
        cnt1 <= 0;
    end
    else if(add_cnt1)begin
        if(end_cnt1)
            cnt1 <= 0;
        else
            cnt1 <= cnt1 + 1;
    end
end
always @(posedge  sys_clk or negedge  sys_rst_n)begin
    if(! sys_rst_n)begin
        cnt2 <= 0;
    end
    else if(add_cnt2)begin
        if(end_cnt2)
            cnt2 <= 0;
        else
            cnt2 <= cnt2 + 1;
    end
end
assign add_cnt1 = 1 ;       
assign end_cnt1 = add_cnt1 && cnt1== TIME_20MS - 1  ;   
assign add_cnt2 = 1 ;       
assign end_cnt2 = add_cnt2 && cnt1== TIME_20MS - 1  ;   
always @(posedge sys_clk or negedge sys_rst_n) begin
    if (!sys_rst_n)
        pwm_key <= 1'b0; // 复位时，按键状态初始化为 0
    else
        pwm_key <= key_pwm; // 每个时钟周期更新按键状态
end
//按键情况列出
assign pwm_key1=pwm_key&(~key_pwm);
always @(posedge sys_clk or negedge sys_rst_n) begin
    if (sys_rst_n == 1'b0) begin
    ms<=0;
    end else if(pwm_key1)begin
    ms=~ms;
    end
    else begin
    ms<=ms;
    end
end
always @(posedge sys_clk or negedge sys_rst_n) begin
    if (sys_rst_n == 1'b0) begin
        cnt_pwm1 <= pwm_2d5ms;  // 复位时赋值
    end else begin
        if (ms == 0) begin
            if (right_pos_h != 0) begin
                cnt_pwm1 <= pwm_2d5ms - right_pos_h * 40;  // ms=0 时计算逻辑
            end else begin
                cnt_pwm1 <= cnt_pwm1;  // 保持当前值（可省略）
            end
        end else if (ms == 1&&ys==1) begin
            if (right_pos_h != 512) begin
                cnt_pwm1 <= cnt_pwm1 + (512 - right_pos_h) *1;  // ms=1 时计算逻辑
            end else begin
                cnt_pwm1 <= cnt_pwm1;  // 保持当前值（可省略）
            end
        end 
        if (cnt_pwm1 > pwm_2d5ms) cnt_pwm1 <= pwm_2d5ms;
        if (cnt_pwm1 < 94280) cnt_pwm1 <= 94280;
    end
end
always @(posedge sys_clk or negedge sys_rst_n) begin
    if (sys_rst_n == 1'b0) begin
        cnt_pwm2 <= 110000;  // 复位时赋值
    end else begin
        if (ms == 0) begin
            if (right_pos_v != 0) begin
                cnt_pwm2 <= 80000 + right_pos_v * 38;  // ms=0 时计算逻辑
            end else begin
                cnt_pwm2 <= cnt_pwm2;  // 保持当前值（可省略）
            end
        end else if (ms == 1&&ys==1) begin
            if (right_pos_v != 384) begin
                cnt_pwm2 <= cnt_pwm2 + (right_pos_v - 384) * 1;  // ms=1 时计算逻辑
            end else begin
                cnt_pwm2 <= cnt_pwm2;  // 保持当前值（可省略）
            end
        end 
    if (cnt_pwm2 >110000) cnt_pwm2 <= 110000;
    if (cnt_pwm2 <80000) cnt_pwm2 <= 85000;
    end
end

//输出pwm
always  @(posedge  sys_clk or negedge  sys_rst_n)begin
    if( sys_rst_n==1'b0)begin
        pwm1 <= 0;
    end
    else if(cnt1 < cnt_pwm1) begin
        pwm1<= 1;
    end
    else
        pwm1 <= 0;
end

always  @(posedge  sys_clk or negedge  sys_rst_n)begin
    if( sys_rst_n==1'b0)begin
        pwm2 <= 0;
    end
    else if(cnt2 < cnt_pwm2) begin
        pwm2<= 1;
    end
    else
        pwm2 <= 0;
end
endmodule
