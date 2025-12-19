-- Copyright (C) 2021  Intel Corporation. All rights reserved.
-- Your use of Intel Corporation's design tools, logic functions 
-- and other software and tools, and any partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Intel Program License 
-- Subscription Agreement, the Intel Quartus Prime License Agreement,
-- the Intel FPGA IP License Agreement, or other applicable license
-- agreement, including, without limitation, that your use is for
-- the sole purpose of programming logic devices manufactured by
-- Intel and sold by Intel or its authorized distributors.  Please
-- refer to the applicable agreement for further details, at
-- https://fpgasoftware.intel.com/eula.

-- VENDOR "Altera"
-- PROGRAM "Quartus Prime"
-- VERSION "Version 21.1.0 Build 842 10/21/2021 SJ Lite Edition"

-- DATE "10/27/2023 12:57:54"

-- 
-- Device: Altera 5CSEMA5F31C6 Package FBGA896
-- 

-- 
-- This VHDL file should be used for ModelSim (VHDL) only
-- 

LIBRARY ALTERA;
LIBRARY ALTERA_LNSIM;
LIBRARY CYCLONEV;
LIBRARY IEEE;
USE ALTERA.ALTERA_PRIMITIVES_COMPONENTS.ALL;
USE ALTERA_LNSIM.ALTERA_LNSIM_COMPONENTS.ALL;
USE CYCLONEV.CYCLONEV_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	FSMBoard IS
    PORT (
	KEY : IN std_logic_vector(4 DOWNTO 0);
	SW : IN std_logic_vector(9 DOWNTO 0);
	LEDR : OUT std_logic_vector(9 DOWNTO 0)
	);
END FSMBoard;

-- Design Ports Information
-- KEY[1]	=>  Location: PIN_AA15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[2]	=>  Location: PIN_W15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[3]	=>  Location: PIN_Y16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[4]	=>  Location: PIN_AF28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[3]	=>  Location: PIN_AF10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[4]	=>  Location: PIN_AD11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[5]	=>  Location: PIN_AD12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[6]	=>  Location: PIN_AE11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[7]	=>  Location: PIN_AC9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[8]	=>  Location: PIN_AD10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[9]	=>  Location: PIN_AE12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDR[0]	=>  Location: PIN_V16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDR[1]	=>  Location: PIN_W16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDR[2]	=>  Location: PIN_V17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDR[3]	=>  Location: PIN_V18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDR[4]	=>  Location: PIN_W17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDR[5]	=>  Location: PIN_W19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDR[6]	=>  Location: PIN_Y19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDR[7]	=>  Location: PIN_W20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDR[8]	=>  Location: PIN_W21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDR[9]	=>  Location: PIN_Y21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[0]	=>  Location: PIN_AB12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[1]	=>  Location: PIN_AC12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[0]	=>  Location: PIN_AA14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[2]	=>  Location: PIN_AF9,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF FSMBoard IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_KEY : std_logic_vector(4 DOWNTO 0);
SIGNAL ww_SW : std_logic_vector(9 DOWNTO 0);
SIGNAL ww_LEDR : std_logic_vector(9 DOWNTO 0);
SIGNAL \KEY[1]~input_o\ : std_logic;
SIGNAL \KEY[2]~input_o\ : std_logic;
SIGNAL \KEY[3]~input_o\ : std_logic;
SIGNAL \KEY[4]~input_o\ : std_logic;
SIGNAL \SW[3]~input_o\ : std_logic;
SIGNAL \SW[4]~input_o\ : std_logic;
SIGNAL \SW[5]~input_o\ : std_logic;
SIGNAL \SW[6]~input_o\ : std_logic;
SIGNAL \SW[7]~input_o\ : std_logic;
SIGNAL \SW[8]~input_o\ : std_logic;
SIGNAL \SW[9]~input_o\ : std_logic;
SIGNAL \~QUARTUS_CREATED_GND~I_combout\ : std_logic;
SIGNAL \KEY[0]~input_o\ : std_logic;
SIGNAL \KEY[0]~inputCLKENA0_outclk\ : std_logic;
SIGNAL \SW[1]~input_o\ : std_logic;
SIGNAL \SW[0]~input_o\ : std_logic;
SIGNAL \FSMGear0|Selector4~0_combout\ : std_logic;
SIGNAL \SW[2]~input_o\ : std_logic;
SIGNAL \FSMGear0|current_state.G~q\ : std_logic;
SIGNAL \FSMGear0|current_state~12_combout\ : std_logic;
SIGNAL \FSMGear0|current_state.D~q\ : std_logic;
SIGNAL \FSMGear0|Selector3~0_combout\ : std_logic;
SIGNAL \FSMGear0|current_state.E~q\ : std_logic;
SIGNAL \FSMGear0|Selector1~0_combout\ : std_logic;
SIGNAL \FSMGear0|current_state.B~q\ : std_logic;
SIGNAL \FSMGear0|Selector0~0_combout\ : std_logic;
SIGNAL \FSMGear0|Selector0~1_combout\ : std_logic;
SIGNAL \FSMGear0|current_state.A~q\ : std_logic;
SIGNAL \FSMGear0|Selector2~0_combout\ : std_logic;
SIGNAL \FSMGear0|current_state.C~q\ : std_logic;
SIGNAL \FSMGear0|current_state~11_combout\ : std_logic;
SIGNAL \FSMGear0|current_state.F~q\ : std_logic;
SIGNAL \FSMGear0|ALT_INV_current_state.E~q\ : std_logic;
SIGNAL \FSMGear0|ALT_INV_current_state.G~q\ : std_logic;
SIGNAL \FSMGear0|ALT_INV_current_state.A~q\ : std_logic;
SIGNAL \FSMGear0|ALT_INV_current_state.B~q\ : std_logic;
SIGNAL \FSMGear0|ALT_INV_current_state.C~q\ : std_logic;
SIGNAL \FSMGear0|ALT_INV_current_state.D~q\ : std_logic;
SIGNAL \FSMGear0|ALT_INV_current_state.F~q\ : std_logic;
SIGNAL \FSMGear0|ALT_INV_Selector0~0_combout\ : std_logic;
SIGNAL \ALT_INV_SW[0]~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[1]~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[2]~input_o\ : std_logic;

BEGIN

ww_KEY <= KEY;
ww_SW <= SW;
LEDR <= ww_LEDR;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;
\FSMGear0|ALT_INV_current_state.E~q\ <= NOT \FSMGear0|current_state.E~q\;
\FSMGear0|ALT_INV_current_state.G~q\ <= NOT \FSMGear0|current_state.G~q\;
\FSMGear0|ALT_INV_current_state.A~q\ <= NOT \FSMGear0|current_state.A~q\;
\FSMGear0|ALT_INV_current_state.B~q\ <= NOT \FSMGear0|current_state.B~q\;
\FSMGear0|ALT_INV_current_state.C~q\ <= NOT \FSMGear0|current_state.C~q\;
\FSMGear0|ALT_INV_current_state.D~q\ <= NOT \FSMGear0|current_state.D~q\;
\FSMGear0|ALT_INV_current_state.F~q\ <= NOT \FSMGear0|current_state.F~q\;
\FSMGear0|ALT_INV_Selector0~0_combout\ <= NOT \FSMGear0|Selector0~0_combout\;
\ALT_INV_SW[0]~input_o\ <= NOT \SW[0]~input_o\;
\ALT_INV_SW[1]~input_o\ <= NOT \SW[1]~input_o\;
\ALT_INV_SW[2]~input_o\ <= NOT \SW[2]~input_o\;

-- Location: IOOBUF_X52_Y0_N2
\LEDR[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \FSMGear0|current_state.F~q\,
	devoe => ww_devoe,
	o => ww_LEDR(0));

-- Location: IOOBUF_X52_Y0_N19
\LEDR[1]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \FSMGear0|current_state.D~q\,
	devoe => ww_devoe,
	o => ww_LEDR(1));

-- Location: IOOBUF_X60_Y0_N2
\LEDR[2]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_LEDR(2));

-- Location: IOOBUF_X80_Y0_N2
\LEDR[3]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_LEDR(3));

-- Location: IOOBUF_X60_Y0_N19
\LEDR[4]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_LEDR(4));

-- Location: IOOBUF_X80_Y0_N19
\LEDR[5]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_LEDR(5));

-- Location: IOOBUF_X84_Y0_N2
\LEDR[6]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_LEDR(6));

-- Location: IOOBUF_X89_Y6_N5
\LEDR[7]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_LEDR(7));

-- Location: IOOBUF_X89_Y8_N5
\LEDR[8]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_LEDR(8));

-- Location: IOOBUF_X89_Y6_N22
\LEDR[9]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_LEDR(9));

-- Location: IOIBUF_X36_Y0_N1
\KEY[0]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_KEY(0),
	o => \KEY[0]~input_o\);

-- Location: CLKCTRL_G6
\KEY[0]~inputCLKENA0\ : cyclonev_clkena
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	disable_mode => "low",
	ena_register_mode => "always enabled",
	ena_register_power_up => "high",
	test_syn => "high")
-- pragma translate_on
PORT MAP (
	inclk => \KEY[0]~input_o\,
	outclk => \KEY[0]~inputCLKENA0_outclk\);

-- Location: IOIBUF_X16_Y0_N1
\SW[1]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(1),
	o => \SW[1]~input_o\);

-- Location: IOIBUF_X12_Y0_N18
\SW[0]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(0),
	o => \SW[0]~input_o\);

-- Location: LABCELL_X17_Y2_N24
\FSMGear0|Selector4~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSMGear0|Selector4~0_combout\ = ( \FSMGear0|current_state.G~q\ & ( \FSMGear0|current_state.F~q\ & ( (\SW[1]~input_o\ & !\SW[0]~input_o\) ) ) ) # ( !\FSMGear0|current_state.G~q\ & ( \FSMGear0|current_state.F~q\ & ( (\SW[1]~input_o\ & !\SW[0]~input_o\) ) ) 
-- ) # ( \FSMGear0|current_state.G~q\ & ( !\FSMGear0|current_state.F~q\ & ( (\SW[1]~input_o\ & !\SW[0]~input_o\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010100000101000001010000010100000101000001010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[1]~input_o\,
	datac => \ALT_INV_SW[0]~input_o\,
	datae => \FSMGear0|ALT_INV_current_state.G~q\,
	dataf => \FSMGear0|ALT_INV_current_state.F~q\,
	combout => \FSMGear0|Selector4~0_combout\);

-- Location: IOIBUF_X8_Y0_N35
\SW[2]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(2),
	o => \SW[2]~input_o\);

-- Location: FF_X17_Y2_N26
\FSMGear0|current_state.G\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \KEY[0]~inputCLKENA0_outclk\,
	d => \FSMGear0|Selector4~0_combout\,
	clrn => \ALT_INV_SW[2]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \FSMGear0|current_state.G~q\);

-- Location: LABCELL_X17_Y2_N9
\FSMGear0|current_state~12\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSMGear0|current_state~12_combout\ = ( \FSMGear0|current_state.B~q\ & ( (!\SW[1]~input_o\ & \SW[0]~input_o\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001010101000000000000000000000000010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[1]~input_o\,
	datad => \ALT_INV_SW[0]~input_o\,
	datae => \FSMGear0|ALT_INV_current_state.B~q\,
	combout => \FSMGear0|current_state~12_combout\);

-- Location: FF_X17_Y2_N11
\FSMGear0|current_state.D\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \KEY[0]~inputCLKENA0_outclk\,
	d => \FSMGear0|current_state~12_combout\,
	clrn => \ALT_INV_SW[2]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \FSMGear0|current_state.D~q\);

-- Location: LABCELL_X17_Y2_N21
\FSMGear0|Selector3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSMGear0|Selector3~0_combout\ = ( \FSMGear0|current_state.E~q\ & ( \FSMGear0|current_state.D~q\ & ( (!\SW[1]~input_o\ & \SW[0]~input_o\) ) ) ) # ( !\FSMGear0|current_state.E~q\ & ( \FSMGear0|current_state.D~q\ & ( (!\SW[1]~input_o\ & \SW[0]~input_o\) ) ) 
-- ) # ( \FSMGear0|current_state.E~q\ & ( !\FSMGear0|current_state.D~q\ & ( (!\SW[1]~input_o\ & \SW[0]~input_o\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001010101000000000101010100000000010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[1]~input_o\,
	datad => \ALT_INV_SW[0]~input_o\,
	datae => \FSMGear0|ALT_INV_current_state.E~q\,
	dataf => \FSMGear0|ALT_INV_current_state.D~q\,
	combout => \FSMGear0|Selector3~0_combout\);

-- Location: FF_X17_Y2_N23
\FSMGear0|current_state.E\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \KEY[0]~inputCLKENA0_outclk\,
	d => \FSMGear0|Selector3~0_combout\,
	clrn => \ALT_INV_SW[2]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \FSMGear0|current_state.E~q\);

-- Location: LABCELL_X17_Y2_N36
\FSMGear0|Selector1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSMGear0|Selector1~0_combout\ = ( \FSMGear0|current_state.B~q\ & ( \FSMGear0|current_state.D~q\ & ( !\SW[0]~input_o\ ) ) ) # ( !\FSMGear0|current_state.B~q\ & ( \FSMGear0|current_state.D~q\ & ( (!\SW[0]~input_o\ & \SW[1]~input_o\) ) ) ) # ( 
-- \FSMGear0|current_state.B~q\ & ( !\FSMGear0|current_state.D~q\ & ( !\SW[0]~input_o\ ) ) ) # ( !\FSMGear0|current_state.B~q\ & ( !\FSMGear0|current_state.D~q\ & ( (!\SW[0]~input_o\ & (\SW[1]~input_o\ & ((!\FSMGear0|current_state.A~q\) # 
-- (\FSMGear0|current_state.E~q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011000100110011001100110000000000110011001100110011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSMGear0|ALT_INV_current_state.E~q\,
	datab => \ALT_INV_SW[0]~input_o\,
	datac => \FSMGear0|ALT_INV_current_state.A~q\,
	datad => \ALT_INV_SW[1]~input_o\,
	datae => \FSMGear0|ALT_INV_current_state.B~q\,
	dataf => \FSMGear0|ALT_INV_current_state.D~q\,
	combout => \FSMGear0|Selector1~0_combout\);

-- Location: FF_X17_Y2_N38
\FSMGear0|current_state.B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \KEY[0]~inputCLKENA0_outclk\,
	d => \FSMGear0|Selector1~0_combout\,
	clrn => \ALT_INV_SW[2]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \FSMGear0|current_state.B~q\);

-- Location: LABCELL_X17_Y2_N42
\FSMGear0|Selector0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSMGear0|Selector0~0_combout\ = ( \FSMGear0|current_state.A~q\ & ( !\FSMGear0|current_state.D~q\ & ( (!\FSMGear0|current_state.E~q\ & (!\FSMGear0|current_state.G~q\ & !\FSMGear0|current_state.F~q\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000101000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSMGear0|ALT_INV_current_state.E~q\,
	datac => \FSMGear0|ALT_INV_current_state.G~q\,
	datad => \FSMGear0|ALT_INV_current_state.F~q\,
	datae => \FSMGear0|ALT_INV_current_state.A~q\,
	dataf => \FSMGear0|ALT_INV_current_state.D~q\,
	combout => \FSMGear0|Selector0~0_combout\);

-- Location: LABCELL_X17_Y2_N54
\FSMGear0|Selector0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSMGear0|Selector0~1_combout\ = ( \FSMGear0|current_state.B~q\ & ( \FSMGear0|Selector0~0_combout\ & ( (!\SW[1]~input_o\) # (!\SW[0]~input_o\) ) ) ) # ( !\FSMGear0|current_state.B~q\ & ( \FSMGear0|Selector0~0_combout\ & ( (!\SW[1]~input_o\) # 
-- ((!\SW[0]~input_o\) # (!\FSMGear0|current_state.C~q\)) ) ) ) # ( \FSMGear0|current_state.B~q\ & ( !\FSMGear0|Selector0~0_combout\ & ( !\SW[1]~input_o\ $ (!\SW[0]~input_o\) ) ) ) # ( !\FSMGear0|current_state.B~q\ & ( !\FSMGear0|Selector0~0_combout\ & ( 
-- !\SW[1]~input_o\ $ (!\SW[0]~input_o\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0110011001100110011001100110011011111110111111101110111011101110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[1]~input_o\,
	datab => \ALT_INV_SW[0]~input_o\,
	datac => \FSMGear0|ALT_INV_current_state.C~q\,
	datae => \FSMGear0|ALT_INV_current_state.B~q\,
	dataf => \FSMGear0|ALT_INV_Selector0~0_combout\,
	combout => \FSMGear0|Selector0~1_combout\);

-- Location: FF_X17_Y2_N56
\FSMGear0|current_state.A\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \KEY[0]~inputCLKENA0_outclk\,
	d => \FSMGear0|Selector0~1_combout\,
	clrn => \ALT_INV_SW[2]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \FSMGear0|current_state.A~q\);

-- Location: LABCELL_X17_Y2_N0
\FSMGear0|Selector2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSMGear0|Selector2~0_combout\ = ( \FSMGear0|current_state.C~q\ & ( \FSMGear0|current_state.F~q\ & ( !\SW[1]~input_o\ ) ) ) # ( !\FSMGear0|current_state.C~q\ & ( \FSMGear0|current_state.F~q\ & ( (\SW[0]~input_o\ & !\SW[1]~input_o\) ) ) ) # ( 
-- \FSMGear0|current_state.C~q\ & ( !\FSMGear0|current_state.F~q\ & ( !\SW[1]~input_o\ ) ) ) # ( !\FSMGear0|current_state.C~q\ & ( !\FSMGear0|current_state.F~q\ & ( (\SW[0]~input_o\ & (!\SW[1]~input_o\ & ((!\FSMGear0|current_state.A~q\) # 
-- (\FSMGear0|current_state.G~q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011000100000000111111110000000000110011000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSMGear0|ALT_INV_current_state.G~q\,
	datab => \ALT_INV_SW[0]~input_o\,
	datac => \FSMGear0|ALT_INV_current_state.A~q\,
	datad => \ALT_INV_SW[1]~input_o\,
	datae => \FSMGear0|ALT_INV_current_state.C~q\,
	dataf => \FSMGear0|ALT_INV_current_state.F~q\,
	combout => \FSMGear0|Selector2~0_combout\);

-- Location: FF_X17_Y2_N2
\FSMGear0|current_state.C\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \KEY[0]~inputCLKENA0_outclk\,
	d => \FSMGear0|Selector2~0_combout\,
	clrn => \ALT_INV_SW[2]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \FSMGear0|current_state.C~q\);

-- Location: LABCELL_X17_Y2_N15
\FSMGear0|current_state~11\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSMGear0|current_state~11_combout\ = ( \FSMGear0|current_state.C~q\ & ( (\SW[1]~input_o\ & !\SW[0]~input_o\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101010000000000000000000000000101010100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[1]~input_o\,
	datad => \ALT_INV_SW[0]~input_o\,
	datae => \FSMGear0|ALT_INV_current_state.C~q\,
	combout => \FSMGear0|current_state~11_combout\);

-- Location: FF_X17_Y2_N17
\FSMGear0|current_state.F\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \KEY[0]~inputCLKENA0_outclk\,
	d => \FSMGear0|current_state~11_combout\,
	clrn => \ALT_INV_SW[2]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \FSMGear0|current_state.F~q\);

-- Location: IOIBUF_X36_Y0_N18
\KEY[1]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_KEY(1),
	o => \KEY[1]~input_o\);

-- Location: IOIBUF_X40_Y0_N1
\KEY[2]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_KEY(2),
	o => \KEY[2]~input_o\);

-- Location: IOIBUF_X40_Y0_N18
\KEY[3]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_KEY(3),
	o => \KEY[3]~input_o\);

-- Location: IOIBUF_X89_Y13_N55
\KEY[4]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_KEY(4),
	o => \KEY[4]~input_o\);

-- Location: IOIBUF_X4_Y0_N52
\SW[3]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(3),
	o => \SW[3]~input_o\);

-- Location: IOIBUF_X2_Y0_N41
\SW[4]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(4),
	o => \SW[4]~input_o\);

-- Location: IOIBUF_X16_Y0_N18
\SW[5]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(5),
	o => \SW[5]~input_o\);

-- Location: IOIBUF_X4_Y0_N35
\SW[6]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(6),
	o => \SW[6]~input_o\);

-- Location: IOIBUF_X4_Y0_N1
\SW[7]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(7),
	o => \SW[7]~input_o\);

-- Location: IOIBUF_X4_Y0_N18
\SW[8]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(8),
	o => \SW[8]~input_o\);

-- Location: IOIBUF_X2_Y0_N58
\SW[9]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(9),
	o => \SW[9]~input_o\);

-- Location: MLABCELL_X28_Y13_N3
\~QUARTUS_CREATED_GND~I\ : cyclonev_lcell_comb
-- Equation(s):

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
;
END structure;


