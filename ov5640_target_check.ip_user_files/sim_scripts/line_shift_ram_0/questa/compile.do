vlib questa_lib/work
vlib questa_lib/msim

vlib questa_lib/msim/xpm
vlib questa_lib/msim/xbip_utils_v3_0_12
vlib questa_lib/msim/c_reg_fd_v12_0_8
vlib questa_lib/msim/c_mux_bit_v12_0_8
vlib questa_lib/msim/c_shift_ram_v12_0_16
vlib questa_lib/msim/xil_defaultlib

vmap xpm questa_lib/msim/xpm
vmap xbip_utils_v3_0_12 questa_lib/msim/xbip_utils_v3_0_12
vmap c_reg_fd_v12_0_8 questa_lib/msim/c_reg_fd_v12_0_8
vmap c_mux_bit_v12_0_8 questa_lib/msim/c_mux_bit_v12_0_8
vmap c_shift_ram_v12_0_16 questa_lib/msim/c_shift_ram_v12_0_16
vmap xil_defaultlib questa_lib/msim/xil_defaultlib

vlog -work xpm  -incr -mfcu  -sv \
"D:/vivado/Vivado/2023.2/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"D:/vivado/Vivado/2023.2/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm  -93  \
"D:/vivado/Vivado/2023.2/data/ip/xpm/xpm_VCOMP.vhd" \

vcom -work xbip_utils_v3_0_12  -93  \
"../../../ipstatic/hdl/xbip_utils_v3_0_vh_rfs.vhd" \

vcom -work c_reg_fd_v12_0_8  -93  \
"../../../ipstatic/hdl/c_reg_fd_v12_0_vh_rfs.vhd" \

vcom -work c_mux_bit_v12_0_8  -93  \
"../../../ipstatic/hdl/c_mux_bit_v12_0_vh_rfs.vhd" \

vcom -work c_shift_ram_v12_0_16  -93  \
"../../../ipstatic/hdl/c_shift_ram_v12_0_vh_rfs.vhd" \

vcom -work xil_defaultlib  -93  \
"../../../../ov5640_target_check.gen/sources_1/ip/line_shift_ram_0/sim/line_shift_ram_0.vhd" \

vlog -work xil_defaultlib \
"glbl.v"

