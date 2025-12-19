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

-- DATE "10/26/2023 09:57:43"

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

ENTITY 	FSMGear IS
    PORT (
	clk : IN std_logic;
	rst : IN std_logic;
	W : IN std_logic_vector(1 DOWNTO 0);
	Q : BUFFER std_logic_vector(1 DOWNTO 0)
	);
END FSMGear;

-- Design Ports Information
-- Q[0]	=>  Location: PIN_AB25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Q[1]	=>  Location: PIN_AA24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- W[0]	=>  Location: PIN_AE27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- W[1]	=>  Location: PIN_AF28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clk	=>  Location: PIN_Y27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rst	=>  Location: PIN_AE28,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF FSMGear IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_clk : std_logic;
SIGNAL ww_rst : std_logic;
SIGNAL ww_W : std_logic_vector(1 DOWNTO 0);
SIGNAL ww_Q : std_logic_vector(1 DOWNTO 0);
SIGNAL \~QUARTUS_CREATED_GND~I_combout\ : std_logic;
SIGNAL \clk~input_o\ : std_logic;
SIGNAL \clk~inputCLKENA0_outclk\ : std_logic;
SIGNAL \W[0]~input_o\ : std_logic;
SIGNAL \W[1]~input_o\ : std_logic;
SIGNAL \Selector4~0_combout\ : std_logic;
SIGNAL \rst~input_o\ : std_logic;
SIGNAL \current_state.G~q\ : std_logic;
SIGNAL \current_state~12_combout\ : std_logic;
SIGNAL \current_state.D~q\ : std_logic;
SIGNAL \Selector3~0_combout\ : std_logic;
SIGNAL \current_state.E~q\ : std_logic;
SIGNAL \Selector1~0_combout\ : std_logic;
SIGNAL \current_state.B~q\ : std_logic;
SIGNAL \Selector0~0_combout\ : std_logic;
SIGNAL \Selector0~1_combout\ : std_logic;
SIGNAL \current_state.A~q\ : std_logic;
SIGNAL \Selector2~0_combout\ : std_logic;
SIGNAL \current_state.C~q\ : std_logic;
SIGNAL \current_state~11_combout\ : std_logic;
SIGNAL \current_state.F~q\ : std_logic;
SIGNAL \ALT_INV_current_state.F~q\ : std_logic;
SIGNAL \ALT_INV_current_state.C~q\ : std_logic;
SIGNAL \ALT_INV_current_state.D~q\ : std_logic;
SIGNAL \ALT_INV_current_state.B~q\ : std_logic;
SIGNAL \ALT_INV_current_state.A~q\ : std_logic;
SIGNAL \ALT_INV_current_state.G~q\ : std_logic;
SIGNAL \ALT_INV_current_state.E~q\ : std_logic;
SIGNAL \ALT_INV_Selector0~0_combout\ : std_logic;
SIGNAL \ALT_INV_W[0]~input_o\ : std_logic;
SIGNAL \ALT_INV_W[1]~input_o\ : std_logic;
SIGNAL \ALT_INV_rst~input_o\ : std_logic;

BEGIN

ww_clk <= clk;
ww_rst <= rst;
ww_W <= W;
Q <= ww_Q;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;
\ALT_INV_current_state.F~q\ <= NOT \current_state.F~q\;
\ALT_INV_current_state.C~q\ <= NOT \current_state.C~q\;
\ALT_INV_current_state.D~q\ <= NOT \current_state.D~q\;
\ALT_INV_current_state.B~q\ <= NOT \current_state.B~q\;
\ALT_INV_current_state.A~q\ <= NOT \current_state.A~q\;
\ALT_INV_current_state.G~q\ <= NOT \current_state.G~q\;
\ALT_INV_current_state.E~q\ <= NOT \current_state.E~q\;
\ALT_INV_Selector0~0_combout\ <= NOT \Selector0~0_combout\;
\ALT_INV_W[0]~input_o\ <= NOT \W[0]~input_o\;
\ALT_INV_W[1]~input_o\ <= NOT \W[1]~input_o\;
\ALT_INV_rst~input_o\ <= NOT \rst~input_o\;

-- Location: IOOBUF_X89_Y11_N62
\Q[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \current_state.F~q\,
	devoe => ww_devoe,
	o => ww_Q(0));

-- Location: IOOBUF_X89_Y11_N45
\Q[1]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \current_state.D~q\,
	devoe => ww_devoe,
	o => ww_Q(1));

-- Location: IOIBUF_X89_Y25_N21
\clk~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clk,
	o => \clk~input_o\);

-- Location: CLKCTRL_G10
\clk~inputCLKENA0\ : cyclonev_clkena
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	disable_mode => "low",
	ena_register_mode => "always enabled",
	ena_register_power_up => "high",
	test_syn => "high")
-- pragma translate_on
PORT MAP (
	inclk => \clk~input_o\,
	outclk => \clk~inputCLKENA0_outclk\);

-- Location: IOIBUF_X89_Y11_N78
\W[0]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_W(0),
	o => \W[0]~input_o\);

-- Location: IOIBUF_X89_Y13_N55
\W[1]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_W(1),
	o => \W[1]~input_o\);

-- Location: LABCELL_X88_Y11_N54
\Selector4~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector4~0_combout\ = ( \current_state.G~q\ & ( \current_state.F~q\ & ( (!\W[0]~input_o\ & \W[1]~input_o\) ) ) ) # ( !\current_state.G~q\ & ( \current_state.F~q\ & ( (!\W[0]~input_o\ & \W[1]~input_o\) ) ) ) # ( \current_state.G~q\ & ( 
-- !\current_state.F~q\ & ( (!\W[0]~input_o\ & \W[1]~input_o\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011000000110000001100000011000000110000001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_W[0]~input_o\,
	datac => \ALT_INV_W[1]~input_o\,
	datae => \ALT_INV_current_state.G~q\,
	dataf => \ALT_INV_current_state.F~q\,
	combout => \Selector4~0_combout\);

-- Location: IOIBUF_X89_Y11_N95
\rst~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_rst,
	o => \rst~input_o\);

-- Location: FF_X88_Y11_N56
\current_state.G\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \Selector4~0_combout\,
	clrn => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \current_state.G~q\);

-- Location: LABCELL_X88_Y11_N51
\current_state~12\ : cyclonev_lcell_comb
-- Equation(s):
-- \current_state~12_combout\ = ( \current_state.B~q\ & ( !\W[1]~input_o\ & ( \W[0]~input_o\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_W[0]~input_o\,
	datae => \ALT_INV_current_state.B~q\,
	dataf => \ALT_INV_W[1]~input_o\,
	combout => \current_state~12_combout\);

-- Location: FF_X88_Y11_N53
\current_state.D\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \current_state~12_combout\,
	clrn => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \current_state.D~q\);

-- Location: LABCELL_X88_Y11_N21
\Selector3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector3~0_combout\ = ( \current_state.E~q\ & ( \current_state.D~q\ & ( (!\W[1]~input_o\ & \W[0]~input_o\) ) ) ) # ( !\current_state.E~q\ & ( \current_state.D~q\ & ( (!\W[1]~input_o\ & \W[0]~input_o\) ) ) ) # ( \current_state.E~q\ & ( 
-- !\current_state.D~q\ & ( (!\W[1]~input_o\ & \W[0]~input_o\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000010100000101000001010000010100000101000001010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_W[1]~input_o\,
	datac => \ALT_INV_W[0]~input_o\,
	datae => \ALT_INV_current_state.E~q\,
	dataf => \ALT_INV_current_state.D~q\,
	combout => \Selector3~0_combout\);

-- Location: FF_X88_Y11_N23
\current_state.E\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \Selector3~0_combout\,
	clrn => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \current_state.E~q\);

-- Location: LABCELL_X88_Y11_N36
\Selector1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector1~0_combout\ = ( \current_state.B~q\ & ( \current_state.D~q\ & ( !\W[0]~input_o\ ) ) ) # ( !\current_state.B~q\ & ( \current_state.D~q\ & ( (\W[1]~input_o\ & !\W[0]~input_o\) ) ) ) # ( \current_state.B~q\ & ( !\current_state.D~q\ & ( 
-- !\W[0]~input_o\ ) ) ) # ( !\current_state.B~q\ & ( !\current_state.D~q\ & ( (\W[1]~input_o\ & (!\W[0]~input_o\ & ((!\current_state.A~q\) # (\current_state.E~q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100010000000100110011001100110001000100010001001100110011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_W[1]~input_o\,
	datab => \ALT_INV_W[0]~input_o\,
	datac => \ALT_INV_current_state.E~q\,
	datad => \ALT_INV_current_state.A~q\,
	datae => \ALT_INV_current_state.B~q\,
	dataf => \ALT_INV_current_state.D~q\,
	combout => \Selector1~0_combout\);

-- Location: FF_X88_Y11_N38
\current_state.B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \Selector1~0_combout\,
	clrn => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \current_state.B~q\);

-- Location: LABCELL_X88_Y11_N24
\Selector0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector0~0_combout\ = ( !\current_state.F~q\ & ( !\current_state.D~q\ & ( (!\current_state.E~q\ & (\current_state.A~q\ & !\current_state.G~q\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010000000100000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_current_state.E~q\,
	datab => \ALT_INV_current_state.A~q\,
	datac => \ALT_INV_current_state.G~q\,
	datae => \ALT_INV_current_state.F~q\,
	dataf => \ALT_INV_current_state.D~q\,
	combout => \Selector0~0_combout\);

-- Location: LABCELL_X88_Y11_N30
\Selector0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector0~1_combout\ = ( \current_state.C~q\ & ( \Selector0~0_combout\ & ( (!\W[1]~input_o\) # (!\W[0]~input_o\) ) ) ) # ( !\current_state.C~q\ & ( \Selector0~0_combout\ & ( (!\W[1]~input_o\) # ((!\W[0]~input_o\) # (!\current_state.B~q\)) ) ) ) # ( 
-- \current_state.C~q\ & ( !\Selector0~0_combout\ & ( !\W[1]~input_o\ $ (!\W[0]~input_o\) ) ) ) # ( !\current_state.C~q\ & ( !\Selector0~0_combout\ & ( !\W[1]~input_o\ $ (!\W[0]~input_o\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0110011001100110011001100110011011111110111111101110111011101110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_W[1]~input_o\,
	datab => \ALT_INV_W[0]~input_o\,
	datac => \ALT_INV_current_state.B~q\,
	datae => \ALT_INV_current_state.C~q\,
	dataf => \ALT_INV_Selector0~0_combout\,
	combout => \Selector0~1_combout\);

-- Location: FF_X88_Y11_N32
\current_state.A\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \Selector0~1_combout\,
	clrn => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \current_state.A~q\);

-- Location: LABCELL_X88_Y11_N0
\Selector2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector2~0_combout\ = ( \current_state.C~q\ & ( \current_state.F~q\ & ( !\W[1]~input_o\ ) ) ) # ( !\current_state.C~q\ & ( \current_state.F~q\ & ( (!\W[1]~input_o\ & \W[0]~input_o\) ) ) ) # ( \current_state.C~q\ & ( !\current_state.F~q\ & ( 
-- !\W[1]~input_o\ ) ) ) # ( !\current_state.C~q\ & ( !\current_state.F~q\ & ( (!\W[1]~input_o\ & (\W[0]~input_o\ & ((!\current_state.A~q\) # (\current_state.G~q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010001000000010101010101010101000100010001000101010101010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_W[1]~input_o\,
	datab => \ALT_INV_W[0]~input_o\,
	datac => \ALT_INV_current_state.G~q\,
	datad => \ALT_INV_current_state.A~q\,
	datae => \ALT_INV_current_state.C~q\,
	dataf => \ALT_INV_current_state.F~q\,
	combout => \Selector2~0_combout\);

-- Location: FF_X88_Y11_N2
\current_state.C\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \Selector2~0_combout\,
	clrn => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \current_state.C~q\);

-- Location: LABCELL_X88_Y11_N45
\current_state~11\ : cyclonev_lcell_comb
-- Equation(s):
-- \current_state~11_combout\ = ( \current_state.C~q\ & ( \W[1]~input_o\ & ( !\W[0]~input_o\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_W[0]~input_o\,
	datae => \ALT_INV_current_state.C~q\,
	dataf => \ALT_INV_W[1]~input_o\,
	combout => \current_state~11_combout\);

-- Location: FF_X88_Y11_N47
\current_state.F\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \current_state~11_combout\,
	clrn => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \current_state.F~q\);

-- Location: LABCELL_X7_Y43_N0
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


