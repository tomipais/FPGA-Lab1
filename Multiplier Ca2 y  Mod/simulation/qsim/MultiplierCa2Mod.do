onerror {quit -f}
vlib work
vlog -work work MultiplierCa2Mod.vo
vlog -work work MultiplierCa2Mod.vt
vsim -novopt -c -t 1ps -L cycloneiii_ver -L altera_ver -L altera_mf_ver -L 220model_ver -L sgate work.MultiplierCa2_vlg_vec_tst
vcd file -direction MultiplierCa2Mod.msim.vcd
vcd add -internal MultiplierCa2_vlg_vec_tst/*
vcd add -internal MultiplierCa2_vlg_vec_tst/i1/*
add wave /*
run -all
