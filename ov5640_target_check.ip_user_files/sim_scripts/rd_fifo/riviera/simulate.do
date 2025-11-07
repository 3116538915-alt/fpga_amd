transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

asim +access +r +m+rd_fifo  -L xpm -L fifo_generator_v13_2_9 -L xil_defaultlib -L unisims_ver -L unimacro_ver -L secureip -O5 xil_defaultlib.rd_fifo xil_defaultlib.glbl

do {rd_fifo.udo}

run 1000ns

endsim

quit -force
