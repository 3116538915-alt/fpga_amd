//****************************鍖呭洿鐩掓ā鍧?（改进版）****************************//
// 功能：基于 dilate/erosion 的运动像素质心检测，只在检测到"合适面积"
// 的运动块时输出固定大小的框（避免跟随人物、框大小忽大忽小），并做帧平滑
// 接口与原文件完全一致，可直接替换。
//******************************************************************************//
module rect_box #(
    parameter   H_PIXEL = 800 ,
                V_PIXEL = 480
)
(
    input                        lcd_clk       ,
    input                        async_rst_n   ,
    // 来自前级（erosion/dilate）的一位二值化像素流
    input                        per_vsync     ,
    input                        per_data_vld  ,
    input                        dilate_data   ,
    // 输出为矩形框（保持原接口）
    output    reg    [10:0]      left_pos_h    ,
    output    reg    [10:0]      left_pos_v    ,
    output    reg    [10:0]      right_pos_h   ,
    output    reg    [10:0]      right_pos_v   ,
    output                       pos_vsync
);

//---------------------- 参数（可以调） ----------------------//
// 固定输出框大小（像素），可根据摄像头分辨率和球实际大小调节
localparam BOX_W = 200;    // 框宽（建议 40~150 之间调节）
localparam BOX_H = 200;    // 框高（建议与 BOX_W 接近）

// 检测面积阈值（以像素个数计）
// 小于 MIN_AREA 视为噪声，忽略
// 大于 MAX_AREA 视为人或大物体，忽略
localparam MIN_AREA = 30;      // 建议：30 ~ 200（与分辨率与距离相关）
localparam MAX_AREA = 5000;    // 建议：若人导致的大面积一般远大于此

// 连续帧确认数：检测连续 N 帧为目标后才输出框（去抖）
localparam STABLE_FRAMES = 2;  // 1~4，根据需求调节

// 平滑权重：smoothed = (SMOOTH_MUL-1)/SMOOTH_MUL * old + 1/SMOOTH_MUL * new
localparam SMOOTH_MUL = 4;     // 4 表示 3/4 旧值 + 1/4 新值

//------------------------------------------------------------//

//---------------------- 内部寄存器 --------------------------//
reg [1:0] per_vsync_r;
assign pos_vsync = per_vsync_r[1];
always @(posedge lcd_clk or negedge async_rst_n) begin
    if(!async_rst_n) per_vsync_r <= 2'b00;
    else per_vsync_r <= {per_vsync_r[0], per_vsync};
end
wire per_vsync_pos = ~per_vsync_r[1] & per_vsync_r[0]; // 帧开始上升沿

// 像素扫描计数（行/列）
reg [10:0] h_cnt;
reg [10:0] v_cnt;
always @(posedge lcd_clk or negedge async_rst_n) begin
    if(!async_rst_n) begin
        h_cnt <= 0; v_cnt <= 0;
    end else if(per_data_vld) begin
        if(h_cnt == H_PIXEL - 1) begin
            h_cnt <= 0;
            if(v_cnt == V_PIXEL - 1) v_cnt <= 0;
            else v_cnt <= v_cnt + 1;
        end else begin
            h_cnt <= h_cnt + 1;
        end
    end else begin
        h_cnt <= 0;
    end
end

// 累计当前帧的运动像素：计数与质心和
reg [31:0] pixel_count;         // 运动像素数
reg [31:0] sum_x;               // x 累加和
reg [31:0] sum_y;               // y 累加和

always @(posedge lcd_clk or negedge async_rst_n) begin
    if(!async_rst_n) begin
        pixel_count <= 0;
        sum_x <= 0;
        sum_y <= 0;
    end
    else if(per_vsync_pos) begin
        // 新帧开始：清零计数（在上一个帧结果已计算后）
        pixel_count <= 0;
        sum_x <= 0;
        sum_y <= 0;
    end
    else if(per_data_vld && dilate_data) begin
        pixel_count <= pixel_count + 1;
        sum_x <= sum_x + h_cnt;
        sum_y <= sum_y + v_cnt;
    end
end

// 帧结束时计算本帧质心与面积判断
reg [15:0] detected_area;   // 用以判断（受限宽度）
reg [10:0] centroid_x;
reg [10:0] centroid_y;

// 平滑寄存：用于输出时更稳
reg [15:0] smooth_cx;
reg [15:0] smooth_cy;

// 连续帧计数以确认稳定检测
reg [3:0] stable_count;
reg       detection_valid;   // 最终帧级有效信号（是否认为本帧有合格目标）

integer temp_cx;
integer temp_cy;
integer temp_area;
integer cx_i, cy_i;

always @(posedge lcd_clk or negedge async_rst_n) begin
    if(!async_rst_n) begin
        centroid_x <= 0;
        centroid_y <= 0;
        detected_area <= 0;
        smooth_cx <= 0;
        smooth_cy <= 0;
        stable_count <= 0;
        detection_valid <= 1'b0;
    end
    else if(per_vsync_pos) begin
        // 只有在上一帧像素统计已完成后才执行（pixel_count 为上一帧累加值）
        temp_area = pixel_count;
        if (temp_area < MIN_AREA) begin
            // 太小 => 噪声
            detection_valid <= 1'b0;
            centroid_x <= 0;
            centroid_y <= 0;
            detected_area <= temp_area;
            stable_count <= 0;
        end
        else if (temp_area > MAX_AREA) begin
            // 太大 => 很可能是人或多人运动
            detection_valid <= 1'b0;
            centroid_x <= 0;
            centroid_y <= 0;
            detected_area <= temp_area;
            stable_count <= 0;
        end
        else begin
            // 面积合格，计算质心（整数）
            if (pixel_count != 0) begin
                temp_cx = sum_x / pixel_count;
                temp_cy = sum_y / pixel_count;
            end else begin
                temp_cx = 0;
                temp_cy = 0;
            end
            centroid_x <= temp_cx[10:0];
            centroid_y <= temp_cy[10:0];
            detected_area <= temp_area;

            // 连续帧稳定计数：需要连续 STABLE_FRAMES 帧才算稳定
            if (stable_count < STABLE_FRAMES) stable_count <= stable_count + 1;
            detection_valid <= (stable_count + 1 >= STABLE_FRAMES) ? 1'b1 : 1'b0;

            // 平滑质心（指数平均）
            // smooth = (smooth*(SMOOTH_MUL-1) + new) / SMOOTH_MUL
            smooth_cx <= ((smooth_cx * (SMOOTH_MUL - 1)) + temp_cx) / SMOOTH_MUL;
            smooth_cy <= ((smooth_cy * (SMOOTH_MUL - 1)) + temp_cy) / SMOOTH_MUL;
        end
    end
end

// 输出固定大小的框：以平滑后的质心为中心
// 并做边界裁剪
reg [10:0] out_l, out_t, out_r, out_b;

always @(posedge lcd_clk or negedge async_rst_n) begin
    if (!async_rst_n) begin
        left_pos_h <= 0; left_pos_v <= 0;
        right_pos_h <= 0; right_pos_v <= 0;
        out_l <= 0; out_t <= 0; out_r <= 0; out_b <= 0;
    end
    else if (per_vsync_pos) begin
        if (detection_valid) begin
            // 使用平滑坐标为中心
            // 注意： smooth_cx/smooth_cy 为 16 位，但分辨率在 11 位以内
            
            cx_i = smooth_cx;
            cy_i = smooth_cy;

            // 计算左上右下，确保不越界
            if (cx_i > (BOX_W >> 1)) out_l = cx_i - (BOX_W >> 1); else out_l = 0;
            if (cy_i > (BOX_H >> 1)) out_t = cy_i - (BOX_H >> 1); else out_t = 0;

            out_r = out_l + BOX_W - 1;
            out_b = out_t + BOX_H - 1;

            if (out_r >= H_PIXEL) out_r = H_PIXEL - 1;
            if (out_b >= V_PIXEL) out_b = V_PIXEL - 1;

            left_pos_h <= out_l[10:0];
            left_pos_v <= out_t[10:0];
            right_pos_h <= out_r[10:0];
            right_pos_v <= out_b[10:0];
        end
        else begin
            // 无有效目标，输出 0
            left_pos_h <= 0; left_pos_v <= 0;
            right_pos_h <= 0; right_pos_v <= 0;
        end
    end
end

endmodule
