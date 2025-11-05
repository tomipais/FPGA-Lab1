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

-- DATE "10/22/2025 20:50:00"

-- 
-- Device: Altera EP3C120F780C7 Package FBGA780
-- 

-- 
-- This VHDL file should be used for ModelSim-Altera (VHDL) only
-- 

LIBRARY CYCLONEIII;
LIBRARY IEEE;
USE CYCLONEIII.CYCLONEIII_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	multiplier IS
    PORT (
	r3 : OUT std_logic;
	b0 : IN std_logic;
	a0 : IN std_logic;
	a1 : IN std_logic;
	b1 : IN std_logic;
	r2 : OUT std_logic;
	r1 : OUT std_logic;
	r0 : OUT std_logic
	);
END multiplier;

-- Design Ports Information
-- r3	=>  Location: PIN_AE15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- r2	=>  Location: PIN_AC17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- r1	=>  Location: PIN_AG19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- r0	=>  Location: PIN_AF19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- a1	=>  Location: PIN_AD18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- b1	=>  Location: PIN_AC19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- a0	=>  Location: PIN_AC14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- b0	=>  Location: PIN_AG23,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF multiplier IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_r3 : std_logic;
SIGNAL ww_b0 : std_logic;
SIGNAL ww_a0 : std_logic;
SIGNAL ww_a1 : std_logic;
SIGNAL ww_b1 : std_logic;
SIGNAL ww_r2 : std_logic;
SIGNAL ww_r1 : std_logic;
SIGNAL ww_r0 : std_logic;
SIGNAL \r3~output_o\ : std_logic;
SIGNAL \r2~output_o\ : std_logic;
SIGNAL \r1~output_o\ : std_logic;
SIGNAL \r0~output_o\ : std_logic;
SIGNAL \a0~input_o\ : std_logic;
SIGNAL \a1~input_o\ : std_logic;
SIGNAL \b0~input_o\ : std_logic;
SIGNAL \b1~input_o\ : std_logic;
SIGNAL \inst6|and2~combout\ : std_logic;
SIGNAL \inst6|s~combout\ : std_logic;
SIGNAL \inst|s~combout\ : std_logic;
SIGNAL \inst2~0_combout\ : std_logic;
SIGNAL \inst6|ALT_INV_s~combout\ : std_logic;

BEGIN

r3 <= ww_r3;
ww_b0 <= b0;
ww_a0 <= a0;
ww_a1 <= a1;
ww_b1 <= b1;
r2 <= ww_r2;
r1 <= ww_r1;
r0 <= ww_r0;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;
\inst6|ALT_INV_s~combout\ <= NOT \inst6|s~combout\;

-- Location: IOOBUF_X60_Y0_N9
\r3~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \inst6|and2~combout\,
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
	i => \inst6|ALT_INV_s~combout\,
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
	i => \inst|s~combout\,
	devoe => ww_devoe,
	o => \r1~output_o\);

-- Location: IOOBUF_X83_Y0_N16
\r0~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \inst2~0_combout\,
	devoe => ww_devoe,
	o => \r0~output_o\);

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

-- Location: LCCOMB_X80_Y1_N16
\inst6|and2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \inst6|and2~combout\ = (\a0~input_o\ & (\a1~input_o\ & (\b0~input_o\ & \b1~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \a0~input_o\,
	datab => \a1~input_o\,
	datac => \b0~input_o\,
	datad => \b1~input_o\,
	combout => \inst6|and2~combout\);

-- Location: LCCOMB_X80_Y1_N10
\inst6|s\ : cycloneiii_lcell_comb
-- Equation(s):
-- \inst6|s~combout\ = (\b1~input_o\ $ (((!\b0~input_o\) # (!\a0~input_o\)))) # (!\a1~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011001101111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \a0~input_o\,
	datab => \a1~input_o\,
	datac => \b0~input_o\,
	datad => \b1~input_o\,
	combout => \inst6|s~combout\);

-- Location: LCCOMB_X80_Y1_N4
\inst|s\ : cycloneiii_lcell_comb
-- Equation(s):
-- \inst|s~combout\ = (\b0~input_o\ & (\a0~input_o\ $ (\a1~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \a0~input_o\,
	datac => \b0~input_o\,
	datad => \a1~input_o\,
	combout => \inst|s~combout\);

-- Location: LCCOMB_X80_Y1_N6
\inst2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \inst2~0_combout\ = (\a0~input_o\ & \b0~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \a0~input_o\,
	datac => \b0~input_o\,
	combout => \inst2~0_combout\);

ww_r3 <= \r3~output_o\;

ww_r2 <= \r2~output_o\;

ww_r1 <= \r1~output_o\;

ww_r0 <= \r0~output_o\;
END structure;


