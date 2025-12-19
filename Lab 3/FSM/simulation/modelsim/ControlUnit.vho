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

-- DATE "11/17/2023 20:32:01"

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

ENTITY 	ControlUnit IS
    PORT (
	run : IN std_logic;
	rst : IN std_logic;
	clk : IN std_logic;
	IR : IN std_logic_vector(7 DOWNTO 0);
	IRin : OUT std_logic;
	multiplexerSelect : OUT std_logic_vector(9 DOWNTO 0);
	enable : OUT std_logic_vector(9 DOWNTO 0);
	ADDSUBselect : OUT std_logic;
	done : OUT std_logic
	);
END ControlUnit;

-- Design Ports Information
-- IRin	=>  Location: PIN_A10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- multiplexerSelect[0]	=>  Location: PIN_AD29,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- multiplexerSelect[1]	=>  Location: PIN_AK26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- multiplexerSelect[2]	=>  Location: PIN_V23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- multiplexerSelect[3]	=>  Location: PIN_B12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- multiplexerSelect[4]	=>  Location: PIN_G15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- multiplexerSelect[5]	=>  Location: PIN_C13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- multiplexerSelect[6]	=>  Location: PIN_AG30,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- multiplexerSelect[7]	=>  Location: PIN_AC28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- multiplexerSelect[8]	=>  Location: PIN_AC29,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- multiplexerSelect[9]	=>  Location: PIN_AA30,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- enable[0]	=>  Location: PIN_V25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- enable[1]	=>  Location: PIN_AE29,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- enable[2]	=>  Location: PIN_W25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- enable[3]	=>  Location: PIN_AA28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- enable[4]	=>  Location: PIN_B13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- enable[5]	=>  Location: PIN_AA26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- enable[6]	=>  Location: PIN_AD26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- enable[7]	=>  Location: PIN_AF28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- enable[8]	=>  Location: PIN_H15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- enable[9]	=>  Location: PIN_AB30,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADDSUBselect	=>  Location: PIN_AB27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- done	=>  Location: PIN_Y26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- IR[6]	=>  Location: PIN_W24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- IR[7]	=>  Location: PIN_AC30,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clk	=>  Location: PIN_Y27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rst	=>  Location: PIN_AD30,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- run	=>  Location: PIN_A13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- IR[2]	=>  Location: PIN_A11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- IR[5]	=>  Location: PIN_AB28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- IR[4]	=>  Location: PIN_AH30,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- IR[3]	=>  Location: PIN_AF29,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- IR[1]	=>  Location: PIN_AF30,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- IR[0]	=>  Location: PIN_AC27,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF ControlUnit IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_run : std_logic;
SIGNAL ww_rst : std_logic;
SIGNAL ww_clk : std_logic;
SIGNAL ww_IR : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_IRin : std_logic;
SIGNAL ww_multiplexerSelect : std_logic_vector(9 DOWNTO 0);
SIGNAL ww_enable : std_logic_vector(9 DOWNTO 0);
SIGNAL ww_ADDSUBselect : std_logic;
SIGNAL ww_done : std_logic;
SIGNAL \~QUARTUS_CREATED_GND~I_combout\ : std_logic;
SIGNAL \clk~input_o\ : std_logic;
SIGNAL \clk~inputCLKENA0_outclk\ : std_logic;
SIGNAL \run~input_o\ : std_logic;
SIGNAL \IR[6]~input_o\ : std_logic;
SIGNAL \IR[7]~input_o\ : std_logic;
SIGNAL \current_state~13_combout\ : std_logic;
SIGNAL \rst~input_o\ : std_logic;
SIGNAL \current_state.D~q\ : std_logic;
SIGNAL \current_state~15_combout\ : std_logic;
SIGNAL \current_state.E~q\ : std_logic;
SIGNAL \current_state~17_combout\ : std_logic;
SIGNAL \current_state.G~q\ : std_logic;
SIGNAL \current_state~16_combout\ : std_logic;
SIGNAL \current_state.F~q\ : std_logic;
SIGNAL \enable~0_combout\ : std_logic;
SIGNAL \current_state.H~0_combout\ : std_logic;
SIGNAL \current_state.H~q\ : std_logic;
SIGNAL \current_state~12_combout\ : std_logic;
SIGNAL \current_state.C~q\ : std_logic;
SIGNAL \Selector0~0_combout\ : std_logic;
SIGNAL \current_state.A~q\ : std_logic;
SIGNAL \current_state~14_combout\ : std_logic;
SIGNAL \current_state.B~q\ : std_logic;
SIGNAL \WideOr2~0_combout\ : std_logic;
SIGNAL \IRin$latch~combout\ : std_logic;
SIGNAL \IR[5]~input_o\ : std_logic;
SIGNAL \IR[4]~input_o\ : std_logic;
SIGNAL \IR[3]~input_o\ : std_logic;
SIGNAL \IR[1]~input_o\ : std_logic;
SIGNAL \IR[2]~input_o\ : std_logic;
SIGNAL \Selector16~0_combout\ : std_logic;
SIGNAL \IR[0]~input_o\ : std_logic;
SIGNAL \Selector16~1_combout\ : std_logic;
SIGNAL \multiplexerSelect[0]$latch~combout\ : std_logic;
SIGNAL \Selector4~0_combout\ : std_logic;
SIGNAL \Selector17~0_combout\ : std_logic;
SIGNAL \Selector17~1_combout\ : std_logic;
SIGNAL \multiplexerSelect[1]$latch~combout\ : std_logic;
SIGNAL \Selector18~0_combout\ : std_logic;
SIGNAL \Selector5~0_combout\ : std_logic;
SIGNAL \Selector18~1_combout\ : std_logic;
SIGNAL \multiplexerSelect[2]$latch~combout\ : std_logic;
SIGNAL \Selector19~0_combout\ : std_logic;
SIGNAL \Selector6~0_combout\ : std_logic;
SIGNAL \Selector19~1_combout\ : std_logic;
SIGNAL \multiplexerSelect[3]$latch~combout\ : std_logic;
SIGNAL \Selector20~0_combout\ : std_logic;
SIGNAL \Selector20~1_combout\ : std_logic;
SIGNAL \multiplexerSelect[4]$latch~combout\ : std_logic;
SIGNAL \Selector21~0_combout\ : std_logic;
SIGNAL \multiplexerSelect[5]$latch~combout\ : std_logic;
SIGNAL \Selector22~0_combout\ : std_logic;
SIGNAL \multiplexerSelect[6]$latch~combout\ : std_logic;
SIGNAL \Selector23~0_combout\ : std_logic;
SIGNAL \multiplexerSelect[7]$latch~combout\ : std_logic;
SIGNAL \multiplexerSelect[8]$latch~combout\ : std_logic;
SIGNAL \multiplexerSelect~0_combout\ : std_logic;
SIGNAL \multiplexerSelect[9]$latch~combout\ : std_logic;
SIGNAL \WideOr5~combout\ : std_logic;
SIGNAL \Selector3~0_combout\ : std_logic;
SIGNAL \enable[0]$latch~combout\ : std_logic;
SIGNAL \Selector4~1_combout\ : std_logic;
SIGNAL \enable[1]$latch~combout\ : std_logic;
SIGNAL \Selector5~1_combout\ : std_logic;
SIGNAL \enable[2]$latch~combout\ : std_logic;
SIGNAL \Selector6~1_combout\ : std_logic;
SIGNAL \enable[3]$latch~combout\ : std_logic;
SIGNAL \Selector7~0_combout\ : std_logic;
SIGNAL \enable[4]$latch~combout\ : std_logic;
SIGNAL \Selector8~0_combout\ : std_logic;
SIGNAL \enable[5]$latch~combout\ : std_logic;
SIGNAL \Selector9~0_combout\ : std_logic;
SIGNAL \enable[6]$latch~combout\ : std_logic;
SIGNAL \Selector10~0_combout\ : std_logic;
SIGNAL \enable[7]$latch~combout\ : std_logic;
SIGNAL \enable[8]$latch~combout\ : std_logic;
SIGNAL \enable[9]$latch~combout\ : std_logic;
SIGNAL \ADDSUBselect$latch~combout\ : std_logic;
SIGNAL \WideOr1~combout\ : std_logic;
SIGNAL RegY : std_logic_vector(2 DOWNTO 0);
SIGNAL RegX : std_logic_vector(2 DOWNTO 0);
SIGNAL \ALT_INV_IR[0]~input_o\ : std_logic;
SIGNAL \ALT_INV_IR[1]~input_o\ : std_logic;
SIGNAL \ALT_INV_IR[3]~input_o\ : std_logic;
SIGNAL \ALT_INV_IR[4]~input_o\ : std_logic;
SIGNAL \ALT_INV_IR[5]~input_o\ : std_logic;
SIGNAL \ALT_INV_IR[2]~input_o\ : std_logic;
SIGNAL \ALT_INV_run~input_o\ : std_logic;
SIGNAL \ALT_INV_rst~input_o\ : std_logic;
SIGNAL \ALT_INV_IR[7]~input_o\ : std_logic;
SIGNAL \ALT_INV_IR[6]~input_o\ : std_logic;
SIGNAL ALT_INV_RegY : std_logic_vector(2 DOWNTO 0);
SIGNAL ALT_INV_RegX : std_logic_vector(2 DOWNTO 0);
SIGNAL \ALT_INV_ADDSUBselect$latch~combout\ : std_logic;
SIGNAL \ALT_INV_enable[9]$latch~combout\ : std_logic;
SIGNAL \ALT_INV_enable[8]$latch~combout\ : std_logic;
SIGNAL \ALT_INV_enable[7]$latch~combout\ : std_logic;
SIGNAL \ALT_INV_enable[6]$latch~combout\ : std_logic;
SIGNAL \ALT_INV_enable[5]$latch~combout\ : std_logic;
SIGNAL \ALT_INV_enable[4]$latch~combout\ : std_logic;
SIGNAL \ALT_INV_enable[3]$latch~combout\ : std_logic;
SIGNAL \ALT_INV_enable[2]$latch~combout\ : std_logic;
SIGNAL \ALT_INV_enable[1]$latch~combout\ : std_logic;
SIGNAL \ALT_INV_enable[0]$latch~combout\ : std_logic;
SIGNAL \ALT_INV_multiplexerSelect[9]$latch~combout\ : std_logic;
SIGNAL \ALT_INV_multiplexerSelect[8]$latch~combout\ : std_logic;
SIGNAL \ALT_INV_multiplexerSelect[7]$latch~combout\ : std_logic;
SIGNAL \ALT_INV_multiplexerSelect[6]$latch~combout\ : std_logic;
SIGNAL \ALT_INV_multiplexerSelect[5]$latch~combout\ : std_logic;
SIGNAL \ALT_INV_multiplexerSelect[4]$latch~combout\ : std_logic;
SIGNAL \ALT_INV_multiplexerSelect[3]$latch~combout\ : std_logic;
SIGNAL \ALT_INV_multiplexerSelect[2]$latch~combout\ : std_logic;
SIGNAL \ALT_INV_multiplexerSelect[1]$latch~combout\ : std_logic;
SIGNAL \ALT_INV_multiplexerSelect[0]$latch~combout\ : std_logic;
SIGNAL \ALT_INV_IRin$latch~combout\ : std_logic;
SIGNAL \ALT_INV_enable~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector10~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector9~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector8~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector7~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector6~1_combout\ : std_logic;
SIGNAL \ALT_INV_Selector5~1_combout\ : std_logic;
SIGNAL \ALT_INV_Selector4~1_combout\ : std_logic;
SIGNAL \ALT_INV_Selector3~0_combout\ : std_logic;
SIGNAL \ALT_INV_WideOr5~combout\ : std_logic;
SIGNAL \ALT_INV_current_state.G~q\ : std_logic;
SIGNAL \ALT_INV_current_state.F~q\ : std_logic;
SIGNAL \ALT_INV_multiplexerSelect~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector23~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector22~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector21~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector20~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector19~1_combout\ : std_logic;
SIGNAL \ALT_INV_Selector19~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector6~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector18~1_combout\ : std_logic;
SIGNAL \ALT_INV_Selector18~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector5~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector17~1_combout\ : std_logic;
SIGNAL \ALT_INV_Selector17~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector4~0_combout\ : std_logic;
SIGNAL \ALT_INV_Selector16~0_combout\ : std_logic;
SIGNAL \ALT_INV_current_state.E~q\ : std_logic;
SIGNAL \ALT_INV_WideOr2~0_combout\ : std_logic;
SIGNAL \ALT_INV_current_state.A~q\ : std_logic;
SIGNAL \ALT_INV_current_state.B~q\ : std_logic;
SIGNAL \ALT_INV_current_state.H~q\ : std_logic;
SIGNAL \ALT_INV_current_state.D~q\ : std_logic;
SIGNAL \ALT_INV_current_state.C~q\ : std_logic;
SIGNAL \ALT_INV_Selector16~1_combout\ : std_logic;
SIGNAL \ALT_INV_Selector20~1_combout\ : std_logic;

BEGIN

ww_run <= run;
ww_rst <= rst;
ww_clk <= clk;
ww_IR <= IR;
IRin <= ww_IRin;
multiplexerSelect <= ww_multiplexerSelect;
enable <= ww_enable;
ADDSUBselect <= ww_ADDSUBselect;
done <= ww_done;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;
\ALT_INV_IR[0]~input_o\ <= NOT \IR[0]~input_o\;
\ALT_INV_IR[1]~input_o\ <= NOT \IR[1]~input_o\;
\ALT_INV_IR[3]~input_o\ <= NOT \IR[3]~input_o\;
\ALT_INV_IR[4]~input_o\ <= NOT \IR[4]~input_o\;
\ALT_INV_IR[5]~input_o\ <= NOT \IR[5]~input_o\;
\ALT_INV_IR[2]~input_o\ <= NOT \IR[2]~input_o\;
\ALT_INV_run~input_o\ <= NOT \run~input_o\;
\ALT_INV_rst~input_o\ <= NOT \rst~input_o\;
\ALT_INV_IR[7]~input_o\ <= NOT \IR[7]~input_o\;
\ALT_INV_IR[6]~input_o\ <= NOT \IR[6]~input_o\;
ALT_INV_RegY(0) <= NOT RegY(0);
ALT_INV_RegY(1) <= NOT RegY(1);
ALT_INV_RegX(0) <= NOT RegX(0);
ALT_INV_RegX(1) <= NOT RegX(1);
ALT_INV_RegX(2) <= NOT RegX(2);
ALT_INV_RegY(2) <= NOT RegY(2);
\ALT_INV_ADDSUBselect$latch~combout\ <= NOT \ADDSUBselect$latch~combout\;
\ALT_INV_enable[9]$latch~combout\ <= NOT \enable[9]$latch~combout\;
\ALT_INV_enable[8]$latch~combout\ <= NOT \enable[8]$latch~combout\;
\ALT_INV_enable[7]$latch~combout\ <= NOT \enable[7]$latch~combout\;
\ALT_INV_enable[6]$latch~combout\ <= NOT \enable[6]$latch~combout\;
\ALT_INV_enable[5]$latch~combout\ <= NOT \enable[5]$latch~combout\;
\ALT_INV_enable[4]$latch~combout\ <= NOT \enable[4]$latch~combout\;
\ALT_INV_enable[3]$latch~combout\ <= NOT \enable[3]$latch~combout\;
\ALT_INV_enable[2]$latch~combout\ <= NOT \enable[2]$latch~combout\;
\ALT_INV_enable[1]$latch~combout\ <= NOT \enable[1]$latch~combout\;
\ALT_INV_enable[0]$latch~combout\ <= NOT \enable[0]$latch~combout\;
\ALT_INV_multiplexerSelect[9]$latch~combout\ <= NOT \multiplexerSelect[9]$latch~combout\;
\ALT_INV_multiplexerSelect[8]$latch~combout\ <= NOT \multiplexerSelect[8]$latch~combout\;
\ALT_INV_multiplexerSelect[7]$latch~combout\ <= NOT \multiplexerSelect[7]$latch~combout\;
\ALT_INV_multiplexerSelect[6]$latch~combout\ <= NOT \multiplexerSelect[6]$latch~combout\;
\ALT_INV_multiplexerSelect[5]$latch~combout\ <= NOT \multiplexerSelect[5]$latch~combout\;
\ALT_INV_multiplexerSelect[4]$latch~combout\ <= NOT \multiplexerSelect[4]$latch~combout\;
\ALT_INV_multiplexerSelect[3]$latch~combout\ <= NOT \multiplexerSelect[3]$latch~combout\;
\ALT_INV_multiplexerSelect[2]$latch~combout\ <= NOT \multiplexerSelect[2]$latch~combout\;
\ALT_INV_multiplexerSelect[1]$latch~combout\ <= NOT \multiplexerSelect[1]$latch~combout\;
\ALT_INV_multiplexerSelect[0]$latch~combout\ <= NOT \multiplexerSelect[0]$latch~combout\;
\ALT_INV_IRin$latch~combout\ <= NOT \IRin$latch~combout\;
\ALT_INV_enable~0_combout\ <= NOT \enable~0_combout\;
\ALT_INV_Selector10~0_combout\ <= NOT \Selector10~0_combout\;
\ALT_INV_Selector9~0_combout\ <= NOT \Selector9~0_combout\;
\ALT_INV_Selector8~0_combout\ <= NOT \Selector8~0_combout\;
\ALT_INV_Selector7~0_combout\ <= NOT \Selector7~0_combout\;
\ALT_INV_Selector6~1_combout\ <= NOT \Selector6~1_combout\;
\ALT_INV_Selector5~1_combout\ <= NOT \Selector5~1_combout\;
\ALT_INV_Selector4~1_combout\ <= NOT \Selector4~1_combout\;
\ALT_INV_Selector3~0_combout\ <= NOT \Selector3~0_combout\;
\ALT_INV_WideOr5~combout\ <= NOT \WideOr5~combout\;
\ALT_INV_current_state.G~q\ <= NOT \current_state.G~q\;
\ALT_INV_current_state.F~q\ <= NOT \current_state.F~q\;
\ALT_INV_multiplexerSelect~0_combout\ <= NOT \multiplexerSelect~0_combout\;
\ALT_INV_Selector23~0_combout\ <= NOT \Selector23~0_combout\;
\ALT_INV_Selector22~0_combout\ <= NOT \Selector22~0_combout\;
\ALT_INV_Selector21~0_combout\ <= NOT \Selector21~0_combout\;
\ALT_INV_Selector20~0_combout\ <= NOT \Selector20~0_combout\;
\ALT_INV_Selector19~1_combout\ <= NOT \Selector19~1_combout\;
\ALT_INV_Selector19~0_combout\ <= NOT \Selector19~0_combout\;
\ALT_INV_Selector6~0_combout\ <= NOT \Selector6~0_combout\;
\ALT_INV_Selector18~1_combout\ <= NOT \Selector18~1_combout\;
\ALT_INV_Selector18~0_combout\ <= NOT \Selector18~0_combout\;
\ALT_INV_Selector5~0_combout\ <= NOT \Selector5~0_combout\;
\ALT_INV_Selector17~1_combout\ <= NOT \Selector17~1_combout\;
\ALT_INV_Selector17~0_combout\ <= NOT \Selector17~0_combout\;
\ALT_INV_Selector4~0_combout\ <= NOT \Selector4~0_combout\;
\ALT_INV_Selector16~0_combout\ <= NOT \Selector16~0_combout\;
\ALT_INV_current_state.E~q\ <= NOT \current_state.E~q\;
\ALT_INV_WideOr2~0_combout\ <= NOT \WideOr2~0_combout\;
\ALT_INV_current_state.A~q\ <= NOT \current_state.A~q\;
\ALT_INV_current_state.B~q\ <= NOT \current_state.B~q\;
\ALT_INV_current_state.H~q\ <= NOT \current_state.H~q\;
\ALT_INV_current_state.D~q\ <= NOT \current_state.D~q\;
\ALT_INV_current_state.C~q\ <= NOT \current_state.C~q\;
\ALT_INV_Selector16~1_combout\ <= NOT \Selector16~1_combout\;
\ALT_INV_Selector20~1_combout\ <= NOT \Selector20~1_combout\;

-- Location: IOOBUF_X38_Y81_N53
\IRin~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \IRin$latch~combout\,
	devoe => ww_devoe,
	o => ww_IRin);

-- Location: IOOBUF_X89_Y23_N56
\multiplexerSelect[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \multiplexerSelect[0]$latch~combout\,
	devoe => ww_devoe,
	o => ww_multiplexerSelect(0));

-- Location: IOOBUF_X76_Y0_N53
\multiplexerSelect[1]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \multiplexerSelect[1]$latch~combout\,
	devoe => ww_devoe,
	o => ww_multiplexerSelect(1));

-- Location: IOOBUF_X89_Y15_N5
\multiplexerSelect[2]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \multiplexerSelect[2]$latch~combout\,
	devoe => ww_devoe,
	o => ww_multiplexerSelect(2));

-- Location: IOOBUF_X38_Y81_N19
\multiplexerSelect[3]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \multiplexerSelect[3]$latch~combout\,
	devoe => ww_devoe,
	o => ww_multiplexerSelect(3));

-- Location: IOOBUF_X40_Y81_N19
\multiplexerSelect[4]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \multiplexerSelect[4]$latch~combout\,
	devoe => ww_devoe,
	o => ww_multiplexerSelect(4));

-- Location: IOOBUF_X38_Y81_N2
\multiplexerSelect[5]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \multiplexerSelect[5]$latch~combout\,
	devoe => ww_devoe,
	o => ww_multiplexerSelect(5));

-- Location: IOOBUF_X89_Y16_N56
\multiplexerSelect[6]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \multiplexerSelect[6]$latch~combout\,
	devoe => ww_devoe,
	o => ww_multiplexerSelect(6));

-- Location: IOOBUF_X89_Y20_N79
\multiplexerSelect[7]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \multiplexerSelect[7]$latch~combout\,
	devoe => ww_devoe,
	o => ww_multiplexerSelect(7));

-- Location: IOOBUF_X89_Y20_N96
\multiplexerSelect[8]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \multiplexerSelect[8]$latch~combout\,
	devoe => ww_devoe,
	o => ww_multiplexerSelect(8));

-- Location: IOOBUF_X89_Y21_N22
\multiplexerSelect[9]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \multiplexerSelect[9]$latch~combout\,
	devoe => ww_devoe,
	o => ww_multiplexerSelect(9));

-- Location: IOOBUF_X89_Y20_N62
\enable[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \enable[0]$latch~combout\,
	devoe => ww_devoe,
	o => ww_enable(0));

-- Location: IOOBUF_X89_Y23_N39
\enable[1]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \enable[1]$latch~combout\,
	devoe => ww_devoe,
	o => ww_enable(1));

-- Location: IOOBUF_X89_Y20_N45
\enable[2]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \enable[2]$latch~combout\,
	devoe => ww_devoe,
	o => ww_enable(2));

-- Location: IOOBUF_X89_Y21_N56
\enable[3]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \enable[3]$latch~combout\,
	devoe => ww_devoe,
	o => ww_enable(3));

-- Location: IOOBUF_X40_Y81_N36
\enable[4]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \enable[4]$latch~combout\,
	devoe => ww_devoe,
	o => ww_enable(4));

-- Location: IOOBUF_X89_Y23_N5
\enable[5]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \enable[5]$latch~combout\,
	devoe => ww_devoe,
	o => ww_enable(5));

-- Location: IOOBUF_X89_Y16_N5
\enable[6]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \enable[6]$latch~combout\,
	devoe => ww_devoe,
	o => ww_enable(6));

-- Location: IOOBUF_X89_Y13_N56
\enable[7]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \enable[7]$latch~combout\,
	devoe => ww_devoe,
	o => ww_enable(7));

-- Location: IOOBUF_X40_Y81_N2
\enable[8]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \enable[8]$latch~combout\,
	devoe => ww_devoe,
	o => ww_enable(8));

-- Location: IOOBUF_X89_Y21_N5
\enable[9]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \enable[9]$latch~combout\,
	devoe => ww_devoe,
	o => ww_enable(9));

-- Location: IOOBUF_X89_Y23_N22
\ADDSUBselect~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \ADDSUBselect$latch~combout\,
	devoe => ww_devoe,
	o => ww_ADDSUBselect);

-- Location: IOOBUF_X89_Y25_N5
\done~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \WideOr1~combout\,
	devoe => ww_devoe,
	o => ww_done);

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

-- Location: IOIBUF_X40_Y81_N52
\run~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_run,
	o => \run~input_o\);

-- Location: IOIBUF_X89_Y15_N21
\IR[6]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_IR(6),
	o => \IR[6]~input_o\);

-- Location: IOIBUF_X89_Y25_N55
\IR[7]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_IR(7),
	o => \IR[7]~input_o\);

-- Location: MLABCELL_X82_Y35_N24
\current_state~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \current_state~13_combout\ = ( !\IR[7]~input_o\ & ( \current_state.B~q\ & ( \IR[6]~input_o\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000110011001100110000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_IR[6]~input_o\,
	datae => \ALT_INV_IR[7]~input_o\,
	dataf => \ALT_INV_current_state.B~q\,
	combout => \current_state~13_combout\);

-- Location: IOIBUF_X89_Y25_N38
\rst~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_rst,
	o => \rst~input_o\);

-- Location: FF_X81_Y35_N14
\current_state.D\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \current_state~13_combout\,
	clrn => \ALT_INV_rst~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \current_state.D~q\);

-- Location: MLABCELL_X82_Y35_N45
\current_state~15\ : cyclonev_lcell_comb
-- Equation(s):
-- \current_state~15_combout\ = ( \IR[7]~input_o\ & ( \current_state.B~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \ALT_INV_IR[7]~input_o\,
	dataf => \ALT_INV_current_state.B~q\,
	combout => \current_state~15_combout\);

-- Location: FF_X80_Y35_N50
\current_state.E\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \current_state~15_combout\,
	clrn => \ALT_INV_rst~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \current_state.E~q\);

-- Location: LABCELL_X81_Y35_N33
\current_state~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \current_state~17_combout\ = ( \IR[6]~input_o\ & ( \current_state.E~q\ ) ) # ( !\IR[6]~input_o\ & ( (!\IR[7]~input_o\ & \current_state.E~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000101000001010000010100000101000001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_IR[7]~input_o\,
	datac => \ALT_INV_current_state.E~q\,
	dataf => \ALT_INV_IR[6]~input_o\,
	combout => \current_state~17_combout\);

-- Location: FF_X81_Y35_N35
\current_state.G\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \current_state~17_combout\,
	clrn => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \current_state.G~q\);

-- Location: LABCELL_X81_Y35_N9
\current_state~16\ : cyclonev_lcell_comb
-- Equation(s):
-- \current_state~16_combout\ = ( !\IR[6]~input_o\ & ( (\IR[7]~input_o\ & \current_state.E~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010100000101000001010000010100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_IR[7]~input_o\,
	datac => \ALT_INV_current_state.E~q\,
	dataf => \ALT_INV_IR[6]~input_o\,
	combout => \current_state~16_combout\);

-- Location: FF_X81_Y35_N11
\current_state.F\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \current_state~16_combout\,
	clrn => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \current_state.F~q\);

-- Location: LABCELL_X81_Y35_N36
\enable~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \enable~0_combout\ = ( !\current_state.F~q\ & ( !\current_state.G~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_current_state.G~q\,
	dataf => \ALT_INV_current_state.F~q\,
	combout => \enable~0_combout\);

-- Location: LABCELL_X81_Y35_N3
\current_state.H~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \current_state.H~0_combout\ = ( !\enable~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_enable~0_combout\,
	combout => \current_state.H~0_combout\);

-- Location: FF_X81_Y35_N5
\current_state.H\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \current_state.H~0_combout\,
	clrn => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \current_state.H~q\);

-- Location: MLABCELL_X82_Y35_N51
\current_state~12\ : cyclonev_lcell_comb
-- Equation(s):
-- \current_state~12_combout\ = ( \current_state.B~q\ & ( (!\IR[6]~input_o\ & !\IR[7]~input_o\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011110000000000001111000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_IR[6]~input_o\,
	datad => \ALT_INV_IR[7]~input_o\,
	dataf => \ALT_INV_current_state.B~q\,
	combout => \current_state~12_combout\);

-- Location: FF_X82_Y35_N53
\current_state.C\ : dffeas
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
	q => \current_state.C~q\);

-- Location: LABCELL_X81_Y35_N24
\Selector0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector0~0_combout\ = ( !\current_state.C~q\ & ( (!\current_state.D~q\ & (!\current_state.H~q\ & ((\current_state.A~q\) # (\run~input_o\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100000011000000010000001100000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_run~input_o\,
	datab => \ALT_INV_current_state.D~q\,
	datac => \ALT_INV_current_state.H~q\,
	datad => \ALT_INV_current_state.A~q\,
	dataf => \ALT_INV_current_state.C~q\,
	combout => \Selector0~0_combout\);

-- Location: FF_X81_Y35_N26
\current_state.A\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \Selector0~0_combout\,
	clrn => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \current_state.A~q\);

-- Location: LABCELL_X81_Y35_N48
\current_state~14\ : cyclonev_lcell_comb
-- Equation(s):
-- \current_state~14_combout\ = ( !\current_state.A~q\ & ( \run~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_run~input_o\,
	dataf => \ALT_INV_current_state.A~q\,
	combout => \current_state~14_combout\);

-- Location: FF_X80_Y35_N29
\current_state.B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \current_state~14_combout\,
	clrn => \ALT_INV_rst~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \current_state.B~q\);

-- Location: LABCELL_X81_Y35_N51
\WideOr2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \WideOr2~0_combout\ = ( \current_state.A~q\ & ( \current_state.B~q\ ) ) # ( !\current_state.A~q\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_current_state.B~q\,
	dataf => \ALT_INV_current_state.A~q\,
	combout => \WideOr2~0_combout\);

-- Location: LABCELL_X81_Y35_N27
\IRin$latch\ : cyclonev_lcell_comb
-- Equation(s):
-- \IRin$latch~combout\ = ( \current_state.B~q\ & ( (!\WideOr2~0_combout\ & \IRin$latch~combout\) ) ) # ( !\current_state.B~q\ & ( (\IRin$latch~combout\) # (\WideOr2~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111111111111000011111111111100000000111100000000000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_WideOr2~0_combout\,
	datad => \ALT_INV_IRin$latch~combout\,
	dataf => \ALT_INV_current_state.B~q\,
	combout => \IRin$latch~combout\);

-- Location: IOIBUF_X89_Y21_N38
\IR[5]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_IR(5),
	o => \IR[5]~input_o\);

-- Location: LABCELL_X79_Y35_N36
\RegX[2]\ : cyclonev_lcell_comb
-- Equation(s):
-- RegX(2) = ( RegX(2) & ( (!\current_state.B~q\) # (\IR[5]~input_o\) ) ) # ( !RegX(2) & ( (\IR[5]~input_o\ & \current_state.B~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111111111111000011111111111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_IR[5]~input_o\,
	datad => \ALT_INV_current_state.B~q\,
	dataf => ALT_INV_RegX(2),
	combout => RegX(2));

-- Location: IOIBUF_X89_Y16_N38
\IR[4]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_IR(4),
	o => \IR[4]~input_o\);

-- Location: LABCELL_X79_Y35_N12
\RegX[1]\ : cyclonev_lcell_comb
-- Equation(s):
-- RegX(1) = ( RegX(1) & ( (!\current_state.B~q\) # (\IR[4]~input_o\) ) ) # ( !RegX(1) & ( (\IR[4]~input_o\ & \current_state.B~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111111111111000011111111111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_IR[4]~input_o\,
	datad => \ALT_INV_current_state.B~q\,
	dataf => ALT_INV_RegX(1),
	combout => RegX(1));

-- Location: IOIBUF_X89_Y15_N38
\IR[3]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_IR(3),
	o => \IR[3]~input_o\);

-- Location: LABCELL_X79_Y35_N30
\RegX[0]\ : cyclonev_lcell_comb
-- Equation(s):
-- RegX(0) = ( RegX(0) & ( (!\current_state.B~q\) # (\IR[3]~input_o\) ) ) # ( !RegX(0) & ( (\IR[3]~input_o\ & \current_state.B~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111111111111000011111111111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_IR[3]~input_o\,
	datad => \ALT_INV_current_state.B~q\,
	dataf => ALT_INV_RegX(0),
	combout => RegX(0));

-- Location: IOIBUF_X89_Y15_N55
\IR[1]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_IR(1),
	o => \IR[1]~input_o\);

-- Location: LABCELL_X79_Y35_N24
\RegY[1]\ : cyclonev_lcell_comb
-- Equation(s):
-- RegY(1) = ( RegY(1) & ( (!\current_state.B~q\) # (\IR[1]~input_o\) ) ) # ( !RegY(1) & ( (\IR[1]~input_o\ & \current_state.B~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111111111111000011111111111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_IR[1]~input_o\,
	datad => \ALT_INV_current_state.B~q\,
	dataf => ALT_INV_RegY(1),
	combout => RegY(1));

-- Location: IOIBUF_X38_Y81_N35
\IR[2]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_IR(2),
	o => \IR[2]~input_o\);

-- Location: LABCELL_X81_Y35_N30
\RegY[2]\ : cyclonev_lcell_comb
-- Equation(s):
-- RegY(2) = ( RegY(2) & ( (!\current_state.B~q\) # (\IR[2]~input_o\) ) ) # ( !RegY(2) & ( (\IR[2]~input_o\ & \current_state.B~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000110011000000000011001111111111001100111111111100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_IR[2]~input_o\,
	datad => \ALT_INV_current_state.B~q\,
	dataf => ALT_INV_RegY(2),
	combout => RegY(2));

-- Location: LABCELL_X81_Y35_N39
\Selector16~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector16~0_combout\ = ( !\current_state.E~q\ & ( (!\current_state.A~q\) # (((\current_state.H~q\) # (RegY(2))) # (\current_state.D~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1011111111111111101111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_current_state.A~q\,
	datab => \ALT_INV_current_state.D~q\,
	datac => ALT_INV_RegY(2),
	datad => \ALT_INV_current_state.H~q\,
	dataf => \ALT_INV_current_state.E~q\,
	combout => \Selector16~0_combout\);

-- Location: IOIBUF_X89_Y16_N21
\IR[0]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_IR(0),
	o => \IR[0]~input_o\);

-- Location: LABCELL_X79_Y35_N57
\RegY[0]\ : cyclonev_lcell_comb
-- Equation(s):
-- RegY(0) = ( \current_state.B~q\ & ( \IR[0]~input_o\ ) ) # ( !\current_state.B~q\ & ( RegY(0) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_IR[0]~input_o\,
	datad => ALT_INV_RegY(0),
	dataf => \ALT_INV_current_state.B~q\,
	combout => RegY(0));

-- Location: LABCELL_X81_Y35_N12
\Selector16~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector16~1_combout\ = ( !\current_state.E~q\ & ( ((((\Selector16~0_combout\) # (RegY(1))) # (RegY(0)))) ) ) # ( \current_state.E~q\ & ( ((((\Selector16~0_combout\)) # (RegX(0))) # (RegX(1))) # (RegX(2)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0000111111111111011111110111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_RegX(2),
	datab => ALT_INV_RegX(1),
	datac => ALT_INV_RegX(0),
	datad => ALT_INV_RegY(1),
	datae => \ALT_INV_current_state.E~q\,
	dataf => \ALT_INV_Selector16~0_combout\,
	datag => ALT_INV_RegY(0),
	combout => \Selector16~1_combout\);

-- Location: LABCELL_X81_Y35_N0
\multiplexerSelect[0]$latch\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexerSelect[0]$latch~combout\ = ( \Selector16~1_combout\ & ( (\current_state.B~q\ & \multiplexerSelect[0]$latch~combout\) ) ) # ( !\Selector16~1_combout\ & ( (!\current_state.B~q\) # (\multiplexerSelect[0]$latch~combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110011111111110011001111111100000000001100110000000000110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_current_state.B~q\,
	datad => \ALT_INV_multiplexerSelect[0]$latch~combout\,
	dataf => \ALT_INV_Selector16~1_combout\,
	combout => \multiplexerSelect[0]$latch~combout\);

-- Location: LABCELL_X79_Y35_N15
\Selector4~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector4~0_combout\ = ( RegX(0) & ( !RegX(1) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_RegX(1),
	dataf => ALT_INV_RegX(0),
	combout => \Selector4~0_combout\);

-- Location: LABCELL_X79_Y35_N0
\Selector17~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector17~0_combout\ = ( !RegY(1) & ( (!\current_state.E~q\ & RegY(0)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011001100000000001100110000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_current_state.E~q\,
	datad => ALT_INV_RegY(0),
	dataf => ALT_INV_RegY(1),
	combout => \Selector17~0_combout\);

-- Location: LABCELL_X79_Y35_N18
\Selector17~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector17~1_combout\ = ( !\Selector16~0_combout\ & ( ((\current_state.E~q\ & (\Selector4~0_combout\ & !RegX(2)))) # (\Selector17~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000011111111000100001111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_current_state.E~q\,
	datab => \ALT_INV_Selector4~0_combout\,
	datac => ALT_INV_RegX(2),
	datad => \ALT_INV_Selector17~0_combout\,
	dataf => \ALT_INV_Selector16~0_combout\,
	combout => \Selector17~1_combout\);

-- Location: LABCELL_X79_Y35_N21
\multiplexerSelect[1]$latch\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexerSelect[1]$latch~combout\ = ( \Selector17~1_combout\ & ( (!\current_state.B~q\) # (\multiplexerSelect[1]$latch~combout\) ) ) # ( !\Selector17~1_combout\ & ( (\current_state.B~q\ & \multiplexerSelect[1]$latch~combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111111110000111111111111000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_current_state.B~q\,
	datad => \ALT_INV_multiplexerSelect[1]$latch~combout\,
	dataf => \ALT_INV_Selector17~1_combout\,
	combout => \multiplexerSelect[1]$latch~combout\);

-- Location: LABCELL_X79_Y35_N45
\Selector18~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector18~0_combout\ = ( RegY(1) & ( (!\current_state.E~q\ & !RegY(0)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011110000000000001111000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_current_state.E~q\,
	datad => ALT_INV_RegY(0),
	dataf => ALT_INV_RegY(1),
	combout => \Selector18~0_combout\);

-- Location: LABCELL_X79_Y35_N27
\Selector5~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector5~0_combout\ = ( !RegX(0) & ( RegX(1) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_RegX(1),
	dataf => ALT_INV_RegX(0),
	combout => \Selector5~0_combout\);

-- Location: LABCELL_X79_Y35_N51
\Selector18~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector18~1_combout\ = ( !\Selector16~0_combout\ & ( ((\current_state.E~q\ & (!RegX(2) & \Selector5~0_combout\))) # (\Selector18~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111101001111000011110100111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_current_state.E~q\,
	datab => ALT_INV_RegX(2),
	datac => \ALT_INV_Selector18~0_combout\,
	datad => \ALT_INV_Selector5~0_combout\,
	dataf => \ALT_INV_Selector16~0_combout\,
	combout => \Selector18~1_combout\);

-- Location: LABCELL_X79_Y35_N6
\multiplexerSelect[2]$latch\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexerSelect[2]$latch~combout\ = ( \Selector18~1_combout\ & ( (!\current_state.B~q\) # (\multiplexerSelect[2]$latch~combout\) ) ) # ( !\Selector18~1_combout\ & ( (\current_state.B~q\ & \multiplexerSelect[2]$latch~combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111111110000111111111111000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_current_state.B~q\,
	datad => \ALT_INV_multiplexerSelect[2]$latch~combout\,
	dataf => \ALT_INV_Selector18~1_combout\,
	combout => \multiplexerSelect[2]$latch~combout\);

-- Location: LABCELL_X79_Y35_N3
\Selector19~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector19~0_combout\ = ( RegY(1) & ( (!\current_state.E~q\ & RegY(0)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000111100000000000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_current_state.E~q\,
	datad => ALT_INV_RegY(0),
	dataf => ALT_INV_RegY(1),
	combout => \Selector19~0_combout\);

-- Location: LABCELL_X79_Y35_N42
\Selector6~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector6~0_combout\ = ( RegX(1) & ( RegX(0) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_RegX(0),
	dataf => ALT_INV_RegX(1),
	combout => \Selector6~0_combout\);

-- Location: LABCELL_X80_Y35_N39
\Selector19~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector19~1_combout\ = ( !\Selector16~0_combout\ & ( ((!RegX(2) & (\current_state.E~q\ & \Selector6~0_combout\))) # (\Selector19~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100101111000011110010111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_RegX(2),
	datab => \ALT_INV_current_state.E~q\,
	datac => \ALT_INV_Selector19~0_combout\,
	datad => \ALT_INV_Selector6~0_combout\,
	dataf => \ALT_INV_Selector16~0_combout\,
	combout => \Selector19~1_combout\);

-- Location: LABCELL_X80_Y35_N18
\multiplexerSelect[3]$latch\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexerSelect[3]$latch~combout\ = ( \Selector19~1_combout\ & ( (!\current_state.B~q\) # (\multiplexerSelect[3]$latch~combout\) ) ) # ( !\Selector19~1_combout\ & ( (\multiplexerSelect[3]$latch~combout\ & \current_state.B~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111111111111000011111111111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_multiplexerSelect[3]$latch~combout\,
	datad => \ALT_INV_current_state.B~q\,
	dataf => \ALT_INV_Selector19~1_combout\,
	combout => \multiplexerSelect[3]$latch~combout\);

-- Location: LABCELL_X81_Y35_N45
\Selector20~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector20~0_combout\ = ( RegY(2) & ( (!\current_state.E~q\ & ((!\current_state.A~q\) # ((\current_state.H~q\) # (\current_state.D~q\)))) ) ) # ( !RegY(2) & ( !\current_state.E~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111100000000111111110000000010111111000000001011111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_current_state.A~q\,
	datab => \ALT_INV_current_state.D~q\,
	datac => \ALT_INV_current_state.H~q\,
	datad => \ALT_INV_current_state.E~q\,
	dataf => ALT_INV_RegY(2),
	combout => \Selector20~0_combout\);

-- Location: LABCELL_X81_Y35_N18
\Selector20~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector20~1_combout\ = ( !\current_state.E~q\ & ( ((((\Selector20~0_combout\)) # (RegY(1)))) # (RegY(0)) ) ) # ( \current_state.E~q\ & ( ((!RegX(2)) # (((\Selector20~0_combout\) # (RegX(1))) # (RegX(0)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0101111101011111110011111111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_RegY(0),
	datab => ALT_INV_RegX(2),
	datac => ALT_INV_RegX(0),
	datad => ALT_INV_RegX(1),
	datae => \ALT_INV_current_state.E~q\,
	dataf => \ALT_INV_Selector20~0_combout\,
	datag => ALT_INV_RegY(1),
	combout => \Selector20~1_combout\);

-- Location: LABCELL_X81_Y35_N42
\multiplexerSelect[4]$latch\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexerSelect[4]$latch~combout\ = ( \Selector20~1_combout\ & ( (\current_state.B~q\ & \multiplexerSelect[4]$latch~combout\) ) ) # ( !\Selector20~1_combout\ & ( (!\current_state.B~q\) # (\multiplexerSelect[4]$latch~combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011111111111100001111111100000000000011110000000000001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_current_state.B~q\,
	datad => \ALT_INV_multiplexerSelect[4]$latch~combout\,
	dataf => \ALT_INV_Selector20~1_combout\,
	combout => \multiplexerSelect[4]$latch~combout\);

-- Location: LABCELL_X79_Y35_N39
\Selector21~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector21~0_combout\ = ( !\Selector20~0_combout\ & ( ((\current_state.E~q\ & (RegX(2) & \Selector4~0_combout\))) # (\Selector17~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000111111111000000011111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_current_state.E~q\,
	datab => ALT_INV_RegX(2),
	datac => \ALT_INV_Selector4~0_combout\,
	datad => \ALT_INV_Selector17~0_combout\,
	dataf => \ALT_INV_Selector20~0_combout\,
	combout => \Selector21~0_combout\);

-- Location: LABCELL_X79_Y35_N54
\multiplexerSelect[5]$latch\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexerSelect[5]$latch~combout\ = ( \Selector21~0_combout\ & ( (!\current_state.B~q\) # (\multiplexerSelect[5]$latch~combout\) ) ) # ( !\Selector21~0_combout\ & ( (\current_state.B~q\ & \multiplexerSelect[5]$latch~combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000001010101000000000101010110101010111111111010101011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_current_state.B~q\,
	datad => \ALT_INV_multiplexerSelect[5]$latch~combout\,
	dataf => \ALT_INV_Selector21~0_combout\,
	combout => \multiplexerSelect[5]$latch~combout\);

-- Location: LABCELL_X79_Y35_N9
\Selector22~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector22~0_combout\ = ( !\Selector20~0_combout\ & ( ((\current_state.E~q\ & (RegX(2) & \Selector5~0_combout\))) # (\Selector18~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100011111000011110001111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_current_state.E~q\,
	datab => ALT_INV_RegX(2),
	datac => \ALT_INV_Selector18~0_combout\,
	datad => \ALT_INV_Selector5~0_combout\,
	dataf => \ALT_INV_Selector20~0_combout\,
	combout => \Selector22~0_combout\);

-- Location: LABCELL_X79_Y35_N48
\multiplexerSelect[6]$latch\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexerSelect[6]$latch~combout\ = ( \Selector22~0_combout\ & ( (!\current_state.B~q\) # (\multiplexerSelect[6]$latch~combout\) ) ) # ( !\Selector22~0_combout\ & ( (\current_state.B~q\ & \multiplexerSelect[6]$latch~combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111111110000111111111111000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_current_state.B~q\,
	datad => \ALT_INV_multiplexerSelect[6]$latch~combout\,
	dataf => \ALT_INV_Selector22~0_combout\,
	combout => \multiplexerSelect[6]$latch~combout\);

-- Location: LABCELL_X80_Y35_N21
\Selector23~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector23~0_combout\ = ( !\Selector20~0_combout\ & ( ((RegX(2) & (\current_state.E~q\ & \Selector6~0_combout\))) # (\Selector19~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100011111000011110001111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_RegX(2),
	datab => \ALT_INV_current_state.E~q\,
	datac => \ALT_INV_Selector19~0_combout\,
	datad => \ALT_INV_Selector6~0_combout\,
	dataf => \ALT_INV_Selector20~0_combout\,
	combout => \Selector23~0_combout\);

-- Location: LABCELL_X80_Y35_N48
\multiplexerSelect[7]$latch\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexerSelect[7]$latch~combout\ = ( \Selector23~0_combout\ & ( (!\current_state.B~q\) # (\multiplexerSelect[7]$latch~combout\) ) ) # ( !\Selector23~0_combout\ & ( (\multiplexerSelect[7]$latch~combout\ & \current_state.B~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111111111111000011111111111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_multiplexerSelect[7]$latch~combout\,
	datad => \ALT_INV_current_state.B~q\,
	dataf => \ALT_INV_Selector23~0_combout\,
	combout => \multiplexerSelect[7]$latch~combout\);

-- Location: LABCELL_X81_Y35_N6
\multiplexerSelect[8]$latch\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexerSelect[8]$latch~combout\ = ( \multiplexerSelect[8]$latch~combout\ & ( (\current_state.H~q\) # (\current_state.B~q\) ) ) # ( !\multiplexerSelect[8]$latch~combout\ & ( (!\current_state.B~q\ & \current_state.H~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011001100000000001100110000110011111111110011001111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_current_state.B~q\,
	datad => \ALT_INV_current_state.H~q\,
	dataf => \ALT_INV_multiplexerSelect[8]$latch~combout\,
	combout => \multiplexerSelect[8]$latch~combout\);

-- Location: MLABCELL_X82_Y35_N57
\multiplexerSelect~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexerSelect~0_combout\ = ( \current_state.A~q\ & ( !\current_state.D~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011001100110011001100110011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_current_state.D~q\,
	dataf => \ALT_INV_current_state.A~q\,
	combout => \multiplexerSelect~0_combout\);

-- Location: MLABCELL_X82_Y35_N48
\multiplexerSelect[9]$latch\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexerSelect[9]$latch~combout\ = ( \multiplexerSelect[9]$latch~combout\ & ( (!\multiplexerSelect~0_combout\) # (\current_state.B~q\) ) ) # ( !\multiplexerSelect[9]$latch~combout\ & ( (!\current_state.B~q\ & !\multiplexerSelect~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110000000000110011000000000011111111001100111111111100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_current_state.B~q\,
	datad => \ALT_INV_multiplexerSelect~0_combout\,
	dataf => \ALT_INV_multiplexerSelect[9]$latch~combout\,
	combout => \multiplexerSelect[9]$latch~combout\);

-- Location: LABCELL_X81_Y35_N54
WideOr5 : cyclonev_lcell_comb
-- Equation(s):
-- \WideOr5~combout\ = ( !\current_state.E~q\ & ( (!\current_state.G~q\ & (!\current_state.F~q\ & \current_state.A~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000100000001000000010000000100000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_current_state.G~q\,
	datab => \ALT_INV_current_state.F~q\,
	datac => \ALT_INV_current_state.A~q\,
	dataf => \ALT_INV_current_state.E~q\,
	combout => \WideOr5~combout\);

-- Location: LABCELL_X80_Y35_N9
\Selector3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector3~0_combout\ = ( RegX(2) ) # ( !RegX(2) & ( ((!\WideOr5~combout\) # (RegX(1))) # (RegX(0)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111010111111111111101011111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_RegX(0),
	datac => \ALT_INV_WideOr5~combout\,
	datad => ALT_INV_RegX(1),
	dataf => ALT_INV_RegX(2),
	combout => \Selector3~0_combout\);

-- Location: LABCELL_X80_Y35_N42
\enable[0]$latch\ : cyclonev_lcell_comb
-- Equation(s):
-- \enable[0]$latch~combout\ = ( \Selector3~0_combout\ & ( (\enable[0]$latch~combout\ & \current_state.B~q\) ) ) # ( !\Selector3~0_combout\ & ( (!\current_state.B~q\) # (\enable[0]$latch~combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111001111110011111100111111001100000011000000110000001100000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_enable[0]$latch~combout\,
	datac => \ALT_INV_current_state.B~q\,
	dataf => \ALT_INV_Selector3~0_combout\,
	combout => \enable[0]$latch~combout\);

-- Location: LABCELL_X80_Y35_N33
\Selector4~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector4~1_combout\ = ( RegX(0) & ( (!RegX(2) & (\WideOr5~combout\ & !RegX(1))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001010000000000000101000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_RegX(2),
	datac => \ALT_INV_WideOr5~combout\,
	datad => ALT_INV_RegX(1),
	dataf => ALT_INV_RegX(0),
	combout => \Selector4~1_combout\);

-- Location: LABCELL_X80_Y35_N6
\enable[1]$latch\ : cyclonev_lcell_comb
-- Equation(s):
-- \enable[1]$latch~combout\ = ( \enable[1]$latch~combout\ & ( (\current_state.B~q\) # (\Selector4~1_combout\) ) ) # ( !\enable[1]$latch~combout\ & ( (\Selector4~1_combout\ & !\current_state.B~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100000000000011110000000000001111111111110000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Selector4~1_combout\,
	datad => \ALT_INV_current_state.B~q\,
	dataf => \ALT_INV_enable[1]$latch~combout\,
	combout => \enable[1]$latch~combout\);

-- Location: LABCELL_X80_Y35_N27
\Selector5~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector5~1_combout\ = ( !RegX(0) & ( (RegX(1) & (\WideOr5~combout\ & !RegX(2))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000000010000000100000001000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_RegX(1),
	datab => \ALT_INV_WideOr5~combout\,
	datac => ALT_INV_RegX(2),
	dataf => ALT_INV_RegX(0),
	combout => \Selector5~1_combout\);

-- Location: LABCELL_X80_Y35_N24
\enable[2]$latch\ : cyclonev_lcell_comb
-- Equation(s):
-- \enable[2]$latch~combout\ = ( \Selector5~1_combout\ & ( (!\current_state.B~q\) # (\enable[2]$latch~combout\) ) ) # ( !\Selector5~1_combout\ & ( (\enable[2]$latch~combout\ & \current_state.B~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111111111111000011111111111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_enable[2]$latch~combout\,
	datad => \ALT_INV_current_state.B~q\,
	dataf => \ALT_INV_Selector5~1_combout\,
	combout => \enable[2]$latch~combout\);

-- Location: LABCELL_X80_Y35_N54
\Selector6~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector6~1_combout\ = ( !RegX(2) & ( (\WideOr5~combout\ & (RegX(0) & RegX(1))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000011000000000000001100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_WideOr5~combout\,
	datac => ALT_INV_RegX(0),
	datad => ALT_INV_RegX(1),
	dataf => ALT_INV_RegX(2),
	combout => \Selector6~1_combout\);

-- Location: LABCELL_X80_Y35_N57
\enable[3]$latch\ : cyclonev_lcell_comb
-- Equation(s):
-- \enable[3]$latch~combout\ = ( \Selector6~1_combout\ & ( (!\current_state.B~q\) # (\enable[3]$latch~combout\) ) ) # ( !\Selector6~1_combout\ & ( (\current_state.B~q\ & \enable[3]$latch~combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000001010101000000000101010110101010111111111010101011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_current_state.B~q\,
	datad => \ALT_INV_enable[3]$latch~combout\,
	dataf => \ALT_INV_Selector6~1_combout\,
	combout => \enable[3]$latch~combout\);

-- Location: LABCELL_X80_Y35_N45
\Selector7~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector7~0_combout\ = ( RegX(0) ) # ( !RegX(0) & ( (!RegX(2)) # ((!\WideOr5~combout\) # (RegX(1))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111101011111111111110101111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_RegX(2),
	datac => \ALT_INV_WideOr5~combout\,
	datad => ALT_INV_RegX(1),
	dataf => ALT_INV_RegX(0),
	combout => \Selector7~0_combout\);

-- Location: LABCELL_X80_Y35_N36
\enable[4]$latch\ : cyclonev_lcell_comb
-- Equation(s):
-- \enable[4]$latch~combout\ = ( \Selector7~0_combout\ & ( (\current_state.B~q\ & \enable[4]$latch~combout\) ) ) # ( !\Selector7~0_combout\ & ( (!\current_state.B~q\) # (\enable[4]$latch~combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011111111111100001111111100000000000011110000000000001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_current_state.B~q\,
	datad => \ALT_INV_enable[4]$latch~combout\,
	dataf => \ALT_INV_Selector7~0_combout\,
	combout => \enable[4]$latch~combout\);

-- Location: LABCELL_X80_Y35_N12
\Selector8~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector8~0_combout\ = ( RegX(0) & ( (\WideOr5~combout\ & (RegX(2) & !RegX(1))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000011000000000000001100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_WideOr5~combout\,
	datac => ALT_INV_RegX(2),
	datad => ALT_INV_RegX(1),
	dataf => ALT_INV_RegX(0),
	combout => \Selector8~0_combout\);

-- Location: LABCELL_X80_Y35_N15
\enable[5]$latch\ : cyclonev_lcell_comb
-- Equation(s):
-- \enable[5]$latch~combout\ = ( \Selector8~0_combout\ & ( (!\current_state.B~q\) # (\enable[5]$latch~combout\) ) ) # ( !\Selector8~0_combout\ & ( (\current_state.B~q\ & \enable[5]$latch~combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010100000101000001010000010110101111101011111010111110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_current_state.B~q\,
	datac => \ALT_INV_enable[5]$latch~combout\,
	dataf => \ALT_INV_Selector8~0_combout\,
	combout => \enable[5]$latch~combout\);

-- Location: LABCELL_X80_Y35_N51
\Selector9~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector9~0_combout\ = (!RegX(0) & (\WideOr5~combout\ & (RegX(1) & RegX(2))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000010000000000000001000000000000000100000000000000010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_RegX(0),
	datab => \ALT_INV_WideOr5~combout\,
	datac => ALT_INV_RegX(1),
	datad => ALT_INV_RegX(2),
	combout => \Selector9~0_combout\);

-- Location: LABCELL_X80_Y35_N0
\enable[6]$latch\ : cyclonev_lcell_comb
-- Equation(s):
-- \enable[6]$latch~combout\ = ( \Selector9~0_combout\ & ( (!\current_state.B~q\) # (\enable[6]$latch~combout\) ) ) # ( !\Selector9~0_combout\ & ( (\current_state.B~q\ & \enable[6]$latch~combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111111110000111111111111000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_current_state.B~q\,
	datad => \ALT_INV_enable[6]$latch~combout\,
	dataf => \ALT_INV_Selector9~0_combout\,
	combout => \enable[6]$latch~combout\);

-- Location: LABCELL_X80_Y35_N3
\Selector10~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Selector10~0_combout\ = ( RegX(0) & ( (RegX(2) & (\WideOr5~combout\ & RegX(1))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000100010000000000010001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_RegX(2),
	datab => \ALT_INV_WideOr5~combout\,
	datad => ALT_INV_RegX(1),
	dataf => ALT_INV_RegX(0),
	combout => \Selector10~0_combout\);

-- Location: LABCELL_X80_Y35_N30
\enable[7]$latch\ : cyclonev_lcell_comb
-- Equation(s):
-- \enable[7]$latch~combout\ = ( \Selector10~0_combout\ & ( (!\current_state.B~q\) # (\enable[7]$latch~combout\) ) ) # ( !\Selector10~0_combout\ & ( (\enable[7]$latch~combout\ & \current_state.B~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001100000011000000110000001111110011111100111111001111110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_enable[7]$latch~combout\,
	datac => \ALT_INV_current_state.B~q\,
	dataf => \ALT_INV_Selector10~0_combout\,
	combout => \enable[7]$latch~combout\);

-- Location: MLABCELL_X82_Y35_N39
\enable[8]$latch\ : cyclonev_lcell_comb
-- Equation(s):
-- \enable[8]$latch~combout\ = ( \current_state.B~q\ & ( \enable~0_combout\ & ( \enable[8]$latch~combout\ ) ) ) # ( \current_state.B~q\ & ( !\enable~0_combout\ & ( \enable[8]$latch~combout\ ) ) ) # ( !\current_state.B~q\ & ( !\enable~0_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111000011110000111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_enable[8]$latch~combout\,
	datae => \ALT_INV_current_state.B~q\,
	dataf => \ALT_INV_enable~0_combout\,
	combout => \enable[8]$latch~combout\);

-- Location: LABCELL_X79_Y35_N33
\enable[9]$latch\ : cyclonev_lcell_comb
-- Equation(s):
-- \enable[9]$latch~combout\ = ( \enable[9]$latch~combout\ & ( (\current_state.E~q\) # (\current_state.B~q\) ) ) # ( !\enable[9]$latch~combout\ & ( (!\current_state.B~q\ & \current_state.E~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000101000001010000010100000101001011111010111110101111101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_current_state.B~q\,
	datac => \ALT_INV_current_state.E~q\,
	dataf => \ALT_INV_enable[9]$latch~combout\,
	combout => \enable[9]$latch~combout\);

-- Location: LABCELL_X81_Y35_N57
\ADDSUBselect$latch\ : cyclonev_lcell_comb
-- Equation(s):
-- \ADDSUBselect$latch~combout\ = ( \current_state.G~q\ & ( (!\enable~0_combout\) # (\ADDSUBselect$latch~combout\) ) ) # ( !\current_state.G~q\ & ( (\ADDSUBselect$latch~combout\ & \enable~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111111111111000011111111111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_ADDSUBselect$latch~combout\,
	datad => \ALT_INV_enable~0_combout\,
	dataf => \ALT_INV_current_state.G~q\,
	combout => \ADDSUBselect$latch~combout\);

-- Location: MLABCELL_X82_Y35_N54
WideOr1 : cyclonev_lcell_comb
-- Equation(s):
-- \WideOr1~combout\ = ((\current_state.H~q\) # (\current_state.C~q\)) # (\current_state.D~q\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011111111111111001111111111111100111111111111110011111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_current_state.D~q\,
	datac => \ALT_INV_current_state.C~q\,
	datad => \ALT_INV_current_state.H~q\,
	combout => \WideOr1~combout\);

-- Location: LABCELL_X45_Y42_N0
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


