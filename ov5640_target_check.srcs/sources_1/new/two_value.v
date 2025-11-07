//==============================================================//
// 模块名：two_value（保留名称）
// 功能：基于帧差法检测排球（排除人、稳定输出）
//==============================================================//
module two_value #(
    parameter Thold_value = 60   // 差分阈值（默认60，可调）
)(
    input               lcd_clk,
    input               async_rst_n,
    input               gray_vsync,
    input               gray_vld,
    input       [7:0]   pre_gray_data,   // 前一帧灰度
    input       [7:0]   aft_gray_data,   // 当前帧灰度
    output  reg         two_vsync,
    output  reg         two_data_vld,
    output  reg [7:0]   two_value_data
);

reg [7:0] diff;
reg [9:0] motion_cnt; // 运动像素计数
reg [9:0] motion_cnt_last;

//========================= 帧差运算 =========================//
always @(posedge lcd_clk or negedge async_rst_n) begin
    if(!async_rst_n)
        diff <= 0;
    else if(gray_vld)
        diff <= (aft_gray_data > pre_gray_data) ? (aft_gray_data - pre_gray_data) : (pre_gray_data - aft_gray_data);
    else
        diff <= 0;
end

//========================= 动态阈值判定 =========================//
// 人体区域一般变化缓慢（低频大块），排球变化突兀、强。
// 所以用差分阈值 + 灰度高亮条件 双判定。
always @(posedge lcd_clk or negedge async_rst_n) begin
    if(!async_rst_n) begin
        two_value_data <= 8'h00;
        two_data_vld   <= 1'b0;
        two_vsync      <= 1'b0;
        motion_cnt     <= 0;
    end else begin
        two_vsync    <= gray_vsync;
        two_data_vld <= gray_vld;

        // 运动区域检测：差分大于阈值且亮度偏高
        if ( (diff > Thold_value) && (aft_gray_data > 90) )
            two_value_data <= 8'hFF; // 有明显移动目标
        else
            two_value_data <= 8'h00;

        // 累计运动像素数量，用于动态判断（防止整个人动作触发）
        if (gray_vld)
            motion_cnt <= motion_cnt + (two_value_data ? 1 : 0);
        else if (gray_vsync)
            motion_cnt <= 0;
    end
end

//========================= 运动面积过滤 =========================//
// 排球面积小，人体面积大，整帧结束时判断运动像素数量
always @(posedge gray_vsync or negedge async_rst_n) begin
    if(!async_rst_n)
        motion_cnt_last <= 0;
    else
        motion_cnt_last <= motion_cnt;
end

// 如果运动像素数量太大（>整帧的10%），说明是人而不是球
// 输出清零（屏蔽整帧）
always @(posedge lcd_clk) begin
    if(motion_cnt_last > 8000) begin  // 根据分辨率可调
        two_value_data <= 8'h00;
    end
end

endmodule
