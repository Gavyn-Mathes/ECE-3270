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

-- DATE "12/09/2023 00:51:39"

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

ENTITY 	Board IS
    PORT (
	KEY : IN std_logic_vector(4 DOWNTO 0);
	SW : IN std_logic_vector(9 DOWNTO 0);
	LEDR : OUT std_logic_vector(9 DOWNTO 0)
	);
END Board;

-- Design Ports Information
-- KEY[1]	=>  Location: PIN_AA15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[2]	=>  Location: PIN_W15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[3]	=>  Location: PIN_Y16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[4]	=>  Location: PIN_AH15,	 I/O Standard: 2.5 V,	 Current Strength: Default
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
-- KEY[0]	=>  Location: PIN_AA14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[1]	=>  Location: PIN_AC12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[2]	=>  Location: PIN_AF9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[3]	=>  Location: PIN_AF10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[9]	=>  Location: PIN_AE12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[8]	=>  Location: PIN_AD10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[4]	=>  Location: PIN_AD11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[5]	=>  Location: PIN_AD12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[6]	=>  Location: PIN_AE11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[7]	=>  Location: PIN_AC9,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF Board IS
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
SIGNAL \~QUARTUS_CREATED_GND~I_combout\ : std_logic;
SIGNAL \KEY[0]~input_o\ : std_logic;
SIGNAL \KEY[0]~inputCLKENA0_outclk\ : std_logic;
SIGNAL \SW[9]~input_o\ : std_logic;
SIGNAL \Die|FSM|count[31]~DUPLICATE_q\ : std_logic;
SIGNAL \Die|FSM|count[0]~0_combout\ : std_logic;
SIGNAL \Die|FSM|Add0~25_sumout\ : std_logic;
SIGNAL \Die|FSM|Add0~26\ : std_logic;
SIGNAL \Die|FSM|Add0~21_sumout\ : std_logic;
SIGNAL \Die|FSM|Add0~22\ : std_logic;
SIGNAL \Die|FSM|Add0~17_sumout\ : std_logic;
SIGNAL \Die|FSM|Add0~18\ : std_logic;
SIGNAL \Die|FSM|Add0~13_sumout\ : std_logic;
SIGNAL \Die|FSM|Add0~14\ : std_logic;
SIGNAL \Die|FSM|Add0~9_sumout\ : std_logic;
SIGNAL \Die|FSM|Add0~10\ : std_logic;
SIGNAL \Die|FSM|Add0~5_sumout\ : std_logic;
SIGNAL \Die|FSM|Add0~6\ : std_logic;
SIGNAL \Die|FSM|Add0~49_sumout\ : std_logic;
SIGNAL \Die|FSM|Add0~50\ : std_logic;
SIGNAL \Die|FSM|Add0~45_sumout\ : std_logic;
SIGNAL \Die|FSM|count[8]~DUPLICATE_q\ : std_logic;
SIGNAL \Die|FSM|Add0~46\ : std_logic;
SIGNAL \Die|FSM|Add0~41_sumout\ : std_logic;
SIGNAL \Die|FSM|count[9]~DUPLICATE_q\ : std_logic;
SIGNAL \Die|FSM|Add0~42\ : std_logic;
SIGNAL \Die|FSM|Add0~37_sumout\ : std_logic;
SIGNAL \Die|FSM|Add0~38\ : std_logic;
SIGNAL \Die|FSM|Add0~33_sumout\ : std_logic;
SIGNAL \Die|FSM|Add0~34\ : std_logic;
SIGNAL \Die|FSM|Add0~29_sumout\ : std_logic;
SIGNAL \Die|FSM|Add0~30\ : std_logic;
SIGNAL \Die|FSM|Add0~73_sumout\ : std_logic;
SIGNAL \Die|FSM|count[13]~DUPLICATE_q\ : std_logic;
SIGNAL \Die|FSM|Add0~74\ : std_logic;
SIGNAL \Die|FSM|Add0~69_sumout\ : std_logic;
SIGNAL \Die|FSM|count[14]~DUPLICATE_q\ : std_logic;
SIGNAL \Die|FSM|Add0~70\ : std_logic;
SIGNAL \Die|FSM|Add0~65_sumout\ : std_logic;
SIGNAL \Die|FSM|Add0~66\ : std_logic;
SIGNAL \Die|FSM|Add0~61_sumout\ : std_logic;
SIGNAL \Die|FSM|count[16]~DUPLICATE_q\ : std_logic;
SIGNAL \Die|FSM|Add0~62\ : std_logic;
SIGNAL \Die|FSM|Add0~57_sumout\ : std_logic;
SIGNAL \Die|FSM|count[17]~feeder_combout\ : std_logic;
SIGNAL \Die|FSM|Add0~58\ : std_logic;
SIGNAL \Die|FSM|Add0~53_sumout\ : std_logic;
SIGNAL \Die|FSM|Add0~54\ : std_logic;
SIGNAL \Die|FSM|Add0~121_sumout\ : std_logic;
SIGNAL \Die|FSM|count[19]~DUPLICATE_q\ : std_logic;
SIGNAL \Die|FSM|Add0~122\ : std_logic;
SIGNAL \Die|FSM|Add0~117_sumout\ : std_logic;
SIGNAL \Die|FSM|Add0~118\ : std_logic;
SIGNAL \Die|FSM|Add0~113_sumout\ : std_logic;
SIGNAL \Die|FSM|Add0~114\ : std_logic;
SIGNAL \Die|FSM|Add0~109_sumout\ : std_logic;
SIGNAL \Die|FSM|count[22]~DUPLICATE_q\ : std_logic;
SIGNAL \Die|FSM|Add0~110\ : std_logic;
SIGNAL \Die|FSM|Add0~105_sumout\ : std_logic;
SIGNAL \Die|FSM|count[23]~DUPLICATE_q\ : std_logic;
SIGNAL \Die|FSM|Add0~106\ : std_logic;
SIGNAL \Die|FSM|Add0~101_sumout\ : std_logic;
SIGNAL \Die|FSM|Add0~102\ : std_logic;
SIGNAL \Die|FSM|Add0~97_sumout\ : std_logic;
SIGNAL \Die|FSM|count[25]~DUPLICATE_q\ : std_logic;
SIGNAL \Die|FSM|Add0~98\ : std_logic;
SIGNAL \Die|FSM|Add0~93_sumout\ : std_logic;
SIGNAL \Die|FSM|Add0~94\ : std_logic;
SIGNAL \Die|FSM|Add0~89_sumout\ : std_logic;
SIGNAL \Die|FSM|Add0~90\ : std_logic;
SIGNAL \Die|FSM|Add0~85_sumout\ : std_logic;
SIGNAL \Die|FSM|Add0~86\ : std_logic;
SIGNAL \Die|FSM|Add0~81_sumout\ : std_logic;
SIGNAL \Die|FSM|Add0~82\ : std_logic;
SIGNAL \Die|FSM|Add0~77_sumout\ : std_logic;
SIGNAL \Die|FSM|Add0~78\ : std_logic;
SIGNAL \Die|FSM|Add0~1_sumout\ : std_logic;
SIGNAL \Die|FSM|count[2]~DUPLICATE_q\ : std_logic;
SIGNAL \Die|FSM|count[4]~DUPLICATE_q\ : std_logic;
SIGNAL \Die|FSM|LessThan0~0_combout\ : std_logic;
SIGNAL \Die|FSM|LessThan0~4_combout\ : std_logic;
SIGNAL \Die|FSM|LessThan0~2_combout\ : std_logic;
SIGNAL \Die|FSM|count[7]~DUPLICATE_q\ : std_logic;
SIGNAL \Die|FSM|count[11]~DUPLICATE_q\ : std_logic;
SIGNAL \Die|FSM|LessThan0~1_combout\ : std_logic;
SIGNAL \Die|FSM|count[28]~DUPLICATE_q\ : std_logic;
SIGNAL \Die|FSM|count[30]~DUPLICATE_q\ : std_logic;
SIGNAL \Die|FSM|LessThan0~3_combout\ : std_logic;
SIGNAL \Die|FSM|current_state~9_combout\ : std_logic;
SIGNAL \Die|FSM|Selector1~0_combout\ : std_logic;
SIGNAL \SW[8]~input_o\ : std_logic;
SIGNAL \Die|FSM|current_state.C~q\ : std_logic;
SIGNAL \Die|FSM|current_state.E~q\ : std_logic;
SIGNAL \Die|FSM|current_state~10_combout\ : std_logic;
SIGNAL \Die|FSM|current_state.F~q\ : std_logic;
SIGNAL \Die|FSM|Selector0~0_combout\ : std_logic;
SIGNAL \Die|FSM|current_state.A~q\ : std_logic;
SIGNAL \Die|FSM|current_state~11_combout\ : std_logic;
SIGNAL \Die|FSM|current_state.B~q\ : std_logic;
SIGNAL \SW[2]~input_o\ : std_logic;
SIGNAL \SW[3]~input_o\ : std_logic;
SIGNAL \SW[4]~input_o\ : std_logic;
SIGNAL \SW[5]~input_o\ : std_logic;
SIGNAL \Die|MultA|Mux0~0_combout\ : std_logic;
SIGNAL \Die|MultA|Mux3~0_combout\ : std_logic;
SIGNAL \Die|Adder|Add0~2\ : std_logic;
SIGNAL \Die|Adder|Add0~5_sumout\ : std_logic;
SIGNAL \Die|MultA|Mux1~0_combout\ : std_logic;
SIGNAL \SW[6]~input_o\ : std_logic;
SIGNAL \Die|RegA|Add1~1_combout\ : std_logic;
SIGNAL \SW[7]~input_o\ : std_logic;
SIGNAL \Die|RegA|Add1~2_combout\ : std_logic;
SIGNAL \Die|MultA|Mux1~1_combout\ : std_logic;
SIGNAL \Die|RegA|Add1~0_combout\ : std_logic;
SIGNAL \Die|MultA|Mux2~0_combout\ : std_logic;
SIGNAL \Die|Adder|Add0~6\ : std_logic;
SIGNAL \Die|Adder|Add0~9_sumout\ : std_logic;
SIGNAL \Die|MultA|Mux0~1_combout\ : std_logic;
SIGNAL \Die|MultA|Mux0~2_combout\ : std_logic;
SIGNAL \Die|Adder|Add0~14\ : std_logic;
SIGNAL \Die|Adder|Add0~17_sumout\ : std_logic;
SIGNAL \Die|RegC|internal_d[4]~1_combout\ : std_logic;
SIGNAL \Die|RegC|internal_d[0]~0_combout\ : std_logic;
SIGNAL \Die|Adder|Add0~10\ : std_logic;
SIGNAL \Die|Adder|Add0~13_sumout\ : std_logic;
SIGNAL \Die|RegB|internal_d~4_combout\ : std_logic;
SIGNAL \Die|RegB|internal_d[1]~1_combout\ : std_logic;
SIGNAL \SW[1]~input_o\ : std_logic;
SIGNAL \Die|RegB|internal_d~2_combout\ : std_logic;
SIGNAL \Die|RegB|internal_d~5_combout\ : std_logic;
SIGNAL \Die|Adder|Add0~1_sumout\ : std_logic;
SIGNAL \Die|RegB|internal_d~3_combout\ : std_logic;
SIGNAL \SW[0]~input_o\ : std_logic;
SIGNAL \Die|RegB|internal_d~0_combout\ : std_logic;
SIGNAL \Die|FSM|busy~0_combout\ : std_logic;
SIGNAL \Die|RegC|internal_d\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \Die|RegB|internal_d\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \Die|FSM|count\ : std_logic_vector(31 DOWNTO 0);
SIGNAL \Die|FSM|ALT_INV_count[19]~DUPLICATE_q\ : std_logic;
SIGNAL \Die|FSM|ALT_INV_count[22]~DUPLICATE_q\ : std_logic;
SIGNAL \Die|FSM|ALT_INV_count[23]~DUPLICATE_q\ : std_logic;
SIGNAL \Die|FSM|ALT_INV_count[25]~DUPLICATE_q\ : std_logic;
SIGNAL \Die|FSM|ALT_INV_count[28]~DUPLICATE_q\ : std_logic;
SIGNAL \Die|FSM|ALT_INV_count[30]~DUPLICATE_q\ : std_logic;
SIGNAL \Die|FSM|ALT_INV_count[13]~DUPLICATE_q\ : std_logic;
SIGNAL \Die|FSM|ALT_INV_count[14]~DUPLICATE_q\ : std_logic;
SIGNAL \Die|FSM|ALT_INV_count[16]~DUPLICATE_q\ : std_logic;
SIGNAL \Die|FSM|ALT_INV_count[7]~DUPLICATE_q\ : std_logic;
SIGNAL \Die|FSM|ALT_INV_count[8]~DUPLICATE_q\ : std_logic;
SIGNAL \Die|FSM|ALT_INV_count[9]~DUPLICATE_q\ : std_logic;
SIGNAL \Die|FSM|ALT_INV_count[11]~DUPLICATE_q\ : std_logic;
SIGNAL \Die|FSM|ALT_INV_count[2]~DUPLICATE_q\ : std_logic;
SIGNAL \Die|FSM|ALT_INV_count[4]~DUPLICATE_q\ : std_logic;
SIGNAL \Die|FSM|ALT_INV_count[31]~DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_SW[7]~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[6]~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[5]~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[4]~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[8]~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[9]~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[3]~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[2]~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[1]~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[0]~input_o\ : std_logic;
SIGNAL \Die|FSM|ALT_INV_count\ : std_logic_vector(31 DOWNTO 0);
SIGNAL \Die|MultA|ALT_INV_Mux0~2_combout\ : std_logic;
SIGNAL \Die|MultA|ALT_INV_Mux0~1_combout\ : std_logic;
SIGNAL \Die|MultA|ALT_INV_Mux1~1_combout\ : std_logic;
SIGNAL \Die|RegA|ALT_INV_Add1~2_combout\ : std_logic;
SIGNAL \Die|RegA|ALT_INV_Add1~1_combout\ : std_logic;
SIGNAL \Die|MultA|ALT_INV_Mux2~0_combout\ : std_logic;
SIGNAL \Die|RegA|ALT_INV_Add1~0_combout\ : std_logic;
SIGNAL \Die|MultA|ALT_INV_Mux1~0_combout\ : std_logic;
SIGNAL \Die|MultA|ALT_INV_Mux3~0_combout\ : std_logic;
SIGNAL \Die|MultA|ALT_INV_Mux0~0_combout\ : std_logic;
SIGNAL \Die|RegB|ALT_INV_internal_d\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \Die|FSM|ALT_INV_current_state~9_combout\ : std_logic;
SIGNAL \Die|FSM|ALT_INV_LessThan0~4_combout\ : std_logic;
SIGNAL \Die|FSM|ALT_INV_LessThan0~3_combout\ : std_logic;
SIGNAL \Die|FSM|ALT_INV_LessThan0~2_combout\ : std_logic;
SIGNAL \Die|FSM|ALT_INV_LessThan0~1_combout\ : std_logic;
SIGNAL \Die|FSM|ALT_INV_LessThan0~0_combout\ : std_logic;
SIGNAL \Die|RegC|ALT_INV_internal_d\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \Die|FSM|ALT_INV_current_state.C~q\ : std_logic;
SIGNAL \Die|FSM|ALT_INV_current_state.E~q\ : std_logic;
SIGNAL \Die|FSM|ALT_INV_current_state.B~q\ : std_logic;
SIGNAL \Die|FSM|ALT_INV_busy~0_combout\ : std_logic;
SIGNAL \Die|FSM|ALT_INV_current_state.F~q\ : std_logic;
SIGNAL \Die|FSM|ALT_INV_current_state.A~q\ : std_logic;
SIGNAL \Die|FSM|ALT_INV_Add0~57_sumout\ : std_logic;
SIGNAL \Die|Adder|ALT_INV_Add0~17_sumout\ : std_logic;

BEGIN

ww_KEY <= KEY;
ww_SW <= SW;
LEDR <= ww_LEDR;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;
\Die|FSM|ALT_INV_count[19]~DUPLICATE_q\ <= NOT \Die|FSM|count[19]~DUPLICATE_q\;
\Die|FSM|ALT_INV_count[22]~DUPLICATE_q\ <= NOT \Die|FSM|count[22]~DUPLICATE_q\;
\Die|FSM|ALT_INV_count[23]~DUPLICATE_q\ <= NOT \Die|FSM|count[23]~DUPLICATE_q\;
\Die|FSM|ALT_INV_count[25]~DUPLICATE_q\ <= NOT \Die|FSM|count[25]~DUPLICATE_q\;
\Die|FSM|ALT_INV_count[28]~DUPLICATE_q\ <= NOT \Die|FSM|count[28]~DUPLICATE_q\;
\Die|FSM|ALT_INV_count[30]~DUPLICATE_q\ <= NOT \Die|FSM|count[30]~DUPLICATE_q\;
\Die|FSM|ALT_INV_count[13]~DUPLICATE_q\ <= NOT \Die|FSM|count[13]~DUPLICATE_q\;
\Die|FSM|ALT_INV_count[14]~DUPLICATE_q\ <= NOT \Die|FSM|count[14]~DUPLICATE_q\;
\Die|FSM|ALT_INV_count[16]~DUPLICATE_q\ <= NOT \Die|FSM|count[16]~DUPLICATE_q\;
\Die|FSM|ALT_INV_count[7]~DUPLICATE_q\ <= NOT \Die|FSM|count[7]~DUPLICATE_q\;
\Die|FSM|ALT_INV_count[8]~DUPLICATE_q\ <= NOT \Die|FSM|count[8]~DUPLICATE_q\;
\Die|FSM|ALT_INV_count[9]~DUPLICATE_q\ <= NOT \Die|FSM|count[9]~DUPLICATE_q\;
\Die|FSM|ALT_INV_count[11]~DUPLICATE_q\ <= NOT \Die|FSM|count[11]~DUPLICATE_q\;
\Die|FSM|ALT_INV_count[2]~DUPLICATE_q\ <= NOT \Die|FSM|count[2]~DUPLICATE_q\;
\Die|FSM|ALT_INV_count[4]~DUPLICATE_q\ <= NOT \Die|FSM|count[4]~DUPLICATE_q\;
\Die|FSM|ALT_INV_count[31]~DUPLICATE_q\ <= NOT \Die|FSM|count[31]~DUPLICATE_q\;
\ALT_INV_SW[7]~input_o\ <= NOT \SW[7]~input_o\;
\ALT_INV_SW[6]~input_o\ <= NOT \SW[6]~input_o\;
\ALT_INV_SW[5]~input_o\ <= NOT \SW[5]~input_o\;
\ALT_INV_SW[4]~input_o\ <= NOT \SW[4]~input_o\;
\ALT_INV_SW[8]~input_o\ <= NOT \SW[8]~input_o\;
\ALT_INV_SW[9]~input_o\ <= NOT \SW[9]~input_o\;
\ALT_INV_SW[3]~input_o\ <= NOT \SW[3]~input_o\;
\ALT_INV_SW[2]~input_o\ <= NOT \SW[2]~input_o\;
\ALT_INV_SW[1]~input_o\ <= NOT \SW[1]~input_o\;
\ALT_INV_SW[0]~input_o\ <= NOT \SW[0]~input_o\;
\Die|FSM|ALT_INV_count\(0) <= NOT \Die|FSM|count\(0);
\Die|MultA|ALT_INV_Mux0~2_combout\ <= NOT \Die|MultA|Mux0~2_combout\;
\Die|MultA|ALT_INV_Mux0~1_combout\ <= NOT \Die|MultA|Mux0~1_combout\;
\Die|MultA|ALT_INV_Mux1~1_combout\ <= NOT \Die|MultA|Mux1~1_combout\;
\Die|RegA|ALT_INV_Add1~2_combout\ <= NOT \Die|RegA|Add1~2_combout\;
\Die|RegA|ALT_INV_Add1~1_combout\ <= NOT \Die|RegA|Add1~1_combout\;
\Die|MultA|ALT_INV_Mux2~0_combout\ <= NOT \Die|MultA|Mux2~0_combout\;
\Die|RegA|ALT_INV_Add1~0_combout\ <= NOT \Die|RegA|Add1~0_combout\;
\Die|MultA|ALT_INV_Mux1~0_combout\ <= NOT \Die|MultA|Mux1~0_combout\;
\Die|MultA|ALT_INV_Mux3~0_combout\ <= NOT \Die|MultA|Mux3~0_combout\;
\Die|MultA|ALT_INV_Mux0~0_combout\ <= NOT \Die|MultA|Mux0~0_combout\;
\Die|RegB|ALT_INV_internal_d\(0) <= NOT \Die|RegB|internal_d\(0);
\Die|FSM|ALT_INV_current_state~9_combout\ <= NOT \Die|FSM|current_state~9_combout\;
\Die|FSM|ALT_INV_LessThan0~4_combout\ <= NOT \Die|FSM|LessThan0~4_combout\;
\Die|FSM|ALT_INV_count\(19) <= NOT \Die|FSM|count\(19);
\Die|FSM|ALT_INV_count\(20) <= NOT \Die|FSM|count\(20);
\Die|FSM|ALT_INV_count\(21) <= NOT \Die|FSM|count\(21);
\Die|FSM|ALT_INV_count\(22) <= NOT \Die|FSM|count\(22);
\Die|FSM|ALT_INV_count\(23) <= NOT \Die|FSM|count\(23);
\Die|FSM|ALT_INV_count\(24) <= NOT \Die|FSM|count\(24);
\Die|FSM|ALT_INV_LessThan0~3_combout\ <= NOT \Die|FSM|LessThan0~3_combout\;
\Die|FSM|ALT_INV_count\(25) <= NOT \Die|FSM|count\(25);
\Die|FSM|ALT_INV_count\(26) <= NOT \Die|FSM|count\(26);
\Die|FSM|ALT_INV_count\(27) <= NOT \Die|FSM|count\(27);
\Die|FSM|ALT_INV_count\(28) <= NOT \Die|FSM|count\(28);
\Die|FSM|ALT_INV_count\(29) <= NOT \Die|FSM|count\(29);
\Die|FSM|ALT_INV_count\(30) <= NOT \Die|FSM|count\(30);
\Die|FSM|ALT_INV_LessThan0~2_combout\ <= NOT \Die|FSM|LessThan0~2_combout\;
\Die|FSM|ALT_INV_count\(13) <= NOT \Die|FSM|count\(13);
\Die|FSM|ALT_INV_count\(14) <= NOT \Die|FSM|count\(14);
\Die|FSM|ALT_INV_count\(15) <= NOT \Die|FSM|count\(15);
\Die|FSM|ALT_INV_count\(16) <= NOT \Die|FSM|count\(16);
\Die|FSM|ALT_INV_count\(17) <= NOT \Die|FSM|count\(17);
\Die|FSM|ALT_INV_count\(18) <= NOT \Die|FSM|count\(18);
\Die|FSM|ALT_INV_LessThan0~1_combout\ <= NOT \Die|FSM|LessThan0~1_combout\;
\Die|FSM|ALT_INV_count\(7) <= NOT \Die|FSM|count\(7);
\Die|FSM|ALT_INV_count\(8) <= NOT \Die|FSM|count\(8);
\Die|FSM|ALT_INV_count\(9) <= NOT \Die|FSM|count\(9);
\Die|FSM|ALT_INV_count\(10) <= NOT \Die|FSM|count\(10);
\Die|FSM|ALT_INV_count\(11) <= NOT \Die|FSM|count\(11);
\Die|FSM|ALT_INV_count\(12) <= NOT \Die|FSM|count\(12);
\Die|FSM|ALT_INV_LessThan0~0_combout\ <= NOT \Die|FSM|LessThan0~0_combout\;
\Die|FSM|ALT_INV_count\(1) <= NOT \Die|FSM|count\(1);
\Die|FSM|ALT_INV_count\(2) <= NOT \Die|FSM|count\(2);
\Die|FSM|ALT_INV_count\(3) <= NOT \Die|FSM|count\(3);
\Die|FSM|ALT_INV_count\(4) <= NOT \Die|FSM|count\(4);
\Die|FSM|ALT_INV_count\(5) <= NOT \Die|FSM|count\(5);
\Die|FSM|ALT_INV_count\(6) <= NOT \Die|FSM|count\(6);
\Die|FSM|ALT_INV_count\(31) <= NOT \Die|FSM|count\(31);
\Die|RegC|ALT_INV_internal_d\(4) <= NOT \Die|RegC|internal_d\(4);
\Die|FSM|ALT_INV_current_state.C~q\ <= NOT \Die|FSM|current_state.C~q\;
\Die|FSM|ALT_INV_current_state.E~q\ <= NOT \Die|FSM|current_state.E~q\;
\Die|FSM|ALT_INV_current_state.B~q\ <= NOT \Die|FSM|current_state.B~q\;
\Die|FSM|ALT_INV_busy~0_combout\ <= NOT \Die|FSM|busy~0_combout\;
\Die|FSM|ALT_INV_current_state.F~q\ <= NOT \Die|FSM|current_state.F~q\;
\Die|FSM|ALT_INV_current_state.A~q\ <= NOT \Die|FSM|current_state.A~q\;
\Die|RegB|ALT_INV_internal_d\(4) <= NOT \Die|RegB|internal_d\(4);
\Die|RegB|ALT_INV_internal_d\(3) <= NOT \Die|RegB|internal_d\(3);
\Die|RegB|ALT_INV_internal_d\(2) <= NOT \Die|RegB|internal_d\(2);
\Die|RegB|ALT_INV_internal_d\(1) <= NOT \Die|RegB|internal_d\(1);
\Die|FSM|ALT_INV_Add0~57_sumout\ <= NOT \Die|FSM|Add0~57_sumout\;
\Die|Adder|ALT_INV_Add0~17_sumout\ <= NOT \Die|Adder|Add0~17_sumout\;
\Die|RegC|ALT_INV_internal_d\(3) <= NOT \Die|RegC|internal_d\(3);
\Die|RegC|ALT_INV_internal_d\(2) <= NOT \Die|RegC|internal_d\(2);
\Die|RegC|ALT_INV_internal_d\(1) <= NOT \Die|RegC|internal_d\(1);
\Die|RegC|ALT_INV_internal_d\(0) <= NOT \Die|RegC|internal_d\(0);

-- Location: IOOBUF_X52_Y0_N2
\LEDR[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \Die|RegB|internal_d\(1),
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
	i => \Die|RegB|internal_d\(2),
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
	i => \Die|RegB|internal_d\(3),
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
	i => \Die|RegB|internal_d\(4),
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
	i => \Die|RegC|internal_d\(0),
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
	i => \Die|RegC|internal_d\(1),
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
	i => \Die|RegC|internal_d\(2),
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
	i => \Die|RegC|internal_d\(3),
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
	i => \Die|FSM|ALT_INV_busy~0_combout\,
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
	i => \Die|FSM|current_state.F~q\,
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

-- Location: FF_X30_Y1_N32
\Die|FSM|count[31]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|Add0~1_sumout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count[31]~DUPLICATE_q\);

-- Location: LABCELL_X29_Y2_N36
\Die|FSM|count[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|FSM|count[0]~0_combout\ = ( !\Die|FSM|count\(0) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111000000000000000011111111111111110000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \Die|FSM|ALT_INV_count\(0),
	combout => \Die|FSM|count[0]~0_combout\);

-- Location: FF_X30_Y2_N50
\Die|FSM|count[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	asdata => \Die|FSM|count[0]~0_combout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count\(0));

-- Location: LABCELL_X30_Y2_N0
\Die|FSM|Add0~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|FSM|Add0~25_sumout\ = SUM(( \Die|FSM|count\(1) ) + ( \Die|FSM|count\(0) ) + ( !VCC ))
-- \Die|FSM|Add0~26\ = CARRY(( \Die|FSM|count\(1) ) + ( \Die|FSM|count\(0) ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000110011001100110000000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Die|FSM|ALT_INV_count\(1),
	datab => \Die|FSM|ALT_INV_count\(0),
	cin => GND,
	sumout => \Die|FSM|Add0~25_sumout\,
	cout => \Die|FSM|Add0~26\);

-- Location: FF_X30_Y2_N2
\Die|FSM|count[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|Add0~25_sumout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count\(1));

-- Location: LABCELL_X30_Y2_N3
\Die|FSM|Add0~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|FSM|Add0~21_sumout\ = SUM(( \Die|FSM|count\(2) ) + ( GND ) + ( \Die|FSM|Add0~26\ ))
-- \Die|FSM|Add0~22\ = CARRY(( \Die|FSM|count\(2) ) + ( GND ) + ( \Die|FSM|Add0~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Die|FSM|ALT_INV_count\(2),
	cin => \Die|FSM|Add0~26\,
	sumout => \Die|FSM|Add0~21_sumout\,
	cout => \Die|FSM|Add0~22\);

-- Location: FF_X30_Y2_N4
\Die|FSM|count[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|Add0~21_sumout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count\(2));

-- Location: LABCELL_X30_Y2_N6
\Die|FSM|Add0~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|FSM|Add0~17_sumout\ = SUM(( \Die|FSM|count\(3) ) + ( GND ) + ( \Die|FSM|Add0~22\ ))
-- \Die|FSM|Add0~18\ = CARRY(( \Die|FSM|count\(3) ) + ( GND ) + ( \Die|FSM|Add0~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Die|FSM|ALT_INV_count\(3),
	cin => \Die|FSM|Add0~22\,
	sumout => \Die|FSM|Add0~17_sumout\,
	cout => \Die|FSM|Add0~18\);

-- Location: FF_X30_Y2_N8
\Die|FSM|count[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|Add0~17_sumout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count\(3));

-- Location: LABCELL_X30_Y2_N9
\Die|FSM|Add0~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|FSM|Add0~13_sumout\ = SUM(( \Die|FSM|count\(4) ) + ( GND ) + ( \Die|FSM|Add0~18\ ))
-- \Die|FSM|Add0~14\ = CARRY(( \Die|FSM|count\(4) ) + ( GND ) + ( \Die|FSM|Add0~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Die|FSM|ALT_INV_count\(4),
	cin => \Die|FSM|Add0~18\,
	sumout => \Die|FSM|Add0~13_sumout\,
	cout => \Die|FSM|Add0~14\);

-- Location: FF_X30_Y2_N10
\Die|FSM|count[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|Add0~13_sumout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count\(4));

-- Location: LABCELL_X30_Y2_N12
\Die|FSM|Add0~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|FSM|Add0~9_sumout\ = SUM(( \Die|FSM|count\(5) ) + ( GND ) + ( \Die|FSM|Add0~14\ ))
-- \Die|FSM|Add0~10\ = CARRY(( \Die|FSM|count\(5) ) + ( GND ) + ( \Die|FSM|Add0~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Die|FSM|ALT_INV_count\(5),
	cin => \Die|FSM|Add0~14\,
	sumout => \Die|FSM|Add0~9_sumout\,
	cout => \Die|FSM|Add0~10\);

-- Location: FF_X30_Y2_N14
\Die|FSM|count[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|Add0~9_sumout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count\(5));

-- Location: LABCELL_X30_Y2_N15
\Die|FSM|Add0~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|FSM|Add0~5_sumout\ = SUM(( \Die|FSM|count\(6) ) + ( GND ) + ( \Die|FSM|Add0~10\ ))
-- \Die|FSM|Add0~6\ = CARRY(( \Die|FSM|count\(6) ) + ( GND ) + ( \Die|FSM|Add0~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Die|FSM|ALT_INV_count\(6),
	cin => \Die|FSM|Add0~10\,
	sumout => \Die|FSM|Add0~5_sumout\,
	cout => \Die|FSM|Add0~6\);

-- Location: FF_X30_Y2_N17
\Die|FSM|count[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|Add0~5_sumout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count\(6));

-- Location: LABCELL_X30_Y2_N18
\Die|FSM|Add0~49\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|FSM|Add0~49_sumout\ = SUM(( \Die|FSM|count\(7) ) + ( GND ) + ( \Die|FSM|Add0~6\ ))
-- \Die|FSM|Add0~50\ = CARRY(( \Die|FSM|count\(7) ) + ( GND ) + ( \Die|FSM|Add0~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Die|FSM|ALT_INV_count\(7),
	cin => \Die|FSM|Add0~6\,
	sumout => \Die|FSM|Add0~49_sumout\,
	cout => \Die|FSM|Add0~50\);

-- Location: FF_X30_Y2_N19
\Die|FSM|count[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|Add0~49_sumout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count\(7));

-- Location: LABCELL_X30_Y2_N21
\Die|FSM|Add0~45\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|FSM|Add0~45_sumout\ = SUM(( \Die|FSM|count[8]~DUPLICATE_q\ ) + ( GND ) + ( \Die|FSM|Add0~50\ ))
-- \Die|FSM|Add0~46\ = CARRY(( \Die|FSM|count[8]~DUPLICATE_q\ ) + ( GND ) + ( \Die|FSM|Add0~50\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Die|FSM|ALT_INV_count[8]~DUPLICATE_q\,
	cin => \Die|FSM|Add0~50\,
	sumout => \Die|FSM|Add0~45_sumout\,
	cout => \Die|FSM|Add0~46\);

-- Location: FF_X30_Y2_N22
\Die|FSM|count[8]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|Add0~45_sumout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count[8]~DUPLICATE_q\);

-- Location: LABCELL_X30_Y2_N24
\Die|FSM|Add0~41\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|FSM|Add0~41_sumout\ = SUM(( \Die|FSM|count[9]~DUPLICATE_q\ ) + ( GND ) + ( \Die|FSM|Add0~46\ ))
-- \Die|FSM|Add0~42\ = CARRY(( \Die|FSM|count[9]~DUPLICATE_q\ ) + ( GND ) + ( \Die|FSM|Add0~46\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Die|FSM|ALT_INV_count[9]~DUPLICATE_q\,
	cin => \Die|FSM|Add0~46\,
	sumout => \Die|FSM|Add0~41_sumout\,
	cout => \Die|FSM|Add0~42\);

-- Location: FF_X30_Y2_N25
\Die|FSM|count[9]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|Add0~41_sumout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count[9]~DUPLICATE_q\);

-- Location: LABCELL_X30_Y2_N27
\Die|FSM|Add0~37\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|FSM|Add0~37_sumout\ = SUM(( \Die|FSM|count\(10) ) + ( GND ) + ( \Die|FSM|Add0~42\ ))
-- \Die|FSM|Add0~38\ = CARRY(( \Die|FSM|count\(10) ) + ( GND ) + ( \Die|FSM|Add0~42\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Die|FSM|ALT_INV_count\(10),
	cin => \Die|FSM|Add0~42\,
	sumout => \Die|FSM|Add0~37_sumout\,
	cout => \Die|FSM|Add0~38\);

-- Location: FF_X30_Y2_N29
\Die|FSM|count[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|Add0~37_sumout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count\(10));

-- Location: LABCELL_X30_Y2_N30
\Die|FSM|Add0~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|FSM|Add0~33_sumout\ = SUM(( \Die|FSM|count\(11) ) + ( GND ) + ( \Die|FSM|Add0~38\ ))
-- \Die|FSM|Add0~34\ = CARRY(( \Die|FSM|count\(11) ) + ( GND ) + ( \Die|FSM|Add0~38\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Die|FSM|ALT_INV_count\(11),
	cin => \Die|FSM|Add0~38\,
	sumout => \Die|FSM|Add0~33_sumout\,
	cout => \Die|FSM|Add0~34\);

-- Location: FF_X30_Y2_N32
\Die|FSM|count[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|Add0~33_sumout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count\(11));

-- Location: LABCELL_X30_Y2_N33
\Die|FSM|Add0~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|FSM|Add0~29_sumout\ = SUM(( \Die|FSM|count\(12) ) + ( GND ) + ( \Die|FSM|Add0~34\ ))
-- \Die|FSM|Add0~30\ = CARRY(( \Die|FSM|count\(12) ) + ( GND ) + ( \Die|FSM|Add0~34\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Die|FSM|ALT_INV_count\(12),
	cin => \Die|FSM|Add0~34\,
	sumout => \Die|FSM|Add0~29_sumout\,
	cout => \Die|FSM|Add0~30\);

-- Location: FF_X30_Y2_N35
\Die|FSM|count[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|Add0~29_sumout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count\(12));

-- Location: LABCELL_X30_Y2_N36
\Die|FSM|Add0~73\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|FSM|Add0~73_sumout\ = SUM(( \Die|FSM|count[13]~DUPLICATE_q\ ) + ( GND ) + ( \Die|FSM|Add0~30\ ))
-- \Die|FSM|Add0~74\ = CARRY(( \Die|FSM|count[13]~DUPLICATE_q\ ) + ( GND ) + ( \Die|FSM|Add0~30\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Die|FSM|ALT_INV_count[13]~DUPLICATE_q\,
	cin => \Die|FSM|Add0~30\,
	sumout => \Die|FSM|Add0~73_sumout\,
	cout => \Die|FSM|Add0~74\);

-- Location: FF_X30_Y2_N38
\Die|FSM|count[13]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|Add0~73_sumout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count[13]~DUPLICATE_q\);

-- Location: LABCELL_X30_Y2_N39
\Die|FSM|Add0~69\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|FSM|Add0~69_sumout\ = SUM(( \Die|FSM|count[14]~DUPLICATE_q\ ) + ( GND ) + ( \Die|FSM|Add0~74\ ))
-- \Die|FSM|Add0~70\ = CARRY(( \Die|FSM|count[14]~DUPLICATE_q\ ) + ( GND ) + ( \Die|FSM|Add0~74\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Die|FSM|ALT_INV_count[14]~DUPLICATE_q\,
	cin => \Die|FSM|Add0~74\,
	sumout => \Die|FSM|Add0~69_sumout\,
	cout => \Die|FSM|Add0~70\);

-- Location: FF_X30_Y2_N40
\Die|FSM|count[14]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|Add0~69_sumout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count[14]~DUPLICATE_q\);

-- Location: LABCELL_X30_Y2_N42
\Die|FSM|Add0~65\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|FSM|Add0~65_sumout\ = SUM(( \Die|FSM|count\(15) ) + ( GND ) + ( \Die|FSM|Add0~70\ ))
-- \Die|FSM|Add0~66\ = CARRY(( \Die|FSM|count\(15) ) + ( GND ) + ( \Die|FSM|Add0~70\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Die|FSM|ALT_INV_count\(15),
	cin => \Die|FSM|Add0~70\,
	sumout => \Die|FSM|Add0~65_sumout\,
	cout => \Die|FSM|Add0~66\);

-- Location: FF_X30_Y2_N44
\Die|FSM|count[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|Add0~65_sumout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count\(15));

-- Location: LABCELL_X30_Y2_N45
\Die|FSM|Add0~61\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|FSM|Add0~61_sumout\ = SUM(( \Die|FSM|count[16]~DUPLICATE_q\ ) + ( GND ) + ( \Die|FSM|Add0~66\ ))
-- \Die|FSM|Add0~62\ = CARRY(( \Die|FSM|count[16]~DUPLICATE_q\ ) + ( GND ) + ( \Die|FSM|Add0~66\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Die|FSM|ALT_INV_count[16]~DUPLICATE_q\,
	cin => \Die|FSM|Add0~66\,
	sumout => \Die|FSM|Add0~61_sumout\,
	cout => \Die|FSM|Add0~62\);

-- Location: FF_X30_Y2_N46
\Die|FSM|count[16]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|Add0~61_sumout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count[16]~DUPLICATE_q\);

-- Location: LABCELL_X30_Y2_N48
\Die|FSM|Add0~57\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|FSM|Add0~57_sumout\ = SUM(( \Die|FSM|count\(17) ) + ( GND ) + ( \Die|FSM|Add0~62\ ))
-- \Die|FSM|Add0~58\ = CARRY(( \Die|FSM|count\(17) ) + ( GND ) + ( \Die|FSM|Add0~62\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Die|FSM|ALT_INV_count\(17),
	cin => \Die|FSM|Add0~62\,
	sumout => \Die|FSM|Add0~57_sumout\,
	cout => \Die|FSM|Add0~58\);

-- Location: LABCELL_X29_Y2_N24
\Die|FSM|count[17]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|FSM|count[17]~feeder_combout\ = ( \Die|FSM|Add0~57_sumout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \Die|FSM|ALT_INV_Add0~57_sumout\,
	combout => \Die|FSM|count[17]~feeder_combout\);

-- Location: FF_X29_Y2_N25
\Die|FSM|count[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|count[17]~feeder_combout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count\(17));

-- Location: LABCELL_X30_Y2_N51
\Die|FSM|Add0~53\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|FSM|Add0~53_sumout\ = SUM(( \Die|FSM|count\(18) ) + ( GND ) + ( \Die|FSM|Add0~58\ ))
-- \Die|FSM|Add0~54\ = CARRY(( \Die|FSM|count\(18) ) + ( GND ) + ( \Die|FSM|Add0~58\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Die|FSM|ALT_INV_count\(18),
	cin => \Die|FSM|Add0~58\,
	sumout => \Die|FSM|Add0~53_sumout\,
	cout => \Die|FSM|Add0~54\);

-- Location: FF_X30_Y2_N53
\Die|FSM|count[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|Add0~53_sumout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count\(18));

-- Location: LABCELL_X30_Y2_N54
\Die|FSM|Add0~121\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|FSM|Add0~121_sumout\ = SUM(( \Die|FSM|count[19]~DUPLICATE_q\ ) + ( GND ) + ( \Die|FSM|Add0~54\ ))
-- \Die|FSM|Add0~122\ = CARRY(( \Die|FSM|count[19]~DUPLICATE_q\ ) + ( GND ) + ( \Die|FSM|Add0~54\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Die|FSM|ALT_INV_count[19]~DUPLICATE_q\,
	cin => \Die|FSM|Add0~54\,
	sumout => \Die|FSM|Add0~121_sumout\,
	cout => \Die|FSM|Add0~122\);

-- Location: FF_X30_Y2_N55
\Die|FSM|count[19]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|Add0~121_sumout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count[19]~DUPLICATE_q\);

-- Location: LABCELL_X30_Y2_N57
\Die|FSM|Add0~117\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|FSM|Add0~117_sumout\ = SUM(( \Die|FSM|count\(20) ) + ( GND ) + ( \Die|FSM|Add0~122\ ))
-- \Die|FSM|Add0~118\ = CARRY(( \Die|FSM|count\(20) ) + ( GND ) + ( \Die|FSM|Add0~122\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Die|FSM|ALT_INV_count\(20),
	cin => \Die|FSM|Add0~122\,
	sumout => \Die|FSM|Add0~117_sumout\,
	cout => \Die|FSM|Add0~118\);

-- Location: FF_X30_Y2_N59
\Die|FSM|count[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|Add0~117_sumout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count\(20));

-- Location: LABCELL_X30_Y1_N0
\Die|FSM|Add0~113\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|FSM|Add0~113_sumout\ = SUM(( \Die|FSM|count\(21) ) + ( GND ) + ( \Die|FSM|Add0~118\ ))
-- \Die|FSM|Add0~114\ = CARRY(( \Die|FSM|count\(21) ) + ( GND ) + ( \Die|FSM|Add0~118\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Die|FSM|ALT_INV_count\(21),
	cin => \Die|FSM|Add0~118\,
	sumout => \Die|FSM|Add0~113_sumout\,
	cout => \Die|FSM|Add0~114\);

-- Location: FF_X30_Y1_N1
\Die|FSM|count[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|Add0~113_sumout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count\(21));

-- Location: LABCELL_X30_Y1_N3
\Die|FSM|Add0~109\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|FSM|Add0~109_sumout\ = SUM(( \Die|FSM|count[22]~DUPLICATE_q\ ) + ( GND ) + ( \Die|FSM|Add0~114\ ))
-- \Die|FSM|Add0~110\ = CARRY(( \Die|FSM|count[22]~DUPLICATE_q\ ) + ( GND ) + ( \Die|FSM|Add0~114\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Die|FSM|ALT_INV_count[22]~DUPLICATE_q\,
	cin => \Die|FSM|Add0~114\,
	sumout => \Die|FSM|Add0~109_sumout\,
	cout => \Die|FSM|Add0~110\);

-- Location: FF_X30_Y1_N4
\Die|FSM|count[22]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|Add0~109_sumout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count[22]~DUPLICATE_q\);

-- Location: LABCELL_X30_Y1_N6
\Die|FSM|Add0~105\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|FSM|Add0~105_sumout\ = SUM(( \Die|FSM|count[23]~DUPLICATE_q\ ) + ( GND ) + ( \Die|FSM|Add0~110\ ))
-- \Die|FSM|Add0~106\ = CARRY(( \Die|FSM|count[23]~DUPLICATE_q\ ) + ( GND ) + ( \Die|FSM|Add0~110\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Die|FSM|ALT_INV_count[23]~DUPLICATE_q\,
	cin => \Die|FSM|Add0~110\,
	sumout => \Die|FSM|Add0~105_sumout\,
	cout => \Die|FSM|Add0~106\);

-- Location: FF_X30_Y1_N8
\Die|FSM|count[23]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|Add0~105_sumout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count[23]~DUPLICATE_q\);

-- Location: LABCELL_X30_Y1_N9
\Die|FSM|Add0~101\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|FSM|Add0~101_sumout\ = SUM(( \Die|FSM|count\(24) ) + ( GND ) + ( \Die|FSM|Add0~106\ ))
-- \Die|FSM|Add0~102\ = CARRY(( \Die|FSM|count\(24) ) + ( GND ) + ( \Die|FSM|Add0~106\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Die|FSM|ALT_INV_count\(24),
	cin => \Die|FSM|Add0~106\,
	sumout => \Die|FSM|Add0~101_sumout\,
	cout => \Die|FSM|Add0~102\);

-- Location: FF_X30_Y1_N10
\Die|FSM|count[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|Add0~101_sumout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count\(24));

-- Location: LABCELL_X30_Y1_N12
\Die|FSM|Add0~97\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|FSM|Add0~97_sumout\ = SUM(( \Die|FSM|count[25]~DUPLICATE_q\ ) + ( GND ) + ( \Die|FSM|Add0~102\ ))
-- \Die|FSM|Add0~98\ = CARRY(( \Die|FSM|count[25]~DUPLICATE_q\ ) + ( GND ) + ( \Die|FSM|Add0~102\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Die|FSM|ALT_INV_count[25]~DUPLICATE_q\,
	cin => \Die|FSM|Add0~102\,
	sumout => \Die|FSM|Add0~97_sumout\,
	cout => \Die|FSM|Add0~98\);

-- Location: FF_X30_Y1_N14
\Die|FSM|count[25]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|Add0~97_sumout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count[25]~DUPLICATE_q\);

-- Location: LABCELL_X30_Y1_N15
\Die|FSM|Add0~93\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|FSM|Add0~93_sumout\ = SUM(( \Die|FSM|count\(26) ) + ( GND ) + ( \Die|FSM|Add0~98\ ))
-- \Die|FSM|Add0~94\ = CARRY(( \Die|FSM|count\(26) ) + ( GND ) + ( \Die|FSM|Add0~98\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Die|FSM|ALT_INV_count\(26),
	cin => \Die|FSM|Add0~98\,
	sumout => \Die|FSM|Add0~93_sumout\,
	cout => \Die|FSM|Add0~94\);

-- Location: FF_X30_Y1_N16
\Die|FSM|count[26]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|Add0~93_sumout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count\(26));

-- Location: LABCELL_X30_Y1_N18
\Die|FSM|Add0~89\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|FSM|Add0~89_sumout\ = SUM(( \Die|FSM|count\(27) ) + ( GND ) + ( \Die|FSM|Add0~94\ ))
-- \Die|FSM|Add0~90\ = CARRY(( \Die|FSM|count\(27) ) + ( GND ) + ( \Die|FSM|Add0~94\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Die|FSM|ALT_INV_count\(27),
	cin => \Die|FSM|Add0~94\,
	sumout => \Die|FSM|Add0~89_sumout\,
	cout => \Die|FSM|Add0~90\);

-- Location: FF_X30_Y1_N19
\Die|FSM|count[27]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|Add0~89_sumout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count\(27));

-- Location: LABCELL_X30_Y1_N21
\Die|FSM|Add0~85\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|FSM|Add0~85_sumout\ = SUM(( \Die|FSM|count\(28) ) + ( GND ) + ( \Die|FSM|Add0~90\ ))
-- \Die|FSM|Add0~86\ = CARRY(( \Die|FSM|count\(28) ) + ( GND ) + ( \Die|FSM|Add0~90\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Die|FSM|ALT_INV_count\(28),
	cin => \Die|FSM|Add0~90\,
	sumout => \Die|FSM|Add0~85_sumout\,
	cout => \Die|FSM|Add0~86\);

-- Location: FF_X30_Y1_N23
\Die|FSM|count[28]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|Add0~85_sumout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count\(28));

-- Location: LABCELL_X30_Y1_N24
\Die|FSM|Add0~81\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|FSM|Add0~81_sumout\ = SUM(( \Die|FSM|count\(29) ) + ( GND ) + ( \Die|FSM|Add0~86\ ))
-- \Die|FSM|Add0~82\ = CARRY(( \Die|FSM|count\(29) ) + ( GND ) + ( \Die|FSM|Add0~86\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Die|FSM|ALT_INV_count\(29),
	cin => \Die|FSM|Add0~86\,
	sumout => \Die|FSM|Add0~81_sumout\,
	cout => \Die|FSM|Add0~82\);

-- Location: FF_X30_Y1_N25
\Die|FSM|count[29]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|Add0~81_sumout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count\(29));

-- Location: LABCELL_X30_Y1_N27
\Die|FSM|Add0~77\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|FSM|Add0~77_sumout\ = SUM(( \Die|FSM|count\(30) ) + ( GND ) + ( \Die|FSM|Add0~82\ ))
-- \Die|FSM|Add0~78\ = CARRY(( \Die|FSM|count\(30) ) + ( GND ) + ( \Die|FSM|Add0~82\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Die|FSM|ALT_INV_count\(30),
	cin => \Die|FSM|Add0~82\,
	sumout => \Die|FSM|Add0~77_sumout\,
	cout => \Die|FSM|Add0~78\);

-- Location: FF_X30_Y1_N29
\Die|FSM|count[30]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|Add0~77_sumout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count\(30));

-- Location: LABCELL_X30_Y1_N30
\Die|FSM|Add0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|FSM|Add0~1_sumout\ = SUM(( \Die|FSM|count[31]~DUPLICATE_q\ ) + ( GND ) + ( \Die|FSM|Add0~78\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Die|FSM|ALT_INV_count[31]~DUPLICATE_q\,
	cin => \Die|FSM|Add0~78\,
	sumout => \Die|FSM|Add0~1_sumout\);

-- Location: FF_X30_Y1_N31
\Die|FSM|count[31]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|Add0~1_sumout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count\(31));

-- Location: FF_X30_Y2_N5
\Die|FSM|count[2]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|Add0~21_sumout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count[2]~DUPLICATE_q\);

-- Location: FF_X30_Y2_N11
\Die|FSM|count[4]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|Add0~13_sumout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count[4]~DUPLICATE_q\);

-- Location: LABCELL_X31_Y2_N36
\Die|FSM|LessThan0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|FSM|LessThan0~0_combout\ = ( !\Die|FSM|count[4]~DUPLICATE_q\ & ( !\Die|FSM|count\(6) & ( (!\Die|FSM|count\(5) & (!\Die|FSM|count[2]~DUPLICATE_q\ & (!\Die|FSM|count\(3) & !\Die|FSM|count\(1)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Die|FSM|ALT_INV_count\(5),
	datab => \Die|FSM|ALT_INV_count[2]~DUPLICATE_q\,
	datac => \Die|FSM|ALT_INV_count\(3),
	datad => \Die|FSM|ALT_INV_count\(1),
	datae => \Die|FSM|ALT_INV_count[4]~DUPLICATE_q\,
	dataf => \Die|FSM|ALT_INV_count\(6),
	combout => \Die|FSM|LessThan0~0_combout\);

-- Location: FF_X30_Y1_N5
\Die|FSM|count[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|Add0~109_sumout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count\(22));

-- Location: FF_X30_Y2_N56
\Die|FSM|count[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|Add0~121_sumout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count\(19));

-- Location: FF_X30_Y1_N7
\Die|FSM|count[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|Add0~105_sumout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count\(23));

-- Location: LABCELL_X30_Y1_N54
\Die|FSM|LessThan0~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|FSM|LessThan0~4_combout\ = ( !\Die|FSM|count\(23) & ( !\Die|FSM|count\(24) & ( (!\Die|FSM|count\(21) & (!\Die|FSM|count\(20) & (!\Die|FSM|count\(22) & !\Die|FSM|count\(19)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Die|FSM|ALT_INV_count\(21),
	datab => \Die|FSM|ALT_INV_count\(20),
	datac => \Die|FSM|ALT_INV_count\(22),
	datad => \Die|FSM|ALT_INV_count\(19),
	datae => \Die|FSM|ALT_INV_count\(23),
	dataf => \Die|FSM|ALT_INV_count\(24),
	combout => \Die|FSM|LessThan0~4_combout\);

-- Location: FF_X30_Y2_N41
\Die|FSM|count[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|Add0~69_sumout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count\(14));

-- Location: FF_X30_Y2_N37
\Die|FSM|count[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|Add0~73_sumout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count\(13));

-- Location: FF_X30_Y2_N47
\Die|FSM|count[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|Add0~61_sumout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count\(16));

-- Location: LABCELL_X29_Y2_N18
\Die|FSM|LessThan0~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|FSM|LessThan0~2_combout\ = ( !\Die|FSM|count\(16) & ( !\Die|FSM|count\(18) & ( (!\Die|FSM|count\(14) & (!\Die|FSM|count\(17) & (!\Die|FSM|count\(15) & !\Die|FSM|count\(13)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Die|FSM|ALT_INV_count\(14),
	datab => \Die|FSM|ALT_INV_count\(17),
	datac => \Die|FSM|ALT_INV_count\(15),
	datad => \Die|FSM|ALT_INV_count\(13),
	datae => \Die|FSM|ALT_INV_count\(16),
	dataf => \Die|FSM|ALT_INV_count\(18),
	combout => \Die|FSM|LessThan0~2_combout\);

-- Location: FF_X30_Y2_N23
\Die|FSM|count[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|Add0~45_sumout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count\(8));

-- Location: FF_X30_Y2_N20
\Die|FSM|count[7]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|Add0~49_sumout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count[7]~DUPLICATE_q\);

-- Location: FF_X30_Y2_N31
\Die|FSM|count[11]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|Add0~33_sumout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count[11]~DUPLICATE_q\);

-- Location: FF_X30_Y2_N26
\Die|FSM|count[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|Add0~41_sumout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count\(9));

-- Location: LABCELL_X31_Y2_N18
\Die|FSM|LessThan0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|FSM|LessThan0~1_combout\ = ( !\Die|FSM|count[11]~DUPLICATE_q\ & ( !\Die|FSM|count\(9) & ( (!\Die|FSM|count\(12) & (!\Die|FSM|count\(10) & (!\Die|FSM|count\(8) & !\Die|FSM|count[7]~DUPLICATE_q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Die|FSM|ALT_INV_count\(12),
	datab => \Die|FSM|ALT_INV_count\(10),
	datac => \Die|FSM|ALT_INV_count\(8),
	datad => \Die|FSM|ALT_INV_count[7]~DUPLICATE_q\,
	datae => \Die|FSM|ALT_INV_count[11]~DUPLICATE_q\,
	dataf => \Die|FSM|ALT_INV_count\(9),
	combout => \Die|FSM|LessThan0~1_combout\);

-- Location: FF_X30_Y1_N13
\Die|FSM|count[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|Add0~97_sumout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count\(25));

-- Location: FF_X30_Y1_N22
\Die|FSM|count[28]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|Add0~85_sumout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count[28]~DUPLICATE_q\);

-- Location: FF_X30_Y1_N28
\Die|FSM|count[30]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Die|FSM|current_state.E~q\,
	d => \Die|FSM|Add0~77_sumout\,
	clrn => \Die|FSM|ALT_INV_current_state.F~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|count[30]~DUPLICATE_q\);

-- Location: LABCELL_X30_Y1_N36
\Die|FSM|LessThan0~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|FSM|LessThan0~3_combout\ = ( !\Die|FSM|count[30]~DUPLICATE_q\ & ( !\Die|FSM|count\(29) & ( (!\Die|FSM|count\(27) & (!\Die|FSM|count\(26) & (!\Die|FSM|count\(25) & !\Die|FSM|count[28]~DUPLICATE_q\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Die|FSM|ALT_INV_count\(27),
	datab => \Die|FSM|ALT_INV_count\(26),
	datac => \Die|FSM|ALT_INV_count\(25),
	datad => \Die|FSM|ALT_INV_count[28]~DUPLICATE_q\,
	datae => \Die|FSM|ALT_INV_count[30]~DUPLICATE_q\,
	dataf => \Die|FSM|ALT_INV_count\(29),
	combout => \Die|FSM|LessThan0~3_combout\);

-- Location: LABCELL_X31_Y2_N24
\Die|FSM|current_state~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|FSM|current_state~9_combout\ = ( \Die|FSM|LessThan0~1_combout\ & ( \Die|FSM|LessThan0~3_combout\ & ( (!\Die|FSM|count\(31) & ((!\Die|FSM|LessThan0~0_combout\) # ((!\Die|FSM|LessThan0~4_combout\) # (!\Die|FSM|LessThan0~2_combout\)))) ) ) ) # ( 
-- !\Die|FSM|LessThan0~1_combout\ & ( \Die|FSM|LessThan0~3_combout\ & ( !\Die|FSM|count\(31) ) ) ) # ( \Die|FSM|LessThan0~1_combout\ & ( !\Die|FSM|LessThan0~3_combout\ & ( !\Die|FSM|count\(31) ) ) ) # ( !\Die|FSM|LessThan0~1_combout\ & ( 
-- !\Die|FSM|LessThan0~3_combout\ & ( !\Die|FSM|count\(31) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101010101010101010101010101010101010101010101010101010101000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Die|FSM|ALT_INV_count\(31),
	datab => \Die|FSM|ALT_INV_LessThan0~0_combout\,
	datac => \Die|FSM|ALT_INV_LessThan0~4_combout\,
	datad => \Die|FSM|ALT_INV_LessThan0~2_combout\,
	datae => \Die|FSM|ALT_INV_LessThan0~1_combout\,
	dataf => \Die|FSM|ALT_INV_LessThan0~3_combout\,
	combout => \Die|FSM|current_state~9_combout\);

-- Location: LABCELL_X31_Y2_N0
\Die|FSM|Selector1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|FSM|Selector1~0_combout\ = ( \Die|FSM|current_state~9_combout\ & ( \Die|FSM|current_state.B~q\ ) ) # ( !\Die|FSM|current_state~9_combout\ & ( (\Die|FSM|current_state.B~q\) # (\Die|FSM|current_state.E~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111111111111000011111111111100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Die|FSM|ALT_INV_current_state.E~q\,
	datad => \Die|FSM|ALT_INV_current_state.B~q\,
	dataf => \Die|FSM|ALT_INV_current_state~9_combout\,
	combout => \Die|FSM|Selector1~0_combout\);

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

-- Location: FF_X31_Y2_N2
\Die|FSM|current_state.C\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \KEY[0]~inputCLKENA0_outclk\,
	d => \Die|FSM|Selector1~0_combout\,
	clrn => \ALT_INV_SW[8]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|current_state.C~q\);

-- Location: FF_X31_Y2_N35
\Die|FSM|current_state.E\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \KEY[0]~input_o\,
	asdata => \Die|FSM|current_state.C~q\,
	clrn => \ALT_INV_SW[8]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|current_state.E~q\);

-- Location: LABCELL_X31_Y2_N12
\Die|FSM|current_state~10\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|FSM|current_state~10_combout\ = ( \Die|FSM|current_state~9_combout\ & ( \Die|FSM|current_state.E~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Die|FSM|ALT_INV_current_state.E~q\,
	dataf => \Die|FSM|ALT_INV_current_state~9_combout\,
	combout => \Die|FSM|current_state~10_combout\);

-- Location: FF_X31_Y2_N14
\Die|FSM|current_state.F\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \KEY[0]~inputCLKENA0_outclk\,
	d => \Die|FSM|current_state~10_combout\,
	clrn => \ALT_INV_SW[8]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|current_state.F~q\);

-- Location: LABCELL_X31_Y2_N3
\Die|FSM|Selector0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|FSM|Selector0~0_combout\ = ( !\Die|FSM|current_state.F~q\ & ( (\Die|FSM|current_state.A~q\) # (\SW[9]~input_o\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001111111111001100111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_SW[9]~input_o\,
	datad => \Die|FSM|ALT_INV_current_state.A~q\,
	dataf => \Die|FSM|ALT_INV_current_state.F~q\,
	combout => \Die|FSM|Selector0~0_combout\);

-- Location: FF_X31_Y2_N5
\Die|FSM|current_state.A\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \KEY[0]~inputCLKENA0_outclk\,
	d => \Die|FSM|Selector0~0_combout\,
	clrn => \ALT_INV_SW[8]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|current_state.A~q\);

-- Location: LABCELL_X31_Y2_N51
\Die|FSM|current_state~11\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|FSM|current_state~11_combout\ = ( \SW[9]~input_o\ & ( !\Die|FSM|current_state.A~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \Die|FSM|ALT_INV_current_state.A~q\,
	dataf => \ALT_INV_SW[9]~input_o\,
	combout => \Die|FSM|current_state~11_combout\);

-- Location: FF_X31_Y2_N53
\Die|FSM|current_state.B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \KEY[0]~inputCLKENA0_outclk\,
	d => \Die|FSM|current_state~11_combout\,
	clrn => \ALT_INV_SW[8]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|FSM|current_state.B~q\);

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

-- Location: LABCELL_X31_Y1_N57
\Die|MultA|Mux0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|MultA|Mux0~0_combout\ = ( \Die|RegB|internal_d\(2) & ( !\SW[4]~input_o\ $ (!\SW[5]~input_o\) ) ) # ( !\Die|RegB|internal_d\(2) & ( \SW[5]~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111101011010010110100101101001011010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[4]~input_o\,
	datac => \ALT_INV_SW[5]~input_o\,
	dataf => \Die|RegB|ALT_INV_internal_d\(2),
	combout => \Die|MultA|Mux0~0_combout\);

-- Location: LABCELL_X31_Y1_N51
\Die|MultA|Mux3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|MultA|Mux3~0_combout\ = ( \Die|RegB|internal_d\(1) & ( (!\Die|RegB|internal_d\(2) & \SW[4]~input_o\) ) ) # ( !\Die|RegB|internal_d\(1) & ( (\Die|RegB|internal_d\(2) & \SW[4]~input_o\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010100000101000001010000010100001010000010100000101000001010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Die|RegB|ALT_INV_internal_d\(2),
	datac => \ALT_INV_SW[4]~input_o\,
	dataf => \Die|RegB|ALT_INV_internal_d\(1),
	combout => \Die|MultA|Mux3~0_combout\);

-- Location: LABCELL_X31_Y1_N0
\Die|Adder|Add0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|Adder|Add0~1_sumout\ = SUM(( \Die|RegC|internal_d\(0) ) + ( (\SW[4]~input_o\ & (!\Die|RegB|internal_d\(1) $ (!\Die|RegB|internal_d\(0)))) ) + ( !VCC ))
-- \Die|Adder|Add0~2\ = CARRY(( \Die|RegC|internal_d\(0) ) + ( (\SW[4]~input_o\ & (!\Die|RegB|internal_d\(1) $ (!\Die|RegB|internal_d\(0)))) ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111110011111100100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Die|RegB|ALT_INV_internal_d\(1),
	datab => \Die|RegB|ALT_INV_internal_d\(0),
	datac => \ALT_INV_SW[4]~input_o\,
	datad => \Die|RegC|ALT_INV_internal_d\(0),
	cin => GND,
	sumout => \Die|Adder|Add0~1_sumout\,
	cout => \Die|Adder|Add0~2\);

-- Location: LABCELL_X31_Y1_N3
\Die|Adder|Add0~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|Adder|Add0~5_sumout\ = SUM(( \Die|RegC|internal_d\(1) ) + ( (!\Die|RegB|internal_d\(1) & ((!\Die|RegB|internal_d\(0) & ((\Die|MultA|Mux3~0_combout\))) # (\Die|RegB|internal_d\(0) & (\Die|MultA|Mux0~0_combout\)))) # (\Die|RegB|internal_d\(1) & 
-- ((!\Die|RegB|internal_d\(0) & (\Die|MultA|Mux0~0_combout\)) # (\Die|RegB|internal_d\(0) & ((\Die|MultA|Mux3~0_combout\))))) ) + ( \Die|Adder|Add0~2\ ))
-- \Die|Adder|Add0~6\ = CARRY(( \Die|RegC|internal_d\(1) ) + ( (!\Die|RegB|internal_d\(1) & ((!\Die|RegB|internal_d\(0) & ((\Die|MultA|Mux3~0_combout\))) # (\Die|RegB|internal_d\(0) & (\Die|MultA|Mux0~0_combout\)))) # (\Die|RegB|internal_d\(1) & 
-- ((!\Die|RegB|internal_d\(0) & (\Die|MultA|Mux0~0_combout\)) # (\Die|RegB|internal_d\(0) & ((\Die|MultA|Mux3~0_combout\))))) ) + ( \Die|Adder|Add0~2\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111110010110000000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Die|RegB|ALT_INV_internal_d\(1),
	datab => \Die|RegB|ALT_INV_internal_d\(0),
	datac => \Die|MultA|ALT_INV_Mux0~0_combout\,
	datad => \Die|RegC|ALT_INV_internal_d\(1),
	dataf => \Die|MultA|ALT_INV_Mux3~0_combout\,
	cin => \Die|Adder|Add0~2\,
	sumout => \Die|Adder|Add0~5_sumout\,
	cout => \Die|Adder|Add0~6\);

-- Location: LABCELL_X31_Y1_N45
\Die|MultA|Mux1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|MultA|Mux1~0_combout\ = ( \Die|RegB|internal_d\(2) & ( !\Die|RegB|internal_d\(0) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Die|RegB|ALT_INV_internal_d\(0),
	dataf => \Die|RegB|ALT_INV_internal_d\(2),
	combout => \Die|MultA|Mux1~0_combout\);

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

-- Location: LABCELL_X31_Y1_N42
\Die|RegA|Add1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|RegA|Add1~1_combout\ = ( \SW[5]~input_o\ & ( !\SW[6]~input_o\ ) ) # ( !\SW[5]~input_o\ & ( !\SW[6]~input_o\ $ (!\SW[4]~input_o\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011110000111100001111000011110011001100110011001100110011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_SW[6]~input_o\,
	datac => \ALT_INV_SW[4]~input_o\,
	dataf => \ALT_INV_SW[5]~input_o\,
	combout => \Die|RegA|Add1~1_combout\);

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

-- Location: LABCELL_X30_Y1_N45
\Die|RegA|Add1~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|RegA|Add1~2_combout\ = ( !\SW[5]~input_o\ & ( !\SW[4]~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101010101010101010101010101000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[4]~input_o\,
	dataf => \ALT_INV_SW[5]~input_o\,
	combout => \Die|RegA|Add1~2_combout\);

-- Location: LABCELL_X31_Y1_N18
\Die|MultA|Mux1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|MultA|Mux1~1_combout\ = ( \Die|RegB|internal_d\(0) & ( \Die|RegB|internal_d\(1) & ( (!\Die|RegB|internal_d\(2) & \SW[6]~input_o\) ) ) ) # ( !\Die|RegB|internal_d\(0) & ( \Die|RegB|internal_d\(1) & ( !\SW[7]~input_o\ $ (((!\Die|RegB|internal_d\(2)) # 
-- ((!\SW[6]~input_o\ & \Die|RegA|Add1~2_combout\)))) ) ) ) # ( \Die|RegB|internal_d\(0) & ( !\Die|RegB|internal_d\(1) & ( !\SW[7]~input_o\ $ (((!\Die|RegB|internal_d\(2)) # ((!\SW[6]~input_o\ & \Die|RegA|Add1~2_combout\)))) ) ) ) # ( 
-- !\Die|RegB|internal_d\(0) & ( !\Die|RegB|internal_d\(1) & ( (\Die|RegB|internal_d\(2) & \SW[6]~input_o\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000100010001010110100001111001011010000111100010001000100010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Die|RegB|ALT_INV_internal_d\(2),
	datab => \ALT_INV_SW[6]~input_o\,
	datac => \ALT_INV_SW[7]~input_o\,
	datad => \Die|RegA|ALT_INV_Add1~2_combout\,
	datae => \Die|RegB|ALT_INV_internal_d\(0),
	dataf => \Die|RegB|ALT_INV_internal_d\(1),
	combout => \Die|MultA|Mux1~1_combout\);

-- Location: LABCELL_X30_Y1_N48
\Die|RegA|Add1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|RegA|Add1~0_combout\ = ( \SW[5]~input_o\ & ( !\SW[4]~input_o\ ) ) # ( !\SW[5]~input_o\ & ( \SW[4]~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111111110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_SW[4]~input_o\,
	dataf => \ALT_INV_SW[5]~input_o\,
	combout => \Die|RegA|Add1~0_combout\);

-- Location: LABCELL_X31_Y1_N36
\Die|MultA|Mux2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|MultA|Mux2~0_combout\ = ( \Die|RegB|internal_d\(0) & ( \Die|RegB|internal_d\(1) & ( (!\Die|RegB|internal_d\(2) & \SW[5]~input_o\) ) ) ) # ( !\Die|RegB|internal_d\(0) & ( \Die|RegB|internal_d\(1) & ( !\SW[6]~input_o\ $ (((!\Die|RegB|internal_d\(2)) # 
-- ((!\SW[5]~input_o\ & !\SW[4]~input_o\)))) ) ) ) # ( \Die|RegB|internal_d\(0) & ( !\Die|RegB|internal_d\(1) & ( !\SW[6]~input_o\ $ (((!\Die|RegB|internal_d\(2)) # ((!\SW[5]~input_o\ & !\SW[4]~input_o\)))) ) ) ) # ( !\Die|RegB|internal_d\(0) & ( 
-- !\Die|RegB|internal_d\(1) & ( (\Die|RegB|internal_d\(2) & \SW[5]~input_o\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000100010001000101011110101000010101111010100010001000100010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Die|RegB|ALT_INV_internal_d\(2),
	datab => \ALT_INV_SW[5]~input_o\,
	datac => \ALT_INV_SW[4]~input_o\,
	datad => \ALT_INV_SW[6]~input_o\,
	datae => \Die|RegB|ALT_INV_internal_d\(0),
	dataf => \Die|RegB|ALT_INV_internal_d\(1),
	combout => \Die|MultA|Mux2~0_combout\);

-- Location: LABCELL_X31_Y1_N6
\Die|Adder|Add0~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|Adder|Add0~9_sumout\ = SUM(( \Die|RegC|internal_d\(2) ) + ( (!\Die|RegB|internal_d\(1) & ((!\Die|MultA|Mux1~0_combout\ & ((\Die|MultA|Mux2~0_combout\))) # (\Die|MultA|Mux1~0_combout\ & (\Die|RegA|Add1~0_combout\)))) # (\Die|RegB|internal_d\(1) & 
-- (((\Die|MultA|Mux2~0_combout\)))) ) + ( \Die|Adder|Add0~6\ ))
-- \Die|Adder|Add0~10\ = CARRY(( \Die|RegC|internal_d\(2) ) + ( (!\Die|RegB|internal_d\(1) & ((!\Die|MultA|Mux1~0_combout\ & ((\Die|MultA|Mux2~0_combout\))) # (\Die|MultA|Mux1~0_combout\ & (\Die|RegA|Add1~0_combout\)))) # (\Die|RegB|internal_d\(1) & 
-- (((\Die|MultA|Mux2~0_combout\)))) ) + ( \Die|Adder|Add0~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111010010000000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Die|RegB|ALT_INV_internal_d\(1),
	datab => \Die|MultA|ALT_INV_Mux1~0_combout\,
	datac => \Die|RegA|ALT_INV_Add1~0_combout\,
	datad => \Die|RegC|ALT_INV_internal_d\(2),
	dataf => \Die|MultA|ALT_INV_Mux2~0_combout\,
	cin => \Die|Adder|Add0~6\,
	sumout => \Die|Adder|Add0~9_sumout\,
	cout => \Die|Adder|Add0~10\);

-- Location: LABCELL_X31_Y1_N27
\Die|MultA|Mux0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|MultA|Mux0~1_combout\ = ( \Die|RegB|internal_d\(2) & ( (!\SW[7]~input_o\ & (((\SW[6]~input_o\) # (\SW[5]~input_o\)) # (\SW[4]~input_o\))) ) ) # ( !\Die|RegB|internal_d\(2) & ( \SW[7]~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010100101010101010100010101010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[7]~input_o\,
	datab => \ALT_INV_SW[4]~input_o\,
	datac => \ALT_INV_SW[5]~input_o\,
	datad => \ALT_INV_SW[6]~input_o\,
	dataf => \Die|RegB|ALT_INV_internal_d\(2),
	combout => \Die|MultA|Mux0~1_combout\);

-- Location: LABCELL_X31_Y1_N30
\Die|MultA|Mux0~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|MultA|Mux0~2_combout\ = ( \SW[4]~input_o\ & ( \SW[7]~input_o\ & ( (\Die|RegB|internal_d\(1) & !\Die|RegB|internal_d\(2)) ) ) ) # ( !\SW[4]~input_o\ & ( \SW[7]~input_o\ & ( (!\Die|RegB|internal_d\(1) & (!\SW[5]~input_o\ & (\Die|RegB|internal_d\(2) & 
-- !\SW[6]~input_o\))) # (\Die|RegB|internal_d\(1) & (((!\Die|RegB|internal_d\(2))))) ) ) ) # ( \SW[4]~input_o\ & ( !\SW[7]~input_o\ & ( (!\Die|RegB|internal_d\(1) & \Die|RegB|internal_d\(2)) ) ) ) # ( !\SW[4]~input_o\ & ( !\SW[7]~input_o\ & ( 
-- (!\Die|RegB|internal_d\(1) & (\Die|RegB|internal_d\(2) & ((\SW[6]~input_o\) # (\SW[5]~input_o\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001000001010000010100000101001011000010100000101000001010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Die|RegB|ALT_INV_internal_d\(1),
	datab => \ALT_INV_SW[5]~input_o\,
	datac => \Die|RegB|ALT_INV_internal_d\(2),
	datad => \ALT_INV_SW[6]~input_o\,
	datae => \ALT_INV_SW[4]~input_o\,
	dataf => \ALT_INV_SW[7]~input_o\,
	combout => \Die|MultA|Mux0~2_combout\);

-- Location: LABCELL_X31_Y1_N9
\Die|Adder|Add0~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|Adder|Add0~13_sumout\ = SUM(( \Die|RegC|internal_d\(3) ) + ( (!\Die|RegB|internal_d\(1) & ((!\Die|MultA|Mux1~0_combout\ & ((\Die|MultA|Mux1~1_combout\))) # (\Die|MultA|Mux1~0_combout\ & (\Die|RegA|Add1~1_combout\)))) # (\Die|RegB|internal_d\(1) & 
-- (((\Die|MultA|Mux1~1_combout\)))) ) + ( \Die|Adder|Add0~10\ ))
-- \Die|Adder|Add0~14\ = CARRY(( \Die|RegC|internal_d\(3) ) + ( (!\Die|RegB|internal_d\(1) & ((!\Die|MultA|Mux1~0_combout\ & ((\Die|MultA|Mux1~1_combout\))) # (\Die|MultA|Mux1~0_combout\ & (\Die|RegA|Add1~1_combout\)))) # (\Die|RegB|internal_d\(1) & 
-- (((\Die|MultA|Mux1~1_combout\)))) ) + ( \Die|Adder|Add0~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111010010000000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Die|RegB|ALT_INV_internal_d\(1),
	datab => \Die|MultA|ALT_INV_Mux1~0_combout\,
	datac => \Die|RegA|ALT_INV_Add1~1_combout\,
	datad => \Die|RegC|ALT_INV_internal_d\(3),
	dataf => \Die|MultA|ALT_INV_Mux1~1_combout\,
	cin => \Die|Adder|Add0~10\,
	sumout => \Die|Adder|Add0~13_sumout\,
	cout => \Die|Adder|Add0~14\);

-- Location: LABCELL_X31_Y1_N12
\Die|Adder|Add0~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|Adder|Add0~17_sumout\ = SUM(( \Die|RegC|internal_d\(4) ) + ( (!\Die|MultA|Mux0~1_combout\ & (\Die|MultA|Mux0~2_combout\ & (!\Die|RegB|internal_d\(0) $ (\Die|RegB|internal_d\(1))))) # (\Die|MultA|Mux0~1_combout\ & ((!\Die|RegB|internal_d\(0) $ 
-- (!\Die|RegB|internal_d\(1))) # (\Die|MultA|Mux0~2_combout\))) ) + ( \Die|Adder|Add0~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111010110010100000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Die|MultA|ALT_INV_Mux0~1_combout\,
	datab => \Die|RegB|ALT_INV_internal_d\(0),
	datac => \Die|RegB|ALT_INV_internal_d\(1),
	datad => \Die|RegC|ALT_INV_internal_d\(4),
	dataf => \Die|MultA|ALT_INV_Mux0~2_combout\,
	cin => \Die|Adder|Add0~14\,
	sumout => \Die|Adder|Add0~17_sumout\);

-- Location: LABCELL_X31_Y1_N54
\Die|RegC|internal_d[4]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|RegC|internal_d[4]~1_combout\ = ( \Die|FSM|current_state.C~q\ & ( (\Die|Adder|Add0~17_sumout\ & !\Die|FSM|current_state.B~q\) ) ) # ( !\Die|FSM|current_state.C~q\ & ( (!\Die|FSM|current_state.B~q\ & \Die|RegC|internal_d\(4)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011110000000000001111000000110000001100000011000000110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \Die|Adder|ALT_INV_Add0~17_sumout\,
	datac => \Die|FSM|ALT_INV_current_state.B~q\,
	datad => \Die|RegC|ALT_INV_internal_d\(4),
	dataf => \Die|FSM|ALT_INV_current_state.C~q\,
	combout => \Die|RegC|internal_d[4]~1_combout\);

-- Location: FF_X31_Y1_N56
\Die|RegC|internal_d[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \KEY[0]~inputCLKENA0_outclk\,
	d => \Die|RegC|internal_d[4]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|RegC|internal_d\(4));

-- Location: LABCELL_X31_Y2_N54
\Die|RegC|internal_d[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|RegC|internal_d[0]~0_combout\ = ((\Die|FSM|current_state.C~q\) # (\Die|FSM|current_state.E~q\)) # (\Die|FSM|current_state.B~q\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0111111101111111011111110111111101111111011111110111111101111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Die|FSM|ALT_INV_current_state.B~q\,
	datab => \Die|FSM|ALT_INV_current_state.E~q\,
	datac => \Die|FSM|ALT_INV_current_state.C~q\,
	combout => \Die|RegC|internal_d[0]~0_combout\);

-- Location: FF_X31_Y1_N8
\Die|RegC|internal_d[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \KEY[0]~inputCLKENA0_outclk\,
	d => \Die|Adder|Add0~9_sumout\,
	asdata => \Die|RegC|internal_d\(4),
	sclr => \Die|FSM|current_state.B~q\,
	sload => \Die|FSM|ALT_INV_current_state.C~q\,
	ena => \Die|RegC|internal_d[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|RegC|internal_d\(2));

-- Location: FF_X31_Y1_N11
\Die|RegC|internal_d[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \KEY[0]~inputCLKENA0_outclk\,
	d => \Die|Adder|Add0~13_sumout\,
	asdata => \Die|RegC|internal_d\(4),
	sclr => \Die|FSM|current_state.B~q\,
	sload => \Die|FSM|ALT_INV_current_state.C~q\,
	ena => \Die|RegC|internal_d[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|RegC|internal_d\(3));

-- Location: FF_X31_Y1_N5
\Die|RegC|internal_d[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \KEY[0]~inputCLKENA0_outclk\,
	d => \Die|Adder|Add0~5_sumout\,
	asdata => \Die|RegC|internal_d\(3),
	sclr => \Die|FSM|current_state.B~q\,
	sload => \Die|FSM|ALT_INV_current_state.C~q\,
	ena => \Die|RegC|internal_d[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|RegC|internal_d\(1));

-- Location: LABCELL_X31_Y2_N57
\Die|RegB|internal_d~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|RegB|internal_d~4_combout\ = ( \Die|RegC|internal_d\(1) & ( (!\Die|FSM|current_state.B~q\) # (\SW[3]~input_o\) ) ) # ( !\Die|RegC|internal_d\(1) & ( (\SW[3]~input_o\ & \Die|FSM|current_state.B~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111111111111000011111111111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_SW[3]~input_o\,
	datad => \Die|FSM|ALT_INV_current_state.B~q\,
	dataf => \Die|RegC|ALT_INV_internal_d\(1),
	combout => \Die|RegB|internal_d~4_combout\);

-- Location: LABCELL_X31_Y2_N9
\Die|RegB|internal_d[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|RegB|internal_d[1]~1_combout\ = !\Die|FSM|current_state.B~q\ $ (!\Die|FSM|current_state.E~q\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0110011001100110011001100110011001100110011001100110011001100110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Die|FSM|ALT_INV_current_state.B~q\,
	datab => \Die|FSM|ALT_INV_current_state.E~q\,
	combout => \Die|RegB|internal_d[1]~1_combout\);

-- Location: FF_X31_Y2_N59
\Die|RegB|internal_d[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \KEY[0]~inputCLKENA0_outclk\,
	d => \Die|RegB|internal_d~4_combout\,
	ena => \Die|RegB|internal_d[1]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|RegB|internal_d\(4));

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

-- Location: LABCELL_X31_Y1_N24
\Die|RegB|internal_d~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|RegB|internal_d~2_combout\ = ( \Die|FSM|current_state.B~q\ & ( \SW[1]~input_o\ ) ) # ( !\Die|FSM|current_state.B~q\ & ( \Die|RegB|internal_d\(4) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Die|RegB|ALT_INV_internal_d\(4),
	datad => \ALT_INV_SW[1]~input_o\,
	dataf => \Die|FSM|ALT_INV_current_state.B~q\,
	combout => \Die|RegB|internal_d~2_combout\);

-- Location: FF_X31_Y1_N26
\Die|RegB|internal_d[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \KEY[0]~inputCLKENA0_outclk\,
	d => \Die|RegB|internal_d~2_combout\,
	ena => \Die|RegB|internal_d[1]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|RegB|internal_d\(2));

-- Location: LABCELL_X31_Y1_N48
\Die|RegB|internal_d~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|RegB|internal_d~5_combout\ = (!\Die|FSM|current_state.B~q\ & ((!\Die|FSM|current_state.E~q\ & ((\Die|RegB|internal_d\(0)))) # (\Die|FSM|current_state.E~q\ & (\Die|RegB|internal_d\(2)))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000011010000000100001101000000010000110100000001000011010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Die|RegB|ALT_INV_internal_d\(2),
	datab => \Die|FSM|ALT_INV_current_state.E~q\,
	datac => \Die|FSM|ALT_INV_current_state.B~q\,
	datad => \Die|RegB|ALT_INV_internal_d\(0),
	combout => \Die|RegB|internal_d~5_combout\);

-- Location: FF_X31_Y1_N50
\Die|RegB|internal_d[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \KEY[0]~inputCLKENA0_outclk\,
	d => \Die|RegB|internal_d~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|RegB|internal_d\(0));

-- Location: FF_X31_Y1_N2
\Die|RegC|internal_d[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \KEY[0]~inputCLKENA0_outclk\,
	d => \Die|Adder|Add0~1_sumout\,
	asdata => \Die|RegC|internal_d\(2),
	sclr => \Die|FSM|current_state.B~q\,
	sload => \Die|FSM|ALT_INV_current_state.C~q\,
	ena => \Die|RegC|internal_d[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|RegC|internal_d\(0));

-- Location: LABCELL_X31_Y2_N6
\Die|RegB|internal_d~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|RegB|internal_d~3_combout\ = ( \Die|RegC|internal_d\(0) & ( (!\Die|FSM|current_state.B~q\) # (\SW[2]~input_o\) ) ) # ( !\Die|RegC|internal_d\(0) & ( (\SW[2]~input_o\ & \Die|FSM|current_state.B~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111111111111000011111111111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_SW[2]~input_o\,
	datad => \Die|FSM|ALT_INV_current_state.B~q\,
	dataf => \Die|RegC|ALT_INV_internal_d\(0),
	combout => \Die|RegB|internal_d~3_combout\);

-- Location: FF_X31_Y2_N8
\Die|RegB|internal_d[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \KEY[0]~inputCLKENA0_outclk\,
	d => \Die|RegB|internal_d~3_combout\,
	ena => \Die|RegB|internal_d[1]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|RegB|internal_d\(3));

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

-- Location: LABCELL_X31_Y2_N30
\Die|RegB|internal_d~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|RegB|internal_d~0_combout\ = ( \SW[0]~input_o\ & ( (\Die|RegB|internal_d\(3)) # (\Die|FSM|current_state.B~q\) ) ) # ( !\SW[0]~input_o\ & ( (!\Die|FSM|current_state.B~q\ & \Die|RegB|internal_d\(3)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011110000000011111111111100000000111100000000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \Die|FSM|ALT_INV_current_state.B~q\,
	datad => \Die|RegB|ALT_INV_internal_d\(3),
	datae => \ALT_INV_SW[0]~input_o\,
	combout => \Die|RegB|internal_d~0_combout\);

-- Location: FF_X31_Y1_N35
\Die|RegB|internal_d[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \KEY[0]~inputCLKENA0_outclk\,
	asdata => \Die|RegB|internal_d~0_combout\,
	sload => VCC,
	ena => \Die|RegB|internal_d[1]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Die|RegB|internal_d\(1));

-- Location: LABCELL_X31_Y2_N42
\Die|FSM|busy~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Die|FSM|busy~0_combout\ = ( \Die|FSM|current_state.A~q\ & ( \Die|FSM|current_state.F~q\ ) ) # ( !\Die|FSM|current_state.A~q\ & ( \Die|FSM|current_state.F~q\ ) ) # ( !\Die|FSM|current_state.A~q\ & ( !\Die|FSM|current_state.F~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \Die|FSM|ALT_INV_current_state.A~q\,
	dataf => \Die|FSM|ALT_INV_current_state.F~q\,
	combout => \Die|FSM|busy~0_combout\);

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

-- Location: IOIBUF_X38_Y0_N18
\KEY[4]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_KEY(4),
	o => \KEY[4]~input_o\);

-- Location: LABCELL_X66_Y32_N3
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


