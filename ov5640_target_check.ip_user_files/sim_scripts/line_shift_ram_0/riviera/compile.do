transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vlib riviera/xpm
vlib riviera/xbip_utils_v3_0_12
vlib riviera/c_reg_fd_v12_0_8
vlib riviera/c_mux_bit_v12_0_8
vlib riviera/c_shift_ram_v12_0_16
vlib riviera/xil_defaultlib

vmap xpm riviera/xpm
vmap xbip_utils_v3_0_12 riviera/xbip_utils_v3_0_12
vmap c_reg_fd_v12_0_8 riviera/c_reg_fd_v12_0_8
vmap c_mux_bit_v12_0_8 riviera/c_mux_bit_v12_0_8
vmap c_shift_ram_v12_0_16 riviera/c_shift_ram_v12_0_16
vmap xil_defaultlib riviera/xil_defaultlib

vlog -work xpm  -incr -l xpm -l xbip_utils_v3_0_12 -l c_reg_fd_v12_0_8 -l c_mux_bit_v12_0_8 -l c_shift_ram_v12_0_16 -l xil_defaultlib \
"D:/vivado/Vivado/2023.2/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"D:/vivado/Vivado/2023.2/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm -93  -incr \
"D:/vivado/Vivado/2023.2/data/ip/xpm/xpm_VCOMP.vhd" \

vcom -work xbip_utils_v3_0_12 -93  -incr \
"../../../ipstatic/hdl/xbip_utils_v3_0_vh_rfs.vhd" \

vcom -work c_reg_fd_v12_0_8 -93  -incr \
"../../../ipstatic/hdl/c_reg_fd_v12_0_vh_rfs.vhd" \

vcom -work c_mux_bit_v12_0_8 -93  -incr \
"../../../ipstatic/hdl/c_mux_bit_v12_0_vh_rfs.vhd" \

vcom -work c_shift_ram_v12_0_16 -93  -incr \
"../../../ipstatic/hdl/c_shift_ram_v12_0_vh_rfs.vhd" \

vcom -work xil_defaultlib -93  -incr \
"../../../../ov5640_target_check.gen/sources_1/ip/line_shift_ram_0/sim/line_shift_ram_0.vhd" \

vlog -work xil_defaultlib \
"glbl.v"

