// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.2.2 (win64) Build 4126759 Thu Feb  8 23:53:51 MST 2024
// Date        : Sat Oct 11 18:55:00 2025
// Host        : wow- running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               d:/xwechat_files/wxid_58jwl1ijem5t22_2917/msg/file/2025-10/100T_HDMI/100T_HDMI/ov5640_target_check/ov5640_target_check.gen/sources_1/ip/line_shift_ram_0/line_shift_ram_0_stub.v
// Design      : line_shift_ram_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7a100tfgg484-2
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* x_core_info = "c_shift_ram_v12_0_16,Vivado 2023.2.2" *)
module line_shift_ram_0(D, CLK, CE, Q)
/* synthesis syn_black_box black_box_pad_pin="D[0:0],CE,Q[0:0]" */
/* synthesis syn_force_seq_prim="CLK" */;
  input [0:0]D;
  input CLK /* synthesis syn_isclock = 1 */;
  input CE;
  output [0:0]Q;
endmodule
