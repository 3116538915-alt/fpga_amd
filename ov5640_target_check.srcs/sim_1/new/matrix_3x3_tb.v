`timescale 1ns / 1ps
module matrix_3x3_tb();

reg          lcd_clk      ;
reg          sync_rst_n   ;
reg          per_vsync    ;
reg          per_data_vld ;
reg          per_data     ;

reg   [7:0]  cnt;

wire         pos_vsync    ;
wire         pos_data_vld ;
wire         eros_1bit    ;



initial lcd_clk = 1'b1;
always#25 lcd_clk = ~lcd_clk;

initial begin
    sync_rst_n = 1'b0;
    #1001;
    sync_rst_n = 1'b1;
end

always@(posedge lcd_clk) begin
    if(~sync_rst_n) begin
        cnt <= 0;
    end
    else if(cnt == 31)
        cnt <= 0;
    else
        cnt <= cnt + 1;
end

always@(posedge lcd_clk) begin
    if(~sync_rst_n) begin
        per_vsync <= 0;
    end
    else if(cnt == 30)
        per_vsync <= 1;
    else
        per_vsync <= 0;
end

always@(posedge lcd_clk) begin
    if(~sync_rst_n) begin
        per_data_vld <= 1'b0;
        per_data <= 1'b0;
    end
    else if((cnt >= 1) && (cnt <= 16)) begin
        per_data_vld <= 1'b1;
        per_data <= $random%2;
    end
    else begin
        per_data_vld <= 1'b0;
        per_data <= 1'b0;
    end
end


erosion erosion_inst(
. lcd_clk               (lcd_clk),
. sync_rst_n            (sync_rst_n),
. per_vsync             (per_vsync),
. per_data_vld          (per_data_vld),
. two_value_1bit        (per_data),        //1bit的二值图像
. pos_vsync             (pos_vsync),
. pos_data_vld          (pos_data_vld),
. eros_1bit             (eros_1bit)        //腐蚀之后的1bit二值图像
);

endmodule
