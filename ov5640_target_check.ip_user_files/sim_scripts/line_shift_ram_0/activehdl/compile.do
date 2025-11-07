transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vlib activehdl/xpm
vlib activehdl/xbip_utils_v3_0_12
vlib activehdl/c_reg_fd_v12_0_8
vlib activehdl/c_mux_bit_v12_0_8
vlib activehdl/c_shift_ram_v12_0_16
vlib activehdl/xil_defaultlib

vmap xpm activehdl/xpm
vmap xbip_utils_v3_0_12 activehdl/xbip_utils_v3_0_12
vmap c_reg_fd_v12_0_8 activehdl/c_reg_fd_v12_0_8
vmap c_mux_bit_v12_0_8 activehdl/c_mux_bit_v12_0_8
vmap c_shift_ram_v12_0_16 activehdl/c_shift_ram_v12_0_16
vmap xil_defaultlib activehdl/xil_defaultlib

vlog -work xpm  -sv2k12 -l xpm -l xbip_utils_v3_0_12 -l c_reg_fd_v12_0_8 -l c_mux_bit_v12_0_8 -l c_shift_ram_v12_0_16 -l xil_defaultlib \
"D:/vivado/Vivado/2023.2/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"D:/vivado/Vivado/2023.2/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm -93  \
"D:/vivado/Vivado/2023.2/data/ip/xpm/xpm_VCOMP.vhd" \

vcom -work xbip_utils_v3_0_12 -93  \
"../../../ipstatic/hdl/xbip_utils_v3_0_vh_rfs.vhd" \

vcom -work c_reg_fd_v12_0_8 -93  \
"../../../ipstatic/hdl/c_reg_fd_v12_0_vh_rfs.vhd" \

vcom -work c_mux_bit_v12_0_8 -93  \
"../../../ipstatic/hdl/c_mux_bit_v12_0_vh_rfs.vhd" \

vcom -work c_shift_ram_v12_0_16 -93  \
"../../../ipstatic/hdl/c_shift_ram_v12_0_vh_rfs.vhd" \

vcom -work xil_defaultlib -93  \
"../../../../ov5640_target_check.gen/sources_1/ip/line_shift_ram_0/sim/line_shift_ram_0.vhd" \

vlog -work xil_defaultlib \
"glbl.v"

