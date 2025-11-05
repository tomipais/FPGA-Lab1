transcript on
if {[file exists gate_work]} {
	vdel -lib gate_work -all
}
vlib gate_work
vmap work gate_work

vcom -93 -work work {multiplier.vho}

vcom -93 -work work {C:/altera/caca/Multiplier Ca2/multipliertestbench.vhd}

vsim -t 1ps -L altera -L cycloneiii -L gate_work -L work -voptargs="+acc"  multipliertestbench

add wave *
view structure
view signals
run -all
