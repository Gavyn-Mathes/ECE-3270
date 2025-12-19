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

-- DATE "10/02/2023 11:48:59"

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

ENTITY 	RotatingDisplay IS
    PORT (
	KEY : IN std_logic_vector(4 DOWNTO 0);
	SW : IN std_logic_vector(9 DOWNTO 0);
	HEX0 : OUT std_logic_vector(6 DOWNTO 0);
	HEX1 : OUT std_logic_vector(6 DOWNTO 0);
	HEX2 : OUT std_logic_vector(6 DOWNTO 0);
	HEX3 : OUT std_logic_vector(6 DOWNTO 0);
	HEX4 : OUT std_logic_vector(6 DOWNTO 0)
	);
END RotatingDisplay;

-- Design Ports Information
-- KEY[4]	=>  Location: PIN_G13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[3]	=>  Location: PIN_AF10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[4]	=>  Location: PIN_AD11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[5]	=>  Location: PIN_AD12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[6]	=>  Location: PIN_AE11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[0]	=>  Location: PIN_AE26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[1]	=>  Location: PIN_AE27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[2]	=>  Location: PIN_AE28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[3]	=>  Location: PIN_AG27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[4]	=>  Location: PIN_AF28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[5]	=>  Location: PIN_AG28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[6]	=>  Location: PIN_AH28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[0]	=>  Location: PIN_AJ29,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[1]	=>  Location: PIN_AH29,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[2]	=>  Location: PIN_AH30,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[3]	=>  Location: PIN_AG30,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[4]	=>  Location: PIN_AF29,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[5]	=>  Location: PIN_AF30,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[6]	=>  Location: PIN_AD27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[0]	=>  Location: PIN_AB23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[1]	=>  Location: PIN_AE29,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[2]	=>  Location: PIN_AD29,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[3]	=>  Location: PIN_AC28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[4]	=>  Location: PIN_AD30,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[5]	=>  Location: PIN_AC29,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[6]	=>  Location: PIN_AC30,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[0]	=>  Location: PIN_AD26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[1]	=>  Location: PIN_AC27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[2]	=>  Location: PIN_AD25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[3]	=>  Location: PIN_AC25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[4]	=>  Location: PIN_AB28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[5]	=>  Location: PIN_AB25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[6]	=>  Location: PIN_AB22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX4[0]	=>  Location: PIN_AA24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX4[1]	=>  Location: PIN_Y23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX4[2]	=>  Location: PIN_Y24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX4[3]	=>  Location: PIN_W22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX4[4]	=>  Location: PIN_W24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX4[5]	=>  Location: PIN_V23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX4[6]	=>  Location: PIN_W25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[7]	=>  Location: PIN_AC9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[8]	=>  Location: PIN_AD10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[9]	=>  Location: PIN_AE12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[2]	=>  Location: PIN_AF9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[0]	=>  Location: PIN_AB12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[1]	=>  Location: PIN_AC12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[0]	=>  Location: PIN_AA14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[2]	=>  Location: PIN_W15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[1]	=>  Location: PIN_AA15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[3]	=>  Location: PIN_Y16,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF RotatingDisplay IS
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
SIGNAL ww_HEX0 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX1 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX2 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX3 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX4 : std_logic_vector(6 DOWNTO 0);
SIGNAL \KEY[4]~input_o\ : std_logic;
SIGNAL \SW[3]~input_o\ : std_logic;
SIGNAL \SW[4]~input_o\ : std_logic;
SIGNAL \SW[5]~input_o\ : std_logic;
SIGNAL \SW[6]~input_o\ : std_logic;
SIGNAL \~QUARTUS_CREATED_GND~I_combout\ : std_logic;
SIGNAL \SW[8]~input_o\ : std_logic;
SIGNAL \SW[0]~input_o\ : std_logic;
SIGNAL \SW[9]~input_o\ : std_logic;
SIGNAL \KEY[3]~input_o\ : std_logic;
SIGNAL \KEY[3]~inputCLKENA0_outclk\ : std_logic;
SIGNAL \KEY[1]~input_o\ : std_logic;
SIGNAL \KEY[1]~inputCLKENA0_outclk\ : std_logic;
SIGNAL \dff1|internal_d[0]~feeder_combout\ : std_logic;
SIGNAL \SW[7]~input_o\ : std_logic;
SIGNAL \fiveSM0|Mux2~1_combout\ : std_logic;
SIGNAL \KEY[0]~input_o\ : std_logic;
SIGNAL \KEY[0]~inputCLKENA0_outclk\ : std_logic;
SIGNAL \SW[2]~input_o\ : std_logic;
SIGNAL \KEY[2]~input_o\ : std_logic;
SIGNAL \KEY[2]~inputCLKENA0_outclk\ : std_logic;
SIGNAL \fiveSM0|Mux0~0_combout\ : std_logic;
SIGNAL \fiveSM0|Mux2~0_combout\ : std_logic;
SIGNAL \fiveSM0|Mux0~1_combout\ : std_logic;
SIGNAL \segment0|Mux4~0_combout\ : std_logic;
SIGNAL \SW[1]~input_o\ : std_logic;
SIGNAL \fiveSM0|Mux1~1_combout\ : std_logic;
SIGNAL \fiveSM0|Mux1~0_combout\ : std_logic;
SIGNAL \segment0|Mux3~0_combout\ : std_logic;
SIGNAL \segment0|Mux1~0_combout\ : std_logic;
SIGNAL \fiveSM0|Mux0~2_combout\ : std_logic;
SIGNAL \fiveSM0|Mux0~3_combout\ : std_logic;
SIGNAL \segment0|Mux0~0_combout\ : std_logic;
SIGNAL \fiveSM1|Mux2~0_combout\ : std_logic;
SIGNAL \fiveSM1|Mux2~1_combout\ : std_logic;
SIGNAL \fiveSM1|Mux0~1_combout\ : std_logic;
SIGNAL \fiveSM1|Mux0~0_combout\ : std_logic;
SIGNAL \segment1|Mux4~0_combout\ : std_logic;
SIGNAL \fiveSM1|Mux1~1_combout\ : std_logic;
SIGNAL \fiveSM1|Mux1~0_combout\ : std_logic;
SIGNAL \segment1|Mux3~0_combout\ : std_logic;
SIGNAL \segment1|Mux1~0_combout\ : std_logic;
SIGNAL \fiveSM1|Mux0~2_combout\ : std_logic;
SIGNAL \segment1|Mux0~0_combout\ : std_logic;
SIGNAL \fiveSM2|Mux0~0_combout\ : std_logic;
SIGNAL \fiveSM2|Mux2~1_combout\ : std_logic;
SIGNAL \fiveSM2|Mux2~0_combout\ : std_logic;
SIGNAL \fiveSM2|Mux0~1_combout\ : std_logic;
SIGNAL \segment2|Mux4~0_combout\ : std_logic;
SIGNAL \fiveSM2|Mux1~1_combout\ : std_logic;
SIGNAL \fiveSM2|Mux1~0_combout\ : std_logic;
SIGNAL \segment2|Mux3~0_combout\ : std_logic;
SIGNAL \segment2|Mux1~0_combout\ : std_logic;
SIGNAL \fiveSM2|Mux0~2_combout\ : std_logic;
SIGNAL \segment2|Mux0~0_combout\ : std_logic;
SIGNAL \fiveSM3|Mux0~0_combout\ : std_logic;
SIGNAL \fiveSM3|Mux2~0_combout\ : std_logic;
SIGNAL \fiveSM3|Mux2~1_combout\ : std_logic;
SIGNAL \fiveSM3|Mux0~1_combout\ : std_logic;
SIGNAL \segment3|Mux4~0_combout\ : std_logic;
SIGNAL \fiveSM3|Mux1~1_combout\ : std_logic;
SIGNAL \fiveSM3|Mux1~0_combout\ : std_logic;
SIGNAL \segment3|Mux3~0_combout\ : std_logic;
SIGNAL \segment3|Mux1~0_combout\ : std_logic;
SIGNAL \fiveSM3|Mux0~2_combout\ : std_logic;
SIGNAL \segment3|Mux0~0_combout\ : std_logic;
SIGNAL \fiveSM4|Mux0~1_combout\ : std_logic;
SIGNAL \fiveSM4|Mux0~0_combout\ : std_logic;
SIGNAL \fiveSM4|Mux2~0_combout\ : std_logic;
SIGNAL \fiveSM4|Mux2~1_combout\ : std_logic;
SIGNAL \segment4|Mux4~0_combout\ : std_logic;
SIGNAL \fiveSM4|Mux1~1_combout\ : std_logic;
SIGNAL \fiveSM4|Mux1~0_combout\ : std_logic;
SIGNAL \segment4|Mux3~0_combout\ : std_logic;
SIGNAL \segment4|Mux1~0_combout\ : std_logic;
SIGNAL \fiveSM4|Mux0~2_combout\ : std_logic;
SIGNAL \segment4|Mux0~0_combout\ : std_logic;
SIGNAL \dff3|internal_d\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \dff1|internal_d\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \dff0|internal_d\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \dff2|internal_d\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \ALT_INV_SW[1]~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[0]~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[2]~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[9]~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[8]~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[7]~input_o\ : std_logic;
SIGNAL \fiveSM4|ALT_INV_Mux1~1_combout\ : std_logic;
SIGNAL \fiveSM4|ALT_INV_Mux1~0_combout\ : std_logic;
SIGNAL \fiveSM4|ALT_INV_Mux2~1_combout\ : std_logic;
SIGNAL \fiveSM4|ALT_INV_Mux0~1_combout\ : std_logic;
SIGNAL \fiveSM4|ALT_INV_Mux2~0_combout\ : std_logic;
SIGNAL \fiveSM4|ALT_INV_Mux0~0_combout\ : std_logic;
SIGNAL \fiveSM3|ALT_INV_Mux1~1_combout\ : std_logic;
SIGNAL \fiveSM3|ALT_INV_Mux1~0_combout\ : std_logic;
SIGNAL \fiveSM3|ALT_INV_Mux2~1_combout\ : std_logic;
SIGNAL \fiveSM3|ALT_INV_Mux0~1_combout\ : std_logic;
SIGNAL \fiveSM3|ALT_INV_Mux2~0_combout\ : std_logic;
SIGNAL \fiveSM3|ALT_INV_Mux0~0_combout\ : std_logic;
SIGNAL \fiveSM2|ALT_INV_Mux1~1_combout\ : std_logic;
SIGNAL \fiveSM2|ALT_INV_Mux1~0_combout\ : std_logic;
SIGNAL \fiveSM2|ALT_INV_Mux2~1_combout\ : std_logic;
SIGNAL \fiveSM2|ALT_INV_Mux0~1_combout\ : std_logic;
SIGNAL \fiveSM2|ALT_INV_Mux2~0_combout\ : std_logic;
SIGNAL \fiveSM2|ALT_INV_Mux0~0_combout\ : std_logic;
SIGNAL \fiveSM1|ALT_INV_Mux1~1_combout\ : std_logic;
SIGNAL \fiveSM1|ALT_INV_Mux1~0_combout\ : std_logic;
SIGNAL \fiveSM1|ALT_INV_Mux2~1_combout\ : std_logic;
SIGNAL \fiveSM1|ALT_INV_Mux0~1_combout\ : std_logic;
SIGNAL \fiveSM1|ALT_INV_Mux2~0_combout\ : std_logic;
SIGNAL \fiveSM1|ALT_INV_Mux0~0_combout\ : std_logic;
SIGNAL \fiveSM0|ALT_INV_Mux0~2_combout\ : std_logic;
SIGNAL \fiveSM0|ALT_INV_Mux1~1_combout\ : std_logic;
SIGNAL \dff3|ALT_INV_internal_d\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \dff1|ALT_INV_internal_d\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \fiveSM0|ALT_INV_Mux1~0_combout\ : std_logic;
SIGNAL \dff2|ALT_INV_internal_d\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \dff0|ALT_INV_internal_d\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \fiveSM0|ALT_INV_Mux2~1_combout\ : std_logic;
SIGNAL \fiveSM0|ALT_INV_Mux0~1_combout\ : std_logic;
SIGNAL \fiveSM0|ALT_INV_Mux2~0_combout\ : std_logic;
SIGNAL \fiveSM0|ALT_INV_Mux0~0_combout\ : std_logic;

BEGIN

ww_KEY <= KEY;
ww_SW <= SW;
HEX0 <= ww_HEX0;
HEX1 <= ww_HEX1;
HEX2 <= ww_HEX2;
HEX3 <= ww_HEX3;
HEX4 <= ww_HEX4;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;
\ALT_INV_SW[1]~input_o\ <= NOT \SW[1]~input_o\;
\ALT_INV_SW[0]~input_o\ <= NOT \SW[0]~input_o\;
\ALT_INV_SW[2]~input_o\ <= NOT \SW[2]~input_o\;
\ALT_INV_SW[9]~input_o\ <= NOT \SW[9]~input_o\;
\ALT_INV_SW[8]~input_o\ <= NOT \SW[8]~input_o\;
\ALT_INV_SW[7]~input_o\ <= NOT \SW[7]~input_o\;
\fiveSM4|ALT_INV_Mux1~1_combout\ <= NOT \fiveSM4|Mux1~1_combout\;
\fiveSM4|ALT_INV_Mux1~0_combout\ <= NOT \fiveSM4|Mux1~0_combout\;
\fiveSM4|ALT_INV_Mux2~1_combout\ <= NOT \fiveSM4|Mux2~1_combout\;
\fiveSM4|ALT_INV_Mux0~1_combout\ <= NOT \fiveSM4|Mux0~1_combout\;
\fiveSM4|ALT_INV_Mux2~0_combout\ <= NOT \fiveSM4|Mux2~0_combout\;
\fiveSM4|ALT_INV_Mux0~0_combout\ <= NOT \fiveSM4|Mux0~0_combout\;
\fiveSM3|ALT_INV_Mux1~1_combout\ <= NOT \fiveSM3|Mux1~1_combout\;
\fiveSM3|ALT_INV_Mux1~0_combout\ <= NOT \fiveSM3|Mux1~0_combout\;
\fiveSM3|ALT_INV_Mux2~1_combout\ <= NOT \fiveSM3|Mux2~1_combout\;
\fiveSM3|ALT_INV_Mux0~1_combout\ <= NOT \fiveSM3|Mux0~1_combout\;
\fiveSM3|ALT_INV_Mux2~0_combout\ <= NOT \fiveSM3|Mux2~0_combout\;
\fiveSM3|ALT_INV_Mux0~0_combout\ <= NOT \fiveSM3|Mux0~0_combout\;
\fiveSM2|ALT_INV_Mux1~1_combout\ <= NOT \fiveSM2|Mux1~1_combout\;
\fiveSM2|ALT_INV_Mux1~0_combout\ <= NOT \fiveSM2|Mux1~0_combout\;
\fiveSM2|ALT_INV_Mux2~1_combout\ <= NOT \fiveSM2|Mux2~1_combout\;
\fiveSM2|ALT_INV_Mux0~1_combout\ <= NOT \fiveSM2|Mux0~1_combout\;
\fiveSM2|ALT_INV_Mux2~0_combout\ <= NOT \fiveSM2|Mux2~0_combout\;
\fiveSM2|ALT_INV_Mux0~0_combout\ <= NOT \fiveSM2|Mux0~0_combout\;
\fiveSM1|ALT_INV_Mux1~1_combout\ <= NOT \fiveSM1|Mux1~1_combout\;
\fiveSM1|ALT_INV_Mux1~0_combout\ <= NOT \fiveSM1|Mux1~0_combout\;
\fiveSM1|ALT_INV_Mux2~1_combout\ <= NOT \fiveSM1|Mux2~1_combout\;
\fiveSM1|ALT_INV_Mux0~1_combout\ <= NOT \fiveSM1|Mux0~1_combout\;
\fiveSM1|ALT_INV_Mux2~0_combout\ <= NOT \fiveSM1|Mux2~0_combout\;
\fiveSM1|ALT_INV_Mux0~0_combout\ <= NOT \fiveSM1|Mux0~0_combout\;
\fiveSM0|ALT_INV_Mux0~2_combout\ <= NOT \fiveSM0|Mux0~2_combout\;
\fiveSM0|ALT_INV_Mux1~1_combout\ <= NOT \fiveSM0|Mux1~1_combout\;
\dff3|ALT_INV_internal_d\(1) <= NOT \dff3|internal_d\(1);
\dff1|ALT_INV_internal_d\(1) <= NOT \dff1|internal_d\(1);
\fiveSM0|ALT_INV_Mux1~0_combout\ <= NOT \fiveSM0|Mux1~0_combout\;
\dff2|ALT_INV_internal_d\(1) <= NOT \dff2|internal_d\(1);
\dff0|ALT_INV_internal_d\(1) <= NOT \dff0|internal_d\(1);
\fiveSM0|ALT_INV_Mux2~1_combout\ <= NOT \fiveSM0|Mux2~1_combout\;
\dff3|ALT_INV_internal_d\(0) <= NOT \dff3|internal_d\(0);
\dff1|ALT_INV_internal_d\(0) <= NOT \dff1|internal_d\(0);
\fiveSM0|ALT_INV_Mux0~1_combout\ <= NOT \fiveSM0|Mux0~1_combout\;
\dff3|ALT_INV_internal_d\(2) <= NOT \dff3|internal_d\(2);
\dff1|ALT_INV_internal_d\(2) <= NOT \dff1|internal_d\(2);
\fiveSM0|ALT_INV_Mux2~0_combout\ <= NOT \fiveSM0|Mux2~0_combout\;
\dff2|ALT_INV_internal_d\(0) <= NOT \dff2|internal_d\(0);
\dff0|ALT_INV_internal_d\(0) <= NOT \dff0|internal_d\(0);
\fiveSM0|ALT_INV_Mux0~0_combout\ <= NOT \fiveSM0|Mux0~0_combout\;
\dff2|ALT_INV_internal_d\(2) <= NOT \dff2|internal_d\(2);
\dff0|ALT_INV_internal_d\(2) <= NOT \dff0|internal_d\(2);

-- Location: IOOBUF_X89_Y8_N39
\HEX0[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \segment0|Mux4~0_combout\,
	devoe => ww_devoe,
	o => ww_HEX0(0));

-- Location: IOOBUF_X89_Y11_N79
\HEX0[1]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \segment0|Mux3~0_combout\,
	devoe => ww_devoe,
	o => ww_HEX0(1));

-- Location: IOOBUF_X89_Y11_N96
\HEX0[2]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \segment0|Mux3~0_combout\,
	devoe => ww_devoe,
	o => ww_HEX0(2));

-- Location: IOOBUF_X89_Y4_N79
\HEX0[3]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \segment0|Mux1~0_combout\,
	devoe => ww_devoe,
	o => ww_HEX0(3));

-- Location: IOOBUF_X89_Y13_N56
\HEX0[4]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \fiveSM0|Mux0~3_combout\,
	devoe => ww_devoe,
	o => ww_HEX0(4));

-- Location: IOOBUF_X89_Y13_N39
\HEX0[5]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \fiveSM0|Mux0~3_combout\,
	devoe => ww_devoe,
	o => ww_HEX0(5));

-- Location: IOOBUF_X89_Y4_N96
\HEX0[6]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \segment0|Mux0~0_combout\,
	devoe => ww_devoe,
	o => ww_HEX0(6));

-- Location: IOOBUF_X89_Y6_N39
\HEX1[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \segment1|Mux4~0_combout\,
	devoe => ww_devoe,
	o => ww_HEX1(0));

-- Location: IOOBUF_X89_Y6_N56
\HEX1[1]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \segment1|Mux3~0_combout\,
	devoe => ww_devoe,
	o => ww_HEX1(1));

-- Location: IOOBUF_X89_Y16_N39
\HEX1[2]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \segment1|Mux3~0_combout\,
	devoe => ww_devoe,
	o => ww_HEX1(2));

-- Location: IOOBUF_X89_Y16_N56
\HEX1[3]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \segment1|Mux1~0_combout\,
	devoe => ww_devoe,
	o => ww_HEX1(3));

-- Location: IOOBUF_X89_Y15_N39
\HEX1[4]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \fiveSM1|Mux0~2_combout\,
	devoe => ww_devoe,
	o => ww_HEX1(4));

-- Location: IOOBUF_X89_Y15_N56
\HEX1[5]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \fiveSM1|Mux0~2_combout\,
	devoe => ww_devoe,
	o => ww_HEX1(5));

-- Location: IOOBUF_X89_Y8_N56
\HEX1[6]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \segment1|Mux0~0_combout\,
	devoe => ww_devoe,
	o => ww_HEX1(6));

-- Location: IOOBUF_X89_Y9_N22
\HEX2[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \segment2|Mux4~0_combout\,
	devoe => ww_devoe,
	o => ww_HEX2(0));

-- Location: IOOBUF_X89_Y23_N39
\HEX2[1]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \segment2|Mux3~0_combout\,
	devoe => ww_devoe,
	o => ww_HEX2(1));

-- Location: IOOBUF_X89_Y23_N56
\HEX2[2]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \segment2|Mux3~0_combout\,
	devoe => ww_devoe,
	o => ww_HEX2(2));

-- Location: IOOBUF_X89_Y20_N79
\HEX2[3]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \segment2|Mux1~0_combout\,
	devoe => ww_devoe,
	o => ww_HEX2(3));

-- Location: IOOBUF_X89_Y25_N39
\HEX2[4]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \fiveSM2|Mux0~2_combout\,
	devoe => ww_devoe,
	o => ww_HEX2(4));

-- Location: IOOBUF_X89_Y20_N96
\HEX2[5]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \fiveSM2|Mux0~2_combout\,
	devoe => ww_devoe,
	o => ww_HEX2(5));

-- Location: IOOBUF_X89_Y25_N56
\HEX2[6]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \segment2|Mux0~0_combout\,
	devoe => ww_devoe,
	o => ww_HEX2(6));

-- Location: IOOBUF_X89_Y16_N5
\HEX3[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \segment3|Mux4~0_combout\,
	devoe => ww_devoe,
	o => ww_HEX3(0));

-- Location: IOOBUF_X89_Y16_N22
\HEX3[1]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \segment3|Mux3~0_combout\,
	devoe => ww_devoe,
	o => ww_HEX3(1));

-- Location: IOOBUF_X89_Y4_N45
\HEX3[2]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \segment3|Mux3~0_combout\,
	devoe => ww_devoe,
	o => ww_HEX3(2));

-- Location: IOOBUF_X89_Y4_N62
\HEX3[3]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \segment3|Mux1~0_combout\,
	devoe => ww_devoe,
	o => ww_HEX3(3));

-- Location: IOOBUF_X89_Y21_N39
\HEX3[4]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \fiveSM3|Mux0~2_combout\,
	devoe => ww_devoe,
	o => ww_HEX3(4));

-- Location: IOOBUF_X89_Y11_N62
\HEX3[5]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \fiveSM3|Mux0~2_combout\,
	devoe => ww_devoe,
	o => ww_HEX3(5));

-- Location: IOOBUF_X89_Y9_N5
\HEX3[6]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \segment3|Mux0~0_combout\,
	devoe => ww_devoe,
	o => ww_HEX3(6));

-- Location: IOOBUF_X89_Y11_N45
\HEX4[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \segment4|Mux4~0_combout\,
	devoe => ww_devoe,
	o => ww_HEX4(0));

-- Location: IOOBUF_X89_Y13_N5
\HEX4[1]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \segment4|Mux3~0_combout\,
	devoe => ww_devoe,
	o => ww_HEX4(1));

-- Location: IOOBUF_X89_Y13_N22
\HEX4[2]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \segment4|Mux3~0_combout\,
	devoe => ww_devoe,
	o => ww_HEX4(2));

-- Location: IOOBUF_X89_Y8_N22
\HEX4[3]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \segment4|Mux1~0_combout\,
	devoe => ww_devoe,
	o => ww_HEX4(3));

-- Location: IOOBUF_X89_Y15_N22
\HEX4[4]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \fiveSM4|Mux0~2_combout\,
	devoe => ww_devoe,
	o => ww_HEX4(4));

-- Location: IOOBUF_X89_Y15_N5
\HEX4[5]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \fiveSM4|Mux0~2_combout\,
	devoe => ww_devoe,
	o => ww_HEX4(5));

-- Location: IOOBUF_X89_Y20_N45
\HEX4[6]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \segment4|Mux0~0_combout\,
	devoe => ww_devoe,
	o => ww_HEX4(6));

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

-- Location: CLKCTRL_G7
\KEY[3]~inputCLKENA0\ : cyclonev_clkena
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	disable_mode => "low",
	ena_register_mode => "always enabled",
	ena_register_power_up => "high",
	test_syn => "high")
-- pragma translate_on
PORT MAP (
	inclk => \KEY[3]~input_o\,
	outclk => \KEY[3]~inputCLKENA0_outclk\);

-- Location: FF_X83_Y9_N44
\dff3|internal_d[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \KEY[3]~inputCLKENA0_outclk\,
	asdata => \SW[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dff3|internal_d\(0));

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

-- Location: CLKCTRL_G5
\KEY[1]~inputCLKENA0\ : cyclonev_clkena
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	disable_mode => "low",
	ena_register_mode => "always enabled",
	ena_register_power_up => "high",
	test_syn => "high")
-- pragma translate_on
PORT MAP (
	inclk => \KEY[1]~input_o\,
	outclk => \KEY[1]~inputCLKENA0_outclk\);

-- Location: MLABCELL_X84_Y10_N6
\dff1|internal_d[0]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \dff1|internal_d[0]~feeder_combout\ = ( \SW[0]~input_o\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_SW[0]~input_o\,
	combout => \dff1|internal_d[0]~feeder_combout\);

-- Location: FF_X84_Y10_N8
\dff1|internal_d[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \KEY[1]~inputCLKENA0_outclk\,
	d => \dff1|internal_d[0]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dff1|internal_d\(0));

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

-- Location: LABCELL_X83_Y9_N18
\fiveSM0|Mux2~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM0|Mux2~1_combout\ = ( \dff1|internal_d\(0) & ( !\SW[7]~input_o\ & ( (!\SW[8]~input_o\ & ((!\SW[9]~input_o\ & (\SW[0]~input_o\)) # (\SW[9]~input_o\ & ((\dff3|internal_d\(0)))))) # (\SW[8]~input_o\ & (((!\SW[9]~input_o\)))) ) ) ) # ( 
-- !\dff1|internal_d\(0) & ( !\SW[7]~input_o\ & ( (!\SW[8]~input_o\ & ((!\SW[9]~input_o\ & (\SW[0]~input_o\)) # (\SW[9]~input_o\ & ((\dff3|internal_d\(0)))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010000000101010011100000111101000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[8]~input_o\,
	datab => \ALT_INV_SW[0]~input_o\,
	datac => \ALT_INV_SW[9]~input_o\,
	datad => \dff3|ALT_INV_internal_d\(0),
	datae => \dff1|ALT_INV_internal_d\(0),
	dataf => \ALT_INV_SW[7]~input_o\,
	combout => \fiveSM0|Mux2~1_combout\);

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

-- Location: CLKCTRL_G4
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

-- Location: FF_X83_Y11_N2
\dff0|internal_d[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \KEY[0]~inputCLKENA0_outclk\,
	asdata => \SW[2]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dff0|internal_d\(2));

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

-- Location: CLKCTRL_G6
\KEY[2]~inputCLKENA0\ : cyclonev_clkena
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	disable_mode => "low",
	ena_register_mode => "always enabled",
	ena_register_power_up => "high",
	test_syn => "high")
-- pragma translate_on
PORT MAP (
	inclk => \KEY[2]~input_o\,
	outclk => \KEY[2]~inputCLKENA0_outclk\);

-- Location: FF_X84_Y11_N44
\dff2|internal_d[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \KEY[2]~inputCLKENA0_outclk\,
	asdata => \SW[2]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dff2|internal_d\(2));

-- Location: MLABCELL_X84_Y11_N21
\fiveSM0|Mux0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM0|Mux0~0_combout\ = ( \dff2|internal_d\(2) & ( (!\SW[9]~input_o\ & (\SW[7]~input_o\ & ((\dff0|internal_d\(2)) # (\SW[8]~input_o\)))) ) ) # ( !\dff2|internal_d\(2) & ( (!\SW[8]~input_o\ & (!\SW[9]~input_o\ & (\dff0|internal_d\(2) & 
-- \SW[7]~input_o\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001000000000000000100000000000010011000000000001001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[8]~input_o\,
	datab => \ALT_INV_SW[9]~input_o\,
	datac => \dff0|ALT_INV_internal_d\(2),
	datad => \ALT_INV_SW[7]~input_o\,
	dataf => \dff2|ALT_INV_internal_d\(2),
	combout => \fiveSM0|Mux0~0_combout\);

-- Location: FF_X83_Y9_N32
\dff2|internal_d[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \KEY[2]~inputCLKENA0_outclk\,
	asdata => \SW[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dff2|internal_d\(0));

-- Location: FF_X83_Y11_N11
\dff0|internal_d[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \KEY[0]~inputCLKENA0_outclk\,
	asdata => \SW[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dff0|internal_d\(0));

-- Location: LABCELL_X83_Y9_N6
\fiveSM0|Mux2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM0|Mux2~0_combout\ = ( !\SW[9]~input_o\ & ( (\SW[7]~input_o\ & ((!\SW[8]~input_o\ & ((\dff0|internal_d\(0)))) # (\SW[8]~input_o\ & (\dff2|internal_d\(0))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000011011000000000001101100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[8]~input_o\,
	datab => \dff2|ALT_INV_internal_d\(0),
	datac => \dff0|ALT_INV_internal_d\(0),
	datad => \ALT_INV_SW[7]~input_o\,
	dataf => \ALT_INV_SW[9]~input_o\,
	combout => \fiveSM0|Mux2~0_combout\);

-- Location: FF_X84_Y10_N2
\dff3|internal_d[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \KEY[3]~inputCLKENA0_outclk\,
	asdata => \SW[2]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dff3|internal_d\(2));

-- Location: FF_X84_Y11_N59
\dff1|internal_d[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \KEY[1]~inputCLKENA0_outclk\,
	asdata => \SW[2]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dff1|internal_d\(2));

-- Location: MLABCELL_X84_Y11_N54
\fiveSM0|Mux0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM0|Mux0~1_combout\ = ( \dff1|internal_d\(2) & ( \SW[2]~input_o\ & ( (!\SW[7]~input_o\ & ((!\SW[9]~input_o\) # ((!\SW[8]~input_o\ & \dff3|internal_d\(2))))) ) ) ) # ( !\dff1|internal_d\(2) & ( \SW[2]~input_o\ & ( (!\SW[8]~input_o\ & (!\SW[7]~input_o\ 
-- & ((!\SW[9]~input_o\) # (\dff3|internal_d\(2))))) ) ) ) # ( \dff1|internal_d\(2) & ( !\SW[2]~input_o\ & ( (!\SW[7]~input_o\ & ((!\SW[8]~input_o\ & (\SW[9]~input_o\ & \dff3|internal_d\(2))) # (\SW[8]~input_o\ & (!\SW[9]~input_o\)))) ) ) ) # ( 
-- !\dff1|internal_d\(2) & ( !\SW[2]~input_o\ & ( (!\SW[8]~input_o\ & (\SW[9]~input_o\ & (!\SW[7]~input_o\ & \dff3|internal_d\(2)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000100000010000000110000010000000101000001100000011100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[8]~input_o\,
	datab => \ALT_INV_SW[9]~input_o\,
	datac => \ALT_INV_SW[7]~input_o\,
	datad => \dff3|ALT_INV_internal_d\(2),
	datae => \dff1|ALT_INV_internal_d\(2),
	dataf => \ALT_INV_SW[2]~input_o\,
	combout => \fiveSM0|Mux0~1_combout\);

-- Location: MLABCELL_X84_Y9_N30
\segment0|Mux4~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment0|Mux4~0_combout\ = ( \fiveSM0|Mux2~0_combout\ & ( \fiveSM0|Mux0~1_combout\ ) ) # ( !\fiveSM0|Mux2~0_combout\ & ( \fiveSM0|Mux0~1_combout\ ) ) # ( \fiveSM0|Mux2~0_combout\ & ( !\fiveSM0|Mux0~1_combout\ & ( \fiveSM0|Mux0~0_combout\ ) ) ) # ( 
-- !\fiveSM0|Mux2~0_combout\ & ( !\fiveSM0|Mux0~1_combout\ & ( (!\fiveSM0|Mux2~1_combout\) # (\fiveSM0|Mux0~0_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110011111111000000001111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \fiveSM0|ALT_INV_Mux2~1_combout\,
	datad => \fiveSM0|ALT_INV_Mux0~0_combout\,
	datae => \fiveSM0|ALT_INV_Mux2~0_combout\,
	dataf => \fiveSM0|ALT_INV_Mux0~1_combout\,
	combout => \segment0|Mux4~0_combout\);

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

-- Location: FF_X84_Y10_N44
\dff1|internal_d[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \KEY[1]~inputCLKENA0_outclk\,
	asdata => \SW[1]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dff1|internal_d\(1));

-- Location: FF_X84_Y10_N50
\dff3|internal_d[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \KEY[3]~inputCLKENA0_outclk\,
	asdata => \SW[1]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dff3|internal_d\(1));

-- Location: LABCELL_X83_Y9_N0
\fiveSM0|Mux1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM0|Mux1~1_combout\ = ( \dff3|internal_d\(1) & ( \SW[8]~input_o\ & ( (!\SW[7]~input_o\ & (!\SW[9]~input_o\ & \dff1|internal_d\(1))) ) ) ) # ( !\dff3|internal_d\(1) & ( \SW[8]~input_o\ & ( (!\SW[7]~input_o\ & (!\SW[9]~input_o\ & \dff1|internal_d\(1))) 
-- ) ) ) # ( \dff3|internal_d\(1) & ( !\SW[8]~input_o\ & ( (!\SW[7]~input_o\ & ((\SW[9]~input_o\) # (\SW[1]~input_o\))) ) ) ) # ( !\dff3|internal_d\(1) & ( !\SW[8]~input_o\ & ( (\SW[1]~input_o\ & (!\SW[7]~input_o\ & !\SW[9]~input_o\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100000001000000010011000100110000000000110000000000000011000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[1]~input_o\,
	datab => \ALT_INV_SW[7]~input_o\,
	datac => \ALT_INV_SW[9]~input_o\,
	datad => \dff1|ALT_INV_internal_d\(1),
	datae => \dff3|ALT_INV_internal_d\(1),
	dataf => \ALT_INV_SW[8]~input_o\,
	combout => \fiveSM0|Mux1~1_combout\);

-- Location: FF_X83_Y11_N47
\dff0|internal_d[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \KEY[0]~inputCLKENA0_outclk\,
	asdata => \SW[1]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dff0|internal_d\(1));

-- Location: FF_X83_Y11_N20
\dff2|internal_d[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \KEY[2]~inputCLKENA0_outclk\,
	asdata => \SW[1]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dff2|internal_d\(1));

-- Location: LABCELL_X83_Y9_N27
\fiveSM0|Mux1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM0|Mux1~0_combout\ = ( \dff2|internal_d\(1) & ( (\SW[7]~input_o\ & (!\SW[9]~input_o\ & ((\dff0|internal_d\(1)) # (\SW[8]~input_o\)))) ) ) # ( !\dff2|internal_d\(1) & ( (!\SW[8]~input_o\ & (\SW[7]~input_o\ & (\dff0|internal_d\(1) & 
-- !\SW[9]~input_o\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001000000000000000100000000000010011000000000001001100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[8]~input_o\,
	datab => \ALT_INV_SW[7]~input_o\,
	datac => \dff0|ALT_INV_internal_d\(1),
	datad => \ALT_INV_SW[9]~input_o\,
	dataf => \dff2|ALT_INV_internal_d\(1),
	combout => \fiveSM0|Mux1~0_combout\);

-- Location: MLABCELL_X84_Y9_N6
\segment0|Mux3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment0|Mux3~0_combout\ = ( \fiveSM0|Mux1~0_combout\ & ( \fiveSM0|Mux0~0_combout\ ) ) # ( !\fiveSM0|Mux1~0_combout\ & ( \fiveSM0|Mux0~0_combout\ ) ) # ( \fiveSM0|Mux1~0_combout\ & ( !\fiveSM0|Mux0~0_combout\ & ( ((!\fiveSM0|Mux2~0_combout\ & 
-- !\fiveSM0|Mux2~1_combout\)) # (\fiveSM0|Mux0~1_combout\) ) ) ) # ( !\fiveSM0|Mux1~0_combout\ & ( !\fiveSM0|Mux0~0_combout\ & ( (!\fiveSM0|Mux1~1_combout\ $ (((!\fiveSM0|Mux2~0_combout\ & !\fiveSM0|Mux2~1_combout\)))) # (\fiveSM0|Mux0~1_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0111110111011101111101010101010111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fiveSM0|ALT_INV_Mux0~1_combout\,
	datab => \fiveSM0|ALT_INV_Mux1~1_combout\,
	datac => \fiveSM0|ALT_INV_Mux2~0_combout\,
	datad => \fiveSM0|ALT_INV_Mux2~1_combout\,
	datae => \fiveSM0|ALT_INV_Mux1~0_combout\,
	dataf => \fiveSM0|ALT_INV_Mux0~0_combout\,
	combout => \segment0|Mux3~0_combout\);

-- Location: MLABCELL_X84_Y9_N42
\segment0|Mux1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment0|Mux1~0_combout\ = ( \fiveSM0|Mux1~0_combout\ & ( \fiveSM0|Mux0~0_combout\ ) ) # ( !\fiveSM0|Mux1~0_combout\ & ( \fiveSM0|Mux0~0_combout\ ) ) # ( \fiveSM0|Mux1~0_combout\ & ( !\fiveSM0|Mux0~0_combout\ & ( \fiveSM0|Mux0~1_combout\ ) ) ) # ( 
-- !\fiveSM0|Mux1~0_combout\ & ( !\fiveSM0|Mux0~0_combout\ & ( ((!\fiveSM0|Mux1~1_combout\ & (!\fiveSM0|Mux2~0_combout\ & !\fiveSM0|Mux2~1_combout\))) # (\fiveSM0|Mux0~1_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1101010101010101010101010101010111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fiveSM0|ALT_INV_Mux0~1_combout\,
	datab => \fiveSM0|ALT_INV_Mux1~1_combout\,
	datac => \fiveSM0|ALT_INV_Mux2~0_combout\,
	datad => \fiveSM0|ALT_INV_Mux2~1_combout\,
	datae => \fiveSM0|ALT_INV_Mux1~0_combout\,
	dataf => \fiveSM0|ALT_INV_Mux0~0_combout\,
	combout => \segment0|Mux1~0_combout\);

-- Location: MLABCELL_X84_Y11_N3
\fiveSM0|Mux0~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM0|Mux0~2_combout\ = (!\SW[9]~input_o\ & \SW[7]~input_o\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011110000000000001111000000000000111100000000000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_SW[9]~input_o\,
	datad => \ALT_INV_SW[7]~input_o\,
	combout => \fiveSM0|Mux0~2_combout\);

-- Location: MLABCELL_X84_Y11_N0
\fiveSM0|Mux0~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM0|Mux0~3_combout\ = ( \dff2|internal_d\(2) & ( ((\fiveSM0|Mux0~2_combout\ & ((\dff0|internal_d\(2)) # (\SW[8]~input_o\)))) # (\fiveSM0|Mux0~1_combout\) ) ) # ( !\dff2|internal_d\(2) & ( ((!\SW[8]~input_o\ & (\dff0|internal_d\(2) & 
-- \fiveSM0|Mux0~2_combout\))) # (\fiveSM0|Mux0~1_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001011111111000000101111111100000111111111110000011111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[8]~input_o\,
	datab => \dff0|ALT_INV_internal_d\(2),
	datac => \fiveSM0|ALT_INV_Mux0~2_combout\,
	datad => \fiveSM0|ALT_INV_Mux0~1_combout\,
	dataf => \dff2|ALT_INV_internal_d\(2),
	combout => \fiveSM0|Mux0~3_combout\);

-- Location: MLABCELL_X84_Y9_N51
\segment0|Mux0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment0|Mux0~0_combout\ = ( \fiveSM0|Mux1~0_combout\ & ( \fiveSM0|Mux0~1_combout\ ) ) # ( !\fiveSM0|Mux1~0_combout\ & ( \fiveSM0|Mux0~1_combout\ ) ) # ( \fiveSM0|Mux1~0_combout\ & ( !\fiveSM0|Mux0~1_combout\ ) ) # ( !\fiveSM0|Mux1~0_combout\ & ( 
-- !\fiveSM0|Mux0~1_combout\ & ( (\fiveSM0|Mux1~1_combout\) # (\fiveSM0|Mux0~0_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011111100111111111111111111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \fiveSM0|ALT_INV_Mux0~0_combout\,
	datac => \fiveSM0|ALT_INV_Mux1~1_combout\,
	datae => \fiveSM0|ALT_INV_Mux1~0_combout\,
	dataf => \fiveSM0|ALT_INV_Mux0~1_combout\,
	combout => \segment0|Mux0~0_combout\);

-- Location: LABCELL_X83_Y9_N24
\fiveSM1|Mux2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM1|Mux2~0_combout\ = ( \dff3|internal_d\(0) & ( (\SW[7]~input_o\ & (!\SW[9]~input_o\ & ((\dff1|internal_d\(0)) # (\SW[8]~input_o\)))) ) ) # ( !\dff3|internal_d\(0) & ( (!\SW[8]~input_o\ & (\SW[7]~input_o\ & (!\SW[9]~input_o\ & 
-- \dff1|internal_d\(0)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000100000000000000010000000010000001100000001000000110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[8]~input_o\,
	datab => \ALT_INV_SW[7]~input_o\,
	datac => \ALT_INV_SW[9]~input_o\,
	datad => \dff1|ALT_INV_internal_d\(0),
	dataf => \dff3|ALT_INV_internal_d\(0),
	combout => \fiveSM1|Mux2~0_combout\);

-- Location: LABCELL_X83_Y9_N36
\fiveSM1|Mux2~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM1|Mux2~1_combout\ = ( \dff0|internal_d\(0) & ( \dff2|internal_d\(0) & ( (!\SW[7]~input_o\ & ((!\SW[9]~input_o\) # ((!\SW[8]~input_o\ & \SW[0]~input_o\)))) ) ) ) # ( !\dff0|internal_d\(0) & ( \dff2|internal_d\(0) & ( (!\SW[7]~input_o\ & 
-- ((!\SW[8]~input_o\ & (\SW[9]~input_o\ & \SW[0]~input_o\)) # (\SW[8]~input_o\ & (!\SW[9]~input_o\)))) ) ) ) # ( \dff0|internal_d\(0) & ( !\dff2|internal_d\(0) & ( (!\SW[8]~input_o\ & (!\SW[7]~input_o\ & ((!\SW[9]~input_o\) # (\SW[0]~input_o\)))) ) ) ) # ( 
-- !\dff0|internal_d\(0) & ( !\dff2|internal_d\(0) & ( (!\SW[8]~input_o\ & (!\SW[7]~input_o\ & (\SW[9]~input_o\ & \SW[0]~input_o\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001000100000001000100001000000010010001100000011001000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[8]~input_o\,
	datab => \ALT_INV_SW[7]~input_o\,
	datac => \ALT_INV_SW[9]~input_o\,
	datad => \ALT_INV_SW[0]~input_o\,
	datae => \dff0|ALT_INV_internal_d\(0),
	dataf => \dff2|ALT_INV_internal_d\(0),
	combout => \fiveSM1|Mux2~1_combout\);

-- Location: MLABCELL_X84_Y11_N12
\fiveSM1|Mux0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM1|Mux0~1_combout\ = ( \SW[8]~input_o\ & ( \dff2|internal_d\(2) & ( (!\SW[9]~input_o\ & !\SW[7]~input_o\) ) ) ) # ( !\SW[8]~input_o\ & ( \dff2|internal_d\(2) & ( (!\SW[7]~input_o\ & ((!\SW[9]~input_o\ & ((\dff0|internal_d\(2)))) # (\SW[9]~input_o\ & 
-- (\SW[2]~input_o\)))) ) ) ) # ( !\SW[8]~input_o\ & ( !\dff2|internal_d\(2) & ( (!\SW[7]~input_o\ & ((!\SW[9]~input_o\ & ((\dff0|internal_d\(2)))) # (\SW[9]~input_o\ & (\SW[2]~input_o\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000011010000000000000000000000010000110100001100000011000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[2]~input_o\,
	datab => \ALT_INV_SW[9]~input_o\,
	datac => \ALT_INV_SW[7]~input_o\,
	datad => \dff0|ALT_INV_internal_d\(2),
	datae => \ALT_INV_SW[8]~input_o\,
	dataf => \dff2|ALT_INV_internal_d\(2),
	combout => \fiveSM1|Mux0~1_combout\);

-- Location: MLABCELL_X84_Y11_N9
\fiveSM1|Mux0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM1|Mux0~0_combout\ = ( !\SW[9]~input_o\ & ( (\SW[7]~input_o\ & ((!\SW[8]~input_o\ & (\dff1|internal_d\(2))) # (\SW[8]~input_o\ & ((\dff3|internal_d\(2)))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000100111000000000010011100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[8]~input_o\,
	datab => \dff1|ALT_INV_internal_d\(2),
	datac => \dff3|ALT_INV_internal_d\(2),
	datad => \ALT_INV_SW[7]~input_o\,
	dataf => \ALT_INV_SW[9]~input_o\,
	combout => \fiveSM1|Mux0~0_combout\);

-- Location: MLABCELL_X84_Y9_N24
\segment1|Mux4~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment1|Mux4~0_combout\ = ( \fiveSM1|Mux0~1_combout\ & ( \fiveSM1|Mux0~0_combout\ ) ) # ( !\fiveSM1|Mux0~1_combout\ & ( \fiveSM1|Mux0~0_combout\ ) ) # ( \fiveSM1|Mux0~1_combout\ & ( !\fiveSM1|Mux0~0_combout\ ) ) # ( !\fiveSM1|Mux0~1_combout\ & ( 
-- !\fiveSM1|Mux0~0_combout\ & ( (!\fiveSM1|Mux2~0_combout\ & !\fiveSM1|Mux2~1_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100000011000000111111111111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \fiveSM1|ALT_INV_Mux2~0_combout\,
	datac => \fiveSM1|ALT_INV_Mux2~1_combout\,
	datae => \fiveSM1|ALT_INV_Mux0~1_combout\,
	dataf => \fiveSM1|ALT_INV_Mux0~0_combout\,
	combout => \segment1|Mux4~0_combout\);

-- Location: LABCELL_X83_Y9_N48
\fiveSM1|Mux1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM1|Mux1~1_combout\ = ( \SW[1]~input_o\ & ( \dff2|internal_d\(1) & ( (!\SW[7]~input_o\ & ((!\SW[8]~input_o\ & ((\dff0|internal_d\(1)) # (\SW[9]~input_o\))) # (\SW[8]~input_o\ & (!\SW[9]~input_o\)))) ) ) ) # ( !\SW[1]~input_o\ & ( \dff2|internal_d\(1) 
-- & ( (!\SW[7]~input_o\ & (!\SW[9]~input_o\ & ((\dff0|internal_d\(1)) # (\SW[8]~input_o\)))) ) ) ) # ( \SW[1]~input_o\ & ( !\dff2|internal_d\(1) & ( (!\SW[8]~input_o\ & (!\SW[7]~input_o\ & ((\dff0|internal_d\(1)) # (\SW[9]~input_o\)))) ) ) ) # ( 
-- !\SW[1]~input_o\ & ( !\dff2|internal_d\(1) & ( (!\SW[8]~input_o\ & (!\SW[7]~input_o\ & (!\SW[9]~input_o\ & \dff0|internal_d\(1)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000010000000000010001000100001000000110000000100100011001000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[8]~input_o\,
	datab => \ALT_INV_SW[7]~input_o\,
	datac => \ALT_INV_SW[9]~input_o\,
	datad => \dff0|ALT_INV_internal_d\(1),
	datae => \ALT_INV_SW[1]~input_o\,
	dataf => \dff2|ALT_INV_internal_d\(1),
	combout => \fiveSM1|Mux1~1_combout\);

-- Location: LABCELL_X83_Y9_N12
\fiveSM1|Mux1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM1|Mux1~0_combout\ = ( \dff1|internal_d\(1) & ( (\SW[7]~input_o\ & (!\SW[9]~input_o\ & ((!\SW[8]~input_o\) # (\dff3|internal_d\(1))))) ) ) # ( !\dff1|internal_d\(1) & ( (\SW[8]~input_o\ & (\SW[7]~input_o\ & (\dff3|internal_d\(1) & 
-- !\SW[9]~input_o\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000100000000000000010000000000100011000000000010001100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[8]~input_o\,
	datab => \ALT_INV_SW[7]~input_o\,
	datac => \dff3|ALT_INV_internal_d\(1),
	datad => \ALT_INV_SW[9]~input_o\,
	dataf => \dff1|ALT_INV_internal_d\(1),
	combout => \fiveSM1|Mux1~0_combout\);

-- Location: MLABCELL_X84_Y9_N0
\segment1|Mux3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment1|Mux3~0_combout\ = ( \fiveSM1|Mux1~0_combout\ & ( \fiveSM1|Mux0~0_combout\ ) ) # ( !\fiveSM1|Mux1~0_combout\ & ( \fiveSM1|Mux0~0_combout\ ) ) # ( \fiveSM1|Mux1~0_combout\ & ( !\fiveSM1|Mux0~0_combout\ & ( ((!\fiveSM1|Mux2~1_combout\ & 
-- !\fiveSM1|Mux2~0_combout\)) # (\fiveSM1|Mux0~1_combout\) ) ) ) # ( !\fiveSM1|Mux1~0_combout\ & ( !\fiveSM1|Mux0~0_combout\ & ( (!\fiveSM1|Mux1~1_combout\ $ (((!\fiveSM1|Mux2~1_combout\ & !\fiveSM1|Mux2~0_combout\)))) # (\fiveSM1|Mux0~1_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0111110111011101111101010101010111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fiveSM1|ALT_INV_Mux0~1_combout\,
	datab => \fiveSM1|ALT_INV_Mux1~1_combout\,
	datac => \fiveSM1|ALT_INV_Mux2~1_combout\,
	datad => \fiveSM1|ALT_INV_Mux2~0_combout\,
	datae => \fiveSM1|ALT_INV_Mux1~0_combout\,
	dataf => \fiveSM1|ALT_INV_Mux0~0_combout\,
	combout => \segment1|Mux3~0_combout\);

-- Location: MLABCELL_X84_Y9_N36
\segment1|Mux1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment1|Mux1~0_combout\ = ( \fiveSM1|Mux1~0_combout\ & ( \fiveSM1|Mux0~0_combout\ ) ) # ( !\fiveSM1|Mux1~0_combout\ & ( \fiveSM1|Mux0~0_combout\ ) ) # ( \fiveSM1|Mux1~0_combout\ & ( !\fiveSM1|Mux0~0_combout\ & ( \fiveSM1|Mux0~1_combout\ ) ) ) # ( 
-- !\fiveSM1|Mux1~0_combout\ & ( !\fiveSM1|Mux0~0_combout\ & ( ((!\fiveSM1|Mux1~1_combout\ & (!\fiveSM1|Mux2~1_combout\ & !\fiveSM1|Mux2~0_combout\))) # (\fiveSM1|Mux0~1_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1101010101010101010101010101010111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fiveSM1|ALT_INV_Mux0~1_combout\,
	datab => \fiveSM1|ALT_INV_Mux1~1_combout\,
	datac => \fiveSM1|ALT_INV_Mux2~1_combout\,
	datad => \fiveSM1|ALT_INV_Mux2~0_combout\,
	datae => \fiveSM1|ALT_INV_Mux1~0_combout\,
	dataf => \fiveSM1|ALT_INV_Mux0~0_combout\,
	combout => \segment1|Mux1~0_combout\);

-- Location: MLABCELL_X84_Y11_N51
\fiveSM1|Mux0~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM1|Mux0~2_combout\ = ( \fiveSM1|Mux0~1_combout\ ) # ( !\fiveSM1|Mux0~1_combout\ & ( (\fiveSM0|Mux0~2_combout\ & ((!\SW[8]~input_o\ & ((\dff1|internal_d\(2)))) # (\SW[8]~input_o\ & (\dff3|internal_d\(2))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000011011000000000001101111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[8]~input_o\,
	datab => \dff3|ALT_INV_internal_d\(2),
	datac => \dff1|ALT_INV_internal_d\(2),
	datad => \fiveSM0|ALT_INV_Mux0~2_combout\,
	dataf => \fiveSM1|ALT_INV_Mux0~1_combout\,
	combout => \fiveSM1|Mux0~2_combout\);

-- Location: MLABCELL_X84_Y9_N15
\segment1|Mux0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment1|Mux0~0_combout\ = ( \fiveSM1|Mux1~0_combout\ & ( \fiveSM1|Mux0~0_combout\ ) ) # ( !\fiveSM1|Mux1~0_combout\ & ( \fiveSM1|Mux0~0_combout\ ) ) # ( \fiveSM1|Mux1~0_combout\ & ( !\fiveSM1|Mux0~0_combout\ ) ) # ( !\fiveSM1|Mux1~0_combout\ & ( 
-- !\fiveSM1|Mux0~0_combout\ & ( (\fiveSM1|Mux1~1_combout\) # (\fiveSM1|Mux0~1_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101111101011111111111111111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fiveSM1|ALT_INV_Mux0~1_combout\,
	datac => \fiveSM1|ALT_INV_Mux1~1_combout\,
	datae => \fiveSM1|ALT_INV_Mux1~0_combout\,
	dataf => \fiveSM1|ALT_INV_Mux0~0_combout\,
	combout => \segment1|Mux0~0_combout\);

-- Location: MLABCELL_X84_Y11_N18
\fiveSM2|Mux0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM2|Mux0~0_combout\ = ( \dff2|internal_d\(2) & ( (!\SW[9]~input_o\ & (\SW[7]~input_o\ & ((!\SW[8]~input_o\) # (\SW[2]~input_o\)))) ) ) # ( !\dff2|internal_d\(2) & ( (\SW[8]~input_o\ & (!\SW[9]~input_o\ & (\SW[2]~input_o\ & \SW[7]~input_o\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000100000000000000010000000000100011000000000010001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[8]~input_o\,
	datab => \ALT_INV_SW[9]~input_o\,
	datac => \ALT_INV_SW[2]~input_o\,
	datad => \ALT_INV_SW[7]~input_o\,
	dataf => \dff2|ALT_INV_internal_d\(2),
	combout => \fiveSM2|Mux0~0_combout\);

-- Location: LABCELL_X83_Y9_N54
\fiveSM2|Mux2~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM2|Mux2~1_combout\ = ( \dff1|internal_d\(0) & ( \SW[8]~input_o\ & ( (!\SW[7]~input_o\ & (!\SW[9]~input_o\ & \dff3|internal_d\(0))) ) ) ) # ( !\dff1|internal_d\(0) & ( \SW[8]~input_o\ & ( (!\SW[7]~input_o\ & (!\SW[9]~input_o\ & \dff3|internal_d\(0))) 
-- ) ) ) # ( \dff1|internal_d\(0) & ( !\SW[8]~input_o\ & ( (!\SW[7]~input_o\ & ((!\SW[9]~input_o\) # (\dff0|internal_d\(0)))) ) ) ) # ( !\dff1|internal_d\(0) & ( !\SW[8]~input_o\ & ( (\dff0|internal_d\(0) & (!\SW[7]~input_o\ & \SW[9]~input_o\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010000000100110001001100010000000000110000000000000011000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \dff0|ALT_INV_internal_d\(0),
	datab => \ALT_INV_SW[7]~input_o\,
	datac => \ALT_INV_SW[9]~input_o\,
	datad => \dff3|ALT_INV_internal_d\(0),
	datae => \dff1|ALT_INV_internal_d\(0),
	dataf => \ALT_INV_SW[8]~input_o\,
	combout => \fiveSM2|Mux2~1_combout\);

-- Location: LABCELL_X83_Y9_N9
\fiveSM2|Mux2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM2|Mux2~0_combout\ = ( !\SW[9]~input_o\ & ( (\SW[7]~input_o\ & ((!\SW[8]~input_o\ & (\dff2|internal_d\(0))) # (\SW[8]~input_o\ & ((\SW[0]~input_o\))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000100111000000000010011100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[8]~input_o\,
	datab => \dff2|ALT_INV_internal_d\(0),
	datac => \ALT_INV_SW[0]~input_o\,
	datad => \ALT_INV_SW[7]~input_o\,
	dataf => \ALT_INV_SW[9]~input_o\,
	combout => \fiveSM2|Mux2~0_combout\);

-- Location: MLABCELL_X84_Y11_N24
\fiveSM2|Mux0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM2|Mux0~1_combout\ = ( \dff1|internal_d\(2) & ( \dff3|internal_d\(2) & ( (!\SW[7]~input_o\ & ((!\SW[9]~input_o\) # ((!\SW[8]~input_o\ & \dff0|internal_d\(2))))) ) ) ) # ( !\dff1|internal_d\(2) & ( \dff3|internal_d\(2) & ( (!\SW[7]~input_o\ & 
-- ((!\SW[8]~input_o\ & (\SW[9]~input_o\ & \dff0|internal_d\(2))) # (\SW[8]~input_o\ & (!\SW[9]~input_o\)))) ) ) ) # ( \dff1|internal_d\(2) & ( !\dff3|internal_d\(2) & ( (!\SW[8]~input_o\ & (!\SW[7]~input_o\ & ((!\SW[9]~input_o\) # (\dff0|internal_d\(2))))) 
-- ) ) ) # ( !\dff1|internal_d\(2) & ( !\dff3|internal_d\(2) & ( (!\SW[8]~input_o\ & (\SW[9]~input_o\ & (!\SW[7]~input_o\ & \dff0|internal_d\(2)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000100000100000001010000001000000011000001100000011100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[8]~input_o\,
	datab => \ALT_INV_SW[9]~input_o\,
	datac => \ALT_INV_SW[7]~input_o\,
	datad => \dff0|ALT_INV_internal_d\(2),
	datae => \dff1|ALT_INV_internal_d\(2),
	dataf => \dff3|ALT_INV_internal_d\(2),
	combout => \fiveSM2|Mux0~1_combout\);

-- Location: LABCELL_X83_Y11_N57
\segment2|Mux4~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment2|Mux4~0_combout\ = ( \fiveSM2|Mux0~1_combout\ ) # ( !\fiveSM2|Mux0~1_combout\ & ( ((!\fiveSM2|Mux2~1_combout\ & !\fiveSM2|Mux2~0_combout\)) # (\fiveSM2|Mux0~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111010101010101111101010101010111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fiveSM2|ALT_INV_Mux0~0_combout\,
	datac => \fiveSM2|ALT_INV_Mux2~1_combout\,
	datad => \fiveSM2|ALT_INV_Mux2~0_combout\,
	dataf => \fiveSM2|ALT_INV_Mux0~1_combout\,
	combout => \segment2|Mux4~0_combout\);

-- Location: LABCELL_X83_Y11_N42
\fiveSM2|Mux1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM2|Mux1~1_combout\ = ( !\SW[7]~input_o\ & ( \dff1|internal_d\(1) & ( (!\SW[9]~input_o\ & (((!\SW[8]~input_o\)) # (\dff3|internal_d\(1)))) # (\SW[9]~input_o\ & (((!\SW[8]~input_o\ & \dff0|internal_d\(1))))) ) ) ) # ( !\SW[7]~input_o\ & ( 
-- !\dff1|internal_d\(1) & ( (!\SW[9]~input_o\ & (\dff3|internal_d\(1) & (\SW[8]~input_o\))) # (\SW[9]~input_o\ & (((!\SW[8]~input_o\ & \dff0|internal_d\(1))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001001010010000000000000000010100010111100100000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[9]~input_o\,
	datab => \dff3|ALT_INV_internal_d\(1),
	datac => \ALT_INV_SW[8]~input_o\,
	datad => \dff0|ALT_INV_internal_d\(1),
	datae => \ALT_INV_SW[7]~input_o\,
	dataf => \dff1|ALT_INV_internal_d\(1),
	combout => \fiveSM2|Mux1~1_combout\);

-- Location: LABCELL_X83_Y9_N15
\fiveSM2|Mux1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM2|Mux1~0_combout\ = ( !\SW[9]~input_o\ & ( (\SW[7]~input_o\ & ((!\SW[8]~input_o\ & (\dff2|internal_d\(1))) # (\SW[8]~input_o\ & ((\SW[1]~input_o\))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001000010011000000100001001100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[8]~input_o\,
	datab => \ALT_INV_SW[7]~input_o\,
	datac => \dff2|ALT_INV_internal_d\(1),
	datad => \ALT_INV_SW[1]~input_o\,
	dataf => \ALT_INV_SW[9]~input_o\,
	combout => \fiveSM2|Mux1~0_combout\);

-- Location: LABCELL_X83_Y11_N6
\segment2|Mux3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment2|Mux3~0_combout\ = ( \fiveSM2|Mux2~1_combout\ & ( \fiveSM2|Mux0~1_combout\ ) ) # ( !\fiveSM2|Mux2~1_combout\ & ( \fiveSM2|Mux0~1_combout\ ) ) # ( \fiveSM2|Mux2~1_combout\ & ( !\fiveSM2|Mux0~1_combout\ & ( ((!\fiveSM2|Mux1~1_combout\ & 
-- !\fiveSM2|Mux1~0_combout\)) # (\fiveSM2|Mux0~0_combout\) ) ) ) # ( !\fiveSM2|Mux2~1_combout\ & ( !\fiveSM2|Mux0~1_combout\ & ( (!\fiveSM2|Mux2~0_combout\ $ (((!\fiveSM2|Mux1~1_combout\ & !\fiveSM2|Mux1~0_combout\)))) # (\fiveSM2|Mux0~0_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0110101011111111110000001111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fiveSM2|ALT_INV_Mux2~0_combout\,
	datab => \fiveSM2|ALT_INV_Mux1~1_combout\,
	datac => \fiveSM2|ALT_INV_Mux1~0_combout\,
	datad => \fiveSM2|ALT_INV_Mux0~0_combout\,
	datae => \fiveSM2|ALT_INV_Mux2~1_combout\,
	dataf => \fiveSM2|ALT_INV_Mux0~1_combout\,
	combout => \segment2|Mux3~0_combout\);

-- Location: LABCELL_X83_Y11_N30
\segment2|Mux1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment2|Mux1~0_combout\ = ( \fiveSM2|Mux2~1_combout\ & ( \fiveSM2|Mux0~1_combout\ ) ) # ( !\fiveSM2|Mux2~1_combout\ & ( \fiveSM2|Mux0~1_combout\ ) ) # ( \fiveSM2|Mux2~1_combout\ & ( !\fiveSM2|Mux0~1_combout\ & ( \fiveSM2|Mux0~0_combout\ ) ) ) # ( 
-- !\fiveSM2|Mux2~1_combout\ & ( !\fiveSM2|Mux0~1_combout\ & ( ((!\fiveSM2|Mux2~0_combout\ & (!\fiveSM2|Mux1~1_combout\ & !\fiveSM2|Mux1~0_combout\))) # (\fiveSM2|Mux0~0_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000011111111000000001111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fiveSM2|ALT_INV_Mux2~0_combout\,
	datab => \fiveSM2|ALT_INV_Mux1~1_combout\,
	datac => \fiveSM2|ALT_INV_Mux1~0_combout\,
	datad => \fiveSM2|ALT_INV_Mux0~0_combout\,
	datae => \fiveSM2|ALT_INV_Mux2~1_combout\,
	dataf => \fiveSM2|ALT_INV_Mux0~1_combout\,
	combout => \segment2|Mux1~0_combout\);

-- Location: MLABCELL_X84_Y11_N36
\fiveSM2|Mux0~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM2|Mux0~2_combout\ = ( !\SW[8]~input_o\ & ( ((!\SW[7]~input_o\ & ((!\SW[9]~input_o\ & (\dff1|internal_d\(2))) # (\SW[9]~input_o\ & ((\dff0|internal_d\(2))))))) # (\fiveSM2|Mux0~0_combout\) ) ) # ( \SW[8]~input_o\ & ( (((!\SW[7]~input_o\ & 
-- (!\SW[9]~input_o\ & \dff3|internal_d\(2)))) # (\fiveSM2|Mux0~0_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0000100000101010000010000000100011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[7]~input_o\,
	datab => \ALT_INV_SW[9]~input_o\,
	datac => \dff3|ALT_INV_internal_d\(2),
	datad => \dff0|ALT_INV_internal_d\(2),
	datae => \ALT_INV_SW[8]~input_o\,
	dataf => \fiveSM2|ALT_INV_Mux0~0_combout\,
	datag => \dff1|ALT_INV_internal_d\(2),
	combout => \fiveSM2|Mux0~2_combout\);

-- Location: LABCELL_X83_Y11_N54
\segment2|Mux0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment2|Mux0~0_combout\ = ( \fiveSM2|Mux1~1_combout\ ) # ( !\fiveSM2|Mux1~1_combout\ & ( ((\fiveSM2|Mux1~0_combout\) # (\fiveSM2|Mux0~1_combout\)) # (\fiveSM2|Mux0~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0111111101111111011111110111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fiveSM2|ALT_INV_Mux0~0_combout\,
	datab => \fiveSM2|ALT_INV_Mux0~1_combout\,
	datac => \fiveSM2|ALT_INV_Mux1~0_combout\,
	dataf => \fiveSM2|ALT_INV_Mux1~1_combout\,
	combout => \segment2|Mux0~0_combout\);

-- Location: MLABCELL_X84_Y11_N48
\fiveSM3|Mux0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM3|Mux0~0_combout\ = ( \dff0|internal_d\(2) & ( (!\SW[9]~input_o\ & (\SW[7]~input_o\ & ((\dff3|internal_d\(2)) # (\SW[8]~input_o\)))) ) ) # ( !\dff0|internal_d\(2) & ( (!\SW[8]~input_o\ & (\dff3|internal_d\(2) & (!\SW[9]~input_o\ & 
-- \SW[7]~input_o\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000100000000000000010000000000000011100000000000001110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[8]~input_o\,
	datab => \dff3|ALT_INV_internal_d\(2),
	datac => \ALT_INV_SW[9]~input_o\,
	datad => \ALT_INV_SW[7]~input_o\,
	dataf => \dff0|ALT_INV_internal_d\(2),
	combout => \fiveSM3|Mux0~0_combout\);

-- Location: LABCELL_X83_Y11_N39
\fiveSM3|Mux2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM3|Mux2~0_combout\ = ( \dff0|internal_d\(0) & ( (!\SW[9]~input_o\ & (\SW[7]~input_o\ & ((\dff3|internal_d\(0)) # (\SW[8]~input_o\)))) ) ) # ( !\dff0|internal_d\(0) & ( (!\SW[8]~input_o\ & (!\SW[9]~input_o\ & (\dff3|internal_d\(0) & 
-- \SW[7]~input_o\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001000000000000000100000000000010011000000000001001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[8]~input_o\,
	datab => \ALT_INV_SW[9]~input_o\,
	datac => \dff3|ALT_INV_internal_d\(0),
	datad => \ALT_INV_SW[7]~input_o\,
	dataf => \dff0|ALT_INV_internal_d\(0),
	combout => \fiveSM3|Mux2~0_combout\);

-- Location: LABCELL_X83_Y9_N33
\fiveSM3|Mux2~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM3|Mux2~1_combout\ = ( \dff1|internal_d\(0) & ( \SW[0]~input_o\ & ( (!\SW[7]~input_o\ & ((!\SW[9]~input_o\ & ((\SW[8]~input_o\) # (\dff2|internal_d\(0)))) # (\SW[9]~input_o\ & ((!\SW[8]~input_o\))))) ) ) ) # ( !\dff1|internal_d\(0) & ( 
-- \SW[0]~input_o\ & ( (!\SW[9]~input_o\ & (!\SW[7]~input_o\ & ((\SW[8]~input_o\) # (\dff2|internal_d\(0))))) ) ) ) # ( \dff1|internal_d\(0) & ( !\SW[0]~input_o\ & ( (!\SW[7]~input_o\ & (!\SW[8]~input_o\ & ((\dff2|internal_d\(0)) # (\SW[9]~input_o\)))) ) ) ) 
-- # ( !\dff1|internal_d\(0) & ( !\SW[0]~input_o\ & ( (!\SW[9]~input_o\ & (\dff2|internal_d\(0) & (!\SW[7]~input_o\ & !\SW[8]~input_o\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010000000000000011100000000000000100000101000000111000010100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[9]~input_o\,
	datab => \dff2|ALT_INV_internal_d\(0),
	datac => \ALT_INV_SW[7]~input_o\,
	datad => \ALT_INV_SW[8]~input_o\,
	datae => \dff1|ALT_INV_internal_d\(0),
	dataf => \ALT_INV_SW[0]~input_o\,
	combout => \fiveSM3|Mux2~1_combout\);

-- Location: MLABCELL_X84_Y11_N45
\fiveSM3|Mux0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM3|Mux0~1_combout\ = ( \dff1|internal_d\(2) & ( \SW[2]~input_o\ & ( (!\SW[7]~input_o\ & ((!\SW[9]~input_o\ & ((\SW[8]~input_o\) # (\dff2|internal_d\(2)))) # (\SW[9]~input_o\ & ((!\SW[8]~input_o\))))) ) ) ) # ( !\dff1|internal_d\(2) & ( 
-- \SW[2]~input_o\ & ( (!\SW[7]~input_o\ & (!\SW[9]~input_o\ & ((\SW[8]~input_o\) # (\dff2|internal_d\(2))))) ) ) ) # ( \dff1|internal_d\(2) & ( !\SW[2]~input_o\ & ( (!\SW[7]~input_o\ & (!\SW[8]~input_o\ & ((\SW[9]~input_o\) # (\dff2|internal_d\(2))))) ) ) ) 
-- # ( !\dff1|internal_d\(2) & ( !\SW[2]~input_o\ & ( (!\SW[7]~input_o\ & (\dff2|internal_d\(2) & (!\SW[9]~input_o\ & !\SW[8]~input_o\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010000000000000001010100000000000100000101000000010101010100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[7]~input_o\,
	datab => \dff2|ALT_INV_internal_d\(2),
	datac => \ALT_INV_SW[9]~input_o\,
	datad => \ALT_INV_SW[8]~input_o\,
	datae => \dff1|ALT_INV_internal_d\(2),
	dataf => \ALT_INV_SW[2]~input_o\,
	combout => \fiveSM3|Mux0~1_combout\);

-- Location: LABCELL_X83_Y11_N15
\segment3|Mux4~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment3|Mux4~0_combout\ = ( \fiveSM3|Mux0~1_combout\ ) # ( !\fiveSM3|Mux0~1_combout\ & ( ((!\fiveSM3|Mux2~0_combout\ & !\fiveSM3|Mux2~1_combout\)) # (\fiveSM3|Mux0~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111010101010101111101010101010111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fiveSM3|ALT_INV_Mux0~0_combout\,
	datac => \fiveSM3|ALT_INV_Mux2~0_combout\,
	datad => \fiveSM3|ALT_INV_Mux2~1_combout\,
	dataf => \fiveSM3|ALT_INV_Mux0~1_combout\,
	combout => \segment3|Mux4~0_combout\);

-- Location: LABCELL_X83_Y11_N21
\fiveSM3|Mux1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM3|Mux1~1_combout\ = ( !\SW[7]~input_o\ & ( \SW[1]~input_o\ & ( (!\SW[9]~input_o\ & (((\SW[8]~input_o\)) # (\dff2|internal_d\(1)))) # (\SW[9]~input_o\ & (((\dff1|internal_d\(1) & !\SW[8]~input_o\)))) ) ) ) # ( !\SW[7]~input_o\ & ( !\SW[1]~input_o\ & 
-- ( (!\SW[8]~input_o\ & ((!\SW[9]~input_o\ & (\dff2|internal_d\(1))) # (\SW[9]~input_o\ & ((\dff1|internal_d\(1)))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101001100000000000000000000000001010011111100000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \dff2|ALT_INV_internal_d\(1),
	datab => \dff1|ALT_INV_internal_d\(1),
	datac => \ALT_INV_SW[9]~input_o\,
	datad => \ALT_INV_SW[8]~input_o\,
	datae => \ALT_INV_SW[7]~input_o\,
	dataf => \ALT_INV_SW[1]~input_o\,
	combout => \fiveSM3|Mux1~1_combout\);

-- Location: LABCELL_X83_Y11_N36
\fiveSM3|Mux1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM3|Mux1~0_combout\ = ( \dff3|internal_d\(1) & ( (!\SW[9]~input_o\ & (\SW[7]~input_o\ & ((!\SW[8]~input_o\) # (\dff0|internal_d\(1))))) ) ) # ( !\dff3|internal_d\(1) & ( (\SW[8]~input_o\ & (!\SW[9]~input_o\ & (\SW[7]~input_o\ & 
-- \dff0|internal_d\(1)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000100000000000000010000001000000011000000100000001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[8]~input_o\,
	datab => \ALT_INV_SW[9]~input_o\,
	datac => \ALT_INV_SW[7]~input_o\,
	datad => \dff0|ALT_INV_internal_d\(1),
	dataf => \dff3|ALT_INV_internal_d\(1),
	combout => \fiveSM3|Mux1~0_combout\);

-- Location: LABCELL_X83_Y11_N48
\segment3|Mux3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment3|Mux3~0_combout\ = ( \fiveSM3|Mux1~0_combout\ & ( \fiveSM3|Mux0~1_combout\ ) ) # ( !\fiveSM3|Mux1~0_combout\ & ( \fiveSM3|Mux0~1_combout\ ) ) # ( \fiveSM3|Mux1~0_combout\ & ( !\fiveSM3|Mux0~1_combout\ & ( ((!\fiveSM3|Mux2~1_combout\ & 
-- !\fiveSM3|Mux2~0_combout\)) # (\fiveSM3|Mux0~0_combout\) ) ) ) # ( !\fiveSM3|Mux1~0_combout\ & ( !\fiveSM3|Mux0~1_combout\ & ( (!\fiveSM3|Mux1~1_combout\ $ (((!\fiveSM3|Mux2~1_combout\ & !\fiveSM3|Mux2~0_combout\)))) # (\fiveSM3|Mux0~0_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0111110111110101110111010101010111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fiveSM3|ALT_INV_Mux0~0_combout\,
	datab => \fiveSM3|ALT_INV_Mux2~1_combout\,
	datac => \fiveSM3|ALT_INV_Mux1~1_combout\,
	datad => \fiveSM3|ALT_INV_Mux2~0_combout\,
	datae => \fiveSM3|ALT_INV_Mux1~0_combout\,
	dataf => \fiveSM3|ALT_INV_Mux0~1_combout\,
	combout => \segment3|Mux3~0_combout\);

-- Location: LABCELL_X83_Y11_N24
\segment3|Mux1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment3|Mux1~0_combout\ = ( \fiveSM3|Mux1~0_combout\ & ( \fiveSM3|Mux0~1_combout\ ) ) # ( !\fiveSM3|Mux1~0_combout\ & ( \fiveSM3|Mux0~1_combout\ ) ) # ( \fiveSM3|Mux1~0_combout\ & ( !\fiveSM3|Mux0~1_combout\ & ( \fiveSM3|Mux0~0_combout\ ) ) ) # ( 
-- !\fiveSM3|Mux1~0_combout\ & ( !\fiveSM3|Mux0~1_combout\ & ( ((!\fiveSM3|Mux2~1_combout\ & (!\fiveSM3|Mux1~1_combout\ & !\fiveSM3|Mux2~0_combout\))) # (\fiveSM3|Mux0~0_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1101010101010101010101010101010111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fiveSM3|ALT_INV_Mux0~0_combout\,
	datab => \fiveSM3|ALT_INV_Mux2~1_combout\,
	datac => \fiveSM3|ALT_INV_Mux1~1_combout\,
	datad => \fiveSM3|ALT_INV_Mux2~0_combout\,
	datae => \fiveSM3|ALT_INV_Mux1~0_combout\,
	dataf => \fiveSM3|ALT_INV_Mux0~1_combout\,
	combout => \segment3|Mux1~0_combout\);

-- Location: LABCELL_X83_Y11_N3
\fiveSM3|Mux0~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM3|Mux0~2_combout\ = ( \fiveSM0|Mux0~2_combout\ & ( \fiveSM3|Mux0~1_combout\ ) ) # ( !\fiveSM0|Mux0~2_combout\ & ( \fiveSM3|Mux0~1_combout\ ) ) # ( \fiveSM0|Mux0~2_combout\ & ( !\fiveSM3|Mux0~1_combout\ & ( (!\SW[8]~input_o\ & 
-- ((\dff3|internal_d\(2)))) # (\SW[8]~input_o\ & (\dff0|internal_d\(2))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000001011111010111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \dff0|ALT_INV_internal_d\(2),
	datac => \ALT_INV_SW[8]~input_o\,
	datad => \dff3|ALT_INV_internal_d\(2),
	datae => \fiveSM0|ALT_INV_Mux0~2_combout\,
	dataf => \fiveSM3|ALT_INV_Mux0~1_combout\,
	combout => \fiveSM3|Mux0~2_combout\);

-- Location: LABCELL_X83_Y11_N12
\segment3|Mux0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment3|Mux0~0_combout\ = ( \fiveSM3|Mux0~1_combout\ ) # ( !\fiveSM3|Mux0~1_combout\ & ( ((\fiveSM3|Mux1~0_combout\) # (\fiveSM3|Mux1~1_combout\)) # (\fiveSM3|Mux0~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101111111111111010111111111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fiveSM3|ALT_INV_Mux0~0_combout\,
	datac => \fiveSM3|ALT_INV_Mux1~1_combout\,
	datad => \fiveSM3|ALT_INV_Mux1~0_combout\,
	dataf => \fiveSM3|ALT_INV_Mux0~1_combout\,
	combout => \segment3|Mux0~0_combout\);

-- Location: MLABCELL_X84_Y10_N33
\fiveSM4|Mux0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM4|Mux0~1_combout\ = ( \SW[8]~input_o\ & ( \dff2|internal_d\(2) & ( (\dff0|internal_d\(2) & (!\SW[7]~input_o\ & !\SW[9]~input_o\)) ) ) ) # ( !\SW[8]~input_o\ & ( \dff2|internal_d\(2) & ( (!\SW[7]~input_o\ & ((\dff3|internal_d\(2)) # 
-- (\SW[9]~input_o\))) ) ) ) # ( \SW[8]~input_o\ & ( !\dff2|internal_d\(2) & ( (\dff0|internal_d\(2) & (!\SW[7]~input_o\ & !\SW[9]~input_o\)) ) ) ) # ( !\SW[8]~input_o\ & ( !\dff2|internal_d\(2) & ( (!\SW[7]~input_o\ & (!\SW[9]~input_o\ & 
-- \dff3|internal_d\(2))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011000000010000000100000000001100110011000100000001000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \dff0|ALT_INV_internal_d\(2),
	datab => \ALT_INV_SW[7]~input_o\,
	datac => \ALT_INV_SW[9]~input_o\,
	datad => \dff3|ALT_INV_internal_d\(2),
	datae => \ALT_INV_SW[8]~input_o\,
	dataf => \dff2|ALT_INV_internal_d\(2),
	combout => \fiveSM4|Mux0~1_combout\);

-- Location: MLABCELL_X84_Y11_N6
\fiveSM4|Mux0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM4|Mux0~0_combout\ = ( \SW[2]~input_o\ & ( (!\SW[9]~input_o\ & (\SW[7]~input_o\ & ((!\SW[8]~input_o\) # (\dff1|internal_d\(2))))) ) ) # ( !\SW[2]~input_o\ & ( (\SW[8]~input_o\ & (\dff1|internal_d\(2) & (!\SW[9]~input_o\ & \SW[7]~input_o\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000010000000000000001000000000000101100000000000010110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[8]~input_o\,
	datab => \dff1|ALT_INV_internal_d\(2),
	datac => \ALT_INV_SW[9]~input_o\,
	datad => \ALT_INV_SW[7]~input_o\,
	dataf => \ALT_INV_SW[2]~input_o\,
	combout => \fiveSM4|Mux0~0_combout\);

-- Location: MLABCELL_X84_Y10_N54
\fiveSM4|Mux2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM4|Mux2~0_combout\ = ( \SW[8]~input_o\ & ( \dff1|internal_d\(0) & ( (!\SW[9]~input_o\ & \SW[7]~input_o\) ) ) ) # ( !\SW[8]~input_o\ & ( \dff1|internal_d\(0) & ( (\SW[0]~input_o\ & (!\SW[9]~input_o\ & \SW[7]~input_o\)) ) ) ) # ( !\SW[8]~input_o\ & ( 
-- !\dff1|internal_d\(0) & ( (\SW[0]~input_o\ & (!\SW[9]~input_o\ & \SW[7]~input_o\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000110000000000000000000000000000001100000000000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_SW[0]~input_o\,
	datac => \ALT_INV_SW[9]~input_o\,
	datad => \ALT_INV_SW[7]~input_o\,
	datae => \ALT_INV_SW[8]~input_o\,
	dataf => \dff1|ALT_INV_internal_d\(0),
	combout => \fiveSM4|Mux2~0_combout\);

-- Location: LABCELL_X83_Y9_N45
\fiveSM4|Mux2~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM4|Mux2~1_combout\ = ( \dff0|internal_d\(0) & ( \dff3|internal_d\(0) & ( (!\SW[7]~input_o\ & ((!\SW[9]~input_o\) # ((\dff2|internal_d\(0) & !\SW[8]~input_o\)))) ) ) ) # ( !\dff0|internal_d\(0) & ( \dff3|internal_d\(0) & ( (!\SW[7]~input_o\ & 
-- (!\SW[8]~input_o\ & ((!\SW[9]~input_o\) # (\dff2|internal_d\(0))))) ) ) ) # ( \dff0|internal_d\(0) & ( !\dff3|internal_d\(0) & ( (!\SW[7]~input_o\ & ((!\SW[9]~input_o\ & ((\SW[8]~input_o\))) # (\SW[9]~input_o\ & (\dff2|internal_d\(0) & 
-- !\SW[8]~input_o\)))) ) ) ) # ( !\dff0|internal_d\(0) & ( !\dff3|internal_d\(0) & ( (\SW[9]~input_o\ & (\dff2|internal_d\(0) & (!\SW[7]~input_o\ & !\SW[8]~input_o\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000000000000000100001010000010110000000000001011000010100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[9]~input_o\,
	datab => \dff2|ALT_INV_internal_d\(0),
	datac => \ALT_INV_SW[7]~input_o\,
	datad => \ALT_INV_SW[8]~input_o\,
	datae => \dff0|ALT_INV_internal_d\(0),
	dataf => \dff3|ALT_INV_internal_d\(0),
	combout => \fiveSM4|Mux2~1_combout\);

-- Location: MLABCELL_X84_Y10_N39
\segment4|Mux4~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment4|Mux4~0_combout\ = ( \fiveSM4|Mux2~1_combout\ & ( (\fiveSM4|Mux0~0_combout\) # (\fiveSM4|Mux0~1_combout\) ) ) # ( !\fiveSM4|Mux2~1_combout\ & ( ((!\fiveSM4|Mux2~0_combout\) # (\fiveSM4|Mux0~0_combout\)) # (\fiveSM4|Mux0~1_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111101011111111111110101111101011111010111110101111101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fiveSM4|ALT_INV_Mux0~1_combout\,
	datac => \fiveSM4|ALT_INV_Mux0~0_combout\,
	datad => \fiveSM4|ALT_INV_Mux2~0_combout\,
	dataf => \fiveSM4|ALT_INV_Mux2~1_combout\,
	combout => \segment4|Mux4~0_combout\);

-- Location: MLABCELL_X84_Y10_N15
\fiveSM4|Mux1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM4|Mux1~1_combout\ = ( \SW[8]~input_o\ & ( \dff3|internal_d\(1) & ( (\dff0|internal_d\(1) & (!\SW[7]~input_o\ & !\SW[9]~input_o\)) ) ) ) # ( !\SW[8]~input_o\ & ( \dff3|internal_d\(1) & ( (!\SW[7]~input_o\ & ((!\SW[9]~input_o\) # 
-- (\dff2|internal_d\(1)))) ) ) ) # ( \SW[8]~input_o\ & ( !\dff3|internal_d\(1) & ( (\dff0|internal_d\(1) & (!\SW[7]~input_o\ & !\SW[9]~input_o\)) ) ) ) # ( !\SW[8]~input_o\ & ( !\dff3|internal_d\(1) & ( (!\SW[7]~input_o\ & (\SW[9]~input_o\ & 
-- \dff2|internal_d\(1))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001100010000000100000011000000110011000100000001000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \dff0|ALT_INV_internal_d\(1),
	datab => \ALT_INV_SW[7]~input_o\,
	datac => \ALT_INV_SW[9]~input_o\,
	datad => \dff2|ALT_INV_internal_d\(1),
	datae => \ALT_INV_SW[8]~input_o\,
	dataf => \dff3|ALT_INV_internal_d\(1),
	combout => \fiveSM4|Mux1~1_combout\);

-- Location: MLABCELL_X84_Y10_N3
\fiveSM4|Mux1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM4|Mux1~0_combout\ = ( \SW[1]~input_o\ & ( \dff1|internal_d\(1) & ( (\SW[7]~input_o\ & !\SW[9]~input_o\) ) ) ) # ( !\SW[1]~input_o\ & ( \dff1|internal_d\(1) & ( (\SW[8]~input_o\ & (\SW[7]~input_o\ & !\SW[9]~input_o\)) ) ) ) # ( \SW[1]~input_o\ & ( 
-- !\dff1|internal_d\(1) & ( (!\SW[8]~input_o\ & (\SW[7]~input_o\ & !\SW[9]~input_o\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001000000010000000010000000100000011000000110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[8]~input_o\,
	datab => \ALT_INV_SW[7]~input_o\,
	datac => \ALT_INV_SW[9]~input_o\,
	datae => \ALT_INV_SW[1]~input_o\,
	dataf => \dff1|ALT_INV_internal_d\(1),
	combout => \fiveSM4|Mux1~0_combout\);

-- Location: MLABCELL_X84_Y10_N18
\segment4|Mux3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment4|Mux3~0_combout\ = ( \fiveSM4|Mux1~0_combout\ & ( \fiveSM4|Mux0~1_combout\ ) ) # ( !\fiveSM4|Mux1~0_combout\ & ( \fiveSM4|Mux0~1_combout\ ) ) # ( \fiveSM4|Mux1~0_combout\ & ( !\fiveSM4|Mux0~1_combout\ & ( ((!\fiveSM4|Mux2~0_combout\ & 
-- !\fiveSM4|Mux2~1_combout\)) # (\fiveSM4|Mux0~0_combout\) ) ) ) # ( !\fiveSM4|Mux1~0_combout\ & ( !\fiveSM4|Mux0~1_combout\ & ( (!\fiveSM4|Mux1~1_combout\ $ (((!\fiveSM4|Mux2~0_combout\ & !\fiveSM4|Mux2~1_combout\)))) # (\fiveSM4|Mux0~0_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0110110011111111101000001111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fiveSM4|ALT_INV_Mux2~0_combout\,
	datab => \fiveSM4|ALT_INV_Mux1~1_combout\,
	datac => \fiveSM4|ALT_INV_Mux2~1_combout\,
	datad => \fiveSM4|ALT_INV_Mux0~0_combout\,
	datae => \fiveSM4|ALT_INV_Mux1~0_combout\,
	dataf => \fiveSM4|ALT_INV_Mux0~1_combout\,
	combout => \segment4|Mux3~0_combout\);

-- Location: MLABCELL_X84_Y10_N24
\segment4|Mux1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment4|Mux1~0_combout\ = ( \fiveSM4|Mux1~0_combout\ & ( \fiveSM4|Mux0~1_combout\ ) ) # ( !\fiveSM4|Mux1~0_combout\ & ( \fiveSM4|Mux0~1_combout\ ) ) # ( \fiveSM4|Mux1~0_combout\ & ( !\fiveSM4|Mux0~1_combout\ & ( \fiveSM4|Mux0~0_combout\ ) ) ) # ( 
-- !\fiveSM4|Mux1~0_combout\ & ( !\fiveSM4|Mux0~1_combout\ & ( ((!\fiveSM4|Mux2~0_combout\ & (!\fiveSM4|Mux1~1_combout\ & !\fiveSM4|Mux2~1_combout\))) # (\fiveSM4|Mux0~0_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000011111111000000001111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fiveSM4|ALT_INV_Mux2~0_combout\,
	datab => \fiveSM4|ALT_INV_Mux1~1_combout\,
	datac => \fiveSM4|ALT_INV_Mux2~1_combout\,
	datad => \fiveSM4|ALT_INV_Mux0~0_combout\,
	datae => \fiveSM4|ALT_INV_Mux1~0_combout\,
	dataf => \fiveSM4|ALT_INV_Mux0~1_combout\,
	combout => \segment4|Mux1~0_combout\);

-- Location: MLABCELL_X84_Y11_N30
\fiveSM4|Mux0~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM4|Mux0~2_combout\ = ( !\SW[8]~input_o\ & ( ((!\SW[7]~input_o\ & ((!\SW[9]~input_o\ & ((\dff3|internal_d\(2)))) # (\SW[9]~input_o\ & (\dff2|internal_d\(2)))))) # (\fiveSM4|Mux0~0_combout\) ) ) # ( \SW[8]~input_o\ & ( (((!\SW[7]~input_o\ & 
-- (!\SW[9]~input_o\ & \dff0|internal_d\(2)))) # (\fiveSM4|Mux0~0_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0000001010001010000010000000100011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[7]~input_o\,
	datab => \ALT_INV_SW[9]~input_o\,
	datac => \dff0|ALT_INV_internal_d\(2),
	datad => \dff3|ALT_INV_internal_d\(2),
	datae => \ALT_INV_SW[8]~input_o\,
	dataf => \fiveSM4|ALT_INV_Mux0~0_combout\,
	datag => \dff2|ALT_INV_internal_d\(2),
	combout => \fiveSM4|Mux0~2_combout\);

-- Location: MLABCELL_X84_Y10_N36
\segment4|Mux0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment4|Mux0~0_combout\ = ( \fiveSM4|Mux1~1_combout\ ) # ( !\fiveSM4|Mux1~1_combout\ & ( ((\fiveSM4|Mux1~0_combout\) # (\fiveSM4|Mux0~0_combout\)) # (\fiveSM4|Mux0~1_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0111111101111111011111110111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fiveSM4|ALT_INV_Mux0~1_combout\,
	datab => \fiveSM4|ALT_INV_Mux0~0_combout\,
	datac => \fiveSM4|ALT_INV_Mux1~0_combout\,
	dataf => \fiveSM4|ALT_INV_Mux1~1_combout\,
	combout => \segment4|Mux0~0_combout\);

-- Location: IOIBUF_X28_Y81_N18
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

-- Location: LABCELL_X50_Y65_N0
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


