module uart_quadrant_tx(
    input wire        sys_clk,       // 系统时钟
    input wire        sys_rst_n,     // 系统复位，低有效
    input wire [9:0]  right_pos_h,   // 水平坐标
    input wire [9:0]  right_pos_v,   // 垂直坐标
    output wire       uart_txd       // 串口发送端口
);

// 中心坐标定义
parameter CENTER_H = 384;       // 中心水平坐标
parameter CENTER_V = 512;       // 中心垂直坐标

// 内部信号定义
reg [7:0] uart_tx_data;         // 串口发送的数据
reg uart_tx_en;                 // 串口发送使能
wire uart_tx_busy;              // 串口发送忙状态信号

// 状态寄存器
reg [1:0] quadrant;             // 当前象限
reg [27:0] clk_div;             // 时钟分频计数器
wire one_sec_pulse;             // 1秒脉冲信号

// 生成 1 秒脉冲（假设 sys_clk 为 50MHz）
always @(posedge sys_clk or negedge sys_rst_n) begin
    if (!sys_rst_n) begin
        clk_div <= 28'd0;
    end else if (clk_div >= 28'd150_000_000) begin
        clk_div <= 28'd0;
    end else begin
        clk_div <= clk_div + 1'b1;
    end
end
assign one_sec_pulse = (clk_div == 28'd100_000_000);

// 根据 right_pos_h 和 right_pos_v 判断象
always @(posedge sys_clk or negedge sys_rst_n) begin
    if (!sys_rst_n) begin
        quadrant <= 2'b00;
    end else begin
        if (right_pos_h > CENTER_H && right_pos_v > CENTER_V) begin
            quadrant <= 2'd2; // 第一象限
        end else if (right_pos_h <= CENTER_H && right_pos_v > CENTER_V) begin
            quadrant <= 2'd0; // 第二象限
        end else if (right_pos_h <= CENTER_H && right_pos_v <= CENTER_V) begin
            quadrant <= 2'd1; // 第三象限
        end else if (right_pos_h > CENTER_H && right_pos_v <= CENTER_V) begin
            quadrant <= 2'd3; // 第四象限
        end
    end
end

// 发送控制逻辑
always @(posedge sys_clk or negedge sys_rst_n) begin
    if (!sys_rst_n) begin
        uart_tx_en <= 1'b0;
        uart_tx_data <= 8'd0;
    end else if (one_sec_pulse && (right_pos_h != 0 || right_pos_v != 0)) begin
        uart_tx_en <= 1'b1;               // 拉高发送使能
        uart_tx_data <= quadrant; // 转换象限编号为 1~4
    end else if (uart_tx_busy) begin
        uart_tx_en <= 1'b0;               // 清除发送使能
    end
end

// 实例化 UART 发送模块
uart_tx u_uart_tx(
    .clk                (sys_clk        ),
    .rst_n              (sys_rst_n      ),
    .uart_tx_data       (uart_tx_data   ),
    .uart_tx_en         (uart_tx_en     ),
    .uart_tx_busy       (uart_tx_busy   ),
    .uart_txd           (uart_txd       )
);

endmodule




