transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vcom -93 -work work {C:/altera/caca/Full Adder/LAB1top.vhd}
vcom -93 -work work {C:/altera/caca/Multiplier/multiplier.vhd}

vcom -93 -work work {C:/altera/caca/Multiplier/multipliertestbench.vhd}

vsim -t 1ps -L altera -L lpm -L sgate -L altera_mf -L altera_lnsim -L cycloneiii -L rtl_work -L work -voptargs="+acc"  multipliertestbench

add wave *
view structure
view signals
run -all
