-- Copyright (C) 1991-2013 Altera Corporation
-- Your use of Altera Corporation's design tools, logic functions 
-- and other software and tools, and its AMPP partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Altera Program License 
-- Subscription Agreement, Altera MegaCore Function License 
-- Agreement, or other applicable license agreement, including, 
-- without limitation, that your use is for the sole purpose of 
-- programming logic devices manufactured by Altera and sold by 
-- Altera or its authorized distributors.  Please refer to the 
-- applicable agreement for further details.

-- VENDOR "Altera"
-- PROGRAM "Quartus II 64-Bit"
-- VERSION "Version 13.0.1 Build 232 06/12/2013 Service Pack 1 SJ Web Edition"

-- DATE "10/27/2025 16:31:58"

-- 
-- Device: Altera EP3C120F780C7 Package FBGA780
-- 

-- 
-- This VHDL file should be used for ModelSim-Altera (VHDL) only
-- 

LIBRARY ALTERA;
LIBRARY CYCLONEIII;
LIBRARY IEEE;
USE ALTERA.ALTERA_PRIMITIVES_COMPONENTS.ALL;
USE CYCLONEIII.CYCLONEIII_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	multiplierschem IS
    PORT (
	a1 : IN std_logic;
	a0 : IN std_logic;
	b1 : IN std_logic;
	b0 : IN std_logic;
	CLK : IN std_logic;
	r0 : OUT std_logic;
	c0 : OUT std_logic;
	c1 : OUT std_logic;
	c2 : OUT std_logic;
	r3 : OUT std_logic;
	r2 : OUT std_logic;
	r1 : OUT std_logic
	);
END multiplierschem;

-- Design Ports Information
-- r0	=>  Location: PIN_AF19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- c0	=>  Location: PIN_AH21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- c1	=>  Location: PIN_AD17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- c2	=>  Location: PIN_AG21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- r3	=>  Location: PIN_AE15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- r2	=>  Location: PIN_AC17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- r1	=>  Location: PIN_AG19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- CLK	=>  Location: PIN_AG14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- a0	=>  Location: PIN_AC14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- a1	=>  Location: PIN_AD18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- b0	=>  Location: PIN_AG23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- b1	=>  Location: PIN_AC19,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF multiplierschem IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_a1 : std_logic;
SIGNAL ww_a0 : std_logic;
SIGNAL ww_b1 : std_logic;
SIGNAL ww_b0 : std_logic;
SIGNAL ww_CLK : std_logic;
SIGNAL ww_r0 : std_logic;
SIGNAL ww_c0 : std_logic;
SIGNAL ww_c1 : std_logic;
SIGNAL ww_c2 : std_logic;
SIGNAL ww_r3 : std_logic;
SIGNAL ww_r2 : std_logic;
SIGNAL ww_r1 : std_logic;
SIGNAL \CLK~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \r0~output_o\ : std_logic;
SIGNAL \c0~output_o\ : std_logic;
SIGNAL \c1~output_o\ : std_logic;
SIGNAL \c2~output_o\ : std_logic;
SIGNAL \r3~output_o\ : std_logic;
SIGNAL \r2~output_o\ : std_logic;
SIGNAL \r1~output_o\ : std_logic;
SIGNAL \CLK~input_o\ : std_logic;
SIGNAL \CLK~inputclkctrl_outclk\ : std_logic;
SIGNAL \b0~input_o\ : std_logic;
SIGNAL \SYNTHESIZED_WIRE_45~feeder_combout\ : std_logic;
SIGNAL \SYNTHESIZED_WIRE_45~q\ : std_logic;
SIGNAL \SYNTHESIZED_WIRE_36~combout\ : std_logic;
SIGNAL \r0~reg0_q\ : std_logic;
SIGNAL \a0~input_o\ : std_logic;
SIGNAL \SYNTHESIZED_WIRE_42~feeder_combout\ : std_logic;
SIGNAL \SYNTHESIZED_WIRE_42~q\ : std_logic;
SIGNAL \a1~input_o\ : std_logic;
SIGNAL \SYNTHESIZED_WIRE_44~feeder_combout\ : std_logic;
SIGNAL \SYNTHESIZED_WIRE_44~q\ : std_logic;
SIGNAL \b2v_inst14|s~combout\ : std_logic;
SIGNAL \b2v_inst18|s~combout\ : std_logic;
SIGNAL \b1~input_o\ : std_logic;
SIGNAL \SYNTHESIZED_WIRE_46~feeder_combout\ : std_logic;
SIGNAL \SYNTHESIZED_WIRE_46~q\ : std_logic;
SIGNAL \b2v_inst17|s~0_combout\ : std_logic;
SIGNAL \r3~reg0_q\ : std_logic;
SIGNAL \b2v_inst16|s~0_combout\ : std_logic;
SIGNAL \r2~reg0_q\ : std_logic;
SIGNAL \b2v_inst|s~combout\ : std_logic;
SIGNAL \r1~reg0_q\ : std_logic;

BEGIN

ww_a1 <= a1;
ww_a0 <= a0;
ww_b1 <= b1;
ww_b0 <= b0;
ww_CLK <= CLK;
r0 <= ww_r0;
c0 <= ww_c0;
c1 <= ww_c1;
c2 <= ww_c2;
r3 <= ww_r3;
r2 <= ww_r2;
r1 <= ww_r1;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\CLK~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \CLK~input_o\);

-- Location: IOOBUF_X83_Y0_N16
\r0~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \r0~reg0_q\,
	devoe => ww_devoe,
	o => \r0~output_o\);

-- Location: IOOBUF_X74_Y0_N2
\c0~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \SYNTHESIZED_WIRE_42~q\,
	devoe => ww_devoe,
	o => \c0~output_o\);

-- Location: IOOBUF_X74_Y0_N16
\c1~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \b2v_inst14|s~combout\,
	devoe => ww_devoe,
	o => \c1~output_o\);

-- Location: IOOBUF_X74_Y0_N9
\c2~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \b2v_inst18|s~combout\,
	devoe => ww_devoe,
	o => \c2~output_o\);

-- Location: IOOBUF_X60_Y0_N9
\r3~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \r3~reg0_q\,
	devoe => ww_devoe,
	o => \r3~output_o\);

-- Location: IOOBUF_X74_Y0_N23
\r2~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \r2~reg0_q\,
	devoe => ww_devoe,
	o => \r2~output_o\);

-- Location: IOOBUF_X72_Y0_N9
\r1~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \r1~reg0_q\,
	devoe => ww_devoe,
	o => \r1~output_o\);

-- Location: IOIBUF_X58_Y0_N22
\CLK~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_CLK,
	o => \CLK~input_o\);

-- Location: CLKCTRL_G18
\CLK~inputclkctrl\ : cycloneiii_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \CLK~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \CLK~inputclkctrl_outclk\);

-- Location: IOIBUF_X81_Y0_N22
\b0~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_b0,
	o => \b0~input_o\);

-- Location: LCCOMB_X75_Y1_N20
\SYNTHESIZED_WIRE_45~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \SYNTHESIZED_WIRE_45~feeder_combout\ = \b0~input_o\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \b0~input_o\,
	combout => \SYNTHESIZED_WIRE_45~feeder_combout\);

-- Location: FF_X75_Y1_N21
SYNTHESIZED_WIRE_45 : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \SYNTHESIZED_WIRE_45~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SYNTHESIZED_WIRE_45~q\);

-- Location: LCCOMB_X75_Y1_N24
SYNTHESIZED_WIRE_36 : cycloneiii_lcell_comb
-- Equation(s):
-- \SYNTHESIZED_WIRE_36~combout\ = (\SYNTHESIZED_WIRE_42~q\ & \SYNTHESIZED_WIRE_45~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SYNTHESIZED_WIRE_42~q\,
	datad => \SYNTHESIZED_WIRE_45~q\,
	combout => \SYNTHESIZED_WIRE_36~combout\);

-- Location: FF_X75_Y1_N25
\r0~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \SYNTHESIZED_WIRE_36~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \r0~reg0_q\);

-- Location: IOIBUF_X56_Y0_N22
\a0~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_a0,
	o => \a0~input_o\);

-- Location: LCCOMB_X75_Y1_N6
\SYNTHESIZED_WIRE_42~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \SYNTHESIZED_WIRE_42~feeder_combout\ = \a0~input_o\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \a0~input_o\,
	combout => \SYNTHESIZED_WIRE_42~feeder_combout\);

-- Location: FF_X75_Y1_N7
SYNTHESIZED_WIRE_42 : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \SYNTHESIZED_WIRE_42~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SYNTHESIZED_WIRE_42~q\);

-- Location: IOIBUF_X85_Y0_N8
\a1~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_a1,
	o => \a1~input_o\);

-- Location: LCCOMB_X75_Y1_N12
\SYNTHESIZED_WIRE_44~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \SYNTHESIZED_WIRE_44~feeder_combout\ = \a1~input_o\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \a1~input_o\,
	combout => \SYNTHESIZED_WIRE_44~feeder_combout\);

-- Location: FF_X75_Y1_N13
SYNTHESIZED_WIRE_44 : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \SYNTHESIZED_WIRE_44~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SYNTHESIZED_WIRE_44~q\);

-- Location: LCCOMB_X75_Y1_N14
\b2v_inst14|s\ : cycloneiii_lcell_comb
-- Equation(s):
-- \b2v_inst14|s~combout\ = \SYNTHESIZED_WIRE_44~q\ $ (\SYNTHESIZED_WIRE_42~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \SYNTHESIZED_WIRE_44~q\,
	datac => \SYNTHESIZED_WIRE_42~q\,
	combout => \b2v_inst14|s~combout\);

-- Location: LCCOMB_X75_Y1_N16
\b2v_inst18|s\ : cycloneiii_lcell_comb
-- Equation(s):
-- \b2v_inst18|s~combout\ = (!\SYNTHESIZED_WIRE_44~q\ & \SYNTHESIZED_WIRE_42~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \SYNTHESIZED_WIRE_44~q\,
	datac => \SYNTHESIZED_WIRE_42~q\,
	combout => \b2v_inst18|s~combout\);

-- Location: IOIBUF_X94_Y0_N8
\b1~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_b1,
	o => \b1~input_o\);

-- Location: LCCOMB_X75_Y1_N30
\SYNTHESIZED_WIRE_46~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \SYNTHESIZED_WIRE_46~feeder_combout\ = \b1~input_o\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \b1~input_o\,
	combout => \SYNTHESIZED_WIRE_46~feeder_combout\);

-- Location: FF_X75_Y1_N31
SYNTHESIZED_WIRE_46 : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \SYNTHESIZED_WIRE_46~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SYNTHESIZED_WIRE_46~q\);

-- Location: LCCOMB_X75_Y1_N22
\b2v_inst17|s~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \b2v_inst17|s~0_combout\ = (\SYNTHESIZED_WIRE_46~q\ & (\SYNTHESIZED_WIRE_42~q\ & ((!\SYNTHESIZED_WIRE_44~q\)))) # (!\SYNTHESIZED_WIRE_46~q\ & (((\SYNTHESIZED_WIRE_45~q\ & \SYNTHESIZED_WIRE_44~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SYNTHESIZED_WIRE_42~q\,
	datab => \SYNTHESIZED_WIRE_45~q\,
	datac => \SYNTHESIZED_WIRE_46~q\,
	datad => \SYNTHESIZED_WIRE_44~q\,
	combout => \b2v_inst17|s~0_combout\);

-- Location: FF_X75_Y1_N23
\r3~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \b2v_inst17|s~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \r3~reg0_q\);

-- Location: LCCOMB_X75_Y1_N28
\b2v_inst16|s~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \b2v_inst16|s~0_combout\ = (\SYNTHESIZED_WIRE_46~q\ & ((\SYNTHESIZED_WIRE_42~q\ & ((!\SYNTHESIZED_WIRE_44~q\))) # (!\SYNTHESIZED_WIRE_42~q\ & (!\SYNTHESIZED_WIRE_45~q\ & \SYNTHESIZED_WIRE_44~q\)))) # (!\SYNTHESIZED_WIRE_46~q\ & (((\SYNTHESIZED_WIRE_45~q\ 
-- & \SYNTHESIZED_WIRE_44~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001110010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SYNTHESIZED_WIRE_42~q\,
	datab => \SYNTHESIZED_WIRE_45~q\,
	datac => \SYNTHESIZED_WIRE_46~q\,
	datad => \SYNTHESIZED_WIRE_44~q\,
	combout => \b2v_inst16|s~0_combout\);

-- Location: FF_X75_Y1_N29
\r2~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \b2v_inst16|s~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \r2~reg0_q\);

-- Location: LCCOMB_X75_Y1_N26
\b2v_inst|s\ : cycloneiii_lcell_comb
-- Equation(s):
-- \b2v_inst|s~combout\ = (\SYNTHESIZED_WIRE_44~q\ & (\SYNTHESIZED_WIRE_45~q\ $ (((\SYNTHESIZED_WIRE_46~q\ & \SYNTHESIZED_WIRE_42~q\))))) # (!\SYNTHESIZED_WIRE_44~q\ & (((\SYNTHESIZED_WIRE_46~q\ & \SYNTHESIZED_WIRE_42~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SYNTHESIZED_WIRE_44~q\,
	datab => \SYNTHESIZED_WIRE_45~q\,
	datac => \SYNTHESIZED_WIRE_46~q\,
	datad => \SYNTHESIZED_WIRE_42~q\,
	combout => \b2v_inst|s~combout\);

-- Location: FF_X75_Y1_N27
\r1~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \b2v_inst|s~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \r1~reg0_q\);

ww_r0 <= \r0~output_o\;

ww_c0 <= \c0~output_o\;

ww_c1 <= \c1~output_o\;

ww_c2 <= \c2~output_o\;

ww_r3 <= \r3~output_o\;

ww_r2 <= \r2~output_o\;

ww_r1 <= \r1~output_o\;
END structure;


