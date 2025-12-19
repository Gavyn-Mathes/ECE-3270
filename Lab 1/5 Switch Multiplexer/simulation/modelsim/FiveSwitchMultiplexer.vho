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

-- DATE "09/28/2023 18:34:28"

-- 
-- Device: Altera 5CSEMA5F31C6 Package FBGA896
-- 

-- 
-- This VHDL file should be used for ModelSim (VHDL) only
-- 

LIBRARY ALTERA_LNSIM;
LIBRARY CYCLONEV;
LIBRARY IEEE;
USE ALTERA_LNSIM.ALTERA_LNSIM_COMPONENTS.ALL;
USE CYCLONEV.CYCLONEV_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	FiveSwitchMultiplexer IS
    PORT (
	s : IN std_logic_vector(2 DOWNTO 0);
	u : IN std_logic_vector(7 DOWNTO 0);
	v : IN std_logic_vector(7 DOWNTO 0);
	w : IN std_logic_vector(7 DOWNTO 0);
	x : IN std_logic_vector(7 DOWNTO 0);
	y : IN std_logic_vector(7 DOWNTO 0);
	m : BUFFER std_logic_vector(7 DOWNTO 0)
	);
END FiveSwitchMultiplexer;

-- Design Ports Information
-- m[0]	=>  Location: PIN_AK16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- m[1]	=>  Location: PIN_AJ19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- m[2]	=>  Location: PIN_AD19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- m[3]	=>  Location: PIN_AE22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- m[4]	=>  Location: PIN_AK24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- m[5]	=>  Location: PIN_AH18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- m[6]	=>  Location: PIN_V17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- m[7]	=>  Location: PIN_AH20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- s[1]	=>  Location: PIN_AC18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- x[0]	=>  Location: PIN_AH17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- s[0]	=>  Location: PIN_AG23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- v[0]	=>  Location: PIN_AC20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- u[0]	=>  Location: PIN_AK27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- s[2]	=>  Location: PIN_AF24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- y[0]	=>  Location: PIN_AK21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- w[0]	=>  Location: PIN_AA19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- x[1]	=>  Location: PIN_AJ22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- v[1]	=>  Location: PIN_AF20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- u[1]	=>  Location: PIN_AJ17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- y[1]	=>  Location: PIN_AK18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- w[1]	=>  Location: PIN_AG18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- x[2]	=>  Location: PIN_AG22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- v[2]	=>  Location: PIN_V18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- u[2]	=>  Location: PIN_AH23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- y[2]	=>  Location: PIN_AK23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- w[2]	=>  Location: PIN_AK22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- x[3]	=>  Location: PIN_AF23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- v[3]	=>  Location: PIN_AH25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- u[3]	=>  Location: PIN_AK26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- y[3]	=>  Location: PIN_AJ26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- w[3]	=>  Location: PIN_AJ25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- x[4]	=>  Location: PIN_AG20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- v[4]	=>  Location: PIN_AK19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- u[4]	=>  Location: PIN_V16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- y[4]	=>  Location: PIN_AJ21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- w[4]	=>  Location: PIN_AE19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- x[5]	=>  Location: PIN_W17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- v[5]	=>  Location: PIN_Y17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- u[5]	=>  Location: PIN_AH19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- y[5]	=>  Location: PIN_AJ20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- w[5]	=>  Location: PIN_AB17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- x[6]	=>  Location: PIN_AG25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- v[6]	=>  Location: PIN_AF21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- u[6]	=>  Location: PIN_AH22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- y[6]	=>  Location: PIN_AA18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- w[6]	=>  Location: PIN_Y18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- x[7]	=>  Location: PIN_AE18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- v[7]	=>  Location: PIN_AJ24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- u[7]	=>  Location: PIN_AF19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- y[7]	=>  Location: PIN_AH24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- w[7]	=>  Location: PIN_AD17,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF FiveSwitchMultiplexer IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_s : std_logic_vector(2 DOWNTO 0);
SIGNAL ww_u : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_v : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_w : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_x : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_y : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_m : std_logic_vector(7 DOWNTO 0);
SIGNAL \~QUARTUS_CREATED_GND~I_combout\ : std_logic;
SIGNAL \s[2]~input_o\ : std_logic;
SIGNAL \s[1]~input_o\ : std_logic;
SIGNAL \s[0]~input_o\ : std_logic;
SIGNAL \Mux7~1_combout\ : std_logic;
SIGNAL \Mux7~2_combout\ : std_logic;
SIGNAL \u[0]~input_o\ : std_logic;
SIGNAL \x[0]~input_o\ : std_logic;
SIGNAL \v[0]~input_o\ : std_logic;
SIGNAL \Mux7~0_combout\ : std_logic;
SIGNAL \y[0]~input_o\ : std_logic;
SIGNAL \w[0]~input_o\ : std_logic;
SIGNAL \Mux7~3_combout\ : std_logic;
SIGNAL \w[1]~input_o\ : std_logic;
SIGNAL \y[1]~input_o\ : std_logic;
SIGNAL \v[1]~input_o\ : std_logic;
SIGNAL \u[1]~input_o\ : std_logic;
SIGNAL \x[1]~input_o\ : std_logic;
SIGNAL \Mux6~0_combout\ : std_logic;
SIGNAL \Mux6~1_combout\ : std_logic;
SIGNAL \x[2]~input_o\ : std_logic;
SIGNAL \v[2]~input_o\ : std_logic;
SIGNAL \u[2]~input_o\ : std_logic;
SIGNAL \Mux5~0_combout\ : std_logic;
SIGNAL \w[2]~input_o\ : std_logic;
SIGNAL \y[2]~input_o\ : std_logic;
SIGNAL \Mux5~1_combout\ : std_logic;
SIGNAL \x[3]~input_o\ : std_logic;
SIGNAL \u[3]~input_o\ : std_logic;
SIGNAL \v[3]~input_o\ : std_logic;
SIGNAL \Mux4~0_combout\ : std_logic;
SIGNAL \w[3]~input_o\ : std_logic;
SIGNAL \y[3]~input_o\ : std_logic;
SIGNAL \Mux4~1_combout\ : std_logic;
SIGNAL \u[4]~input_o\ : std_logic;
SIGNAL \v[4]~input_o\ : std_logic;
SIGNAL \x[4]~input_o\ : std_logic;
SIGNAL \Mux3~0_combout\ : std_logic;
SIGNAL \y[4]~input_o\ : std_logic;
SIGNAL \w[4]~input_o\ : std_logic;
SIGNAL \Mux3~1_combout\ : std_logic;
SIGNAL \u[5]~input_o\ : std_logic;
SIGNAL \x[5]~input_o\ : std_logic;
SIGNAL \v[5]~input_o\ : std_logic;
SIGNAL \Mux2~0_combout\ : std_logic;
SIGNAL \y[5]~input_o\ : std_logic;
SIGNAL \w[5]~input_o\ : std_logic;
SIGNAL \Mux2~1_combout\ : std_logic;
SIGNAL \w[6]~input_o\ : std_logic;
SIGNAL \y[6]~input_o\ : std_logic;
SIGNAL \u[6]~input_o\ : std_logic;
SIGNAL \x[6]~input_o\ : std_logic;
SIGNAL \v[6]~input_o\ : std_logic;
SIGNAL \Mux1~0_combout\ : std_logic;
SIGNAL \Mux1~1_combout\ : std_logic;
SIGNAL \y[7]~input_o\ : std_logic;
SIGNAL \w[7]~input_o\ : std_logic;
SIGNAL \v[7]~input_o\ : std_logic;
SIGNAL \x[7]~input_o\ : std_logic;
SIGNAL \u[7]~input_o\ : std_logic;
SIGNAL \Mux0~0_combout\ : std_logic;
SIGNAL \Mux0~1_combout\ : std_logic;
SIGNAL \ALT_INV_w[7]~input_o\ : std_logic;
SIGNAL \ALT_INV_y[7]~input_o\ : std_logic;
SIGNAL \ALT_INV_u[7]~input_o\ : std_logic;
SIGNAL \ALT_INV_v[7]~input_o\ : std_logic;
SIGNAL \ALT_INV_x[7]~input_o\ : std_logic;
SIGNAL \ALT_INV_w[6]~input_o\ : std_logic;
SIGNAL \ALT_INV_y[6]~input_o\ : std_logic;
SIGNAL \ALT_INV_u[6]~input_o\ : std_logic;
SIGNAL \ALT_INV_v[6]~input_o\ : std_logic;
SIGNAL \ALT_INV_x[6]~input_o\ : std_logic;
SIGNAL \ALT_INV_w[5]~input_o\ : std_logic;
SIGNAL \ALT_INV_y[5]~input_o\ : std_logic;
SIGNAL \ALT_INV_u[5]~input_o\ : std_logic;
SIGNAL \ALT_INV_v[5]~input_o\ : std_logic;
SIGNAL \ALT_INV_x[5]~input_o\ : std_logic;
SIGNAL \ALT_INV_w[4]~input_o\ : std_logic;
SIGNAL \ALT_INV_y[4]~input_o\ : std_logic;
SIGNAL \ALT_INV_u[4]~input_o\ : std_logic;
SIGNAL \ALT_INV_v[4]~input_o\ : std_logic;
SIGNAL \ALT_INV_x[4]~input_o\ : std_logic;
SIGNAL \ALT_INV_w[3]~input_o\ : std_logic;
SIGNAL \ALT_INV_y[3]~input_o\ : std_logic;
SIGNAL \ALT_INV_u[3]~input_o\ : std_logic;
SIGNAL \ALT_INV_v[3]~input_o\ : std_logic;
SIGNAL \ALT_INV_x[3]~input_o\ : std_logic;
SIGNAL \ALT_INV_w[2]~input_o\ : std_logic;
SIGNAL \ALT_INV_y[2]~input_o\ : std_logic;
SIGNAL \ALT_INV_u[2]~input_o\ : std_logic;
SIGNAL \ALT_INV_v[2]~input_o\ : std_logic;
SIGNAL \ALT_INV_x[2]~input_o\ : std_logic;
SIGNAL \ALT_INV_w[1]~input_o\ : std_logic;
SIGNAL \ALT_INV_y[1]~input_o\ : std_logic;
SIGNAL \ALT_INV_u[1]~input_o\ : std_logic;
SIGNAL \ALT_INV_v[1]~input_o\ : std_logic;
SIGNAL \ALT_INV_x[1]~input_o\ : std_logic;
SIGNAL \ALT_INV_w[0]~input_o\ : std_logic;
SIGNAL \ALT_INV_y[0]~input_o\ : std_logic;
SIGNAL \ALT_INV_s[2]~input_o\ : std_logic;
SIGNAL \ALT_INV_u[0]~input_o\ : std_logic;
SIGNAL \ALT_INV_v[0]~input_o\ : std_logic;
SIGNAL \ALT_INV_s[0]~input_o\ : std_logic;
SIGNAL \ALT_INV_x[0]~input_o\ : std_logic;
SIGNAL \ALT_INV_s[1]~input_o\ : std_logic;
SIGNAL \ALT_INV_Mux0~0_combout\ : std_logic;
SIGNAL \ALT_INV_Mux1~0_combout\ : std_logic;
SIGNAL \ALT_INV_Mux2~0_combout\ : std_logic;
SIGNAL \ALT_INV_Mux3~0_combout\ : std_logic;
SIGNAL \ALT_INV_Mux4~0_combout\ : std_logic;
SIGNAL \ALT_INV_Mux5~0_combout\ : std_logic;
SIGNAL \ALT_INV_Mux6~0_combout\ : std_logic;
SIGNAL \ALT_INV_Mux7~2_combout\ : std_logic;
SIGNAL \ALT_INV_Mux7~1_combout\ : std_logic;
SIGNAL \ALT_INV_Mux7~0_combout\ : std_logic;

BEGIN

ww_s <= s;
ww_u <= u;
ww_v <= v;
ww_w <= w;
ww_x <= x;
ww_y <= y;
m <= ww_m;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;
\ALT_INV_w[7]~input_o\ <= NOT \w[7]~input_o\;
\ALT_INV_y[7]~input_o\ <= NOT \y[7]~input_o\;
\ALT_INV_u[7]~input_o\ <= NOT \u[7]~input_o\;
\ALT_INV_v[7]~input_o\ <= NOT \v[7]~input_o\;
\ALT_INV_x[7]~input_o\ <= NOT \x[7]~input_o\;
\ALT_INV_w[6]~input_o\ <= NOT \w[6]~input_o\;
\ALT_INV_y[6]~input_o\ <= NOT \y[6]~input_o\;
\ALT_INV_u[6]~input_o\ <= NOT \u[6]~input_o\;
\ALT_INV_v[6]~input_o\ <= NOT \v[6]~input_o\;
\ALT_INV_x[6]~input_o\ <= NOT \x[6]~input_o\;
\ALT_INV_w[5]~input_o\ <= NOT \w[5]~input_o\;
\ALT_INV_y[5]~input_o\ <= NOT \y[5]~input_o\;
\ALT_INV_u[5]~input_o\ <= NOT \u[5]~input_o\;
\ALT_INV_v[5]~input_o\ <= NOT \v[5]~input_o\;
\ALT_INV_x[5]~input_o\ <= NOT \x[5]~input_o\;
\ALT_INV_w[4]~input_o\ <= NOT \w[4]~input_o\;
\ALT_INV_y[4]~input_o\ <= NOT \y[4]~input_o\;
\ALT_INV_u[4]~input_o\ <= NOT \u[4]~input_o\;
\ALT_INV_v[4]~input_o\ <= NOT \v[4]~input_o\;
\ALT_INV_x[4]~input_o\ <= NOT \x[4]~input_o\;
\ALT_INV_w[3]~input_o\ <= NOT \w[3]~input_o\;
\ALT_INV_y[3]~input_o\ <= NOT \y[3]~input_o\;
\ALT_INV_u[3]~input_o\ <= NOT \u[3]~input_o\;
\ALT_INV_v[3]~input_o\ <= NOT \v[3]~input_o\;
\ALT_INV_x[3]~input_o\ <= NOT \x[3]~input_o\;
\ALT_INV_w[2]~input_o\ <= NOT \w[2]~input_o\;
\ALT_INV_y[2]~input_o\ <= NOT \y[2]~input_o\;
\ALT_INV_u[2]~input_o\ <= NOT \u[2]~input_o\;
\ALT_INV_v[2]~input_o\ <= NOT \v[2]~input_o\;
\ALT_INV_x[2]~input_o\ <= NOT \x[2]~input_o\;
\ALT_INV_w[1]~input_o\ <= NOT \w[1]~input_o\;
\ALT_INV_y[1]~input_o\ <= NOT \y[1]~input_o\;
\ALT_INV_u[1]~input_o\ <= NOT \u[1]~input_o\;
\ALT_INV_v[1]~input_o\ <= NOT \v[1]~input_o\;
\ALT_INV_x[1]~input_o\ <= NOT \x[1]~input_o\;
\ALT_INV_w[0]~input_o\ <= NOT \w[0]~input_o\;
\ALT_INV_y[0]~input_o\ <= NOT \y[0]~input_o\;
\ALT_INV_s[2]~input_o\ <= NOT \s[2]~input_o\;
\ALT_INV_u[0]~input_o\ <= NOT \u[0]~input_o\;
\ALT_INV_v[0]~input_o\ <= NOT \v[0]~input_o\;
\ALT_INV_s[0]~input_o\ <= NOT \s[0]~input_o\;
\ALT_INV_x[0]~input_o\ <= NOT \x[0]~input_o\;
\ALT_INV_s[1]~input_o\ <= NOT \s[1]~input_o\;
\ALT_INV_Mux0~0_combout\ <= NOT \Mux0~0_combout\;
\ALT_INV_Mux1~0_combout\ <= NOT \Mux1~0_combout\;
\ALT_INV_Mux2~0_combout\ <= NOT \Mux2~0_combout\;
\ALT_INV_Mux3~0_combout\ <= NOT \Mux3~0_combout\;
\ALT_INV_Mux4~0_combout\ <= NOT \Mux4~0_combout\;
\ALT_INV_Mux5~0_combout\ <= NOT \Mux5~0_combout\;
\ALT_INV_Mux6~0_combout\ <= NOT \Mux6~0_combout\;
\ALT_INV_Mux7~2_combout\ <= NOT \Mux7~2_combout\;
\ALT_INV_Mux7~1_combout\ <= NOT \Mux7~1_combout\;
\ALT_INV_Mux7~0_combout\ <= NOT \Mux7~0_combout\;

-- Location: IOOBUF_X54_Y0_N53
\m[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux7~3_combout\,
	devoe => ww_devoe,
	o => ww_m(0));

-- Location: IOOBUF_X60_Y0_N36
\m[1]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux6~1_combout\,
	devoe => ww_devoe,
	o => ww_m(1));

-- Location: IOOBUF_X76_Y0_N19
\m[2]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux5~1_combout\,
	devoe => ww_devoe,
	o => ww_m(2));

-- Location: IOOBUF_X78_Y0_N2
\m[3]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux4~1_combout\,
	devoe => ww_devoe,
	o => ww_m(3));

-- Location: IOOBUF_X72_Y0_N53
\m[4]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux3~1_combout\,
	devoe => ww_devoe,
	o => ww_m(4));

-- Location: IOOBUF_X56_Y0_N53
\m[5]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux2~1_combout\,
	devoe => ww_devoe,
	o => ww_m(5));

-- Location: IOOBUF_X60_Y0_N2
\m[6]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux1~1_combout\,
	devoe => ww_devoe,
	o => ww_m(6));

-- Location: IOOBUF_X54_Y0_N19
\m[7]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux0~1_combout\,
	devoe => ww_devoe,
	o => ww_m(7));

-- Location: IOIBUF_X74_Y0_N58
\s[2]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_s(2),
	o => \s[2]~input_o\);

-- Location: IOIBUF_X64_Y0_N1
\s[1]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_s(1),
	o => \s[1]~input_o\);

-- Location: IOIBUF_X64_Y0_N35
\s[0]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_s(0),
	o => \s[0]~input_o\);

-- Location: MLABCELL_X65_Y1_N36
\Mux7~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Mux7~1_combout\ = ( \s[1]~input_o\ & ( !\s[0]~input_o\ & ( !\s[2]~input_o\ ) ) ) # ( !\s[1]~input_o\ & ( !\s[0]~input_o\ & ( \s[2]~input_o\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011110011001100110000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_s[2]~input_o\,
	datae => \ALT_INV_s[1]~input_o\,
	dataf => \ALT_INV_s[0]~input_o\,
	combout => \Mux7~1_combout\);

-- Location: MLABCELL_X65_Y1_N45
\Mux7~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Mux7~2_combout\ = ( \s[1]~input_o\ & ( \s[0]~input_o\ & ( \s[2]~input_o\ ) ) ) # ( !\s[1]~input_o\ & ( \s[0]~input_o\ & ( \s[2]~input_o\ ) ) ) # ( \s[1]~input_o\ & ( !\s[0]~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_s[2]~input_o\,
	datae => \ALT_INV_s[1]~input_o\,
	dataf => \ALT_INV_s[0]~input_o\,
	combout => \Mux7~2_combout\);

-- Location: IOIBUF_X80_Y0_N52
\u[0]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_u(0),
	o => \u[0]~input_o\);

-- Location: IOIBUF_X56_Y0_N35
\x[0]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_x(0),
	o => \x[0]~input_o\);

-- Location: IOIBUF_X76_Y0_N1
\v[0]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_v(0),
	o => \v[0]~input_o\);

-- Location: MLABCELL_X65_Y1_N30
\Mux7~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Mux7~0_combout\ = ( \s[1]~input_o\ & ( \v[0]~input_o\ & ( \x[0]~input_o\ ) ) ) # ( !\s[1]~input_o\ & ( \v[0]~input_o\ & ( (\u[0]~input_o\) # (\s[0]~input_o\) ) ) ) # ( \s[1]~input_o\ & ( !\v[0]~input_o\ & ( \x[0]~input_o\ ) ) ) # ( !\s[1]~input_o\ & ( 
-- !\v[0]~input_o\ & ( (!\s[0]~input_o\ & \u[0]~input_o\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010001000100010000011110000111101110111011101110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_s[0]~input_o\,
	datab => \ALT_INV_u[0]~input_o\,
	datac => \ALT_INV_x[0]~input_o\,
	datae => \ALT_INV_s[1]~input_o\,
	dataf => \ALT_INV_v[0]~input_o\,
	combout => \Mux7~0_combout\);

-- Location: IOIBUF_X68_Y0_N35
\y[0]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_y(0),
	o => \y[0]~input_o\);

-- Location: IOIBUF_X72_Y0_N18
\w[0]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_w(0),
	o => \w[0]~input_o\);

-- Location: MLABCELL_X65_Y1_N51
\Mux7~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \Mux7~3_combout\ = ( \w[0]~input_o\ & ( (!\Mux7~1_combout\ & (!\Mux7~2_combout\ & (\Mux7~0_combout\))) # (\Mux7~1_combout\ & (((\y[0]~input_o\)) # (\Mux7~2_combout\))) ) ) # ( !\w[0]~input_o\ & ( (!\Mux7~2_combout\ & ((!\Mux7~1_combout\ & 
-- (\Mux7~0_combout\)) # (\Mux7~1_combout\ & ((\y[0]~input_o\))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000100001001100000010000100110000011001010111010001100101011101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Mux7~1_combout\,
	datab => \ALT_INV_Mux7~2_combout\,
	datac => \ALT_INV_Mux7~0_combout\,
	datad => \ALT_INV_y[0]~input_o\,
	dataf => \ALT_INV_w[0]~input_o\,
	combout => \Mux7~3_combout\);

-- Location: IOIBUF_X58_Y0_N75
\w[1]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_w(1),
	o => \w[1]~input_o\);

-- Location: IOIBUF_X58_Y0_N58
\y[1]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_y(1),
	o => \y[1]~input_o\);

-- Location: IOIBUF_X70_Y0_N1
\v[1]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_v(1),
	o => \v[1]~input_o\);

-- Location: IOIBUF_X58_Y0_N41
\u[1]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_u(1),
	o => \u[1]~input_o\);

-- Location: IOIBUF_X70_Y0_N52
\x[1]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_x(1),
	o => \x[1]~input_o\);

-- Location: MLABCELL_X65_Y1_N57
\Mux6~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Mux6~0_combout\ = ( \x[1]~input_o\ & ( ((!\s[0]~input_o\ & ((\u[1]~input_o\))) # (\s[0]~input_o\ & (\v[1]~input_o\))) # (\s[1]~input_o\) ) ) # ( !\x[1]~input_o\ & ( (!\s[1]~input_o\ & ((!\s[0]~input_o\ & ((\u[1]~input_o\))) # (\s[0]~input_o\ & 
-- (\v[1]~input_o\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010010001100000001001000110000110111101111110011011110111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_s[0]~input_o\,
	datab => \ALT_INV_s[1]~input_o\,
	datac => \ALT_INV_v[1]~input_o\,
	datad => \ALT_INV_u[1]~input_o\,
	dataf => \ALT_INV_x[1]~input_o\,
	combout => \Mux6~0_combout\);

-- Location: LABCELL_X64_Y1_N30
\Mux6~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Mux6~1_combout\ = ( \Mux6~0_combout\ & ( \Mux7~2_combout\ & ( (\w[1]~input_o\ & \Mux7~1_combout\) ) ) ) # ( !\Mux6~0_combout\ & ( \Mux7~2_combout\ & ( (\w[1]~input_o\ & \Mux7~1_combout\) ) ) ) # ( \Mux6~0_combout\ & ( !\Mux7~2_combout\ & ( 
-- (!\Mux7~1_combout\) # (\y[1]~input_o\) ) ) ) # ( !\Mux6~0_combout\ & ( !\Mux7~2_combout\ & ( (\y[1]~input_o\ & \Mux7~1_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111111111110000111100000000001100110000000000110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_w[1]~input_o\,
	datac => \ALT_INV_y[1]~input_o\,
	datad => \ALT_INV_Mux7~1_combout\,
	datae => \ALT_INV_Mux6~0_combout\,
	dataf => \ALT_INV_Mux7~2_combout\,
	combout => \Mux6~1_combout\);

-- Location: IOIBUF_X66_Y0_N75
\x[2]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_x(2),
	o => \x[2]~input_o\);

-- Location: IOIBUF_X80_Y0_N1
\v[2]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_v(2),
	o => \v[2]~input_o\);

-- Location: IOIBUF_X70_Y0_N35
\u[2]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_u(2),
	o => \u[2]~input_o\);

-- Location: MLABCELL_X65_Y1_N54
\Mux5~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Mux5~0_combout\ = ( \u[2]~input_o\ & ( (!\s[1]~input_o\ & ((!\s[0]~input_o\) # ((\v[2]~input_o\)))) # (\s[1]~input_o\ & (((\x[2]~input_o\)))) ) ) # ( !\u[2]~input_o\ & ( (!\s[1]~input_o\ & (\s[0]~input_o\ & ((\v[2]~input_o\)))) # (\s[1]~input_o\ & 
-- (((\x[2]~input_o\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001101000111000000110100011110001011110011111000101111001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_s[0]~input_o\,
	datab => \ALT_INV_s[1]~input_o\,
	datac => \ALT_INV_x[2]~input_o\,
	datad => \ALT_INV_v[2]~input_o\,
	dataf => \ALT_INV_u[2]~input_o\,
	combout => \Mux5~0_combout\);

-- Location: IOIBUF_X68_Y0_N52
\w[2]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_w(2),
	o => \w[2]~input_o\);

-- Location: IOIBUF_X72_Y0_N35
\y[2]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_y(2),
	o => \y[2]~input_o\);

-- Location: MLABCELL_X65_Y1_N0
\Mux5~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Mux5~1_combout\ = ( \y[2]~input_o\ & ( (!\Mux7~1_combout\ & (!\Mux7~2_combout\ & (\Mux5~0_combout\))) # (\Mux7~1_combout\ & ((!\Mux7~2_combout\) # ((\w[2]~input_o\)))) ) ) # ( !\y[2]~input_o\ & ( (!\Mux7~1_combout\ & (!\Mux7~2_combout\ & 
-- (\Mux5~0_combout\))) # (\Mux7~1_combout\ & (\Mux7~2_combout\ & ((\w[2]~input_o\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000100000011001000010000001100101001100010111010100110001011101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Mux7~1_combout\,
	datab => \ALT_INV_Mux7~2_combout\,
	datac => \ALT_INV_Mux5~0_combout\,
	datad => \ALT_INV_w[2]~input_o\,
	dataf => \ALT_INV_y[2]~input_o\,
	combout => \Mux5~1_combout\);

-- Location: IOIBUF_X74_Y0_N41
\x[3]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_x(3),
	o => \x[3]~input_o\);

-- Location: IOIBUF_X76_Y0_N52
\u[3]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_u(3),
	o => \u[3]~input_o\);

-- Location: IOIBUF_X78_Y0_N52
\v[3]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_v(3),
	o => \v[3]~input_o\);

-- Location: MLABCELL_X65_Y1_N9
\Mux4~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Mux4~0_combout\ = ( \v[3]~input_o\ & ( (!\s[1]~input_o\ & (((\u[3]~input_o\)) # (\s[0]~input_o\))) # (\s[1]~input_o\ & (((\x[3]~input_o\)))) ) ) # ( !\v[3]~input_o\ & ( (!\s[1]~input_o\ & (!\s[0]~input_o\ & ((\u[3]~input_o\)))) # (\s[1]~input_o\ & 
-- (((\x[3]~input_o\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001110001011010001111100111100000011100010110100011111001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_s[0]~input_o\,
	datab => \ALT_INV_s[1]~input_o\,
	datac => \ALT_INV_x[3]~input_o\,
	datad => \ALT_INV_u[3]~input_o\,
	datae => \ALT_INV_v[3]~input_o\,
	combout => \Mux4~0_combout\);

-- Location: IOIBUF_X74_Y0_N92
\w[3]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_w(3),
	o => \w[3]~input_o\);

-- Location: IOIBUF_X76_Y0_N35
\y[3]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_y(3),
	o => \y[3]~input_o\);

-- Location: MLABCELL_X65_Y1_N12
\Mux4~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Mux4~1_combout\ = ( \y[3]~input_o\ & ( (!\Mux7~1_combout\ & (!\Mux7~2_combout\ & (\Mux4~0_combout\))) # (\Mux7~1_combout\ & ((!\Mux7~2_combout\) # ((\w[3]~input_o\)))) ) ) # ( !\y[3]~input_o\ & ( (!\Mux7~1_combout\ & (!\Mux7~2_combout\ & 
-- (\Mux4~0_combout\))) # (\Mux7~1_combout\ & (\Mux7~2_combout\ & ((\w[3]~input_o\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000100000011001000010000001100101001100010111010100110001011101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Mux7~1_combout\,
	datab => \ALT_INV_Mux7~2_combout\,
	datac => \ALT_INV_Mux4~0_combout\,
	datad => \ALT_INV_w[3]~input_o\,
	dataf => \ALT_INV_y[3]~input_o\,
	combout => \Mux4~1_combout\);

-- Location: IOIBUF_X52_Y0_N1
\u[4]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_u(4),
	o => \u[4]~input_o\);

-- Location: IOIBUF_X60_Y0_N52
\v[4]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_v(4),
	o => \v[4]~input_o\);

-- Location: IOIBUF_X62_Y0_N18
\x[4]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_x(4),
	o => \x[4]~input_o\);

-- Location: MLABCELL_X65_Y1_N18
\Mux3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Mux3~0_combout\ = ( \x[4]~input_o\ & ( ((!\s[0]~input_o\ & (\u[4]~input_o\)) # (\s[0]~input_o\ & ((\v[4]~input_o\)))) # (\s[1]~input_o\) ) ) # ( !\x[4]~input_o\ & ( (!\s[1]~input_o\ & ((!\s[0]~input_o\ & (\u[4]~input_o\)) # (\s[0]~input_o\ & 
-- ((\v[4]~input_o\))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000100001001100000010000100110000111011011111110011101101111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_s[0]~input_o\,
	datab => \ALT_INV_s[1]~input_o\,
	datac => \ALT_INV_u[4]~input_o\,
	datad => \ALT_INV_v[4]~input_o\,
	dataf => \ALT_INV_x[4]~input_o\,
	combout => \Mux3~0_combout\);

-- Location: IOIBUF_X62_Y0_N52
\y[4]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_y(4),
	o => \y[4]~input_o\);

-- Location: IOIBUF_X66_Y0_N58
\w[4]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_w(4),
	o => \w[4]~input_o\);

-- Location: MLABCELL_X65_Y1_N48
\Mux3~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Mux3~1_combout\ = ( \w[4]~input_o\ & ( (!\Mux7~1_combout\ & (!\Mux7~2_combout\ & (\Mux3~0_combout\))) # (\Mux7~1_combout\ & (((\y[4]~input_o\)) # (\Mux7~2_combout\))) ) ) # ( !\w[4]~input_o\ & ( (!\Mux7~2_combout\ & ((!\Mux7~1_combout\ & 
-- (\Mux3~0_combout\)) # (\Mux7~1_combout\ & ((\y[4]~input_o\))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000100001001100000010000100110000011001010111010001100101011101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Mux7~1_combout\,
	datab => \ALT_INV_Mux7~2_combout\,
	datac => \ALT_INV_Mux3~0_combout\,
	datad => \ALT_INV_y[4]~input_o\,
	dataf => \ALT_INV_w[4]~input_o\,
	combout => \Mux3~1_combout\);

-- Location: IOIBUF_X58_Y0_N92
\u[5]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_u(5),
	o => \u[5]~input_o\);

-- Location: IOIBUF_X60_Y0_N18
\x[5]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_x(5),
	o => \x[5]~input_o\);

-- Location: IOIBUF_X68_Y0_N1
\v[5]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_v(5),
	o => \v[5]~input_o\);

-- Location: LABCELL_X64_Y1_N6
\Mux2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Mux2~0_combout\ = ( \x[5]~input_o\ & ( \v[5]~input_o\ & ( ((\s[1]~input_o\) # (\u[5]~input_o\)) # (\s[0]~input_o\) ) ) ) # ( !\x[5]~input_o\ & ( \v[5]~input_o\ & ( (!\s[1]~input_o\ & ((\u[5]~input_o\) # (\s[0]~input_o\))) ) ) ) # ( \x[5]~input_o\ & ( 
-- !\v[5]~input_o\ & ( ((!\s[0]~input_o\ & \u[5]~input_o\)) # (\s[1]~input_o\) ) ) ) # ( !\x[5]~input_o\ & ( !\v[5]~input_o\ & ( (!\s[0]~input_o\ & (\u[5]~input_o\ & !\s[1]~input_o\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010000000100000001011110010111101110000011100000111111101111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_s[0]~input_o\,
	datab => \ALT_INV_u[5]~input_o\,
	datac => \ALT_INV_s[1]~input_o\,
	datae => \ALT_INV_x[5]~input_o\,
	dataf => \ALT_INV_v[5]~input_o\,
	combout => \Mux2~0_combout\);

-- Location: IOIBUF_X62_Y0_N35
\y[5]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_y(5),
	o => \y[5]~input_o\);

-- Location: IOIBUF_X56_Y0_N18
\w[5]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_w(5),
	o => \w[5]~input_o\);

-- Location: LABCELL_X64_Y1_N12
\Mux2~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Mux2~1_combout\ = ( \w[5]~input_o\ & ( \Mux7~2_combout\ & ( \Mux7~1_combout\ ) ) ) # ( \w[5]~input_o\ & ( !\Mux7~2_combout\ & ( (!\Mux7~1_combout\ & (\Mux2~0_combout\)) # (\Mux7~1_combout\ & ((\y[5]~input_o\))) ) ) ) # ( !\w[5]~input_o\ & ( 
-- !\Mux7~2_combout\ & ( (!\Mux7~1_combout\ & (\Mux2~0_combout\)) # (\Mux7~1_combout\ & ((\y[5]~input_o\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100001111001100110000111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_Mux2~0_combout\,
	datac => \ALT_INV_y[5]~input_o\,
	datad => \ALT_INV_Mux7~1_combout\,
	datae => \ALT_INV_w[5]~input_o\,
	dataf => \ALT_INV_Mux7~2_combout\,
	combout => \Mux2~1_combout\);

-- Location: IOIBUF_X72_Y0_N1
\w[6]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_w(6),
	o => \w[6]~input_o\);

-- Location: IOIBUF_X68_Y0_N18
\y[6]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_y(6),
	o => \y[6]~input_o\);

-- Location: IOIBUF_X66_Y0_N92
\u[6]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_u(6),
	o => \u[6]~input_o\);

-- Location: IOIBUF_X78_Y0_N35
\x[6]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_x(6),
	o => \x[6]~input_o\);

-- Location: IOIBUF_X70_Y0_N18
\v[6]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_v(6),
	o => \v[6]~input_o\);

-- Location: MLABCELL_X65_Y1_N24
\Mux1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Mux1~0_combout\ = ( \s[1]~input_o\ & ( \v[6]~input_o\ & ( \x[6]~input_o\ ) ) ) # ( !\s[1]~input_o\ & ( \v[6]~input_o\ & ( (\s[0]~input_o\) # (\u[6]~input_o\) ) ) ) # ( \s[1]~input_o\ & ( !\v[6]~input_o\ & ( \x[6]~input_o\ ) ) ) # ( !\s[1]~input_o\ & ( 
-- !\v[6]~input_o\ & ( (\u[6]~input_o\ & !\s[0]~input_o\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101000001010000001100110011001101011111010111110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_u[6]~input_o\,
	datab => \ALT_INV_x[6]~input_o\,
	datac => \ALT_INV_s[0]~input_o\,
	datae => \ALT_INV_s[1]~input_o\,
	dataf => \ALT_INV_v[6]~input_o\,
	combout => \Mux1~0_combout\);

-- Location: MLABCELL_X65_Y1_N3
\Mux1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Mux1~1_combout\ = ( \Mux1~0_combout\ & ( (!\Mux7~1_combout\ & (!\Mux7~2_combout\)) # (\Mux7~1_combout\ & ((!\Mux7~2_combout\ & ((\y[6]~input_o\))) # (\Mux7~2_combout\ & (\w[6]~input_o\)))) ) ) # ( !\Mux1~0_combout\ & ( (\Mux7~1_combout\ & 
-- ((!\Mux7~2_combout\ & ((\y[6]~input_o\))) # (\Mux7~2_combout\ & (\w[6]~input_o\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000101000101000000010100010110001001110011011000100111001101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Mux7~1_combout\,
	datab => \ALT_INV_Mux7~2_combout\,
	datac => \ALT_INV_w[6]~input_o\,
	datad => \ALT_INV_y[6]~input_o\,
	dataf => \ALT_INV_Mux1~0_combout\,
	combout => \Mux1~1_combout\);

-- Location: IOIBUF_X64_Y0_N52
\y[7]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_y(7),
	o => \y[7]~input_o\);

-- Location: IOIBUF_X64_Y0_N18
\w[7]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_w(7),
	o => \w[7]~input_o\);

-- Location: IOIBUF_X74_Y0_N75
\v[7]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_v(7),
	o => \v[7]~input_o\);

-- Location: IOIBUF_X66_Y0_N41
\x[7]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_x(7),
	o => \x[7]~input_o\);

-- Location: IOIBUF_X62_Y0_N1
\u[7]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_u(7),
	o => \u[7]~input_o\);

-- Location: MLABCELL_X65_Y1_N21
\Mux0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Mux0~0_combout\ = ( \u[7]~input_o\ & ( (!\s[1]~input_o\ & ((!\s[0]~input_o\) # ((\v[7]~input_o\)))) # (\s[1]~input_o\ & (((\x[7]~input_o\)))) ) ) # ( !\u[7]~input_o\ & ( (!\s[1]~input_o\ & (\s[0]~input_o\ & (\v[7]~input_o\))) # (\s[1]~input_o\ & 
-- (((\x[7]~input_o\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010000110111000001000011011110001100101111111000110010111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_s[0]~input_o\,
	datab => \ALT_INV_s[1]~input_o\,
	datac => \ALT_INV_v[7]~input_o\,
	datad => \ALT_INV_x[7]~input_o\,
	dataf => \ALT_INV_u[7]~input_o\,
	combout => \Mux0~0_combout\);

-- Location: MLABCELL_X65_Y1_N15
\Mux0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Mux0~1_combout\ = ( \Mux0~0_combout\ & ( (!\Mux7~1_combout\ & (!\Mux7~2_combout\)) # (\Mux7~1_combout\ & ((!\Mux7~2_combout\ & (\y[7]~input_o\)) # (\Mux7~2_combout\ & ((\w[7]~input_o\))))) ) ) # ( !\Mux0~0_combout\ & ( (\Mux7~1_combout\ & 
-- ((!\Mux7~2_combout\ & (\y[7]~input_o\)) # (\Mux7~2_combout\ & ((\w[7]~input_o\))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010000010101000001000001010110001100100111011000110010011101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Mux7~1_combout\,
	datab => \ALT_INV_Mux7~2_combout\,
	datac => \ALT_INV_y[7]~input_o\,
	datad => \ALT_INV_w[7]~input_o\,
	dataf => \ALT_INV_Mux0~0_combout\,
	combout => \Mux0~1_combout\);

-- Location: MLABCELL_X47_Y62_N0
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


