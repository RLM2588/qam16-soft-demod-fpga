transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

asim +access +r +m+qam16_llr_rom  -L blk_mem_gen_v8_4_8 -L xil_defaultlib -L unisims_ver -L unimacro_ver -L secureip -O5 xil_defaultlib.qam16_llr_rom xil_defaultlib.glbl

do {qam16_llr_rom.udo}

run 1000ns

endsim

quit -force
