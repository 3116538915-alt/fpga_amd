// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.2.2 (win64) Build 4126759 Thu Feb  8 23:53:51 MST 2024
// Date        : Sat Oct 11 18:54:44 2025
// Host        : wow- running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               d:/xwechat_files/wxid_58jwl1ijem5t22_2917/msg/file/2025-10/100T_HDMI/100T_HDMI/ov5640_target_check/ov5640_target_check.gen/sources_1/ip/clk_wiz_0/clk_wiz_0_stub.v
// Design      : clk_wiz_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7a100tfgg484-2
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
module clk_wiz_0(clk_200m, clk_65m, clk_325m, resetn, locked, 
  clk_in1)
/* synthesis syn_black_box black_box_pad_pin="resetn,locked,clk_in1" */
/* synthesis syn_force_seq_prim="clk_200m" */
/* synthesis syn_force_seq_prim="clk_65m" */
/* synthesis syn_force_seq_prim="clk_325m" */;
  output clk_200m /* synthesis syn_isclock = 1 */;
  output clk_65m /* synthesis syn_isclock = 1 */;
  output clk_325m /* synthesis syn_isclock = 1 */;
  input resetn;
  output locked;
  input clk_in1;
endmodule
