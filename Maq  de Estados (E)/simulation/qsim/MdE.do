onerror {quit -f}
vlib work
vlog -work work MdE.vo
vlog -work work MdE.vt
vsim -novopt -c -t 1ps -L cycloneiii_ver -L altera_ver -L altera_mf_ver -L 220model_ver -L sgate work.MdE_vlg_vec_tst
vcd file -direction MdE.msim.vcd
vcd add -internal MdE_vlg_vec_tst/*
vcd add -internal MdE_vlg_vec_tst/i1/*
add wave /*
run -all
