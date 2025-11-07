transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

asim +access +r +m+line_shift_ram_0  -L xpm -L xbip_utils_v3_0_12 -L c_reg_fd_v12_0_8 -L c_mux_bit_v12_0_8 -L c_shift_ram_v12_0_16 -L xil_defaultlib -L unisims_ver -L unimacro_ver -L secureip -O5 xil_defaultlib.line_shift_ram_0 xil_defaultlib.glbl

do {line_shift_ram_0.udo}

run 1000ns

endsim

quit -force
