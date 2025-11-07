transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

asim +access +r +m+axi_ddr3  -L xpm -L xil_defaultlib -L unisims_ver -L unimacro_ver -L secureip -O5 xil_defaultlib.axi_ddr3 xil_defaultlib.glbl

do {axi_ddr3.udo}

run 1000ns

endsim

quit -force
