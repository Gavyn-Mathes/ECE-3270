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

-- DATE "12/08/2023 17:12:51"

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

ENTITY 	FullDie IS
    PORT (
	start : IN std_logic;
	clk : IN std_logic;
	rst : IN std_logic;
	multiplier : IN std_logic_vector(7 DOWNTO 0);
	multiplicand : IN std_logic_vector(7 DOWNTO 0);
	s : OUT std_logic_vector(2 DOWNTO 0);
	busy : OUT std_logic;
	done : BUFFER std_logic;
	product : OUT std_logic_vector(15 DOWNTO 0)
	);
END FullDie;

-- Design Ports Information
-- s[0]	=>  Location: PIN_AB17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- s[1]	=>  Location: PIN_W17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- s[2]	=>  Location: PIN_V17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- busy	=>  Location: PIN_AH24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- done	=>  Location: PIN_AF16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- product[0]	=>  Location: PIN_AE18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- product[1]	=>  Location: PIN_AJ16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- product[2]	=>  Location: PIN_AG21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- product[3]	=>  Location: PIN_AH15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- product[4]	=>  Location: PIN_AH20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- product[5]	=>  Location: PIN_W15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- product[6]	=>  Location: PIN_W16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- product[7]	=>  Location: PIN_AG15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- product[8]	=>  Location: PIN_V16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- product[9]	=>  Location: PIN_AG18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- product[10]	=>  Location: PIN_AC18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- product[11]	=>  Location: PIN_AJ12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- product[12]	=>  Location: PIN_G15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- product[13]	=>  Location: PIN_AK18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- product[14]	=>  Location: PIN_AA16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- product[15]	=>  Location: PIN_AD17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- start	=>  Location: PIN_AK16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clk	=>  Location: PIN_Y27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rst	=>  Location: PIN_AE17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- multiplier[0]	=>  Location: PIN_AH18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- multiplier[1]	=>  Location: PIN_AK13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- multiplier[2]	=>  Location: PIN_AH17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- multiplier[3]	=>  Location: PIN_AF18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- multiplier[4]	=>  Location: PIN_AK14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- multiplier[5]	=>  Location: PIN_AJ14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- multiplier[6]	=>  Location: PIN_Y16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- multiplier[7]	=>  Location: PIN_AG17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- multiplicand[0]	=>  Location: PIN_B13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- multiplicand[1]	=>  Location: PIN_AJ19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- multiplicand[2]	=>  Location: PIN_AK19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- multiplicand[3]	=>  Location: PIN_AG20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- multiplicand[4]	=>  Location: PIN_AE16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- multiplicand[5]	=>  Location: PIN_AH19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- multiplicand[6]	=>  Location: PIN_AJ17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- multiplicand[7]	=>  Location: PIN_AG16,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF FullDie IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_start : std_logic;
SIGNAL ww_clk : std_logic;
SIGNAL ww_rst : std_logic;
SIGNAL ww_multiplier : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_multiplicand : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_s : std_logic_vector(2 DOWNTO 0);
SIGNAL ww_busy : std_logic;
SIGNAL ww_done : std_logic;
SIGNAL ww_product : std_logic_vector(15 DOWNTO 0);
SIGNAL \~QUARTUS_CREATED_GND~I_combout\ : std_logic;
SIGNAL \clk~input_o\ : std_logic;
SIGNAL \clk~inputCLKENA0_outclk\ : std_logic;
SIGNAL \start~input_o\ : std_logic;
SIGNAL \rst~input_o\ : std_logic;
SIGNAL \FSM|current_state.E~q\ : std_logic;
SIGNAL \FSM|Selector3~0_combout\ : std_logic;
SIGNAL \FSM|current_state.B~q\ : std_logic;
SIGNAL \FSM|current_state.C~q\ : std_logic;
SIGNAL \FSM|current_state.D~q\ : std_logic;
SIGNAL \FSM|WideOr1~0_combout\ : std_logic;
SIGNAL \FSM|Add0~125_sumout\ : std_logic;
SIGNAL \FSM|Selector15~0_combout\ : std_logic;
SIGNAL \FSM|Add0~126\ : std_logic;
SIGNAL \FSM|Add0~121_sumout\ : std_logic;
SIGNAL \FSM|Selector17~0_combout\ : std_logic;
SIGNAL \FSM|Add0~122\ : std_logic;
SIGNAL \FSM|Add0~73_sumout\ : std_logic;
SIGNAL \FSM|Selector18~0_combout\ : std_logic;
SIGNAL \FSM|Add0~74\ : std_logic;
SIGNAL \FSM|Add0~77_sumout\ : std_logic;
SIGNAL \FSM|Selector19~0_combout\ : std_logic;
SIGNAL \FSM|Add0~78\ : std_logic;
SIGNAL \FSM|Add0~81_sumout\ : std_logic;
SIGNAL \FSM|Selector20~0_combout\ : std_logic;
SIGNAL \FSM|Add0~82\ : std_logic;
SIGNAL \FSM|Add0~85_sumout\ : std_logic;
SIGNAL \FSM|Selector21~0_combout\ : std_logic;
SIGNAL \FSM|Add0~86\ : std_logic;
SIGNAL \FSM|Add0~89_sumout\ : std_logic;
SIGNAL \FSM|Selector22~0_combout\ : std_logic;
SIGNAL \FSM|Add0~90\ : std_logic;
SIGNAL \FSM|Add0~93_sumout\ : std_logic;
SIGNAL \FSM|Selector23~0_combout\ : std_logic;
SIGNAL \FSM|Add0~94\ : std_logic;
SIGNAL \FSM|Add0~97_sumout\ : std_logic;
SIGNAL \FSM|Selector24~0_combout\ : std_logic;
SIGNAL \FSM|Add0~98\ : std_logic;
SIGNAL \FSM|Add0~101_sumout\ : std_logic;
SIGNAL \FSM|Selector25~0_combout\ : std_logic;
SIGNAL \FSM|Add0~102\ : std_logic;
SIGNAL \FSM|Add0~105_sumout\ : std_logic;
SIGNAL \FSM|Selector26~0_combout\ : std_logic;
SIGNAL \FSM|Add0~106\ : std_logic;
SIGNAL \FSM|Add0~109_sumout\ : std_logic;
SIGNAL \FSM|Selector27~0_combout\ : std_logic;
SIGNAL \FSM|Add0~110\ : std_logic;
SIGNAL \FSM|Add0~113_sumout\ : std_logic;
SIGNAL \FSM|Selector28~0_combout\ : std_logic;
SIGNAL \FSM|Add0~114\ : std_logic;
SIGNAL \FSM|Add0~117_sumout\ : std_logic;
SIGNAL \FSM|Selector29~0_combout\ : std_logic;
SIGNAL \FSM|Add0~118\ : std_logic;
SIGNAL \FSM|Add0~49_sumout\ : std_logic;
SIGNAL \FSM|Selector30~0_combout\ : std_logic;
SIGNAL \FSM|Add0~50\ : std_logic;
SIGNAL \FSM|Add0~53_sumout\ : std_logic;
SIGNAL \FSM|Selector31~0_combout\ : std_logic;
SIGNAL \FSM|Add0~54\ : std_logic;
SIGNAL \FSM|Add0~57_sumout\ : std_logic;
SIGNAL \FSM|Selector32~0_combout\ : std_logic;
SIGNAL \FSM|Add0~58\ : std_logic;
SIGNAL \FSM|Add0~61_sumout\ : std_logic;
SIGNAL \FSM|Selector33~0_combout\ : std_logic;
SIGNAL \FSM|Add0~62\ : std_logic;
SIGNAL \FSM|Add0~65_sumout\ : std_logic;
SIGNAL \FSM|Selector34~0_combout\ : std_logic;
SIGNAL \FSM|Add0~66\ : std_logic;
SIGNAL \FSM|Add0~69_sumout\ : std_logic;
SIGNAL \FSM|Selector35~0_combout\ : std_logic;
SIGNAL \FSM|Add0~70\ : std_logic;
SIGNAL \FSM|Add0~25_sumout\ : std_logic;
SIGNAL \FSM|Selector36~0_combout\ : std_logic;
SIGNAL \FSM|Add0~26\ : std_logic;
SIGNAL \FSM|Add0~29_sumout\ : std_logic;
SIGNAL \FSM|Selector37~0_combout\ : std_logic;
SIGNAL \FSM|Add0~30\ : std_logic;
SIGNAL \FSM|Add0~33_sumout\ : std_logic;
SIGNAL \FSM|Selector38~0_combout\ : std_logic;
SIGNAL \FSM|Add0~34\ : std_logic;
SIGNAL \FSM|Add0~37_sumout\ : std_logic;
SIGNAL \FSM|Selector39~0_combout\ : std_logic;
SIGNAL \FSM|Add0~38\ : std_logic;
SIGNAL \FSM|Add0~41_sumout\ : std_logic;
SIGNAL \FSM|Selector40~0_combout\ : std_logic;
SIGNAL \FSM|Add0~42\ : std_logic;
SIGNAL \FSM|Add0~45_sumout\ : std_logic;
SIGNAL \FSM|Selector41~0_combout\ : std_logic;
SIGNAL \FSM|Add0~46\ : std_logic;
SIGNAL \FSM|Add0~5_sumout\ : std_logic;
SIGNAL \FSM|Selector42~0_combout\ : std_logic;
SIGNAL \FSM|Add0~6\ : std_logic;
SIGNAL \FSM|Add0~9_sumout\ : std_logic;
SIGNAL \FSM|Selector43~0_combout\ : std_logic;
SIGNAL \FSM|Add0~10\ : std_logic;
SIGNAL \FSM|Add0~13_sumout\ : std_logic;
SIGNAL \FSM|Selector44~0_combout\ : std_logic;
SIGNAL \FSM|Add0~14\ : std_logic;
SIGNAL \FSM|Add0~17_sumout\ : std_logic;
SIGNAL \FSM|Selector45~0_combout\ : std_logic;
SIGNAL \FSM|Add0~18\ : std_logic;
SIGNAL \FSM|Add0~21_sumout\ : std_logic;
SIGNAL \FSM|Selector46~0_combout\ : std_logic;
SIGNAL \FSM|Add0~22\ : std_logic;
SIGNAL \FSM|Add0~1_sumout\ : std_logic;
SIGNAL \FSM|Selector47~0_combout\ : std_logic;
SIGNAL \FSM|LessThan0~3_combout\ : std_logic;
SIGNAL \FSM|LessThan0~1_combout\ : std_logic;
SIGNAL \FSM|LessThan0~2_combout\ : std_logic;
SIGNAL \FSM|LessThan0~0_combout\ : std_logic;
SIGNAL \FSM|LessThan0~4_combout\ : std_logic;
SIGNAL \FSM|LessThan0~5_combout\ : std_logic;
SIGNAL \FSM|Selector2~0_combout\ : std_logic;
SIGNAL \FSM|current_state.A~q\ : std_logic;
SIGNAL \FSM|WideOr0~0_combout\ : std_logic;
SIGNAL \FSM|Selector49~0_combout\ : std_logic;
SIGNAL \FSM|loadReg~combout\ : std_logic;
SIGNAL \FSM|shiftReg~0_combout\ : std_logic;
SIGNAL \FSM|shiftReg~combout\ : std_logic;
SIGNAL \FSM|addReg~0_combout\ : std_logic;
SIGNAL \FSM|addReg~combout\ : std_logic;
SIGNAL \RegC|Equal0~0_combout\ : std_logic;
SIGNAL \multiplicand[0]~input_o\ : std_logic;
SIGNAL \FSM|Selector6~0_combout\ : std_logic;
SIGNAL \RegA|Add0~1_sumout\ : std_logic;
SIGNAL \MultA|Mux0~0_combout\ : std_logic;
SIGNAL \Adder|Add0~1_sumout\ : std_logic;
SIGNAL \MultA|Mux0~1_combout\ : std_logic;
SIGNAL \multiplicand[1]~input_o\ : std_logic;
SIGNAL \RegA|Add1~2\ : std_logic;
SIGNAL \RegA|Add1~5_sumout\ : std_logic;
SIGNAL \multiplicand[2]~input_o\ : std_logic;
SIGNAL \RegA|Add0~2\ : std_logic;
SIGNAL \RegA|Add0~6\ : std_logic;
SIGNAL \RegA|Add0~9_sumout\ : std_logic;
SIGNAL \MultA|Mux5~0_combout\ : std_logic;
SIGNAL \RegA|Add1~1_sumout\ : std_logic;
SIGNAL \RegA|Add0~5_sumout\ : std_logic;
SIGNAL \MultA|Mux6~0_combout\ : std_logic;
SIGNAL \Adder|Add0~2\ : std_logic;
SIGNAL \Adder|Add0~6\ : std_logic;
SIGNAL \Adder|Add0~9_sumout\ : std_logic;
SIGNAL \multiplicand[3]~input_o\ : std_logic;
SIGNAL \RegA|Add1~6\ : std_logic;
SIGNAL \RegA|Add1~10\ : std_logic;
SIGNAL \RegA|Add1~13_sumout\ : std_logic;
SIGNAL \multiplicand[4]~input_o\ : std_logic;
SIGNAL \RegA|Add0~10\ : std_logic;
SIGNAL \RegA|Add0~14\ : std_logic;
SIGNAL \RegA|Add0~17_sumout\ : std_logic;
SIGNAL \MultA|Mux3~0_combout\ : std_logic;
SIGNAL \RegA|Add1~9_sumout\ : std_logic;
SIGNAL \RegA|Add0~13_sumout\ : std_logic;
SIGNAL \MultA|Mux4~0_combout\ : std_logic;
SIGNAL \Adder|Add0~10\ : std_logic;
SIGNAL \Adder|Add0~14\ : std_logic;
SIGNAL \Adder|Add0~17_sumout\ : std_logic;
SIGNAL \multiplicand[6]~input_o\ : std_logic;
SIGNAL \multiplicand[5]~input_o\ : std_logic;
SIGNAL \RegA|Add1~14\ : std_logic;
SIGNAL \RegA|Add1~18\ : std_logic;
SIGNAL \RegA|Add1~22\ : std_logic;
SIGNAL \RegA|Add1~25_sumout\ : std_logic;
SIGNAL \multiplicand[7]~input_o\ : std_logic;
SIGNAL \RegA|Add0~18\ : std_logic;
SIGNAL \RegA|Add0~22\ : std_logic;
SIGNAL \RegA|Add0~26\ : std_logic;
SIGNAL \RegA|Add0~29_sumout\ : std_logic;
SIGNAL \MultA|Mux0~2_combout\ : std_logic;
SIGNAL \FSM|Selector8~0_combout\ : std_logic;
SIGNAL \FSM|enableAdd~combout\ : std_logic;
SIGNAL \RegA|Add1~21_sumout\ : std_logic;
SIGNAL \RegA|Add0~25_sumout\ : std_logic;
SIGNAL \MultA|Mux1~0_combout\ : std_logic;
SIGNAL \RegA|Add1~17_sumout\ : std_logic;
SIGNAL \RegA|Add0~21_sumout\ : std_logic;
SIGNAL \MultA|Mux2~0_combout\ : std_logic;
SIGNAL \Adder|Add0~18\ : std_logic;
SIGNAL \Adder|Add0~21_sumout\ : std_logic;
SIGNAL \RegC|internal_d~5_combout\ : std_logic;
SIGNAL \Adder|Add0~22\ : std_logic;
SIGNAL \Adder|Add0~26\ : std_logic;
SIGNAL \Adder|Add0~33_sumout\ : std_logic;
SIGNAL \RegC|internal_d~7_combout\ : std_logic;
SIGNAL \Adder|Add0~34\ : std_logic;
SIGNAL \Adder|Add0~29_sumout\ : std_logic;
SIGNAL \Adder|Add0~25_sumout\ : std_logic;
SIGNAL \RegC|internal_d~6_combout\ : std_logic;
SIGNAL \RegC|internal_d~4_combout\ : std_logic;
SIGNAL \RegC|internal_d~2_combout\ : std_logic;
SIGNAL \RegC|internal_d~0_combout\ : std_logic;
SIGNAL \RegB|internal_d[6]~25_combout\ : std_logic;
SIGNAL \multiplier[6]~input_o\ : std_logic;
SIGNAL \RegB|internal_d[6]~27_combout\ : std_logic;
SIGNAL \RegB|internal_d[6]~_emulated_q\ : std_logic;
SIGNAL \RegB|internal_d[6]~26_combout\ : std_logic;
SIGNAL \RegB|internal_d[4]~17_combout\ : std_logic;
SIGNAL \multiplier[4]~input_o\ : std_logic;
SIGNAL \RegB|internal_d[4]~19_combout\ : std_logic;
SIGNAL \RegB|internal_d[4]~_emulated_q\ : std_logic;
SIGNAL \RegB|internal_d[4]~18_combout\ : std_logic;
SIGNAL \RegB|internal_d[2]~9_combout\ : std_logic;
SIGNAL \multiplier[2]~input_o\ : std_logic;
SIGNAL \RegB|internal_d[2]~11_combout\ : std_logic;
SIGNAL \RegB|internal_d[2]~_emulated_q\ : std_logic;
SIGNAL \RegB|internal_d[2]~10_combout\ : std_logic;
SIGNAL \RegB|internal_d[0]~1_combout\ : std_logic;
SIGNAL \multiplier[0]~input_o\ : std_logic;
SIGNAL \RegB|internal_d[0]~3_combout\ : std_logic;
SIGNAL \RegB|internal_d[0]~_emulated_q\ : std_logic;
SIGNAL \RegB|internal_d[0]~2_combout\ : std_logic;
SIGNAL \FSM|Selector0~0_combout\ : std_logic;
SIGNAL \Adder|Add0~13_sumout\ : std_logic;
SIGNAL \RegC|internal_d~3_combout\ : std_logic;
SIGNAL \Adder|Add0~5_sumout\ : std_logic;
SIGNAL \RegC|internal_d~1_combout\ : std_logic;
SIGNAL \RegB|internal_d[7]~29_combout\ : std_logic;
SIGNAL \multiplier[7]~input_o\ : std_logic;
SIGNAL \RegB|internal_d[7]~31_combout\ : std_logic;
SIGNAL \RegB|internal_d[7]~_emulated_q\ : std_logic;
SIGNAL \RegB|internal_d[7]~30_combout\ : std_logic;
SIGNAL \RegB|internal_d[5]~21_combout\ : std_logic;
SIGNAL \multiplier[5]~input_o\ : std_logic;
SIGNAL \RegB|internal_d[5]~23_combout\ : std_logic;
SIGNAL \RegB|internal_d[5]~_emulated_q\ : std_logic;
SIGNAL \RegB|internal_d[5]~22_combout\ : std_logic;
SIGNAL \RegB|internal_d[3]~13_combout\ : std_logic;
SIGNAL \multiplier[3]~input_o\ : std_logic;
SIGNAL \RegB|internal_d[3]~15_combout\ : std_logic;
SIGNAL \RegB|internal_d[3]~_emulated_q\ : std_logic;
SIGNAL \RegB|internal_d[3]~14_combout\ : std_logic;
SIGNAL \RegB|internal_d[1]~5_combout\ : std_logic;
SIGNAL \multiplier[1]~input_o\ : std_logic;
SIGNAL \RegB|internal_d[1]~7_combout\ : std_logic;
SIGNAL \RegB|internal_d[1]~_emulated_q\ : std_logic;
SIGNAL \RegB|internal_d[1]~6_combout\ : std_logic;
SIGNAL \FSM|Selector5~0_combout\ : std_logic;
SIGNAL \FSM|WideOr3~0_combout\ : std_logic;
SIGNAL \FSM|previousMostSigShift~combout\ : std_logic;
SIGNAL \FSM|Selector1~0_combout\ : std_logic;
SIGNAL \FSM|Selector14~0_combout\ : std_logic;
SIGNAL \FSM|Selector48~0_combout\ : std_logic;
SIGNAL \FSM|busy~combout\ : std_logic;
SIGNAL \FSM|done~combout\ : std_logic;
SIGNAL \RegC|upperOutputOfProduct[0]~0_combout\ : std_logic;
SIGNAL \RegC|upperOutputOfProduct[1]~1_combout\ : std_logic;
SIGNAL \RegC|upperOutputOfProduct[2]~2_combout\ : std_logic;
SIGNAL \RegC|upperOutputOfProduct[3]~3_combout\ : std_logic;
SIGNAL \RegC|upperOutputOfProduct[4]~4_combout\ : std_logic;
SIGNAL \RegC|upperOutputOfProduct[5]~5_combout\ : std_logic;
SIGNAL \RegC|upperOutputOfProduct[6]~6_combout\ : std_logic;
SIGNAL \RegC|upperOutputOfProduct[7]~7_combout\ : std_logic;
SIGNAL \RegA|internal_d\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \FSM|s\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \RegC|internal_d\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \FSM|count\ : std_logic_vector(31 DOWNTO 0);
SIGNAL \ALT_INV_multiplier[7]~input_o\ : std_logic;
SIGNAL \ALT_INV_multiplier[6]~input_o\ : std_logic;
SIGNAL \ALT_INV_multiplier[5]~input_o\ : std_logic;
SIGNAL \ALT_INV_multiplier[4]~input_o\ : std_logic;
SIGNAL \ALT_INV_multiplier[3]~input_o\ : std_logic;
SIGNAL \ALT_INV_multiplier[2]~input_o\ : std_logic;
SIGNAL \ALT_INV_multiplier[1]~input_o\ : std_logic;
SIGNAL \ALT_INV_multiplier[0]~input_o\ : std_logic;
SIGNAL \ALT_INV_rst~input_o\ : std_logic;
SIGNAL \ALT_INV_start~input_o\ : std_logic;
SIGNAL \FSM|ALT_INV_count\ : std_logic_vector(31 DOWNTO 0);
SIGNAL \FSM|ALT_INV_addReg~combout\ : std_logic;
SIGNAL \FSM|ALT_INV_loadReg~combout\ : std_logic;
SIGNAL \FSM|ALT_INV_enableAdd~combout\ : std_logic;
SIGNAL \RegB|ALT_INV_internal_d[7]~29_combout\ : std_logic;
SIGNAL \RegB|ALT_INV_internal_d[6]~25_combout\ : std_logic;
SIGNAL \RegB|ALT_INV_internal_d[5]~21_combout\ : std_logic;
SIGNAL \RegB|ALT_INV_internal_d[4]~17_combout\ : std_logic;
SIGNAL \RegB|ALT_INV_internal_d[3]~13_combout\ : std_logic;
SIGNAL \RegB|ALT_INV_internal_d[2]~9_combout\ : std_logic;
SIGNAL \RegB|ALT_INV_internal_d[1]~5_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_shiftReg~combout\ : std_logic;
SIGNAL \RegB|ALT_INV_internal_d[0]~1_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_previousMostSigShift~combout\ : std_logic;
SIGNAL \RegC|ALT_INV_internal_d\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \FSM|ALT_INV_done~combout\ : std_logic;
SIGNAL \FSM|ALT_INV_busy~combout\ : std_logic;
SIGNAL \FSM|ALT_INV_s\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \FSM|ALT_INV_Selector15~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector17~0_combout\ : std_logic;
SIGNAL \MultA|ALT_INV_Mux0~2_combout\ : std_logic;
SIGNAL \RegA|ALT_INV_internal_d\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \MultA|ALT_INV_Mux1~0_combout\ : std_logic;
SIGNAL \MultA|ALT_INV_Mux2~0_combout\ : std_logic;
SIGNAL \MultA|ALT_INV_Mux3~0_combout\ : std_logic;
SIGNAL \MultA|ALT_INV_Mux4~0_combout\ : std_logic;
SIGNAL \MultA|ALT_INV_Mux5~0_combout\ : std_logic;
SIGNAL \MultA|ALT_INV_Mux0~1_combout\ : std_logic;
SIGNAL \MultA|ALT_INV_Mux6~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_addReg~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector49~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector8~0_combout\ : std_logic;
SIGNAL \MultA|ALT_INV_Mux0~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_shiftReg~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector29~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector28~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector27~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector26~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector25~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector24~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector23~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector22~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector21~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector20~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector19~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector18~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector35~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector34~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector33~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector32~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector31~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector30~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector41~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector40~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector39~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector38~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector37~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector36~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector46~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector45~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector44~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector43~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector42~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_WideOr1~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector47~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_current_state.D~q\ : std_logic;
SIGNAL \FSM|ALT_INV_WideOr3~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector5~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_current_state.C~q\ : std_logic;
SIGNAL \RegC|ALT_INV_internal_d~7_combout\ : std_logic;
SIGNAL \RegC|ALT_INV_internal_d~6_combout\ : std_logic;
SIGNAL \RegC|ALT_INV_internal_d~5_combout\ : std_logic;
SIGNAL \RegC|ALT_INV_internal_d~4_combout\ : std_logic;
SIGNAL \RegC|ALT_INV_internal_d~3_combout\ : std_logic;
SIGNAL \RegC|ALT_INV_internal_d~2_combout\ : std_logic;
SIGNAL \RegC|ALT_INV_internal_d~1_combout\ : std_logic;
SIGNAL \RegC|ALT_INV_Equal0~0_combout\ : std_logic;
SIGNAL \RegC|ALT_INV_internal_d~0_combout\ : std_logic;
SIGNAL \RegB|ALT_INV_internal_d[7]~30_combout\ : std_logic;
SIGNAL \RegB|ALT_INV_internal_d[7]~_emulated_q\ : std_logic;
SIGNAL \RegB|ALT_INV_internal_d[6]~26_combout\ : std_logic;
SIGNAL \RegB|ALT_INV_internal_d[6]~_emulated_q\ : std_logic;
SIGNAL \RegB|ALT_INV_internal_d[5]~22_combout\ : std_logic;
SIGNAL \RegB|ALT_INV_internal_d[5]~_emulated_q\ : std_logic;
SIGNAL \RegB|ALT_INV_internal_d[4]~18_combout\ : std_logic;
SIGNAL \RegB|ALT_INV_internal_d[4]~_emulated_q\ : std_logic;
SIGNAL \RegB|ALT_INV_internal_d[3]~14_combout\ : std_logic;
SIGNAL \RegB|ALT_INV_internal_d[3]~_emulated_q\ : std_logic;
SIGNAL \RegB|ALT_INV_internal_d[2]~10_combout\ : std_logic;
SIGNAL \RegB|ALT_INV_internal_d[2]~_emulated_q\ : std_logic;
SIGNAL \RegB|ALT_INV_internal_d[1]~6_combout\ : std_logic;
SIGNAL \RegB|ALT_INV_internal_d[1]~_emulated_q\ : std_logic;
SIGNAL \RegB|ALT_INV_internal_d[0]~2_combout\ : std_logic;
SIGNAL \RegB|ALT_INV_internal_d[0]~_emulated_q\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector14~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_LessThan0~5_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_LessThan0~4_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_LessThan0~3_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_LessThan0~2_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_LessThan0~1_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_LessThan0~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector48~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_current_state.E~q\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector6~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector0~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_WideOr0~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_current_state.A~q\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector1~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_current_state.B~q\ : std_logic;
SIGNAL \FSM|ALT_INV_Add0~125_sumout\ : std_logic;
SIGNAL \FSM|ALT_INV_Add0~121_sumout\ : std_logic;
SIGNAL \RegA|ALT_INV_Add0~29_sumout\ : std_logic;
SIGNAL \RegA|ALT_INV_Add1~25_sumout\ : std_logic;
SIGNAL \RegA|ALT_INV_Add0~25_sumout\ : std_logic;
SIGNAL \RegA|ALT_INV_Add1~21_sumout\ : std_logic;
SIGNAL \RegA|ALT_INV_Add0~21_sumout\ : std_logic;
SIGNAL \RegA|ALT_INV_Add1~17_sumout\ : std_logic;
SIGNAL \RegA|ALT_INV_Add0~17_sumout\ : std_logic;
SIGNAL \RegA|ALT_INV_Add1~13_sumout\ : std_logic;
SIGNAL \RegA|ALT_INV_Add0~13_sumout\ : std_logic;
SIGNAL \RegA|ALT_INV_Add1~9_sumout\ : std_logic;
SIGNAL \RegA|ALT_INV_Add0~9_sumout\ : std_logic;
SIGNAL \RegA|ALT_INV_Add1~5_sumout\ : std_logic;
SIGNAL \RegA|ALT_INV_Add1~1_sumout\ : std_logic;
SIGNAL \RegA|ALT_INV_Add0~5_sumout\ : std_logic;
SIGNAL \RegA|ALT_INV_Add0~1_sumout\ : std_logic;
SIGNAL \FSM|ALT_INV_Add0~117_sumout\ : std_logic;
SIGNAL \FSM|ALT_INV_Add0~113_sumout\ : std_logic;
SIGNAL \FSM|ALT_INV_Add0~109_sumout\ : std_logic;
SIGNAL \FSM|ALT_INV_Add0~105_sumout\ : std_logic;
SIGNAL \FSM|ALT_INV_Add0~101_sumout\ : std_logic;
SIGNAL \FSM|ALT_INV_Add0~97_sumout\ : std_logic;
SIGNAL \FSM|ALT_INV_Add0~93_sumout\ : std_logic;
SIGNAL \FSM|ALT_INV_Add0~89_sumout\ : std_logic;
SIGNAL \FSM|ALT_INV_Add0~85_sumout\ : std_logic;
SIGNAL \FSM|ALT_INV_Add0~81_sumout\ : std_logic;
SIGNAL \FSM|ALT_INV_Add0~77_sumout\ : std_logic;
SIGNAL \FSM|ALT_INV_Add0~73_sumout\ : std_logic;
SIGNAL \FSM|ALT_INV_Add0~69_sumout\ : std_logic;
SIGNAL \FSM|ALT_INV_Add0~65_sumout\ : std_logic;
SIGNAL \FSM|ALT_INV_Add0~61_sumout\ : std_logic;
SIGNAL \FSM|ALT_INV_Add0~57_sumout\ : std_logic;
SIGNAL \FSM|ALT_INV_Add0~53_sumout\ : std_logic;
SIGNAL \FSM|ALT_INV_Add0~49_sumout\ : std_logic;
SIGNAL \FSM|ALT_INV_Add0~45_sumout\ : std_logic;
SIGNAL \FSM|ALT_INV_Add0~41_sumout\ : std_logic;
SIGNAL \FSM|ALT_INV_Add0~37_sumout\ : std_logic;
SIGNAL \FSM|ALT_INV_Add0~33_sumout\ : std_logic;
SIGNAL \FSM|ALT_INV_Add0~29_sumout\ : std_logic;
SIGNAL \FSM|ALT_INV_Add0~25_sumout\ : std_logic;
SIGNAL \FSM|ALT_INV_Add0~21_sumout\ : std_logic;
SIGNAL \FSM|ALT_INV_Add0~17_sumout\ : std_logic;
SIGNAL \FSM|ALT_INV_Add0~13_sumout\ : std_logic;
SIGNAL \FSM|ALT_INV_Add0~9_sumout\ : std_logic;
SIGNAL \FSM|ALT_INV_Add0~5_sumout\ : std_logic;
SIGNAL \FSM|ALT_INV_Add0~1_sumout\ : std_logic;
SIGNAL \Adder|ALT_INV_Add0~33_sumout\ : std_logic;
SIGNAL \Adder|ALT_INV_Add0~29_sumout\ : std_logic;
SIGNAL \Adder|ALT_INV_Add0~25_sumout\ : std_logic;
SIGNAL \Adder|ALT_INV_Add0~21_sumout\ : std_logic;
SIGNAL \Adder|ALT_INV_Add0~17_sumout\ : std_logic;
SIGNAL \Adder|ALT_INV_Add0~13_sumout\ : std_logic;
SIGNAL \Adder|ALT_INV_Add0~9_sumout\ : std_logic;
SIGNAL \Adder|ALT_INV_Add0~5_sumout\ : std_logic;
SIGNAL \Adder|ALT_INV_Add0~1_sumout\ : std_logic;

BEGIN

ww_start <= start;
ww_clk <= clk;
ww_rst <= rst;
ww_multiplier <= multiplier;
ww_multiplicand <= multiplicand;
s <= ww_s;
busy <= ww_busy;
done <= ww_done;
product <= ww_product;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;
\ALT_INV_multiplier[7]~input_o\ <= NOT \multiplier[7]~input_o\;
\ALT_INV_multiplier[6]~input_o\ <= NOT \multiplier[6]~input_o\;
\ALT_INV_multiplier[5]~input_o\ <= NOT \multiplier[5]~input_o\;
\ALT_INV_multiplier[4]~input_o\ <= NOT \multiplier[4]~input_o\;
\ALT_INV_multiplier[3]~input_o\ <= NOT \multiplier[3]~input_o\;
\ALT_INV_multiplier[2]~input_o\ <= NOT \multiplier[2]~input_o\;
\ALT_INV_multiplier[1]~input_o\ <= NOT \multiplier[1]~input_o\;
\ALT_INV_multiplier[0]~input_o\ <= NOT \multiplier[0]~input_o\;
\ALT_INV_rst~input_o\ <= NOT \rst~input_o\;
\ALT_INV_start~input_o\ <= NOT \start~input_o\;
\FSM|ALT_INV_count\(0) <= NOT \FSM|count\(0);
\FSM|ALT_INV_count\(1) <= NOT \FSM|count\(1);
\FSM|ALT_INV_addReg~combout\ <= NOT \FSM|addReg~combout\;
\FSM|ALT_INV_loadReg~combout\ <= NOT \FSM|loadReg~combout\;
\FSM|ALT_INV_enableAdd~combout\ <= NOT \FSM|enableAdd~combout\;
\RegB|ALT_INV_internal_d[7]~29_combout\ <= NOT \RegB|internal_d[7]~29_combout\;
\RegB|ALT_INV_internal_d[6]~25_combout\ <= NOT \RegB|internal_d[6]~25_combout\;
\RegB|ALT_INV_internal_d[5]~21_combout\ <= NOT \RegB|internal_d[5]~21_combout\;
\RegB|ALT_INV_internal_d[4]~17_combout\ <= NOT \RegB|internal_d[4]~17_combout\;
\RegB|ALT_INV_internal_d[3]~13_combout\ <= NOT \RegB|internal_d[3]~13_combout\;
\RegB|ALT_INV_internal_d[2]~9_combout\ <= NOT \RegB|internal_d[2]~9_combout\;
\RegB|ALT_INV_internal_d[1]~5_combout\ <= NOT \RegB|internal_d[1]~5_combout\;
\FSM|ALT_INV_shiftReg~combout\ <= NOT \FSM|shiftReg~combout\;
\RegB|ALT_INV_internal_d[0]~1_combout\ <= NOT \RegB|internal_d[0]~1_combout\;
\FSM|ALT_INV_count\(13) <= NOT \FSM|count\(13);
\FSM|ALT_INV_count\(12) <= NOT \FSM|count\(12);
\FSM|ALT_INV_count\(11) <= NOT \FSM|count\(11);
\FSM|ALT_INV_count\(10) <= NOT \FSM|count\(10);
\FSM|ALT_INV_count\(9) <= NOT \FSM|count\(9);
\FSM|ALT_INV_count\(8) <= NOT \FSM|count\(8);
\FSM|ALT_INV_count\(7) <= NOT \FSM|count\(7);
\FSM|ALT_INV_count\(6) <= NOT \FSM|count\(6);
\FSM|ALT_INV_count\(5) <= NOT \FSM|count\(5);
\FSM|ALT_INV_count\(4) <= NOT \FSM|count\(4);
\FSM|ALT_INV_count\(3) <= NOT \FSM|count\(3);
\FSM|ALT_INV_count\(2) <= NOT \FSM|count\(2);
\FSM|ALT_INV_count\(19) <= NOT \FSM|count\(19);
\FSM|ALT_INV_count\(18) <= NOT \FSM|count\(18);
\FSM|ALT_INV_count\(17) <= NOT \FSM|count\(17);
\FSM|ALT_INV_count\(16) <= NOT \FSM|count\(16);
\FSM|ALT_INV_count\(15) <= NOT \FSM|count\(15);
\FSM|ALT_INV_count\(14) <= NOT \FSM|count\(14);
\FSM|ALT_INV_count\(25) <= NOT \FSM|count\(25);
\FSM|ALT_INV_count\(24) <= NOT \FSM|count\(24);
\FSM|ALT_INV_count\(23) <= NOT \FSM|count\(23);
\FSM|ALT_INV_count\(22) <= NOT \FSM|count\(22);
\FSM|ALT_INV_count\(21) <= NOT \FSM|count\(21);
\FSM|ALT_INV_count\(20) <= NOT \FSM|count\(20);
\FSM|ALT_INV_count\(30) <= NOT \FSM|count\(30);
\FSM|ALT_INV_count\(29) <= NOT \FSM|count\(29);
\FSM|ALT_INV_count\(28) <= NOT \FSM|count\(28);
\FSM|ALT_INV_count\(27) <= NOT \FSM|count\(27);
\FSM|ALT_INV_count\(26) <= NOT \FSM|count\(26);
\FSM|ALT_INV_count\(31) <= NOT \FSM|count\(31);
\FSM|ALT_INV_previousMostSigShift~combout\ <= NOT \FSM|previousMostSigShift~combout\;
\RegC|ALT_INV_internal_d\(7) <= NOT \RegC|internal_d\(7);
\RegC|ALT_INV_internal_d\(6) <= NOT \RegC|internal_d\(6);
\RegC|ALT_INV_internal_d\(5) <= NOT \RegC|internal_d\(5);
\RegC|ALT_INV_internal_d\(4) <= NOT \RegC|internal_d\(4);
\RegC|ALT_INV_internal_d\(3) <= NOT \RegC|internal_d\(3);
\RegC|ALT_INV_internal_d\(2) <= NOT \RegC|internal_d\(2);
\RegC|ALT_INV_internal_d\(1) <= NOT \RegC|internal_d\(1);
\RegC|ALT_INV_internal_d\(0) <= NOT \RegC|internal_d\(0);
\FSM|ALT_INV_done~combout\ <= NOT \FSM|done~combout\;
\FSM|ALT_INV_busy~combout\ <= NOT \FSM|busy~combout\;
\FSM|ALT_INV_s\(2) <= NOT \FSM|s\(2);
\FSM|ALT_INV_s\(1) <= NOT \FSM|s\(1);
\FSM|ALT_INV_s\(0) <= NOT \FSM|s\(0);
\FSM|ALT_INV_Selector15~0_combout\ <= NOT \FSM|Selector15~0_combout\;
\FSM|ALT_INV_Selector17~0_combout\ <= NOT \FSM|Selector17~0_combout\;
\MultA|ALT_INV_Mux0~2_combout\ <= NOT \MultA|Mux0~2_combout\;
\RegA|ALT_INV_internal_d\(7) <= NOT \RegA|internal_d\(7);
\MultA|ALT_INV_Mux1~0_combout\ <= NOT \MultA|Mux1~0_combout\;
\RegA|ALT_INV_internal_d\(6) <= NOT \RegA|internal_d\(6);
\MultA|ALT_INV_Mux2~0_combout\ <= NOT \MultA|Mux2~0_combout\;
\RegA|ALT_INV_internal_d\(5) <= NOT \RegA|internal_d\(5);
\MultA|ALT_INV_Mux3~0_combout\ <= NOT \MultA|Mux3~0_combout\;
\RegA|ALT_INV_internal_d\(4) <= NOT \RegA|internal_d\(4);
\MultA|ALT_INV_Mux4~0_combout\ <= NOT \MultA|Mux4~0_combout\;
\RegA|ALT_INV_internal_d\(3) <= NOT \RegA|internal_d\(3);
\MultA|ALT_INV_Mux5~0_combout\ <= NOT \MultA|Mux5~0_combout\;
\RegA|ALT_INV_internal_d\(2) <= NOT \RegA|internal_d\(2);
\MultA|ALT_INV_Mux0~1_combout\ <= NOT \MultA|Mux0~1_combout\;
\MultA|ALT_INV_Mux6~0_combout\ <= NOT \MultA|Mux6~0_combout\;
\RegA|ALT_INV_internal_d\(1) <= NOT \RegA|internal_d\(1);
\FSM|ALT_INV_addReg~0_combout\ <= NOT \FSM|addReg~0_combout\;
\FSM|ALT_INV_Selector49~0_combout\ <= NOT \FSM|Selector49~0_combout\;
\FSM|ALT_INV_Selector8~0_combout\ <= NOT \FSM|Selector8~0_combout\;
\MultA|ALT_INV_Mux0~0_combout\ <= NOT \MultA|Mux0~0_combout\;
\RegA|ALT_INV_internal_d\(0) <= NOT \RegA|internal_d\(0);
\FSM|ALT_INV_shiftReg~0_combout\ <= NOT \FSM|shiftReg~0_combout\;
\FSM|ALT_INV_Selector29~0_combout\ <= NOT \FSM|Selector29~0_combout\;
\FSM|ALT_INV_Selector28~0_combout\ <= NOT \FSM|Selector28~0_combout\;
\FSM|ALT_INV_Selector27~0_combout\ <= NOT \FSM|Selector27~0_combout\;
\FSM|ALT_INV_Selector26~0_combout\ <= NOT \FSM|Selector26~0_combout\;
\FSM|ALT_INV_Selector25~0_combout\ <= NOT \FSM|Selector25~0_combout\;
\FSM|ALT_INV_Selector24~0_combout\ <= NOT \FSM|Selector24~0_combout\;
\FSM|ALT_INV_Selector23~0_combout\ <= NOT \FSM|Selector23~0_combout\;
\FSM|ALT_INV_Selector22~0_combout\ <= NOT \FSM|Selector22~0_combout\;
\FSM|ALT_INV_Selector21~0_combout\ <= NOT \FSM|Selector21~0_combout\;
\FSM|ALT_INV_Selector20~0_combout\ <= NOT \FSM|Selector20~0_combout\;
\FSM|ALT_INV_Selector19~0_combout\ <= NOT \FSM|Selector19~0_combout\;
\FSM|ALT_INV_Selector18~0_combout\ <= NOT \FSM|Selector18~0_combout\;
\FSM|ALT_INV_Selector35~0_combout\ <= NOT \FSM|Selector35~0_combout\;
\FSM|ALT_INV_Selector34~0_combout\ <= NOT \FSM|Selector34~0_combout\;
\FSM|ALT_INV_Selector33~0_combout\ <= NOT \FSM|Selector33~0_combout\;
\FSM|ALT_INV_Selector32~0_combout\ <= NOT \FSM|Selector32~0_combout\;
\FSM|ALT_INV_Selector31~0_combout\ <= NOT \FSM|Selector31~0_combout\;
\FSM|ALT_INV_Selector30~0_combout\ <= NOT \FSM|Selector30~0_combout\;
\FSM|ALT_INV_Selector41~0_combout\ <= NOT \FSM|Selector41~0_combout\;
\FSM|ALT_INV_Selector40~0_combout\ <= NOT \FSM|Selector40~0_combout\;
\FSM|ALT_INV_Selector39~0_combout\ <= NOT \FSM|Selector39~0_combout\;
\FSM|ALT_INV_Selector38~0_combout\ <= NOT \FSM|Selector38~0_combout\;
\FSM|ALT_INV_Selector37~0_combout\ <= NOT \FSM|Selector37~0_combout\;
\FSM|ALT_INV_Selector36~0_combout\ <= NOT \FSM|Selector36~0_combout\;
\FSM|ALT_INV_Selector46~0_combout\ <= NOT \FSM|Selector46~0_combout\;
\FSM|ALT_INV_Selector45~0_combout\ <= NOT \FSM|Selector45~0_combout\;
\FSM|ALT_INV_Selector44~0_combout\ <= NOT \FSM|Selector44~0_combout\;
\FSM|ALT_INV_Selector43~0_combout\ <= NOT \FSM|Selector43~0_combout\;
\FSM|ALT_INV_Selector42~0_combout\ <= NOT \FSM|Selector42~0_combout\;
\FSM|ALT_INV_WideOr1~0_combout\ <= NOT \FSM|WideOr1~0_combout\;
\FSM|ALT_INV_Selector47~0_combout\ <= NOT \FSM|Selector47~0_combout\;
\FSM|ALT_INV_current_state.D~q\ <= NOT \FSM|current_state.D~q\;
\FSM|ALT_INV_WideOr3~0_combout\ <= NOT \FSM|WideOr3~0_combout\;
\FSM|ALT_INV_Selector5~0_combout\ <= NOT \FSM|Selector5~0_combout\;
\FSM|ALT_INV_current_state.C~q\ <= NOT \FSM|current_state.C~q\;
\RegC|ALT_INV_internal_d~7_combout\ <= NOT \RegC|internal_d~7_combout\;
\RegC|ALT_INV_internal_d~6_combout\ <= NOT \RegC|internal_d~6_combout\;
\RegC|ALT_INV_internal_d~5_combout\ <= NOT \RegC|internal_d~5_combout\;
\RegC|ALT_INV_internal_d~4_combout\ <= NOT \RegC|internal_d~4_combout\;
\RegC|ALT_INV_internal_d~3_combout\ <= NOT \RegC|internal_d~3_combout\;
\RegC|ALT_INV_internal_d~2_combout\ <= NOT \RegC|internal_d~2_combout\;
\RegC|ALT_INV_internal_d~1_combout\ <= NOT \RegC|internal_d~1_combout\;
\RegC|ALT_INV_Equal0~0_combout\ <= NOT \RegC|Equal0~0_combout\;
\RegC|ALT_INV_internal_d~0_combout\ <= NOT \RegC|internal_d~0_combout\;
\RegB|ALT_INV_internal_d[7]~30_combout\ <= NOT \RegB|internal_d[7]~30_combout\;
\RegB|ALT_INV_internal_d[7]~_emulated_q\ <= NOT \RegB|internal_d[7]~_emulated_q\;
\RegB|ALT_INV_internal_d[6]~26_combout\ <= NOT \RegB|internal_d[6]~26_combout\;
\RegB|ALT_INV_internal_d[6]~_emulated_q\ <= NOT \RegB|internal_d[6]~_emulated_q\;
\RegB|ALT_INV_internal_d[5]~22_combout\ <= NOT \RegB|internal_d[5]~22_combout\;
\RegB|ALT_INV_internal_d[5]~_emulated_q\ <= NOT \RegB|internal_d[5]~_emulated_q\;
\RegB|ALT_INV_internal_d[4]~18_combout\ <= NOT \RegB|internal_d[4]~18_combout\;
\RegB|ALT_INV_internal_d[4]~_emulated_q\ <= NOT \RegB|internal_d[4]~_emulated_q\;
\RegB|ALT_INV_internal_d[3]~14_combout\ <= NOT \RegB|internal_d[3]~14_combout\;
\RegB|ALT_INV_internal_d[3]~_emulated_q\ <= NOT \RegB|internal_d[3]~_emulated_q\;
\RegB|ALT_INV_internal_d[2]~10_combout\ <= NOT \RegB|internal_d[2]~10_combout\;
\RegB|ALT_INV_internal_d[2]~_emulated_q\ <= NOT \RegB|internal_d[2]~_emulated_q\;
\RegB|ALT_INV_internal_d[1]~6_combout\ <= NOT \RegB|internal_d[1]~6_combout\;
\RegB|ALT_INV_internal_d[1]~_emulated_q\ <= NOT \RegB|internal_d[1]~_emulated_q\;
\RegB|ALT_INV_internal_d[0]~2_combout\ <= NOT \RegB|internal_d[0]~2_combout\;
\RegB|ALT_INV_internal_d[0]~_emulated_q\ <= NOT \RegB|internal_d[0]~_emulated_q\;
\FSM|ALT_INV_Selector14~0_combout\ <= NOT \FSM|Selector14~0_combout\;
\FSM|ALT_INV_LessThan0~5_combout\ <= NOT \FSM|LessThan0~5_combout\;
\FSM|ALT_INV_LessThan0~4_combout\ <= NOT \FSM|LessThan0~4_combout\;
\FSM|ALT_INV_LessThan0~3_combout\ <= NOT \FSM|LessThan0~3_combout\;
\FSM|ALT_INV_LessThan0~2_combout\ <= NOT \FSM|LessThan0~2_combout\;
\FSM|ALT_INV_LessThan0~1_combout\ <= NOT \FSM|LessThan0~1_combout\;
\FSM|ALT_INV_LessThan0~0_combout\ <= NOT \FSM|LessThan0~0_combout\;
\FSM|ALT_INV_Selector48~0_combout\ <= NOT \FSM|Selector48~0_combout\;
\FSM|ALT_INV_current_state.E~q\ <= NOT \FSM|current_state.E~q\;
\FSM|ALT_INV_Selector6~0_combout\ <= NOT \FSM|Selector6~0_combout\;
\FSM|ALT_INV_Selector0~0_combout\ <= NOT \FSM|Selector0~0_combout\;
\FSM|ALT_INV_WideOr0~0_combout\ <= NOT \FSM|WideOr0~0_combout\;
\FSM|ALT_INV_current_state.A~q\ <= NOT \FSM|current_state.A~q\;
\FSM|ALT_INV_Selector1~0_combout\ <= NOT \FSM|Selector1~0_combout\;
\FSM|ALT_INV_current_state.B~q\ <= NOT \FSM|current_state.B~q\;
\FSM|ALT_INV_Add0~125_sumout\ <= NOT \FSM|Add0~125_sumout\;
\FSM|ALT_INV_Add0~121_sumout\ <= NOT \FSM|Add0~121_sumout\;
\RegA|ALT_INV_Add0~29_sumout\ <= NOT \RegA|Add0~29_sumout\;
\RegA|ALT_INV_Add1~25_sumout\ <= NOT \RegA|Add1~25_sumout\;
\RegA|ALT_INV_Add0~25_sumout\ <= NOT \RegA|Add0~25_sumout\;
\RegA|ALT_INV_Add1~21_sumout\ <= NOT \RegA|Add1~21_sumout\;
\RegA|ALT_INV_Add0~21_sumout\ <= NOT \RegA|Add0~21_sumout\;
\RegA|ALT_INV_Add1~17_sumout\ <= NOT \RegA|Add1~17_sumout\;
\RegA|ALT_INV_Add0~17_sumout\ <= NOT \RegA|Add0~17_sumout\;
\RegA|ALT_INV_Add1~13_sumout\ <= NOT \RegA|Add1~13_sumout\;
\RegA|ALT_INV_Add0~13_sumout\ <= NOT \RegA|Add0~13_sumout\;
\RegA|ALT_INV_Add1~9_sumout\ <= NOT \RegA|Add1~9_sumout\;
\RegA|ALT_INV_Add0~9_sumout\ <= NOT \RegA|Add0~9_sumout\;
\RegA|ALT_INV_Add1~5_sumout\ <= NOT \RegA|Add1~5_sumout\;
\RegA|ALT_INV_Add1~1_sumout\ <= NOT \RegA|Add1~1_sumout\;
\RegA|ALT_INV_Add0~5_sumout\ <= NOT \RegA|Add0~5_sumout\;
\RegA|ALT_INV_Add0~1_sumout\ <= NOT \RegA|Add0~1_sumout\;
\FSM|ALT_INV_Add0~117_sumout\ <= NOT \FSM|Add0~117_sumout\;
\FSM|ALT_INV_Add0~113_sumout\ <= NOT \FSM|Add0~113_sumout\;
\FSM|ALT_INV_Add0~109_sumout\ <= NOT \FSM|Add0~109_sumout\;
\FSM|ALT_INV_Add0~105_sumout\ <= NOT \FSM|Add0~105_sumout\;
\FSM|ALT_INV_Add0~101_sumout\ <= NOT \FSM|Add0~101_sumout\;
\FSM|ALT_INV_Add0~97_sumout\ <= NOT \FSM|Add0~97_sumout\;
\FSM|ALT_INV_Add0~93_sumout\ <= NOT \FSM|Add0~93_sumout\;
\FSM|ALT_INV_Add0~89_sumout\ <= NOT \FSM|Add0~89_sumout\;
\FSM|ALT_INV_Add0~85_sumout\ <= NOT \FSM|Add0~85_sumout\;
\FSM|ALT_INV_Add0~81_sumout\ <= NOT \FSM|Add0~81_sumout\;
\FSM|ALT_INV_Add0~77_sumout\ <= NOT \FSM|Add0~77_sumout\;
\FSM|ALT_INV_Add0~73_sumout\ <= NOT \FSM|Add0~73_sumout\;
\FSM|ALT_INV_Add0~69_sumout\ <= NOT \FSM|Add0~69_sumout\;
\FSM|ALT_INV_Add0~65_sumout\ <= NOT \FSM|Add0~65_sumout\;
\FSM|ALT_INV_Add0~61_sumout\ <= NOT \FSM|Add0~61_sumout\;
\FSM|ALT_INV_Add0~57_sumout\ <= NOT \FSM|Add0~57_sumout\;
\FSM|ALT_INV_Add0~53_sumout\ <= NOT \FSM|Add0~53_sumout\;
\FSM|ALT_INV_Add0~49_sumout\ <= NOT \FSM|Add0~49_sumout\;
\FSM|ALT_INV_Add0~45_sumout\ <= NOT \FSM|Add0~45_sumout\;
\FSM|ALT_INV_Add0~41_sumout\ <= NOT \FSM|Add0~41_sumout\;
\FSM|ALT_INV_Add0~37_sumout\ <= NOT \FSM|Add0~37_sumout\;
\FSM|ALT_INV_Add0~33_sumout\ <= NOT \FSM|Add0~33_sumout\;
\FSM|ALT_INV_Add0~29_sumout\ <= NOT \FSM|Add0~29_sumout\;
\FSM|ALT_INV_Add0~25_sumout\ <= NOT \FSM|Add0~25_sumout\;
\FSM|ALT_INV_Add0~21_sumout\ <= NOT \FSM|Add0~21_sumout\;
\FSM|ALT_INV_Add0~17_sumout\ <= NOT \FSM|Add0~17_sumout\;
\FSM|ALT_INV_Add0~13_sumout\ <= NOT \FSM|Add0~13_sumout\;
\FSM|ALT_INV_Add0~9_sumout\ <= NOT \FSM|Add0~9_sumout\;
\FSM|ALT_INV_Add0~5_sumout\ <= NOT \FSM|Add0~5_sumout\;
\FSM|ALT_INV_Add0~1_sumout\ <= NOT \FSM|Add0~1_sumout\;
\Adder|ALT_INV_Add0~33_sumout\ <= NOT \Adder|Add0~33_sumout\;
\Adder|ALT_INV_Add0~29_sumout\ <= NOT \Adder|Add0~29_sumout\;
\Adder|ALT_INV_Add0~25_sumout\ <= NOT \Adder|Add0~25_sumout\;
\Adder|ALT_INV_Add0~21_sumout\ <= NOT \Adder|Add0~21_sumout\;
\Adder|ALT_INV_Add0~17_sumout\ <= NOT \Adder|Add0~17_sumout\;
\Adder|ALT_INV_Add0~13_sumout\ <= NOT \Adder|Add0~13_sumout\;
\Adder|ALT_INV_Add0~9_sumout\ <= NOT \Adder|Add0~9_sumout\;
\Adder|ALT_INV_Add0~5_sumout\ <= NOT \Adder|Add0~5_sumout\;
\Adder|ALT_INV_Add0~1_sumout\ <= NOT \Adder|Add0~1_sumout\;

-- Location: IOOBUF_X56_Y0_N19
\s[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \FSM|s\(0),
	devoe => ww_devoe,
	o => ww_s(0));

-- Location: IOOBUF_X60_Y0_N19
\s[1]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \FSM|s\(1),
	devoe => ww_devoe,
	o => ww_s(1));

-- Location: IOOBUF_X60_Y0_N2
\s[2]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \FSM|s\(2),
	devoe => ww_devoe,
	o => ww_s(2));

-- Location: IOOBUF_X64_Y0_N53
\busy~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \FSM|busy~combout\,
	devoe => ww_devoe,
	o => ww_busy);

-- Location: IOOBUF_X52_Y0_N53
\done~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \FSM|done~combout\,
	devoe => ww_devoe,
	o => ww_done);

-- Location: IOOBUF_X66_Y0_N42
\product[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \RegB|internal_d[0]~2_combout\,
	devoe => ww_devoe,
	o => ww_product(0));

-- Location: IOOBUF_X54_Y0_N36
\product[1]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \RegB|internal_d[1]~6_combout\,
	devoe => ww_devoe,
	o => ww_product(1));

-- Location: IOOBUF_X54_Y0_N2
\product[2]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \RegB|internal_d[2]~10_combout\,
	devoe => ww_devoe,
	o => ww_product(2));

-- Location: IOOBUF_X38_Y0_N19
\product[3]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \RegB|internal_d[3]~14_combout\,
	devoe => ww_devoe,
	o => ww_product(3));

-- Location: IOOBUF_X54_Y0_N19
\product[4]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \RegB|internal_d[4]~18_combout\,
	devoe => ww_devoe,
	o => ww_product(4));

-- Location: IOOBUF_X40_Y0_N2
\product[5]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \RegB|internal_d[5]~22_combout\,
	devoe => ww_devoe,
	o => ww_product(5));

-- Location: IOOBUF_X52_Y0_N19
\product[6]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \RegB|internal_d[6]~26_combout\,
	devoe => ww_devoe,
	o => ww_product(6));

-- Location: IOOBUF_X38_Y0_N2
\product[7]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \RegB|internal_d[7]~30_combout\,
	devoe => ww_devoe,
	o => ww_product(7));

-- Location: IOOBUF_X52_Y0_N2
\product[8]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \RegC|upperOutputOfProduct[0]~0_combout\,
	devoe => ww_devoe,
	o => ww_product(8));

-- Location: IOOBUF_X58_Y0_N76
\product[9]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \RegC|upperOutputOfProduct[1]~1_combout\,
	devoe => ww_devoe,
	o => ww_product(9));

-- Location: IOOBUF_X64_Y0_N2
\product[10]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \RegC|upperOutputOfProduct[2]~2_combout\,
	devoe => ww_devoe,
	o => ww_product(10));

-- Location: IOOBUF_X38_Y0_N53
\product[11]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \RegC|upperOutputOfProduct[3]~3_combout\,
	devoe => ww_devoe,
	o => ww_product(11));

-- Location: IOOBUF_X40_Y81_N19
\product[12]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \RegC|upperOutputOfProduct[4]~4_combout\,
	devoe => ww_devoe,
	o => ww_product(12));

-- Location: IOOBUF_X58_Y0_N59
\product[13]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \RegC|upperOutputOfProduct[5]~5_combout\,
	devoe => ww_devoe,
	o => ww_product(13));

-- Location: IOOBUF_X56_Y0_N2
\product[14]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \RegC|upperOutputOfProduct[6]~6_combout\,
	devoe => ww_devoe,
	o => ww_product(14));

-- Location: IOOBUF_X64_Y0_N19
\product[15]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \RegC|upperOutputOfProduct[7]~7_combout\,
	devoe => ww_devoe,
	o => ww_product(15));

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

-- Location: IOIBUF_X54_Y0_N52
\start~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_start,
	o => \start~input_o\);

-- Location: IOIBUF_X50_Y0_N41
\rst~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_rst,
	o => \rst~input_o\);

-- Location: FF_X51_Y4_N50
\FSM|current_state.E\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \FSM|current_state.D~q\,
	clrn => \ALT_INV_rst~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \FSM|current_state.E~q\);

-- Location: LABCELL_X50_Y5_N24
\FSM|Selector3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector3~0_combout\ = ( \FSM|current_state.A~q\ & ( (\FSM|current_state.E~q\ & !\FSM|LessThan0~5_combout\) ) ) # ( !\FSM|current_state.A~q\ & ( ((\FSM|current_state.E~q\ & !\FSM|LessThan0~5_combout\)) # (\start~input_o\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011000011111111001100001111111100110000001100000011000000110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_current_state.E~q\,
	datac => \FSM|ALT_INV_LessThan0~5_combout\,
	datad => \ALT_INV_start~input_o\,
	dataf => \FSM|ALT_INV_current_state.A~q\,
	combout => \FSM|Selector3~0_combout\);

-- Location: FF_X50_Y5_N26
\FSM|current_state.B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \FSM|Selector3~0_combout\,
	clrn => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \FSM|current_state.B~q\);

-- Location: FF_X50_Y3_N59
\FSM|current_state.C\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \FSM|current_state.B~q\,
	clrn => \ALT_INV_rst~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \FSM|current_state.C~q\);

-- Location: FF_X50_Y4_N26
\FSM|current_state.D\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \FSM|current_state.C~q\,
	clrn => \ALT_INV_rst~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \FSM|current_state.D~q\);

-- Location: LABCELL_X50_Y5_N42
\FSM|WideOr1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|WideOr1~0_combout\ = ( \FSM|current_state.D~q\ ) # ( !\FSM|current_state.D~q\ & ( !\FSM|current_state.A~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_current_state.A~q\,
	dataf => \FSM|ALT_INV_current_state.D~q\,
	combout => \FSM|WideOr1~0_combout\);

-- Location: LABCELL_X51_Y6_N0
\FSM|Add0~125\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Add0~125_sumout\ = SUM(( \FSM|count\(0) ) + ( VCC ) + ( !VCC ))
-- \FSM|Add0~126\ = CARRY(( \FSM|count\(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \FSM|ALT_INV_count\(0),
	cin => GND,
	sumout => \FSM|Add0~125_sumout\,
	cout => \FSM|Add0~126\);

-- Location: MLABCELL_X52_Y6_N18
\FSM|Selector15~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector15~0_combout\ = ( \FSM|current_state.D~q\ & ( \FSM|Add0~125_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_Add0~125_sumout\,
	dataf => \FSM|ALT_INV_current_state.D~q\,
	combout => \FSM|Selector15~0_combout\);

-- Location: MLABCELL_X52_Y6_N21
\FSM|count[0]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|count\(0) = ( \FSM|WideOr1~0_combout\ & ( \FSM|Selector15~0_combout\ ) ) # ( !\FSM|WideOr1~0_combout\ & ( \FSM|count\(0) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_Selector15~0_combout\,
	datad => \FSM|ALT_INV_count\(0),
	dataf => \FSM|ALT_INV_WideOr1~0_combout\,
	combout => \FSM|count\(0));

-- Location: LABCELL_X51_Y6_N3
\FSM|Add0~121\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Add0~121_sumout\ = SUM(( \FSM|count\(1) ) + ( GND ) + ( \FSM|Add0~126\ ))
-- \FSM|Add0~122\ = CARRY(( \FSM|count\(1) ) + ( GND ) + ( \FSM|Add0~126\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \FSM|ALT_INV_count\(1),
	cin => \FSM|Add0~126\,
	sumout => \FSM|Add0~121_sumout\,
	cout => \FSM|Add0~122\);

-- Location: MLABCELL_X52_Y6_N57
\FSM|Selector17~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector17~0_combout\ = ( \FSM|current_state.D~q\ & ( \FSM|Add0~121_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_Add0~121_sumout\,
	dataf => \FSM|ALT_INV_current_state.D~q\,
	combout => \FSM|Selector17~0_combout\);

-- Location: MLABCELL_X52_Y6_N36
\FSM|count[1]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|count\(1) = ( \FSM|Selector17~0_combout\ & ( \FSM|WideOr1~0_combout\ ) ) # ( \FSM|Selector17~0_combout\ & ( !\FSM|WideOr1~0_combout\ & ( \FSM|count\(1) ) ) ) # ( !\FSM|Selector17~0_combout\ & ( !\FSM|WideOr1~0_combout\ & ( \FSM|count\(1) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_count\(1),
	datae => \FSM|ALT_INV_Selector17~0_combout\,
	dataf => \FSM|ALT_INV_WideOr1~0_combout\,
	combout => \FSM|count\(1));

-- Location: LABCELL_X51_Y6_N6
\FSM|Add0~73\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Add0~73_sumout\ = SUM(( \FSM|count\(2) ) + ( GND ) + ( \FSM|Add0~122\ ))
-- \FSM|Add0~74\ = CARRY(( \FSM|count\(2) ) + ( GND ) + ( \FSM|Add0~122\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_count\(2),
	cin => \FSM|Add0~122\,
	sumout => \FSM|Add0~73_sumout\,
	cout => \FSM|Add0~74\);

-- Location: LABCELL_X51_Y7_N48
\FSM|Selector18~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector18~0_combout\ = ( \FSM|current_state.D~q\ & ( \FSM|Add0~73_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \FSM|ALT_INV_Add0~73_sumout\,
	dataf => \FSM|ALT_INV_current_state.D~q\,
	combout => \FSM|Selector18~0_combout\);

-- Location: LABCELL_X51_Y7_N6
\FSM|count[2]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|count\(2) = ( \FSM|WideOr1~0_combout\ & ( \FSM|Selector18~0_combout\ ) ) # ( !\FSM|WideOr1~0_combout\ & ( \FSM|count\(2) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_count\(2),
	datac => \FSM|ALT_INV_Selector18~0_combout\,
	dataf => \FSM|ALT_INV_WideOr1~0_combout\,
	combout => \FSM|count\(2));

-- Location: LABCELL_X51_Y6_N9
\FSM|Add0~77\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Add0~77_sumout\ = SUM(( \FSM|count\(3) ) + ( GND ) + ( \FSM|Add0~74\ ))
-- \FSM|Add0~78\ = CARRY(( \FSM|count\(3) ) + ( GND ) + ( \FSM|Add0~74\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \FSM|ALT_INV_count\(3),
	cin => \FSM|Add0~74\,
	sumout => \FSM|Add0~77_sumout\,
	cout => \FSM|Add0~78\);

-- Location: LABCELL_X51_Y7_N33
\FSM|Selector19~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector19~0_combout\ = ( \FSM|Add0~77_sumout\ & ( \FSM|current_state.D~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \FSM|ALT_INV_Add0~77_sumout\,
	dataf => \FSM|ALT_INV_current_state.D~q\,
	combout => \FSM|Selector19~0_combout\);

-- Location: LABCELL_X51_Y7_N42
\FSM|count[3]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|count\(3) = ( \FSM|WideOr1~0_combout\ & ( \FSM|Selector19~0_combout\ ) ) # ( !\FSM|WideOr1~0_combout\ & ( \FSM|count\(3) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_Selector19~0_combout\,
	datad => \FSM|ALT_INV_count\(3),
	dataf => \FSM|ALT_INV_WideOr1~0_combout\,
	combout => \FSM|count\(3));

-- Location: LABCELL_X51_Y6_N12
\FSM|Add0~81\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Add0~81_sumout\ = SUM(( \FSM|count\(4) ) + ( GND ) + ( \FSM|Add0~78\ ))
-- \FSM|Add0~82\ = CARRY(( \FSM|count\(4) ) + ( GND ) + ( \FSM|Add0~78\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_count\(4),
	cin => \FSM|Add0~78\,
	sumout => \FSM|Add0~81_sumout\,
	cout => \FSM|Add0~82\);

-- Location: LABCELL_X51_Y7_N57
\FSM|Selector20~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector20~0_combout\ = ( \FSM|current_state.D~q\ & ( \FSM|Add0~81_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \FSM|ALT_INV_Add0~81_sumout\,
	dataf => \FSM|ALT_INV_current_state.D~q\,
	combout => \FSM|Selector20~0_combout\);

-- Location: LABCELL_X51_Y7_N51
\FSM|count[4]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|count\(4) = ( \FSM|WideOr1~0_combout\ & ( \FSM|Selector20~0_combout\ ) ) # ( !\FSM|WideOr1~0_combout\ & ( \FSM|count\(4) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_count\(4),
	datad => \FSM|ALT_INV_Selector20~0_combout\,
	dataf => \FSM|ALT_INV_WideOr1~0_combout\,
	combout => \FSM|count\(4));

-- Location: LABCELL_X51_Y6_N15
\FSM|Add0~85\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Add0~85_sumout\ = SUM(( \FSM|count\(5) ) + ( GND ) + ( \FSM|Add0~82\ ))
-- \FSM|Add0~86\ = CARRY(( \FSM|count\(5) ) + ( GND ) + ( \FSM|Add0~82\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \FSM|ALT_INV_count\(5),
	cin => \FSM|Add0~82\,
	sumout => \FSM|Add0~85_sumout\,
	cout => \FSM|Add0~86\);

-- Location: LABCELL_X51_Y7_N15
\FSM|Selector21~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector21~0_combout\ = ( \FSM|Add0~85_sumout\ & ( \FSM|current_state.D~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \FSM|ALT_INV_Add0~85_sumout\,
	dataf => \FSM|ALT_INV_current_state.D~q\,
	combout => \FSM|Selector21~0_combout\);

-- Location: LABCELL_X51_Y7_N18
\FSM|count[5]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|count\(5) = ( \FSM|WideOr1~0_combout\ & ( \FSM|Selector21~0_combout\ ) ) # ( !\FSM|WideOr1~0_combout\ & ( \FSM|Selector21~0_combout\ & ( \FSM|count\(5) ) ) ) # ( !\FSM|WideOr1~0_combout\ & ( !\FSM|Selector21~0_combout\ & ( \FSM|count\(5) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000000000000000000001111000011111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_count\(5),
	datae => \FSM|ALT_INV_WideOr1~0_combout\,
	dataf => \FSM|ALT_INV_Selector21~0_combout\,
	combout => \FSM|count\(5));

-- Location: LABCELL_X51_Y6_N18
\FSM|Add0~89\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Add0~89_sumout\ = SUM(( \FSM|count\(6) ) + ( GND ) + ( \FSM|Add0~86\ ))
-- \FSM|Add0~90\ = CARRY(( \FSM|count\(6) ) + ( GND ) + ( \FSM|Add0~86\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_count\(6),
	cin => \FSM|Add0~86\,
	sumout => \FSM|Add0~89_sumout\,
	cout => \FSM|Add0~90\);

-- Location: LABCELL_X51_Y7_N27
\FSM|Selector22~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector22~0_combout\ = ( \FSM|Add0~89_sumout\ & ( \FSM|current_state.D~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \FSM|ALT_INV_Add0~89_sumout\,
	dataf => \FSM|ALT_INV_current_state.D~q\,
	combout => \FSM|Selector22~0_combout\);

-- Location: LABCELL_X51_Y7_N0
\FSM|count[6]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|count\(6) = ( \FSM|Selector22~0_combout\ & ( \FSM|WideOr1~0_combout\ ) ) # ( \FSM|Selector22~0_combout\ & ( !\FSM|WideOr1~0_combout\ & ( \FSM|count\(6) ) ) ) # ( !\FSM|Selector22~0_combout\ & ( !\FSM|WideOr1~0_combout\ & ( \FSM|count\(6) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_count\(6),
	datae => \FSM|ALT_INV_Selector22~0_combout\,
	dataf => \FSM|ALT_INV_WideOr1~0_combout\,
	combout => \FSM|count\(6));

-- Location: LABCELL_X51_Y6_N21
\FSM|Add0~93\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Add0~93_sumout\ = SUM(( \FSM|count\(7) ) + ( GND ) + ( \FSM|Add0~90\ ))
-- \FSM|Add0~94\ = CARRY(( \FSM|count\(7) ) + ( GND ) + ( \FSM|Add0~90\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \FSM|ALT_INV_count\(7),
	cin => \FSM|Add0~90\,
	sumout => \FSM|Add0~93_sumout\,
	cout => \FSM|Add0~94\);

-- Location: LABCELL_X51_Y7_N9
\FSM|Selector23~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector23~0_combout\ = ( \FSM|current_state.D~q\ & ( \FSM|Add0~93_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_Add0~93_sumout\,
	dataf => \FSM|ALT_INV_current_state.D~q\,
	combout => \FSM|Selector23~0_combout\);

-- Location: LABCELL_X51_Y7_N54
\FSM|count[7]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|count\(7) = ( \FSM|WideOr1~0_combout\ & ( \FSM|Selector23~0_combout\ ) ) # ( !\FSM|WideOr1~0_combout\ & ( \FSM|count\(7) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_Selector23~0_combout\,
	datac => \FSM|ALT_INV_count\(7),
	dataf => \FSM|ALT_INV_WideOr1~0_combout\,
	combout => \FSM|count\(7));

-- Location: LABCELL_X51_Y6_N24
\FSM|Add0~97\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Add0~97_sumout\ = SUM(( \FSM|count\(8) ) + ( GND ) + ( \FSM|Add0~94\ ))
-- \FSM|Add0~98\ = CARRY(( \FSM|count\(8) ) + ( GND ) + ( \FSM|Add0~94\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_count\(8),
	cin => \FSM|Add0~94\,
	sumout => \FSM|Add0~97_sumout\,
	cout => \FSM|Add0~98\);

-- Location: LABCELL_X50_Y4_N54
\FSM|Selector24~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector24~0_combout\ = ( \FSM|current_state.D~q\ & ( \FSM|Add0~97_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \FSM|ALT_INV_Add0~97_sumout\,
	dataf => \FSM|ALT_INV_current_state.D~q\,
	combout => \FSM|Selector24~0_combout\);

-- Location: LABCELL_X50_Y5_N36
\FSM|count[8]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|count\(8) = ( \FSM|Selector24~0_combout\ & ( (\FSM|count\(8)) # (\FSM|WideOr1~0_combout\) ) ) # ( !\FSM|Selector24~0_combout\ & ( (!\FSM|WideOr1~0_combout\ & \FSM|count\(8)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000110000001100000011000000110000111111001111110011111100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_WideOr1~0_combout\,
	datac => \FSM|ALT_INV_count\(8),
	dataf => \FSM|ALT_INV_Selector24~0_combout\,
	combout => \FSM|count\(8));

-- Location: LABCELL_X51_Y6_N27
\FSM|Add0~101\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Add0~101_sumout\ = SUM(( \FSM|count\(9) ) + ( GND ) + ( \FSM|Add0~98\ ))
-- \FSM|Add0~102\ = CARRY(( \FSM|count\(9) ) + ( GND ) + ( \FSM|Add0~98\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \FSM|ALT_INV_count\(9),
	cin => \FSM|Add0~98\,
	sumout => \FSM|Add0~101_sumout\,
	cout => \FSM|Add0~102\);

-- Location: LABCELL_X50_Y4_N24
\FSM|Selector25~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector25~0_combout\ = ( \FSM|Add0~101_sumout\ & ( \FSM|current_state.D~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \FSM|ALT_INV_current_state.D~q\,
	dataf => \FSM|ALT_INV_Add0~101_sumout\,
	combout => \FSM|Selector25~0_combout\);

-- Location: LABCELL_X50_Y4_N39
\FSM|count[9]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|count\(9) = ( \FSM|WideOr1~0_combout\ & ( \FSM|Selector25~0_combout\ ) ) # ( !\FSM|WideOr1~0_combout\ & ( \FSM|count\(9) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_Selector25~0_combout\,
	datad => \FSM|ALT_INV_count\(9),
	dataf => \FSM|ALT_INV_WideOr1~0_combout\,
	combout => \FSM|count\(9));

-- Location: LABCELL_X51_Y6_N30
\FSM|Add0~105\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Add0~105_sumout\ = SUM(( \FSM|count\(10) ) + ( GND ) + ( \FSM|Add0~102\ ))
-- \FSM|Add0~106\ = CARRY(( \FSM|count\(10) ) + ( GND ) + ( \FSM|Add0~102\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_count\(10),
	cin => \FSM|Add0~102\,
	sumout => \FSM|Add0~105_sumout\,
	cout => \FSM|Add0~106\);

-- Location: LABCELL_X50_Y6_N27
\FSM|Selector26~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector26~0_combout\ = ( \FSM|current_state.D~q\ & ( \FSM|Add0~105_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_Add0~105_sumout\,
	dataf => \FSM|ALT_INV_current_state.D~q\,
	combout => \FSM|Selector26~0_combout\);

-- Location: LABCELL_X50_Y6_N24
\FSM|count[10]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|count\(10) = ( \FSM|count\(10) & ( (!\FSM|WideOr1~0_combout\) # (\FSM|Selector26~0_combout\) ) ) # ( !\FSM|count\(10) & ( (\FSM|Selector26~0_combout\ & \FSM|WideOr1~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111111111111000011111111111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_Selector26~0_combout\,
	datad => \FSM|ALT_INV_WideOr1~0_combout\,
	dataf => \FSM|ALT_INV_count\(10),
	combout => \FSM|count\(10));

-- Location: LABCELL_X51_Y6_N33
\FSM|Add0~109\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Add0~109_sumout\ = SUM(( \FSM|count\(11) ) + ( GND ) + ( \FSM|Add0~106\ ))
-- \FSM|Add0~110\ = CARRY(( \FSM|count\(11) ) + ( GND ) + ( \FSM|Add0~106\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \FSM|ALT_INV_count\(11),
	cin => \FSM|Add0~106\,
	sumout => \FSM|Add0~109_sumout\,
	cout => \FSM|Add0~110\);

-- Location: LABCELL_X50_Y4_N33
\FSM|Selector27~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector27~0_combout\ = ( \FSM|Add0~109_sumout\ & ( \FSM|current_state.D~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_current_state.D~q\,
	dataf => \FSM|ALT_INV_Add0~109_sumout\,
	combout => \FSM|Selector27~0_combout\);

-- Location: LABCELL_X50_Y4_N6
\FSM|count[11]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|count\(11) = ( \FSM|WideOr1~0_combout\ & ( \FSM|Selector27~0_combout\ ) ) # ( !\FSM|WideOr1~0_combout\ & ( \FSM|count\(11) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_Selector27~0_combout\,
	datab => \FSM|ALT_INV_count\(11),
	dataf => \FSM|ALT_INV_WideOr1~0_combout\,
	combout => \FSM|count\(11));

-- Location: LABCELL_X51_Y6_N36
\FSM|Add0~113\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Add0~113_sumout\ = SUM(( \FSM|count\(12) ) + ( GND ) + ( \FSM|Add0~110\ ))
-- \FSM|Add0~114\ = CARRY(( \FSM|count\(12) ) + ( GND ) + ( \FSM|Add0~110\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \FSM|ALT_INV_count\(12),
	cin => \FSM|Add0~110\,
	sumout => \FSM|Add0~113_sumout\,
	cout => \FSM|Add0~114\);

-- Location: LABCELL_X50_Y6_N6
\FSM|Selector28~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector28~0_combout\ = ( \FSM|Add0~113_sumout\ & ( \FSM|current_state.D~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \FSM|ALT_INV_current_state.D~q\,
	dataf => \FSM|ALT_INV_Add0~113_sumout\,
	combout => \FSM|Selector28~0_combout\);

-- Location: LABCELL_X50_Y6_N33
\FSM|count[12]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|count\(12) = ( \FSM|count\(12) & ( (!\FSM|WideOr1~0_combout\) # (\FSM|Selector28~0_combout\) ) ) # ( !\FSM|count\(12) & ( (\FSM|Selector28~0_combout\ & \FSM|WideOr1~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000110011000000000011001111111111001100111111111100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_Selector28~0_combout\,
	datad => \FSM|ALT_INV_WideOr1~0_combout\,
	dataf => \FSM|ALT_INV_count\(12),
	combout => \FSM|count\(12));

-- Location: LABCELL_X51_Y6_N39
\FSM|Add0~117\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Add0~117_sumout\ = SUM(( \FSM|count\(13) ) + ( GND ) + ( \FSM|Add0~114\ ))
-- \FSM|Add0~118\ = CARRY(( \FSM|count\(13) ) + ( GND ) + ( \FSM|Add0~114\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_count\(13),
	cin => \FSM|Add0~114\,
	sumout => \FSM|Add0~117_sumout\,
	cout => \FSM|Add0~118\);

-- Location: LABCELL_X50_Y4_N27
\FSM|Selector29~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector29~0_combout\ = ( \FSM|current_state.D~q\ & ( \FSM|Add0~117_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_Add0~117_sumout\,
	dataf => \FSM|ALT_INV_current_state.D~q\,
	combout => \FSM|Selector29~0_combout\);

-- Location: LABCELL_X50_Y4_N21
\FSM|count[13]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|count\(13) = ( \FSM|WideOr1~0_combout\ & ( \FSM|Selector29~0_combout\ ) ) # ( !\FSM|WideOr1~0_combout\ & ( \FSM|count\(13) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_Selector29~0_combout\,
	datad => \FSM|ALT_INV_count\(13),
	dataf => \FSM|ALT_INV_WideOr1~0_combout\,
	combout => \FSM|count\(13));

-- Location: LABCELL_X51_Y6_N42
\FSM|Add0~49\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Add0~49_sumout\ = SUM(( \FSM|count\(14) ) + ( GND ) + ( \FSM|Add0~118\ ))
-- \FSM|Add0~50\ = CARRY(( \FSM|count\(14) ) + ( GND ) + ( \FSM|Add0~118\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_count\(14),
	cin => \FSM|Add0~118\,
	sumout => \FSM|Add0~49_sumout\,
	cout => \FSM|Add0~50\);

-- Location: LABCELL_X50_Y6_N3
\FSM|Selector30~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector30~0_combout\ = ( \FSM|Add0~49_sumout\ & ( \FSM|current_state.D~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \FSM|ALT_INV_current_state.D~q\,
	dataf => \FSM|ALT_INV_Add0~49_sumout\,
	combout => \FSM|Selector30~0_combout\);

-- Location: LABCELL_X50_Y6_N0
\FSM|count[14]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|count\(14) = ( \FSM|Selector30~0_combout\ & ( (\FSM|WideOr1~0_combout\) # (\FSM|count\(14)) ) ) # ( !\FSM|Selector30~0_combout\ & ( (\FSM|count\(14) & !\FSM|WideOr1~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100000000000011110000000000001111111111110000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_count\(14),
	datad => \FSM|ALT_INV_WideOr1~0_combout\,
	dataf => \FSM|ALT_INV_Selector30~0_combout\,
	combout => \FSM|count\(14));

-- Location: LABCELL_X51_Y6_N45
\FSM|Add0~53\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Add0~53_sumout\ = SUM(( \FSM|count\(15) ) + ( GND ) + ( \FSM|Add0~50\ ))
-- \FSM|Add0~54\ = CARRY(( \FSM|count\(15) ) + ( GND ) + ( \FSM|Add0~50\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \FSM|ALT_INV_count\(15),
	cin => \FSM|Add0~50\,
	sumout => \FSM|Add0~53_sumout\,
	cout => \FSM|Add0~54\);

-- Location: LABCELL_X50_Y6_N51
\FSM|Selector31~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector31~0_combout\ = ( \FSM|Add0~53_sumout\ & ( \FSM|current_state.D~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \FSM|ALT_INV_current_state.D~q\,
	dataf => \FSM|ALT_INV_Add0~53_sumout\,
	combout => \FSM|Selector31~0_combout\);

-- Location: LABCELL_X50_Y6_N48
\FSM|count[15]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|count\(15) = ( \FSM|count\(15) & ( (!\FSM|WideOr1~0_combout\) # (\FSM|Selector31~0_combout\) ) ) # ( !\FSM|count\(15) & ( (\FSM|Selector31~0_combout\ & \FSM|WideOr1~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000001010101000000000101010111111111010101011111111101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_Selector31~0_combout\,
	datad => \FSM|ALT_INV_WideOr1~0_combout\,
	dataf => \FSM|ALT_INV_count\(15),
	combout => \FSM|count\(15));

-- Location: LABCELL_X51_Y6_N48
\FSM|Add0~57\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Add0~57_sumout\ = SUM(( \FSM|count\(16) ) + ( GND ) + ( \FSM|Add0~54\ ))
-- \FSM|Add0~58\ = CARRY(( \FSM|count\(16) ) + ( GND ) + ( \FSM|Add0~54\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \FSM|ALT_INV_count\(16),
	cin => \FSM|Add0~54\,
	sumout => \FSM|Add0~57_sumout\,
	cout => \FSM|Add0~58\);

-- Location: LABCELL_X50_Y6_N21
\FSM|Selector32~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector32~0_combout\ = ( \FSM|Add0~57_sumout\ & ( \FSM|current_state.D~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \FSM|ALT_INV_current_state.D~q\,
	dataf => \FSM|ALT_INV_Add0~57_sumout\,
	combout => \FSM|Selector32~0_combout\);

-- Location: LABCELL_X50_Y6_N18
\FSM|count[16]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|count\(16) = ( \FSM|count\(16) & ( (!\FSM|WideOr1~0_combout\) # (\FSM|Selector32~0_combout\) ) ) # ( !\FSM|count\(16) & ( (\FSM|Selector32~0_combout\ & \FSM|WideOr1~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000001010101000000000101010111111111010101011111111101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_Selector32~0_combout\,
	datad => \FSM|ALT_INV_WideOr1~0_combout\,
	dataf => \FSM|ALT_INV_count\(16),
	combout => \FSM|count\(16));

-- Location: LABCELL_X51_Y6_N51
\FSM|Add0~61\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Add0~61_sumout\ = SUM(( \FSM|count\(17) ) + ( GND ) + ( \FSM|Add0~58\ ))
-- \FSM|Add0~62\ = CARRY(( \FSM|count\(17) ) + ( GND ) + ( \FSM|Add0~58\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_count\(17),
	cin => \FSM|Add0~58\,
	sumout => \FSM|Add0~61_sumout\,
	cout => \FSM|Add0~62\);

-- Location: LABCELL_X50_Y6_N45
\FSM|Selector33~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector33~0_combout\ = ( \FSM|Add0~61_sumout\ & ( \FSM|current_state.D~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \FSM|ALT_INV_current_state.D~q\,
	dataf => \FSM|ALT_INV_Add0~61_sumout\,
	combout => \FSM|Selector33~0_combout\);

-- Location: LABCELL_X50_Y6_N42
\FSM|count[17]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|count\(17) = ( \FSM|count\(17) & ( (!\FSM|WideOr1~0_combout\) # (\FSM|Selector33~0_combout\) ) ) # ( !\FSM|count\(17) & ( (\FSM|Selector33~0_combout\ & \FSM|WideOr1~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000110011000000000011001111111111001100111111111100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_Selector33~0_combout\,
	datad => \FSM|ALT_INV_WideOr1~0_combout\,
	dataf => \FSM|ALT_INV_count\(17),
	combout => \FSM|count\(17));

-- Location: LABCELL_X51_Y6_N54
\FSM|Add0~65\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Add0~65_sumout\ = SUM(( \FSM|count\(18) ) + ( GND ) + ( \FSM|Add0~62\ ))
-- \FSM|Add0~66\ = CARRY(( \FSM|count\(18) ) + ( GND ) + ( \FSM|Add0~62\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \FSM|ALT_INV_count\(18),
	cin => \FSM|Add0~62\,
	sumout => \FSM|Add0~65_sumout\,
	cout => \FSM|Add0~66\);

-- Location: LABCELL_X50_Y6_N54
\FSM|Selector34~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector34~0_combout\ = ( \FSM|Add0~65_sumout\ & ( \FSM|current_state.D~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \FSM|ALT_INV_current_state.D~q\,
	dataf => \FSM|ALT_INV_Add0~65_sumout\,
	combout => \FSM|Selector34~0_combout\);

-- Location: LABCELL_X50_Y6_N57
\FSM|count[18]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|count\(18) = ( \FSM|Selector34~0_combout\ & ( (\FSM|count\(18)) # (\FSM|WideOr1~0_combout\) ) ) # ( !\FSM|Selector34~0_combout\ & ( (!\FSM|WideOr1~0_combout\ & \FSM|count\(18)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000010101010000000001010101001010101111111110101010111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_WideOr1~0_combout\,
	datad => \FSM|ALT_INV_count\(18),
	dataf => \FSM|ALT_INV_Selector34~0_combout\,
	combout => \FSM|count\(18));

-- Location: LABCELL_X51_Y6_N57
\FSM|Add0~69\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Add0~69_sumout\ = SUM(( \FSM|count\(19) ) + ( GND ) + ( \FSM|Add0~66\ ))
-- \FSM|Add0~70\ = CARRY(( \FSM|count\(19) ) + ( GND ) + ( \FSM|Add0~66\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_count\(19),
	cin => \FSM|Add0~66\,
	sumout => \FSM|Add0~69_sumout\,
	cout => \FSM|Add0~70\);

-- Location: LABCELL_X50_Y6_N36
\FSM|Selector35~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector35~0_combout\ = ( \FSM|current_state.D~q\ & ( \FSM|Add0~69_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_Add0~69_sumout\,
	dataf => \FSM|ALT_INV_current_state.D~q\,
	combout => \FSM|Selector35~0_combout\);

-- Location: LABCELL_X50_Y6_N39
\FSM|count[19]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|count\(19) = ( \FSM|Selector35~0_combout\ & ( (\FSM|count\(19)) # (\FSM|WideOr1~0_combout\) ) ) # ( !\FSM|Selector35~0_combout\ & ( (!\FSM|WideOr1~0_combout\ & \FSM|count\(19)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000101000001010000010100000101001011111010111110101111101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_WideOr1~0_combout\,
	datac => \FSM|ALT_INV_count\(19),
	dataf => \FSM|ALT_INV_Selector35~0_combout\,
	combout => \FSM|count\(19));

-- Location: LABCELL_X51_Y5_N0
\FSM|Add0~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Add0~25_sumout\ = SUM(( \FSM|count\(20) ) + ( GND ) + ( \FSM|Add0~70\ ))
-- \FSM|Add0~26\ = CARRY(( \FSM|count\(20) ) + ( GND ) + ( \FSM|Add0~70\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_count\(20),
	cin => \FSM|Add0~70\,
	sumout => \FSM|Add0~25_sumout\,
	cout => \FSM|Add0~26\);

-- Location: LABCELL_X50_Y5_N33
\FSM|Selector36~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector36~0_combout\ = ( \FSM|current_state.D~q\ & ( \FSM|Add0~25_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_Add0~25_sumout\,
	dataf => \FSM|ALT_INV_current_state.D~q\,
	combout => \FSM|Selector36~0_combout\);

-- Location: LABCELL_X50_Y5_N27
\FSM|count[20]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|count\(20) = ( \FSM|Selector36~0_combout\ & ( (\FSM|count\(20)) # (\FSM|WideOr1~0_combout\) ) ) # ( !\FSM|Selector36~0_combout\ & ( (!\FSM|WideOr1~0_combout\ & \FSM|count\(20)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011110000000000001111000000001111111111110000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_WideOr1~0_combout\,
	datad => \FSM|ALT_INV_count\(20),
	dataf => \FSM|ALT_INV_Selector36~0_combout\,
	combout => \FSM|count\(20));

-- Location: LABCELL_X51_Y5_N3
\FSM|Add0~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Add0~29_sumout\ = SUM(( \FSM|count\(21) ) + ( GND ) + ( \FSM|Add0~26\ ))
-- \FSM|Add0~30\ = CARRY(( \FSM|count\(21) ) + ( GND ) + ( \FSM|Add0~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_count\(21),
	cin => \FSM|Add0~26\,
	sumout => \FSM|Add0~29_sumout\,
	cout => \FSM|Add0~30\);

-- Location: LABCELL_X51_Y5_N39
\FSM|Selector37~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector37~0_combout\ = ( \FSM|current_state.D~q\ & ( \FSM|Add0~29_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_Add0~29_sumout\,
	dataf => \FSM|ALT_INV_current_state.D~q\,
	combout => \FSM|Selector37~0_combout\);

-- Location: LABCELL_X51_Y5_N45
\FSM|count[21]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|count\(21) = ( \FSM|Selector37~0_combout\ & ( (\FSM|count\(21)) # (\FSM|WideOr1~0_combout\) ) ) # ( !\FSM|Selector37~0_combout\ & ( (!\FSM|WideOr1~0_combout\ & \FSM|count\(21)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011110000000000001111000000001111111111110000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_WideOr1~0_combout\,
	datad => \FSM|ALT_INV_count\(21),
	dataf => \FSM|ALT_INV_Selector37~0_combout\,
	combout => \FSM|count\(21));

-- Location: LABCELL_X51_Y5_N6
\FSM|Add0~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Add0~33_sumout\ = SUM(( \FSM|count\(22) ) + ( GND ) + ( \FSM|Add0~30\ ))
-- \FSM|Add0~34\ = CARRY(( \FSM|count\(22) ) + ( GND ) + ( \FSM|Add0~30\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_count\(22),
	cin => \FSM|Add0~30\,
	sumout => \FSM|Add0~33_sumout\,
	cout => \FSM|Add0~34\);

-- Location: MLABCELL_X52_Y5_N30
\FSM|Selector38~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector38~0_combout\ = ( \FSM|current_state.D~q\ & ( \FSM|Add0~33_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_Add0~33_sumout\,
	dataf => \FSM|ALT_INV_current_state.D~q\,
	combout => \FSM|Selector38~0_combout\);

-- Location: MLABCELL_X52_Y5_N27
\FSM|count[22]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|count\(22) = ( \FSM|count\(22) & ( \FSM|Selector38~0_combout\ ) ) # ( !\FSM|count\(22) & ( \FSM|Selector38~0_combout\ & ( \FSM|WideOr1~0_combout\ ) ) ) # ( \FSM|count\(22) & ( !\FSM|Selector38~0_combout\ & ( !\FSM|WideOr1~0_combout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111110000000000000000111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \FSM|ALT_INV_WideOr1~0_combout\,
	datae => \FSM|ALT_INV_count\(22),
	dataf => \FSM|ALT_INV_Selector38~0_combout\,
	combout => \FSM|count\(22));

-- Location: LABCELL_X51_Y5_N9
\FSM|Add0~37\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Add0~37_sumout\ = SUM(( \FSM|count\(23) ) + ( GND ) + ( \FSM|Add0~34\ ))
-- \FSM|Add0~38\ = CARRY(( \FSM|count\(23) ) + ( GND ) + ( \FSM|Add0~34\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_count\(23),
	cin => \FSM|Add0~34\,
	sumout => \FSM|Add0~37_sumout\,
	cout => \FSM|Add0~38\);

-- Location: LABCELL_X50_Y6_N30
\FSM|Selector39~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector39~0_combout\ = ( \FSM|Add0~37_sumout\ & ( \FSM|current_state.D~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \FSM|ALT_INV_current_state.D~q\,
	dataf => \FSM|ALT_INV_Add0~37_sumout\,
	combout => \FSM|Selector39~0_combout\);

-- Location: LABCELL_X50_Y6_N9
\FSM|count[23]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|count\(23) = ( \FSM|Selector39~0_combout\ & ( (\FSM|WideOr1~0_combout\) # (\FSM|count\(23)) ) ) # ( !\FSM|Selector39~0_combout\ & ( (\FSM|count\(23) & !\FSM|WideOr1~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100000000000011110000000000001111111111110000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_count\(23),
	datad => \FSM|ALT_INV_WideOr1~0_combout\,
	dataf => \FSM|ALT_INV_Selector39~0_combout\,
	combout => \FSM|count\(23));

-- Location: LABCELL_X51_Y5_N12
\FSM|Add0~41\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Add0~41_sumout\ = SUM(( \FSM|count\(24) ) + ( GND ) + ( \FSM|Add0~38\ ))
-- \FSM|Add0~42\ = CARRY(( \FSM|count\(24) ) + ( GND ) + ( \FSM|Add0~38\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_count\(24),
	cin => \FSM|Add0~38\,
	sumout => \FSM|Add0~41_sumout\,
	cout => \FSM|Add0~42\);

-- Location: LABCELL_X51_Y5_N36
\FSM|Selector40~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector40~0_combout\ = ( \FSM|current_state.D~q\ & ( \FSM|Add0~41_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_Add0~41_sumout\,
	dataf => \FSM|ALT_INV_current_state.D~q\,
	combout => \FSM|Selector40~0_combout\);

-- Location: LABCELL_X50_Y5_N30
\FSM|count[24]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|count\(24) = ( \FSM|Selector40~0_combout\ & ( (\FSM|count\(24)) # (\FSM|WideOr1~0_combout\) ) ) # ( !\FSM|Selector40~0_combout\ & ( (!\FSM|WideOr1~0_combout\ & \FSM|count\(24)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000110000001100000011000000110000111111001111110011111100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_WideOr1~0_combout\,
	datac => \FSM|ALT_INV_count\(24),
	dataf => \FSM|ALT_INV_Selector40~0_combout\,
	combout => \FSM|count\(24));

-- Location: LABCELL_X51_Y5_N15
\FSM|Add0~45\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Add0~45_sumout\ = SUM(( \FSM|count\(25) ) + ( GND ) + ( \FSM|Add0~42\ ))
-- \FSM|Add0~46\ = CARRY(( \FSM|count\(25) ) + ( GND ) + ( \FSM|Add0~42\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \FSM|ALT_INV_count\(25),
	cin => \FSM|Add0~42\,
	sumout => \FSM|Add0~45_sumout\,
	cout => \FSM|Add0~46\);

-- Location: LABCELL_X50_Y5_N39
\FSM|Selector41~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector41~0_combout\ = ( \FSM|Add0~45_sumout\ & ( \FSM|current_state.D~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \FSM|ALT_INV_current_state.D~q\,
	dataf => \FSM|ALT_INV_Add0~45_sumout\,
	combout => \FSM|Selector41~0_combout\);

-- Location: LABCELL_X50_Y5_N0
\FSM|count[25]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|count\(25) = ( \FSM|Selector41~0_combout\ & ( (\FSM|count\(25)) # (\FSM|WideOr1~0_combout\) ) ) # ( !\FSM|Selector41~0_combout\ & ( (!\FSM|WideOr1~0_combout\ & \FSM|count\(25)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011001100000000001100110000110011111111110011001111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_WideOr1~0_combout\,
	datad => \FSM|ALT_INV_count\(25),
	dataf => \FSM|ALT_INV_Selector41~0_combout\,
	combout => \FSM|count\(25));

-- Location: LABCELL_X51_Y5_N18
\FSM|Add0~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Add0~5_sumout\ = SUM(( \FSM|count\(26) ) + ( GND ) + ( \FSM|Add0~46\ ))
-- \FSM|Add0~6\ = CARRY(( \FSM|count\(26) ) + ( GND ) + ( \FSM|Add0~46\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_count\(26),
	cin => \FSM|Add0~46\,
	sumout => \FSM|Add0~5_sumout\,
	cout => \FSM|Add0~6\);

-- Location: LABCELL_X50_Y5_N6
\FSM|Selector42~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector42~0_combout\ = ( \FSM|Add0~5_sumout\ & ( \FSM|current_state.D~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \FSM|ALT_INV_current_state.D~q\,
	dataf => \FSM|ALT_INV_Add0~5_sumout\,
	combout => \FSM|Selector42~0_combout\);

-- Location: LABCELL_X50_Y5_N9
\FSM|count[26]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|count\(26) = ( \FSM|Selector42~0_combout\ & ( (\FSM|count\(26)) # (\FSM|WideOr1~0_combout\) ) ) # ( !\FSM|Selector42~0_combout\ & ( (!\FSM|WideOr1~0_combout\ & \FSM|count\(26)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000110000001100000011000000110000111111001111110011111100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_WideOr1~0_combout\,
	datac => \FSM|ALT_INV_count\(26),
	dataf => \FSM|ALT_INV_Selector42~0_combout\,
	combout => \FSM|count\(26));

-- Location: LABCELL_X51_Y5_N21
\FSM|Add0~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Add0~9_sumout\ = SUM(( \FSM|count\(27) ) + ( GND ) + ( \FSM|Add0~6\ ))
-- \FSM|Add0~10\ = CARRY(( \FSM|count\(27) ) + ( GND ) + ( \FSM|Add0~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_count\(27),
	cin => \FSM|Add0~6\,
	sumout => \FSM|Add0~9_sumout\,
	cout => \FSM|Add0~10\);

-- Location: LABCELL_X51_Y5_N42
\FSM|Selector43~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector43~0_combout\ = ( \FSM|current_state.D~q\ & ( \FSM|Add0~9_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_Add0~9_sumout\,
	dataf => \FSM|ALT_INV_current_state.D~q\,
	combout => \FSM|Selector43~0_combout\);

-- Location: LABCELL_X51_Y5_N54
\FSM|count[27]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|count\(27) = ( \FSM|Selector43~0_combout\ & ( (\FSM|WideOr1~0_combout\) # (\FSM|count\(27)) ) ) # ( !\FSM|Selector43~0_combout\ & ( (\FSM|count\(27) & !\FSM|WideOr1~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100000000000011110000000000001111111111110000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_count\(27),
	datad => \FSM|ALT_INV_WideOr1~0_combout\,
	dataf => \FSM|ALT_INV_Selector43~0_combout\,
	combout => \FSM|count\(27));

-- Location: LABCELL_X51_Y5_N24
\FSM|Add0~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Add0~13_sumout\ = SUM(( \FSM|count\(28) ) + ( GND ) + ( \FSM|Add0~10\ ))
-- \FSM|Add0~14\ = CARRY(( \FSM|count\(28) ) + ( GND ) + ( \FSM|Add0~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \FSM|ALT_INV_count\(28),
	cin => \FSM|Add0~10\,
	sumout => \FSM|Add0~13_sumout\,
	cout => \FSM|Add0~14\);

-- Location: MLABCELL_X52_Y5_N57
\FSM|Selector44~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector44~0_combout\ = ( \FSM|Add0~13_sumout\ & ( \FSM|current_state.D~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \FSM|ALT_INV_current_state.D~q\,
	dataf => \FSM|ALT_INV_Add0~13_sumout\,
	combout => \FSM|Selector44~0_combout\);

-- Location: MLABCELL_X52_Y5_N36
\FSM|count[28]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|count\(28) = ( \FSM|count\(28) & ( \FSM|Selector44~0_combout\ ) ) # ( !\FSM|count\(28) & ( \FSM|Selector44~0_combout\ & ( \FSM|WideOr1~0_combout\ ) ) ) # ( \FSM|count\(28) & ( !\FSM|Selector44~0_combout\ & ( !\FSM|WideOr1~0_combout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111100001111000000001111000011111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_WideOr1~0_combout\,
	datae => \FSM|ALT_INV_count\(28),
	dataf => \FSM|ALT_INV_Selector44~0_combout\,
	combout => \FSM|count\(28));

-- Location: LABCELL_X51_Y5_N27
\FSM|Add0~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Add0~17_sumout\ = SUM(( \FSM|count\(29) ) + ( GND ) + ( \FSM|Add0~14\ ))
-- \FSM|Add0~18\ = CARRY(( \FSM|count\(29) ) + ( GND ) + ( \FSM|Add0~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_count\(29),
	cin => \FSM|Add0~14\,
	sumout => \FSM|Add0~17_sumout\,
	cout => \FSM|Add0~18\);

-- Location: MLABCELL_X52_Y5_N42
\FSM|Selector45~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector45~0_combout\ = ( \FSM|current_state.D~q\ & ( \FSM|Add0~17_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \FSM|ALT_INV_current_state.D~q\,
	dataf => \FSM|ALT_INV_Add0~17_sumout\,
	combout => \FSM|Selector45~0_combout\);

-- Location: MLABCELL_X52_Y5_N51
\FSM|count[29]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|count\(29) = ( \FSM|count\(29) & ( \FSM|Selector45~0_combout\ ) ) # ( !\FSM|count\(29) & ( \FSM|Selector45~0_combout\ & ( \FSM|WideOr1~0_combout\ ) ) ) # ( \FSM|count\(29) & ( !\FSM|Selector45~0_combout\ & ( !\FSM|WideOr1~0_combout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111110000000000000000111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \FSM|ALT_INV_WideOr1~0_combout\,
	datae => \FSM|ALT_INV_count\(29),
	dataf => \FSM|ALT_INV_Selector45~0_combout\,
	combout => \FSM|count\(29));

-- Location: LABCELL_X51_Y5_N30
\FSM|Add0~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Add0~21_sumout\ = SUM(( \FSM|count\(30) ) + ( GND ) + ( \FSM|Add0~18\ ))
-- \FSM|Add0~22\ = CARRY(( \FSM|count\(30) ) + ( GND ) + ( \FSM|Add0~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_count\(30),
	cin => \FSM|Add0~18\,
	sumout => \FSM|Add0~21_sumout\,
	cout => \FSM|Add0~22\);

-- Location: LABCELL_X50_Y5_N15
\FSM|Selector46~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector46~0_combout\ = ( \FSM|Add0~21_sumout\ & ( \FSM|current_state.D~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \FSM|ALT_INV_current_state.D~q\,
	dataf => \FSM|ALT_INV_Add0~21_sumout\,
	combout => \FSM|Selector46~0_combout\);

-- Location: LABCELL_X50_Y5_N12
\FSM|count[30]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|count\(30) = ( \FSM|Selector46~0_combout\ & ( (\FSM|count\(30)) # (\FSM|WideOr1~0_combout\) ) ) # ( !\FSM|Selector46~0_combout\ & ( (!\FSM|WideOr1~0_combout\ & \FSM|count\(30)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011001100000000001100110000110011111111110011001111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_WideOr1~0_combout\,
	datad => \FSM|ALT_INV_count\(30),
	dataf => \FSM|ALT_INV_Selector46~0_combout\,
	combout => \FSM|count\(30));

-- Location: LABCELL_X51_Y5_N33
\FSM|Add0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Add0~1_sumout\ = SUM(( \FSM|count\(31) ) + ( GND ) + ( \FSM|Add0~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_count\(31),
	cin => \FSM|Add0~22\,
	sumout => \FSM|Add0~1_sumout\);

-- Location: LABCELL_X51_Y5_N48
\FSM|Selector47~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector47~0_combout\ = ( \FSM|current_state.D~q\ & ( \FSM|Add0~1_sumout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_Add0~1_sumout\,
	dataf => \FSM|ALT_INV_current_state.D~q\,
	combout => \FSM|Selector47~0_combout\);

-- Location: LABCELL_X51_Y5_N51
\FSM|count[31]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|count\(31) = ( \FSM|Selector47~0_combout\ & ( (\FSM|WideOr1~0_combout\) # (\FSM|count\(31)) ) ) # ( !\FSM|Selector47~0_combout\ & ( (\FSM|count\(31) & !\FSM|WideOr1~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010100000000010101010000000001010101111111110101010111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_count\(31),
	datad => \FSM|ALT_INV_WideOr1~0_combout\,
	dataf => \FSM|ALT_INV_Selector47~0_combout\,
	combout => \FSM|count\(31));

-- Location: LABCELL_X51_Y7_N36
\FSM|LessThan0~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|LessThan0~3_combout\ = ( !\FSM|count\(7) & ( !\FSM|count\(2) & ( (!\FSM|count\(5) & (!\FSM|count\(3) & (!\FSM|count\(6) & !\FSM|count\(4)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_count\(5),
	datab => \FSM|ALT_INV_count\(3),
	datac => \FSM|ALT_INV_count\(6),
	datad => \FSM|ALT_INV_count\(4),
	datae => \FSM|ALT_INV_count\(7),
	dataf => \FSM|ALT_INV_count\(2),
	combout => \FSM|LessThan0~3_combout\);

-- Location: LABCELL_X50_Y5_N18
\FSM|LessThan0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|LessThan0~1_combout\ = ( !\FSM|count\(20) & ( !\FSM|count\(23) & ( (!\FSM|count\(25) & (!\FSM|count\(24) & (!\FSM|count\(21) & !\FSM|count\(22)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_count\(25),
	datab => \FSM|ALT_INV_count\(24),
	datac => \FSM|ALT_INV_count\(21),
	datad => \FSM|ALT_INV_count\(22),
	datae => \FSM|ALT_INV_count\(20),
	dataf => \FSM|ALT_INV_count\(23),
	combout => \FSM|LessThan0~1_combout\);

-- Location: LABCELL_X50_Y6_N12
\FSM|LessThan0~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|LessThan0~2_combout\ = ( !\FSM|count\(14) & ( !\FSM|count\(15) & ( (!\FSM|count\(18) & (!\FSM|count\(19) & (!\FSM|count\(16) & !\FSM|count\(17)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_count\(18),
	datab => \FSM|ALT_INV_count\(19),
	datac => \FSM|ALT_INV_count\(16),
	datad => \FSM|ALT_INV_count\(17),
	datae => \FSM|ALT_INV_count\(14),
	dataf => \FSM|ALT_INV_count\(15),
	combout => \FSM|LessThan0~2_combout\);

-- Location: LABCELL_X51_Y5_N57
\FSM|LessThan0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|LessThan0~0_combout\ = ( !\FSM|count\(26) & ( (!\FSM|count\(27) & (!\FSM|count\(30) & (!\FSM|count\(29) & !\FSM|count\(28)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_count\(27),
	datab => \FSM|ALT_INV_count\(30),
	datac => \FSM|ALT_INV_count\(29),
	datad => \FSM|ALT_INV_count\(28),
	dataf => \FSM|ALT_INV_count\(26),
	combout => \FSM|LessThan0~0_combout\);

-- Location: LABCELL_X50_Y5_N48
\FSM|LessThan0~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|LessThan0~4_combout\ = ( !\FSM|count\(10) & ( !\FSM|count\(13) & ( (!\FSM|count\(12) & (!\FSM|count\(8) & (!\FSM|count\(11) & !\FSM|count\(9)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_count\(12),
	datab => \FSM|ALT_INV_count\(8),
	datac => \FSM|ALT_INV_count\(11),
	datad => \FSM|ALT_INV_count\(9),
	datae => \FSM|ALT_INV_count\(10),
	dataf => \FSM|ALT_INV_count\(13),
	combout => \FSM|LessThan0~4_combout\);

-- Location: LABCELL_X50_Y5_N54
\FSM|LessThan0~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|LessThan0~5_combout\ = ( \FSM|LessThan0~0_combout\ & ( \FSM|LessThan0~4_combout\ & ( (!\FSM|count\(31) & ((!\FSM|LessThan0~3_combout\) # ((!\FSM|LessThan0~1_combout\) # (!\FSM|LessThan0~2_combout\)))) ) ) ) # ( !\FSM|LessThan0~0_combout\ & ( 
-- \FSM|LessThan0~4_combout\ & ( !\FSM|count\(31) ) ) ) # ( \FSM|LessThan0~0_combout\ & ( !\FSM|LessThan0~4_combout\ & ( !\FSM|count\(31) ) ) ) # ( !\FSM|LessThan0~0_combout\ & ( !\FSM|LessThan0~4_combout\ & ( !\FSM|count\(31) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101010101010101010101010101010101010101010101010101010101000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_count\(31),
	datab => \FSM|ALT_INV_LessThan0~3_combout\,
	datac => \FSM|ALT_INV_LessThan0~1_combout\,
	datad => \FSM|ALT_INV_LessThan0~2_combout\,
	datae => \FSM|ALT_INV_LessThan0~0_combout\,
	dataf => \FSM|ALT_INV_LessThan0~4_combout\,
	combout => \FSM|LessThan0~5_combout\);

-- Location: LABCELL_X50_Y5_N45
\FSM|Selector2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector2~0_combout\ = ( \FSM|current_state.E~q\ & ( (!\FSM|LessThan0~5_combout\ & ((\FSM|current_state.A~q\) # (\start~input_o\))) ) ) # ( !\FSM|current_state.E~q\ & ( (\FSM|current_state.A~q\) # (\start~input_o\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010111111111010101011111111101010000111100000101000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_start~input_o\,
	datac => \FSM|ALT_INV_LessThan0~5_combout\,
	datad => \FSM|ALT_INV_current_state.A~q\,
	dataf => \FSM|ALT_INV_current_state.E~q\,
	combout => \FSM|Selector2~0_combout\);

-- Location: FF_X50_Y5_N23
\FSM|current_state.A\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \FSM|Selector2~0_combout\,
	clrn => \ALT_INV_rst~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \FSM|current_state.A~q\);

-- Location: LABCELL_X51_Y3_N27
\FSM|WideOr0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|WideOr0~0_combout\ = ( \FSM|current_state.B~q\ ) # ( !\FSM|current_state.B~q\ & ( !\FSM|current_state.A~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_current_state.A~q\,
	dataf => \FSM|ALT_INV_current_state.B~q\,
	combout => \FSM|WideOr0~0_combout\);

-- Location: LABCELL_X50_Y5_N3
\FSM|Selector49~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector49~0_combout\ = ( !\FSM|current_state.B~q\ & ( \start~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_start~input_o\,
	dataf => \FSM|ALT_INV_current_state.B~q\,
	combout => \FSM|Selector49~0_combout\);

-- Location: LABCELL_X51_Y3_N6
\FSM|loadReg\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|loadReg~combout\ = ( \FSM|Selector49~0_combout\ & ( (\FSM|loadReg~combout\) # (\FSM|WideOr0~0_combout\) ) ) # ( !\FSM|Selector49~0_combout\ & ( (!\FSM|WideOr0~0_combout\ & \FSM|loadReg~combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011110000000000001111000000001111111111110000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_WideOr0~0_combout\,
	datad => \FSM|ALT_INV_loadReg~combout\,
	dataf => \FSM|ALT_INV_Selector49~0_combout\,
	combout => \FSM|loadReg~combout\);

-- Location: LABCELL_X50_Y4_N15
\FSM|shiftReg~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|shiftReg~0_combout\ = ( \FSM|current_state.D~q\ ) # ( !\FSM|current_state.D~q\ & ( \FSM|current_state.C~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \FSM|ALT_INV_current_state.C~q\,
	dataf => \FSM|ALT_INV_current_state.D~q\,
	combout => \FSM|shiftReg~0_combout\);

-- Location: LABCELL_X51_Y4_N54
\FSM|shiftReg\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|shiftReg~combout\ = ( \FSM|current_state.E~q\ & ( (!\FSM|shiftReg~0_combout\) # (\FSM|shiftReg~combout\) ) ) # ( !\FSM|current_state.E~q\ & ( (\FSM|shiftReg~0_combout\ & \FSM|shiftReg~combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000110011000000000011001111001100111111111100110011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_shiftReg~0_combout\,
	datad => \FSM|ALT_INV_shiftReg~combout\,
	dataf => \FSM|ALT_INV_current_state.E~q\,
	combout => \FSM|shiftReg~combout\);

-- Location: LABCELL_X50_Y4_N51
\FSM|addReg~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|addReg~0_combout\ = ( \FSM|current_state.B~q\ ) # ( !\FSM|current_state.B~q\ & ( \FSM|current_state.C~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \FSM|ALT_INV_current_state.C~q\,
	dataf => \FSM|ALT_INV_current_state.B~q\,
	combout => \FSM|addReg~0_combout\);

-- Location: LABCELL_X50_Y4_N0
\FSM|addReg\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|addReg~combout\ = ( \FSM|addReg~0_combout\ & ( \FSM|addReg~combout\ ) ) # ( !\FSM|addReg~0_combout\ & ( \FSM|current_state.D~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_current_state.D~q\,
	datad => \FSM|ALT_INV_addReg~combout\,
	dataf => \FSM|ALT_INV_addReg~0_combout\,
	combout => \FSM|addReg~combout\);

-- Location: LABCELL_X51_Y4_N48
\RegC|Equal0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegC|Equal0~0_combout\ = ( \FSM|loadReg~combout\ ) # ( !\FSM|loadReg~combout\ & ( \FSM|addReg~combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_addReg~combout\,
	dataf => \FSM|ALT_INV_loadReg~combout\,
	combout => \RegC|Equal0~0_combout\);

-- Location: IOIBUF_X40_Y81_N35
\multiplicand[0]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_multiplicand(0),
	o => \multiplicand[0]~input_o\);

-- Location: FF_X52_Y3_N56
\RegA|internal_d[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \FSM|loadReg~combout\,
	asdata => \multiplicand[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \RegA|internal_d\(0));

-- Location: LABCELL_X51_Y3_N33
\FSM|Selector6~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector6~0_combout\ = ( \FSM|current_state.B~q\ & ( \RegB|internal_d[1]~6_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \RegB|ALT_INV_internal_d[1]~6_combout\,
	dataf => \FSM|ALT_INV_current_state.B~q\,
	combout => \FSM|Selector6~0_combout\);

-- Location: LABCELL_X51_Y3_N54
\FSM|s[2]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|s\(2) = ( \FSM|Selector6~0_combout\ & ( (\FSM|WideOr0~0_combout\) # (\FSM|s\(2)) ) ) # ( !\FSM|Selector6~0_combout\ & ( (\FSM|s\(2) & !\FSM|WideOr0~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100000000000011110000000000001111111111110000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_s\(2),
	datad => \FSM|ALT_INV_WideOr0~0_combout\,
	dataf => \FSM|ALT_INV_Selector6~0_combout\,
	combout => \FSM|s\(2));

-- Location: MLABCELL_X52_Y3_N0
\RegA|Add0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegA|Add0~1_sumout\ = SUM(( !\RegA|internal_d\(0) ) + ( VCC ) + ( !VCC ))
-- \RegA|Add0~2\ = CARRY(( !\RegA|internal_d\(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \RegA|ALT_INV_internal_d\(0),
	cin => GND,
	sumout => \RegA|Add0~1_sumout\,
	cout => \RegA|Add0~2\);

-- Location: LABCELL_X51_Y4_N57
\MultA|Mux0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \MultA|Mux0~0_combout\ = ( \RegA|Add0~1_sumout\ & ( (\FSM|s\(2)) # (\RegA|internal_d\(0)) ) ) # ( !\RegA|Add0~1_sumout\ & ( (\RegA|internal_d\(0) & !\FSM|s\(2)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010100000000010101010000000001010101111111110101010111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \RegA|ALT_INV_internal_d\(0),
	datad => \FSM|ALT_INV_s\(2),
	dataf => \RegA|ALT_INV_Add0~1_sumout\,
	combout => \MultA|Mux0~0_combout\);

-- Location: LABCELL_X51_Y4_N0
\Adder|Add0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Adder|Add0~1_sumout\ = SUM(( (\MultA|Mux0~0_combout\ & (!\FSM|s\(1) $ (!\FSM|s\(0)))) ) + ( \RegC|internal_d\(0) ) + ( !VCC ))
-- \Adder|Add0~2\ = CARRY(( (\MultA|Mux0~0_combout\ & (!\FSM|s\(1) $ (!\FSM|s\(0)))) ) + ( \RegC|internal_d\(0) ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111110000000000000000000000000000000001011010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_s\(1),
	datac => \FSM|ALT_INV_s\(0),
	datad => \MultA|ALT_INV_Mux0~0_combout\,
	dataf => \RegC|ALT_INV_internal_d\(0),
	cin => GND,
	sumout => \Adder|Add0~1_sumout\,
	cout => \Adder|Add0~2\);

-- Location: LABCELL_X51_Y4_N42
\MultA|Mux0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \MultA|Mux0~1_combout\ = ( !\FSM|s\(0) & ( \FSM|s\(2) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \FSM|ALT_INV_s\(2),
	dataf => \FSM|ALT_INV_s\(0),
	combout => \MultA|Mux0~1_combout\);

-- Location: IOIBUF_X60_Y0_N35
\multiplicand[1]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_multiplicand(1),
	o => \multiplicand[1]~input_o\);

-- Location: FF_X52_Y3_N26
\RegA|internal_d[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \FSM|loadReg~combout\,
	asdata => \multiplicand[1]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \RegA|internal_d\(1));

-- Location: MLABCELL_X52_Y3_N30
\RegA|Add1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegA|Add1~1_sumout\ = SUM(( !\RegA|internal_d\(0) ) + ( VCC ) + ( !VCC ))
-- \RegA|Add1~2\ = CARRY(( !\RegA|internal_d\(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \RegA|ALT_INV_internal_d\(0),
	cin => GND,
	sumout => \RegA|Add1~1_sumout\,
	cout => \RegA|Add1~2\);

-- Location: MLABCELL_X52_Y3_N33
\RegA|Add1~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegA|Add1~5_sumout\ = SUM(( !\RegA|internal_d\(1) ) + ( GND ) + ( \RegA|Add1~2\ ))
-- \RegA|Add1~6\ = CARRY(( !\RegA|internal_d\(1) ) + ( GND ) + ( \RegA|Add1~2\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000001010101010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \RegA|ALT_INV_internal_d\(1),
	cin => \RegA|Add1~2\,
	sumout => \RegA|Add1~5_sumout\,
	cout => \RegA|Add1~6\);

-- Location: IOIBUF_X60_Y0_N52
\multiplicand[2]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_multiplicand(2),
	o => \multiplicand[2]~input_o\);

-- Location: FF_X52_Y3_N59
\RegA|internal_d[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \FSM|loadReg~combout\,
	asdata => \multiplicand[2]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \RegA|internal_d\(2));

-- Location: MLABCELL_X52_Y3_N3
\RegA|Add0~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegA|Add0~5_sumout\ = SUM(( !\RegA|internal_d\(1) ) + ( GND ) + ( \RegA|Add0~2\ ))
-- \RegA|Add0~6\ = CARRY(( !\RegA|internal_d\(1) ) + ( GND ) + ( \RegA|Add0~2\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000001010101010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \RegA|ALT_INV_internal_d\(1),
	cin => \RegA|Add0~2\,
	sumout => \RegA|Add0~5_sumout\,
	cout => \RegA|Add0~6\);

-- Location: MLABCELL_X52_Y3_N6
\RegA|Add0~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegA|Add0~9_sumout\ = SUM(( !\RegA|internal_d\(2) ) + ( GND ) + ( \RegA|Add0~6\ ))
-- \RegA|Add0~10\ = CARRY(( !\RegA|internal_d\(2) ) + ( GND ) + ( \RegA|Add0~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \RegA|ALT_INV_internal_d\(2),
	cin => \RegA|Add0~6\,
	sumout => \RegA|Add0~9_sumout\,
	cout => \RegA|Add0~10\);

-- Location: LABCELL_X51_Y3_N42
\MultA|Mux5~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \MultA|Mux5~0_combout\ = ( \RegA|Add0~9_sumout\ & ( \FSM|s\(1) & ( (!\FSM|s\(2) & ((!\FSM|s\(0) & (\RegA|internal_d\(2))) # (\FSM|s\(0) & ((\RegA|internal_d\(1)))))) # (\FSM|s\(2) & (((!\FSM|s\(0))))) ) ) ) # ( !\RegA|Add0~9_sumout\ & ( \FSM|s\(1) & ( 
-- (!\FSM|s\(2) & ((!\FSM|s\(0) & (\RegA|internal_d\(2))) # (\FSM|s\(0) & ((\RegA|internal_d\(1)))))) ) ) ) # ( \RegA|Add0~9_sumout\ & ( !\FSM|s\(1) & ( (!\FSM|s\(2) & (\RegA|internal_d\(2) & (\FSM|s\(0)))) # (\FSM|s\(2) & (((\RegA|internal_d\(1)) # 
-- (\FSM|s\(0))))) ) ) ) # ( !\RegA|Add0~9_sumout\ & ( !\FSM|s\(1) & ( (!\FSM|s\(2) & (\RegA|internal_d\(2) & (\FSM|s\(0)))) # (\FSM|s\(2) & (((!\FSM|s\(0) & \RegA|internal_d\(1))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001001010010000001110101011100100000001010100111000001111010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_s\(2),
	datab => \RegA|ALT_INV_internal_d\(2),
	datac => \FSM|ALT_INV_s\(0),
	datad => \RegA|ALT_INV_internal_d\(1),
	datae => \RegA|ALT_INV_Add0~9_sumout\,
	dataf => \FSM|ALT_INV_s\(1),
	combout => \MultA|Mux5~0_combout\);

-- Location: LABCELL_X51_Y4_N30
\MultA|Mux6~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \MultA|Mux6~0_combout\ = ( \FSM|s\(2) & ( \FSM|s\(1) & ( (!\FSM|s\(0) & \RegA|Add0~5_sumout\) ) ) ) # ( !\FSM|s\(2) & ( \FSM|s\(1) & ( (!\FSM|s\(0) & ((\RegA|internal_d\(1)))) # (\FSM|s\(0) & (\RegA|internal_d\(0))) ) ) ) # ( \FSM|s\(2) & ( !\FSM|s\(1) & 
-- ( (!\FSM|s\(0) & (\RegA|internal_d\(0))) # (\FSM|s\(0) & ((\RegA|Add0~5_sumout\))) ) ) ) # ( !\FSM|s\(2) & ( !\FSM|s\(1) & ( (\RegA|internal_d\(1) & \FSM|s\(0)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001100000011010100000101111100110101001101010000000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \RegA|ALT_INV_internal_d\(0),
	datab => \RegA|ALT_INV_internal_d\(1),
	datac => \FSM|ALT_INV_s\(0),
	datad => \RegA|ALT_INV_Add0~5_sumout\,
	datae => \FSM|ALT_INV_s\(2),
	dataf => \FSM|ALT_INV_s\(1),
	combout => \MultA|Mux6~0_combout\);

-- Location: LABCELL_X51_Y4_N3
\Adder|Add0~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Adder|Add0~5_sumout\ = SUM(( \RegC|internal_d\(1) ) + ( (!\FSM|s\(1) & ((!\MultA|Mux0~1_combout\ & ((\MultA|Mux6~0_combout\))) # (\MultA|Mux0~1_combout\ & (\RegA|Add1~1_sumout\)))) # (\FSM|s\(1) & (((\MultA|Mux6~0_combout\)))) ) + ( \Adder|Add0~2\ ))
-- \Adder|Add0~6\ = CARRY(( \RegC|internal_d\(1) ) + ( (!\FSM|s\(1) & ((!\MultA|Mux0~1_combout\ & ((\MultA|Mux6~0_combout\))) # (\MultA|Mux0~1_combout\ & (\RegA|Add1~1_sumout\)))) # (\FSM|s\(1) & (((\MultA|Mux6~0_combout\)))) ) + ( \Adder|Add0~2\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111100001101100000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_s\(1),
	datab => \RegA|ALT_INV_Add1~1_sumout\,
	datac => \MultA|ALT_INV_Mux6~0_combout\,
	datad => \RegC|ALT_INV_internal_d\(1),
	dataf => \MultA|ALT_INV_Mux0~1_combout\,
	cin => \Adder|Add0~2\,
	sumout => \Adder|Add0~5_sumout\,
	cout => \Adder|Add0~6\);

-- Location: LABCELL_X51_Y4_N6
\Adder|Add0~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Adder|Add0~9_sumout\ = SUM(( (!\FSM|s\(1) & ((!\MultA|Mux0~1_combout\ & ((\MultA|Mux5~0_combout\))) # (\MultA|Mux0~1_combout\ & (\RegA|Add1~5_sumout\)))) # (\FSM|s\(1) & (((\MultA|Mux5~0_combout\)))) ) + ( \RegC|internal_d\(2) ) + ( \Adder|Add0~6\ ))
-- \Adder|Add0~10\ = CARRY(( (!\FSM|s\(1) & ((!\MultA|Mux0~1_combout\ & ((\MultA|Mux5~0_combout\))) # (\MultA|Mux0~1_combout\ & (\RegA|Add1~5_sumout\)))) # (\FSM|s\(1) & (((\MultA|Mux5~0_combout\)))) ) + ( \RegC|internal_d\(2) ) + ( \Adder|Add0~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111110000000000000000000000000000001011011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_s\(1),
	datab => \MultA|ALT_INV_Mux0~1_combout\,
	datac => \RegA|ALT_INV_Add1~5_sumout\,
	datad => \MultA|ALT_INV_Mux5~0_combout\,
	dataf => \RegC|ALT_INV_internal_d\(2),
	cin => \Adder|Add0~6\,
	sumout => \Adder|Add0~9_sumout\,
	cout => \Adder|Add0~10\);

-- Location: IOIBUF_X62_Y0_N18
\multiplicand[3]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_multiplicand(3),
	o => \multiplicand[3]~input_o\);

-- Location: FF_X52_Y3_N29
\RegA|internal_d[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \FSM|loadReg~combout\,
	asdata => \multiplicand[3]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \RegA|internal_d\(3));

-- Location: MLABCELL_X52_Y3_N36
\RegA|Add1~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegA|Add1~9_sumout\ = SUM(( !\RegA|internal_d\(2) ) + ( GND ) + ( \RegA|Add1~6\ ))
-- \RegA|Add1~10\ = CARRY(( !\RegA|internal_d\(2) ) + ( GND ) + ( \RegA|Add1~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \RegA|ALT_INV_internal_d\(2),
	cin => \RegA|Add1~6\,
	sumout => \RegA|Add1~9_sumout\,
	cout => \RegA|Add1~10\);

-- Location: MLABCELL_X52_Y3_N39
\RegA|Add1~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegA|Add1~13_sumout\ = SUM(( !\RegA|internal_d\(3) ) + ( GND ) + ( \RegA|Add1~10\ ))
-- \RegA|Add1~14\ = CARRY(( !\RegA|internal_d\(3) ) + ( GND ) + ( \RegA|Add1~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \RegA|ALT_INV_internal_d\(3),
	cin => \RegA|Add1~10\,
	sumout => \RegA|Add1~13_sumout\,
	cout => \RegA|Add1~14\);

-- Location: IOIBUF_X52_Y0_N35
\multiplicand[4]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_multiplicand(4),
	o => \multiplicand[4]~input_o\);

-- Location: FF_X52_Y3_N5
\RegA|internal_d[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \FSM|loadReg~combout\,
	asdata => \multiplicand[4]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \RegA|internal_d\(4));

-- Location: MLABCELL_X52_Y3_N9
\RegA|Add0~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegA|Add0~13_sumout\ = SUM(( !\RegA|internal_d\(3) ) + ( GND ) + ( \RegA|Add0~10\ ))
-- \RegA|Add0~14\ = CARRY(( !\RegA|internal_d\(3) ) + ( GND ) + ( \RegA|Add0~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \RegA|ALT_INV_internal_d\(3),
	cin => \RegA|Add0~10\,
	sumout => \RegA|Add0~13_sumout\,
	cout => \RegA|Add0~14\);

-- Location: MLABCELL_X52_Y3_N12
\RegA|Add0~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegA|Add0~17_sumout\ = SUM(( !\RegA|internal_d\(4) ) + ( GND ) + ( \RegA|Add0~14\ ))
-- \RegA|Add0~18\ = CARRY(( !\RegA|internal_d\(4) ) + ( GND ) + ( \RegA|Add0~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \RegA|ALT_INV_internal_d\(4),
	cin => \RegA|Add0~14\,
	sumout => \RegA|Add0~17_sumout\,
	cout => \RegA|Add0~18\);

-- Location: LABCELL_X51_Y3_N36
\MultA|Mux3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \MultA|Mux3~0_combout\ = ( \FSM|s\(0) & ( \RegA|Add0~17_sumout\ & ( (!\FSM|s\(1) & (((\FSM|s\(2))) # (\RegA|internal_d\(4)))) # (\FSM|s\(1) & (((!\FSM|s\(2) & \RegA|internal_d\(3))))) ) ) ) # ( !\FSM|s\(0) & ( \RegA|Add0~17_sumout\ & ( (!\FSM|s\(1) & 
-- (((\FSM|s\(2) & \RegA|internal_d\(3))))) # (\FSM|s\(1) & (((\FSM|s\(2))) # (\RegA|internal_d\(4)))) ) ) ) # ( \FSM|s\(0) & ( !\RegA|Add0~17_sumout\ & ( (!\FSM|s\(2) & ((!\FSM|s\(1) & (\RegA|internal_d\(4))) # (\FSM|s\(1) & ((\RegA|internal_d\(3)))))) ) ) 
-- ) # ( !\FSM|s\(0) & ( !\RegA|Add0~17_sumout\ & ( (!\FSM|s\(1) & (((\FSM|s\(2) & \RegA|internal_d\(3))))) # (\FSM|s\(1) & (\RegA|internal_d\(4) & (!\FSM|s\(2)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000000011010001000000111000000010101000111110010101001111010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_s\(1),
	datab => \RegA|ALT_INV_internal_d\(4),
	datac => \FSM|ALT_INV_s\(2),
	datad => \RegA|ALT_INV_internal_d\(3),
	datae => \FSM|ALT_INV_s\(0),
	dataf => \RegA|ALT_INV_Add0~17_sumout\,
	combout => \MultA|Mux3~0_combout\);

-- Location: LABCELL_X51_Y3_N12
\MultA|Mux4~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \MultA|Mux4~0_combout\ = ( \FSM|s\(1) & ( \RegA|Add0~13_sumout\ & ( (!\FSM|s\(0) & (((\RegA|internal_d\(3)) # (\FSM|s\(2))))) # (\FSM|s\(0) & (\RegA|internal_d\(2) & (!\FSM|s\(2)))) ) ) ) # ( !\FSM|s\(1) & ( \RegA|Add0~13_sumout\ & ( (!\FSM|s\(0) & 
-- (\RegA|internal_d\(2) & (\FSM|s\(2)))) # (\FSM|s\(0) & (((\RegA|internal_d\(3)) # (\FSM|s\(2))))) ) ) ) # ( \FSM|s\(1) & ( !\RegA|Add0~13_sumout\ & ( (!\FSM|s\(2) & ((!\FSM|s\(0) & ((\RegA|internal_d\(3)))) # (\FSM|s\(0) & (\RegA|internal_d\(2))))) ) ) ) 
-- # ( !\FSM|s\(1) & ( !\RegA|Add0~13_sumout\ & ( (!\FSM|s\(0) & (\RegA|internal_d\(2) & (\FSM|s\(2)))) # (\FSM|s\(0) & (((!\FSM|s\(2) & \RegA|internal_d\(3))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001001010010000100001011000000000111010101110001101010111010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_s\(0),
	datab => \RegA|ALT_INV_internal_d\(2),
	datac => \FSM|ALT_INV_s\(2),
	datad => \RegA|ALT_INV_internal_d\(3),
	datae => \FSM|ALT_INV_s\(1),
	dataf => \RegA|ALT_INV_Add0~13_sumout\,
	combout => \MultA|Mux4~0_combout\);

-- Location: LABCELL_X51_Y4_N9
\Adder|Add0~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Adder|Add0~13_sumout\ = SUM(( \RegC|internal_d\(3) ) + ( (!\FSM|s\(1) & ((!\MultA|Mux0~1_combout\ & ((\MultA|Mux4~0_combout\))) # (\MultA|Mux0~1_combout\ & (\RegA|Add1~9_sumout\)))) # (\FSM|s\(1) & (((\MultA|Mux4~0_combout\)))) ) + ( \Adder|Add0~10\ ))
-- \Adder|Add0~14\ = CARRY(( \RegC|internal_d\(3) ) + ( (!\FSM|s\(1) & ((!\MultA|Mux0~1_combout\ & ((\MultA|Mux4~0_combout\))) # (\MultA|Mux0~1_combout\ & (\RegA|Add1~9_sumout\)))) # (\FSM|s\(1) & (((\MultA|Mux4~0_combout\)))) ) + ( \Adder|Add0~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111010010000000000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_s\(1),
	datab => \MultA|ALT_INV_Mux0~1_combout\,
	datac => \RegA|ALT_INV_Add1~9_sumout\,
	datad => \RegC|ALT_INV_internal_d\(3),
	dataf => \MultA|ALT_INV_Mux4~0_combout\,
	cin => \Adder|Add0~10\,
	sumout => \Adder|Add0~13_sumout\,
	cout => \Adder|Add0~14\);

-- Location: LABCELL_X51_Y4_N12
\Adder|Add0~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Adder|Add0~17_sumout\ = SUM(( (!\FSM|s\(1) & ((!\MultA|Mux0~1_combout\ & ((\MultA|Mux3~0_combout\))) # (\MultA|Mux0~1_combout\ & (\RegA|Add1~13_sumout\)))) # (\FSM|s\(1) & (((\MultA|Mux3~0_combout\)))) ) + ( \RegC|internal_d\(4) ) + ( \Adder|Add0~14\ ))
-- \Adder|Add0~18\ = CARRY(( (!\FSM|s\(1) & ((!\MultA|Mux0~1_combout\ & ((\MultA|Mux3~0_combout\))) # (\MultA|Mux0~1_combout\ & (\RegA|Add1~13_sumout\)))) # (\FSM|s\(1) & (((\MultA|Mux3~0_combout\)))) ) + ( \RegC|internal_d\(4) ) + ( \Adder|Add0~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111110000000000000000000000000000001011011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_s\(1),
	datab => \MultA|ALT_INV_Mux0~1_combout\,
	datac => \RegA|ALT_INV_Add1~13_sumout\,
	datad => \MultA|ALT_INV_Mux3~0_combout\,
	dataf => \RegC|ALT_INV_internal_d\(4),
	cin => \Adder|Add0~14\,
	sumout => \Adder|Add0~17_sumout\,
	cout => \Adder|Add0~18\);

-- Location: IOIBUF_X58_Y0_N41
\multiplicand[6]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_multiplicand(6),
	o => \multiplicand[6]~input_o\);

-- Location: FF_X52_Y3_N11
\RegA|internal_d[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \FSM|loadReg~combout\,
	asdata => \multiplicand[6]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \RegA|internal_d\(6));

-- Location: IOIBUF_X58_Y0_N92
\multiplicand[5]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_multiplicand(5),
	o => \multiplicand[5]~input_o\);

-- Location: FF_X52_Y3_N17
\RegA|internal_d[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \FSM|loadReg~combout\,
	asdata => \multiplicand[5]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \RegA|internal_d\(5));

-- Location: MLABCELL_X52_Y3_N42
\RegA|Add1~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegA|Add1~17_sumout\ = SUM(( !\RegA|internal_d\(4) ) + ( GND ) + ( \RegA|Add1~14\ ))
-- \RegA|Add1~18\ = CARRY(( !\RegA|internal_d\(4) ) + ( GND ) + ( \RegA|Add1~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \RegA|ALT_INV_internal_d\(4),
	cin => \RegA|Add1~14\,
	sumout => \RegA|Add1~17_sumout\,
	cout => \RegA|Add1~18\);

-- Location: MLABCELL_X52_Y3_N45
\RegA|Add1~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegA|Add1~21_sumout\ = SUM(( !\RegA|internal_d\(5) ) + ( GND ) + ( \RegA|Add1~18\ ))
-- \RegA|Add1~22\ = CARRY(( !\RegA|internal_d\(5) ) + ( GND ) + ( \RegA|Add1~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \RegA|ALT_INV_internal_d\(5),
	cin => \RegA|Add1~18\,
	sumout => \RegA|Add1~21_sumout\,
	cout => \RegA|Add1~22\);

-- Location: MLABCELL_X52_Y3_N48
\RegA|Add1~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegA|Add1~25_sumout\ = SUM(( !\RegA|internal_d\(6) ) + ( GND ) + ( \RegA|Add1~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000001100110011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \RegA|ALT_INV_internal_d\(6),
	cin => \RegA|Add1~22\,
	sumout => \RegA|Add1~25_sumout\);

-- Location: IOIBUF_X50_Y0_N75
\multiplicand[7]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_multiplicand(7),
	o => \multiplicand[7]~input_o\);

-- Location: FF_X51_Y3_N41
\RegA|internal_d[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \FSM|loadReg~combout\,
	asdata => \multiplicand[7]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \RegA|internal_d\(7));

-- Location: MLABCELL_X52_Y3_N15
\RegA|Add0~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegA|Add0~21_sumout\ = SUM(( !\RegA|internal_d\(5) ) + ( GND ) + ( \RegA|Add0~18\ ))
-- \RegA|Add0~22\ = CARRY(( !\RegA|internal_d\(5) ) + ( GND ) + ( \RegA|Add0~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \RegA|ALT_INV_internal_d\(5),
	cin => \RegA|Add0~18\,
	sumout => \RegA|Add0~21_sumout\,
	cout => \RegA|Add0~22\);

-- Location: MLABCELL_X52_Y3_N18
\RegA|Add0~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegA|Add0~25_sumout\ = SUM(( !\RegA|internal_d\(6) ) + ( GND ) + ( \RegA|Add0~22\ ))
-- \RegA|Add0~26\ = CARRY(( !\RegA|internal_d\(6) ) + ( GND ) + ( \RegA|Add0~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000001100110011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \RegA|ALT_INV_internal_d\(6),
	cin => \RegA|Add0~22\,
	sumout => \RegA|Add0~25_sumout\,
	cout => \RegA|Add0~26\);

-- Location: MLABCELL_X52_Y3_N21
\RegA|Add0~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegA|Add0~29_sumout\ = SUM(( !\RegA|internal_d\(7) ) + ( GND ) + ( \RegA|Add0~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \RegA|ALT_INV_internal_d\(7),
	cin => \RegA|Add0~26\,
	sumout => \RegA|Add0~29_sumout\);

-- Location: MLABCELL_X52_Y3_N54
\MultA|Mux0~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \MultA|Mux0~2_combout\ = ( \RegA|internal_d\(7) & ( \RegA|Add0~29_sumout\ & ( (!\FSM|s\(0) & (((\RegA|internal_d\(6) & \FSM|s\(2))) # (\FSM|s\(1)))) # (\FSM|s\(0) & ((!\FSM|s\(1)) # ((\RegA|internal_d\(6) & !\FSM|s\(2))))) ) ) ) # ( !\RegA|internal_d\(7) 
-- & ( \RegA|Add0~29_sumout\ & ( (!\RegA|internal_d\(6) & (\FSM|s\(2) & (!\FSM|s\(0) $ (!\FSM|s\(1))))) # (\RegA|internal_d\(6) & (!\FSM|s\(2) $ (((!\FSM|s\(0)) # (!\FSM|s\(1)))))) ) ) ) # ( \RegA|internal_d\(7) & ( !\RegA|Add0~29_sumout\ & ( 
-- (!\RegA|internal_d\(6) & (!\FSM|s\(2) & (!\FSM|s\(0) $ (!\FSM|s\(1))))) # (\RegA|internal_d\(6) & (!\FSM|s\(2) $ (((!\FSM|s\(0) & !\FSM|s\(1)))))) ) ) ) # ( !\RegA|internal_d\(7) & ( !\RegA|Add0~29_sumout\ & ( (\RegA|internal_d\(6) & ((!\FSM|s\(0) & 
-- (\FSM|s\(2) & !\FSM|s\(1))) # (\FSM|s\(0) & (!\FSM|s\(2) & \FSM|s\(1))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010000010000001101001101000000000111000111000011011111011100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \RegA|ALT_INV_internal_d\(6),
	datab => \FSM|ALT_INV_s\(0),
	datac => \FSM|ALT_INV_s\(2),
	datad => \FSM|ALT_INV_s\(1),
	datae => \RegA|ALT_INV_internal_d\(7),
	dataf => \RegA|ALT_INV_Add0~29_sumout\,
	combout => \MultA|Mux0~2_combout\);

-- Location: LABCELL_X50_Y4_N45
\FSM|Selector8~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector8~0_combout\ = ( \FSM|LessThan0~5_combout\ & ( (!\FSM|current_state.D~q\ & (!\FSM|current_state.E~q\ & !\FSM|current_state.B~q\)) ) ) # ( !\FSM|LessThan0~5_combout\ & ( (!\FSM|current_state.D~q\ & !\FSM|current_state.B~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101000000000101010100000000010100000000000001010000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_current_state.D~q\,
	datac => \FSM|ALT_INV_current_state.E~q\,
	datad => \FSM|ALT_INV_current_state.B~q\,
	dataf => \FSM|ALT_INV_LessThan0~5_combout\,
	combout => \FSM|Selector8~0_combout\);

-- Location: LABCELL_X51_Y4_N39
\FSM|enableAdd\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|enableAdd~combout\ = ( \FSM|current_state.C~q\ & ( (\FSM|enableAdd~combout\) # (\FSM|Selector8~0_combout\) ) ) # ( !\FSM|current_state.C~q\ & ( (!\FSM|Selector8~0_combout\ & \FSM|enableAdd~combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000101000001010000010100000101001011111010111110101111101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_Selector8~0_combout\,
	datac => \FSM|ALT_INV_enableAdd~combout\,
	dataf => \FSM|ALT_INV_current_state.C~q\,
	combout => \FSM|enableAdd~combout\);

-- Location: MLABCELL_X52_Y3_N27
\MultA|Mux1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \MultA|Mux1~0_combout\ = ( \RegA|internal_d\(5) & ( \FSM|s\(1) & ( (!\FSM|s\(2) & (((\FSM|s\(0))) # (\RegA|internal_d\(6)))) # (\FSM|s\(2) & (((!\FSM|s\(0) & \RegA|Add0~25_sumout\)))) ) ) ) # ( !\RegA|internal_d\(5) & ( \FSM|s\(1) & ( (!\FSM|s\(0) & 
-- ((!\FSM|s\(2) & (\RegA|internal_d\(6))) # (\FSM|s\(2) & ((\RegA|Add0~25_sumout\))))) ) ) ) # ( \RegA|internal_d\(5) & ( !\FSM|s\(1) & ( (!\FSM|s\(2) & (\RegA|internal_d\(6) & (\FSM|s\(0)))) # (\FSM|s\(2) & (((!\FSM|s\(0)) # (\RegA|Add0~25_sumout\)))) ) ) 
-- ) # ( !\RegA|internal_d\(5) & ( !\FSM|s\(1) & ( (\FSM|s\(0) & ((!\FSM|s\(2) & (\RegA|internal_d\(6))) # (\FSM|s\(2) & ((\RegA|Add0~25_sumout\))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001000000111010100100101011100100000011100000010101001111010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_s\(2),
	datab => \RegA|ALT_INV_internal_d\(6),
	datac => \FSM|ALT_INV_s\(0),
	datad => \RegA|ALT_INV_Add0~25_sumout\,
	datae => \RegA|ALT_INV_internal_d\(5),
	dataf => \FSM|ALT_INV_s\(1),
	combout => \MultA|Mux1~0_combout\);

-- Location: LABCELL_X51_Y3_N18
\MultA|Mux2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \MultA|Mux2~0_combout\ = ( \FSM|s\(1) & ( \RegA|Add0~21_sumout\ & ( (!\FSM|s\(2) & ((!\FSM|s\(0) & (\RegA|internal_d\(5))) # (\FSM|s\(0) & ((\RegA|internal_d\(4)))))) # (\FSM|s\(2) & (((!\FSM|s\(0))))) ) ) ) # ( !\FSM|s\(1) & ( \RegA|Add0~21_sumout\ & ( 
-- (!\FSM|s\(2) & (\RegA|internal_d\(5) & (\FSM|s\(0)))) # (\FSM|s\(2) & (((\RegA|internal_d\(4)) # (\FSM|s\(0))))) ) ) ) # ( \FSM|s\(1) & ( !\RegA|Add0~21_sumout\ & ( (!\FSM|s\(2) & ((!\FSM|s\(0) & (\RegA|internal_d\(5))) # (\FSM|s\(0) & 
-- ((\RegA|internal_d\(4)))))) ) ) ) # ( !\FSM|s\(1) & ( !\RegA|Add0~21_sumout\ & ( (!\FSM|s\(2) & (\RegA|internal_d\(5) & (\FSM|s\(0)))) # (\FSM|s\(2) & (((!\FSM|s\(0) & \RegA|internal_d\(4))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001001010010001000000010101000000111010101110111000001111010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_s\(2),
	datab => \RegA|ALT_INV_internal_d\(5),
	datac => \FSM|ALT_INV_s\(0),
	datad => \RegA|ALT_INV_internal_d\(4),
	datae => \FSM|ALT_INV_s\(1),
	dataf => \RegA|ALT_INV_Add0~21_sumout\,
	combout => \MultA|Mux2~0_combout\);

-- Location: LABCELL_X51_Y4_N15
\Adder|Add0~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Adder|Add0~21_sumout\ = SUM(( (!\FSM|s\(1) & ((!\MultA|Mux0~1_combout\ & ((\MultA|Mux2~0_combout\))) # (\MultA|Mux0~1_combout\ & (\RegA|Add1~17_sumout\)))) # (\FSM|s\(1) & (((\MultA|Mux2~0_combout\)))) ) + ( \RegC|internal_d\(5) ) + ( \Adder|Add0~18\ ))
-- \Adder|Add0~22\ = CARRY(( (!\FSM|s\(1) & ((!\MultA|Mux0~1_combout\ & ((\MultA|Mux2~0_combout\))) # (\MultA|Mux0~1_combout\ & (\RegA|Add1~17_sumout\)))) # (\FSM|s\(1) & (((\MultA|Mux2~0_combout\)))) ) + ( \RegC|internal_d\(5) ) + ( \Adder|Add0~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111110000000000000000000000000000001011011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_s\(1),
	datab => \MultA|ALT_INV_Mux0~1_combout\,
	datac => \RegA|ALT_INV_Add1~17_sumout\,
	datad => \MultA|ALT_INV_Mux2~0_combout\,
	dataf => \RegC|ALT_INV_internal_d\(5),
	cin => \Adder|Add0~18\,
	sumout => \Adder|Add0~21_sumout\,
	cout => \Adder|Add0~22\);

-- Location: MLABCELL_X52_Y4_N15
\RegC|internal_d~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegC|internal_d~5_combout\ = ( \FSM|shiftReg~combout\ & ( \FSM|enableAdd~combout\ & ( \RegC|internal_d\(7) ) ) ) # ( !\FSM|shiftReg~combout\ & ( \FSM|enableAdd~combout\ & ( (\Adder|Add0~21_sumout\ & !\FSM|loadReg~combout\) ) ) ) # ( 
-- \FSM|shiftReg~combout\ & ( !\FSM|enableAdd~combout\ & ( \RegC|internal_d\(7) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101010101010100110000001100000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \RegC|ALT_INV_internal_d\(7),
	datab => \Adder|ALT_INV_Add0~21_sumout\,
	datac => \FSM|ALT_INV_loadReg~combout\,
	datae => \FSM|ALT_INV_shiftReg~combout\,
	dataf => \FSM|ALT_INV_enableAdd~combout\,
	combout => \RegC|internal_d~5_combout\);

-- Location: MLABCELL_X52_Y4_N33
\RegC|internal_d[5]\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegC|internal_d\(5) = ( \RegC|internal_d~5_combout\ & ( (\RegC|Equal0~0_combout\) # (\RegC|internal_d\(5)) ) ) # ( !\RegC|internal_d~5_combout\ & ( (\RegC|internal_d\(5) & !\RegC|Equal0~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010100000000010101010000000001010101111111110101010111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \RegC|ALT_INV_internal_d\(5),
	datad => \RegC|ALT_INV_Equal0~0_combout\,
	dataf => \RegC|ALT_INV_internal_d~5_combout\,
	combout => \RegC|internal_d\(5));

-- Location: LABCELL_X51_Y4_N18
\Adder|Add0~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Adder|Add0~25_sumout\ = SUM(( (!\FSM|s\(1) & ((!\MultA|Mux0~1_combout\ & ((\MultA|Mux1~0_combout\))) # (\MultA|Mux0~1_combout\ & (\RegA|Add1~21_sumout\)))) # (\FSM|s\(1) & (((\MultA|Mux1~0_combout\)))) ) + ( \RegC|internal_d\(6) ) + ( \Adder|Add0~22\ ))
-- \Adder|Add0~26\ = CARRY(( (!\FSM|s\(1) & ((!\MultA|Mux0~1_combout\ & ((\MultA|Mux1~0_combout\))) # (\MultA|Mux0~1_combout\ & (\RegA|Add1~21_sumout\)))) # (\FSM|s\(1) & (((\MultA|Mux1~0_combout\)))) ) + ( \RegC|internal_d\(6) ) + ( \Adder|Add0~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111110000000000000000000000000000001011011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_s\(1),
	datab => \MultA|ALT_INV_Mux0~1_combout\,
	datac => \RegA|ALT_INV_Add1~21_sumout\,
	datad => \MultA|ALT_INV_Mux1~0_combout\,
	dataf => \RegC|ALT_INV_internal_d\(6),
	cin => \Adder|Add0~22\,
	sumout => \Adder|Add0~25_sumout\,
	cout => \Adder|Add0~26\);

-- Location: LABCELL_X51_Y4_N21
\Adder|Add0~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \Adder|Add0~33_sumout\ = SUM(( (!\FSM|s\(1) & ((!\MultA|Mux0~1_combout\ & ((\MultA|Mux0~2_combout\))) # (\MultA|Mux0~1_combout\ & (\RegA|Add1~25_sumout\)))) # (\FSM|s\(1) & (((\MultA|Mux0~2_combout\)))) ) + ( \RegC|internal_d\(7) ) + ( \Adder|Add0~26\ ))
-- \Adder|Add0~34\ = CARRY(( (!\FSM|s\(1) & ((!\MultA|Mux0~1_combout\ & ((\MultA|Mux0~2_combout\))) # (\MultA|Mux0~1_combout\ & (\RegA|Add1~25_sumout\)))) # (\FSM|s\(1) & (((\MultA|Mux0~2_combout\)))) ) + ( \RegC|internal_d\(7) ) + ( \Adder|Add0~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111110000000000000000000000000000001011011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_s\(1),
	datab => \MultA|ALT_INV_Mux0~1_combout\,
	datac => \RegA|ALT_INV_Add1~25_sumout\,
	datad => \MultA|ALT_INV_Mux0~2_combout\,
	dataf => \RegC|ALT_INV_internal_d\(7),
	cin => \Adder|Add0~26\,
	sumout => \Adder|Add0~33_sumout\,
	cout => \Adder|Add0~34\);

-- Location: MLABCELL_X52_Y4_N0
\RegC|internal_d~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegC|internal_d~7_combout\ = ( \Adder|Add0~33_sumout\ & ( \Adder|Add0~29_sumout\ & ( (\FSM|enableAdd~combout\ & ((!\FSM|loadReg~combout\) # (\FSM|shiftReg~combout\))) ) ) ) # ( !\Adder|Add0~33_sumout\ & ( \Adder|Add0~29_sumout\ & ( 
-- (\FSM|shiftReg~combout\ & \FSM|enableAdd~combout\) ) ) ) # ( \Adder|Add0~33_sumout\ & ( !\Adder|Add0~29_sumout\ & ( (!\FSM|loadReg~combout\ & (!\FSM|shiftReg~combout\ & \FSM|enableAdd~combout\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000010000000100000000011000000110000101100001011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_loadReg~combout\,
	datab => \FSM|ALT_INV_shiftReg~combout\,
	datac => \FSM|ALT_INV_enableAdd~combout\,
	datae => \Adder|ALT_INV_Add0~33_sumout\,
	dataf => \Adder|ALT_INV_Add0~29_sumout\,
	combout => \RegC|internal_d~7_combout\);

-- Location: MLABCELL_X52_Y4_N57
\RegC|internal_d[7]\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegC|internal_d\(7) = ( \RegC|internal_d~7_combout\ & ( (\RegC|internal_d\(7)) # (\RegC|Equal0~0_combout\) ) ) # ( !\RegC|internal_d~7_combout\ & ( (!\RegC|Equal0~0_combout\ & \RegC|internal_d\(7)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011110000000000001111000000001111111111110000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \RegC|ALT_INV_Equal0~0_combout\,
	datad => \RegC|ALT_INV_internal_d\(7),
	dataf => \RegC|ALT_INV_internal_d~7_combout\,
	combout => \RegC|internal_d\(7));

-- Location: LABCELL_X51_Y4_N24
\Adder|Add0~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \Adder|Add0~29_sumout\ = SUM(( (!\FSM|s\(1) & ((!\MultA|Mux0~1_combout\ & ((\MultA|Mux0~2_combout\))) # (\MultA|Mux0~1_combout\ & (\RegA|Add1~25_sumout\)))) # (\FSM|s\(1) & (((\MultA|Mux0~2_combout\)))) ) + ( \RegC|internal_d\(7) ) + ( \Adder|Add0~34\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111110000000000000000000000000000001011011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_s\(1),
	datab => \MultA|ALT_INV_Mux0~1_combout\,
	datac => \RegA|ALT_INV_Add1~25_sumout\,
	datad => \MultA|ALT_INV_Mux0~2_combout\,
	dataf => \RegC|ALT_INV_internal_d\(7),
	cin => \Adder|Add0~34\,
	sumout => \Adder|Add0~29_sumout\);

-- Location: MLABCELL_X52_Y4_N42
\RegC|internal_d~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegC|internal_d~6_combout\ = ( \FSM|enableAdd~combout\ & ( (!\FSM|shiftReg~combout\ & (!\FSM|loadReg~combout\ & ((\Adder|Add0~25_sumout\)))) # (\FSM|shiftReg~combout\ & (((\Adder|Add0~29_sumout\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000011101000110000001110100011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_loadReg~combout\,
	datab => \Adder|ALT_INV_Add0~29_sumout\,
	datac => \FSM|ALT_INV_shiftReg~combout\,
	datad => \Adder|ALT_INV_Add0~25_sumout\,
	dataf => \FSM|ALT_INV_enableAdd~combout\,
	combout => \RegC|internal_d~6_combout\);

-- Location: MLABCELL_X52_Y4_N27
\RegC|internal_d[6]\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegC|internal_d\(6) = ( \RegC|internal_d\(6) & ( \RegC|internal_d~6_combout\ ) ) # ( !\RegC|internal_d\(6) & ( \RegC|internal_d~6_combout\ & ( \RegC|Equal0~0_combout\ ) ) ) # ( \RegC|internal_d\(6) & ( !\RegC|internal_d~6_combout\ & ( 
-- !\RegC|Equal0~0_combout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111100001111000000001111000011111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \RegC|ALT_INV_Equal0~0_combout\,
	datae => \RegC|ALT_INV_internal_d\(6),
	dataf => \RegC|ALT_INV_internal_d~6_combout\,
	combout => \RegC|internal_d\(6));

-- Location: LABCELL_X50_Y4_N18
\RegC|internal_d~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegC|internal_d~4_combout\ = ( \FSM|enableAdd~combout\ & ( (!\FSM|shiftReg~combout\ & (!\FSM|loadReg~combout\ & (\Adder|Add0~17_sumout\))) # (\FSM|shiftReg~combout\ & (((\RegC|internal_d\(6))))) ) ) # ( !\FSM|enableAdd~combout\ & ( 
-- (\FSM|shiftReg~combout\ & \RegC|internal_d\(6)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111100100000001011110010000000101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_loadReg~combout\,
	datab => \Adder|ALT_INV_Add0~17_sumout\,
	datac => \FSM|ALT_INV_shiftReg~combout\,
	datad => \RegC|ALT_INV_internal_d\(6),
	dataf => \FSM|ALT_INV_enableAdd~combout\,
	combout => \RegC|internal_d~4_combout\);

-- Location: LABCELL_X50_Y4_N42
\RegC|internal_d[4]\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegC|internal_d\(4) = ( \RegC|internal_d~4_combout\ & ( (\RegC|Equal0~0_combout\) # (\RegC|internal_d\(4)) ) ) # ( !\RegC|internal_d~4_combout\ & ( (\RegC|internal_d\(4) & !\RegC|Equal0~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100000000001100110000000000110011111111110011001111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \RegC|ALT_INV_internal_d\(4),
	datad => \RegC|ALT_INV_Equal0~0_combout\,
	dataf => \RegC|ALT_INV_internal_d~4_combout\,
	combout => \RegC|internal_d\(4));

-- Location: LABCELL_X51_Y4_N45
\RegC|internal_d~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegC|internal_d~2_combout\ = ( \FSM|enableAdd~combout\ & ( (!\FSM|shiftReg~combout\ & (\Adder|Add0~9_sumout\ & (!\FSM|loadReg~combout\))) # (\FSM|shiftReg~combout\ & (((\RegC|internal_d\(4))))) ) ) # ( !\FSM|enableAdd~combout\ & ( (\FSM|shiftReg~combout\ 
-- & \RegC|internal_d\(4)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111101000000010011110100000001001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Adder|ALT_INV_Add0~9_sumout\,
	datab => \FSM|ALT_INV_loadReg~combout\,
	datac => \FSM|ALT_INV_shiftReg~combout\,
	datad => \RegC|ALT_INV_internal_d\(4),
	dataf => \FSM|ALT_INV_enableAdd~combout\,
	combout => \RegC|internal_d~2_combout\);

-- Location: LABCELL_X51_Y4_N51
\RegC|internal_d[2]\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegC|internal_d\(2) = ( \RegC|internal_d~2_combout\ & ( (\RegC|Equal0~0_combout\) # (\RegC|internal_d\(2)) ) ) # ( !\RegC|internal_d~2_combout\ & ( (\RegC|internal_d\(2) & !\RegC|Equal0~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010100000000010101010000000001010101111111110101010111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \RegC|ALT_INV_internal_d\(2),
	datad => \RegC|ALT_INV_Equal0~0_combout\,
	dataf => \RegC|ALT_INV_internal_d~2_combout\,
	combout => \RegC|internal_d\(2));

-- Location: LABCELL_X50_Y4_N57
\RegC|internal_d~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegC|internal_d~0_combout\ = ( \FSM|enableAdd~combout\ & ( (!\FSM|shiftReg~combout\ & (\Adder|Add0~1_sumout\ & ((!\FSM|loadReg~combout\)))) # (\FSM|shiftReg~combout\ & (((\RegC|internal_d\(2))))) ) ) # ( !\FSM|enableAdd~combout\ & ( 
-- (\FSM|shiftReg~combout\ & \RegC|internal_d\(2)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001100000011000000110000001101000111000000110100011100000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \Adder|ALT_INV_Add0~1_sumout\,
	datab => \FSM|ALT_INV_shiftReg~combout\,
	datac => \RegC|ALT_INV_internal_d\(2),
	datad => \FSM|ALT_INV_loadReg~combout\,
	dataf => \FSM|ALT_INV_enableAdd~combout\,
	combout => \RegC|internal_d~0_combout\);

-- Location: LABCELL_X50_Y4_N12
\RegC|internal_d[0]\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegC|internal_d\(0) = ( \RegC|internal_d~0_combout\ & ( (\RegC|Equal0~0_combout\) # (\RegC|internal_d\(0)) ) ) # ( !\RegC|internal_d~0_combout\ & ( (\RegC|internal_d\(0) & !\RegC|Equal0~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100000000001100110000000000110011111111110011001111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \RegC|ALT_INV_internal_d\(0),
	datad => \RegC|ALT_INV_Equal0~0_combout\,
	dataf => \RegC|ALT_INV_internal_d~0_combout\,
	combout => \RegC|internal_d\(0));

-- Location: LABCELL_X50_Y4_N30
\RegB|internal_d[6]~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegB|internal_d[6]~25_combout\ = ( \RegB|internal_d[6]~25_combout\ & ( (!\FSM|shiftReg~combout\) # (\RegC|internal_d\(0)) ) ) # ( !\RegB|internal_d[6]~25_combout\ & ( (\RegC|internal_d\(0) & \FSM|shiftReg~combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000110011000000000011001111111111001100111111111100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \RegC|ALT_INV_internal_d\(0),
	datad => \FSM|ALT_INV_shiftReg~combout\,
	dataf => \RegB|ALT_INV_internal_d[6]~25_combout\,
	combout => \RegB|internal_d[6]~25_combout\);

-- Location: IOIBUF_X40_Y0_N18
\multiplier[6]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_multiplier(6),
	o => \multiplier[6]~input_o\);

-- Location: LABCELL_X50_Y4_N9
\RegB|internal_d[6]~27\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegB|internal_d[6]~27_combout\ = ( \RegB|internal_d[6]~25_combout\ & ( !\multiplier[6]~input_o\ ) ) # ( !\RegB|internal_d[6]~25_combout\ & ( \multiplier[6]~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111111111111000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_multiplier[6]~input_o\,
	dataf => \RegB|ALT_INV_internal_d[6]~25_combout\,
	combout => \RegB|internal_d[6]~27_combout\);

-- Location: FF_X50_Y4_N11
\RegB|internal_d[6]~_emulated\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \FSM|loadReg~combout\,
	d => \RegB|internal_d[6]~27_combout\,
	clrn => \FSM|ALT_INV_shiftReg~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \RegB|internal_d[6]~_emulated_q\);

-- Location: LABCELL_X50_Y4_N3
\RegB|internal_d[6]~26\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegB|internal_d[6]~26_combout\ = ( \RegB|internal_d[6]~_emulated_q\ & ( (!\FSM|shiftReg~combout\ & (!\RegB|internal_d[6]~25_combout\)) # (\FSM|shiftReg~combout\ & ((\RegC|internal_d\(0)))) ) ) # ( !\RegB|internal_d[6]~_emulated_q\ & ( 
-- (!\FSM|shiftReg~combout\ & (\RegB|internal_d[6]~25_combout\)) # (\FSM|shiftReg~combout\ & ((\RegC|internal_d\(0)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100001111001100110000111111001100000011111100110000001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \RegB|ALT_INV_internal_d[6]~25_combout\,
	datac => \RegC|ALT_INV_internal_d\(0),
	datad => \FSM|ALT_INV_shiftReg~combout\,
	dataf => \RegB|ALT_INV_internal_d[6]~_emulated_q\,
	combout => \RegB|internal_d[6]~26_combout\);

-- Location: LABCELL_X50_Y3_N48
\RegB|internal_d[4]~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegB|internal_d[4]~17_combout\ = ( \RegB|internal_d[4]~17_combout\ & ( (!\FSM|shiftReg~combout\) # (\RegB|internal_d[6]~26_combout\) ) ) # ( !\RegB|internal_d[4]~17_combout\ & ( (\RegB|internal_d[6]~26_combout\ & \FSM|shiftReg~combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000001010101000000000101010111111111010101011111111101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \RegB|ALT_INV_internal_d[6]~26_combout\,
	datad => \FSM|ALT_INV_shiftReg~combout\,
	dataf => \RegB|ALT_INV_internal_d[4]~17_combout\,
	combout => \RegB|internal_d[4]~17_combout\);

-- Location: IOIBUF_X40_Y0_N52
\multiplier[4]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_multiplier(4),
	o => \multiplier[4]~input_o\);

-- Location: LABCELL_X50_Y3_N51
\RegB|internal_d[4]~19\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegB|internal_d[4]~19_combout\ = ( \multiplier[4]~input_o\ & ( !\RegB|internal_d[4]~17_combout\ ) ) # ( !\multiplier[4]~input_o\ & ( \RegB|internal_d[4]~17_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001111001100110011001100110011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \RegB|ALT_INV_internal_d[4]~17_combout\,
	dataf => \ALT_INV_multiplier[4]~input_o\,
	combout => \RegB|internal_d[4]~19_combout\);

-- Location: FF_X50_Y3_N52
\RegB|internal_d[4]~_emulated\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \FSM|loadReg~combout\,
	d => \RegB|internal_d[4]~19_combout\,
	clrn => \FSM|ALT_INV_shiftReg~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \RegB|internal_d[4]~_emulated_q\);

-- Location: LABCELL_X51_Y3_N57
\RegB|internal_d[4]~18\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegB|internal_d[4]~18_combout\ = ( \RegB|internal_d[6]~26_combout\ & ( (!\RegB|internal_d[4]~17_combout\ $ (!\RegB|internal_d[4]~_emulated_q\)) # (\FSM|shiftReg~combout\) ) ) # ( !\RegB|internal_d[6]~26_combout\ & ( (!\FSM|shiftReg~combout\ & 
-- (!\RegB|internal_d[4]~17_combout\ $ (!\RegB|internal_d[4]~_emulated_q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000101010100000000010101010000001011111111101010101111111110101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_shiftReg~combout\,
	datac => \RegB|ALT_INV_internal_d[4]~17_combout\,
	datad => \RegB|ALT_INV_internal_d[4]~_emulated_q\,
	dataf => \RegB|ALT_INV_internal_d[6]~26_combout\,
	combout => \RegB|internal_d[4]~18_combout\);

-- Location: LABCELL_X50_Y3_N24
\RegB|internal_d[2]~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegB|internal_d[2]~9_combout\ = ( \RegB|internal_d[2]~9_combout\ & ( (!\FSM|shiftReg~combout\) # (\RegB|internal_d[4]~18_combout\) ) ) # ( !\RegB|internal_d[2]~9_combout\ & ( (\RegB|internal_d[4]~18_combout\ & \FSM|shiftReg~combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111111111111000011111111111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \RegB|ALT_INV_internal_d[4]~18_combout\,
	datad => \FSM|ALT_INV_shiftReg~combout\,
	dataf => \RegB|ALT_INV_internal_d[2]~9_combout\,
	combout => \RegB|internal_d[2]~9_combout\);

-- Location: IOIBUF_X56_Y0_N35
\multiplier[2]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_multiplier(2),
	o => \multiplier[2]~input_o\);

-- Location: LABCELL_X50_Y3_N33
\RegB|internal_d[2]~11\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegB|internal_d[2]~11_combout\ = !\RegB|internal_d[2]~9_combout\ $ (!\multiplier[2]~input_o\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001111001100001100111100110000110011110011000011001111001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \RegB|ALT_INV_internal_d[2]~9_combout\,
	datad => \ALT_INV_multiplier[2]~input_o\,
	combout => \RegB|internal_d[2]~11_combout\);

-- Location: FF_X50_Y3_N34
\RegB|internal_d[2]~_emulated\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \FSM|loadReg~combout\,
	d => \RegB|internal_d[2]~11_combout\,
	clrn => \FSM|ALT_INV_shiftReg~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \RegB|internal_d[2]~_emulated_q\);

-- Location: LABCELL_X51_Y3_N48
\RegB|internal_d[2]~10\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegB|internal_d[2]~10_combout\ = ( \RegB|internal_d[4]~18_combout\ & ( (!\RegB|internal_d[2]~_emulated_q\ $ (!\RegB|internal_d[2]~9_combout\)) # (\FSM|shiftReg~combout\) ) ) # ( !\RegB|internal_d[4]~18_combout\ & ( (!\FSM|shiftReg~combout\ & 
-- (!\RegB|internal_d[2]~_emulated_q\ $ (!\RegB|internal_d[2]~9_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010100000101000001010000010100001111101011111010111110101111101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_shiftReg~combout\,
	datab => \RegB|ALT_INV_internal_d[2]~_emulated_q\,
	datac => \RegB|ALT_INV_internal_d[2]~9_combout\,
	dataf => \RegB|ALT_INV_internal_d[4]~18_combout\,
	combout => \RegB|internal_d[2]~10_combout\);

-- Location: LABCELL_X51_Y3_N51
\RegB|internal_d[0]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegB|internal_d[0]~1_combout\ = ( \RegB|internal_d[2]~10_combout\ & ( (\FSM|shiftReg~combout\) # (\RegB|internal_d[0]~1_combout\) ) ) # ( !\RegB|internal_d[2]~10_combout\ & ( (\RegB|internal_d[0]~1_combout\ & !\FSM|shiftReg~combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100000000000011110000000000001111111111110000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \RegB|ALT_INV_internal_d[0]~1_combout\,
	datad => \FSM|ALT_INV_shiftReg~combout\,
	dataf => \RegB|ALT_INV_internal_d[2]~10_combout\,
	combout => \RegB|internal_d[0]~1_combout\);

-- Location: IOIBUF_X56_Y0_N52
\multiplier[0]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_multiplier(0),
	o => \multiplier[0]~input_o\);

-- Location: LABCELL_X51_Y3_N30
\RegB|internal_d[0]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegB|internal_d[0]~3_combout\ = !\RegB|internal_d[0]~1_combout\ $ (!\multiplier[0]~input_o\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011110000111100001111000011110000111100001111000011110000111100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \RegB|ALT_INV_internal_d[0]~1_combout\,
	datac => \ALT_INV_multiplier[0]~input_o\,
	combout => \RegB|internal_d[0]~3_combout\);

-- Location: FF_X51_Y3_N31
\RegB|internal_d[0]~_emulated\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \FSM|loadReg~combout\,
	d => \RegB|internal_d[0]~3_combout\,
	clrn => \FSM|ALT_INV_shiftReg~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \RegB|internal_d[0]~_emulated_q\);

-- Location: LABCELL_X51_Y3_N9
\RegB|internal_d[0]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegB|internal_d[0]~2_combout\ = ( \RegB|internal_d[0]~1_combout\ & ( (!\FSM|shiftReg~combout\ & (!\RegB|internal_d[0]~_emulated_q\)) # (\FSM|shiftReg~combout\ & ((\RegB|internal_d[2]~10_combout\))) ) ) # ( !\RegB|internal_d[0]~1_combout\ & ( 
-- (!\FSM|shiftReg~combout\ & (\RegB|internal_d[0]~_emulated_q\)) # (\FSM|shiftReg~combout\ & ((\RegB|internal_d[2]~10_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010001001110111001000100111011110001000110111011000100011011101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_shiftReg~combout\,
	datab => \RegB|ALT_INV_internal_d[0]~_emulated_q\,
	datad => \RegB|ALT_INV_internal_d[2]~10_combout\,
	dataf => \RegB|ALT_INV_internal_d[0]~1_combout\,
	combout => \RegB|internal_d[0]~2_combout\);

-- Location: LABCELL_X51_Y3_N24
\FSM|Selector0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector0~0_combout\ = ( \FSM|current_state.B~q\ & ( \RegB|internal_d[0]~2_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \RegB|ALT_INV_internal_d[0]~2_combout\,
	dataf => \FSM|ALT_INV_current_state.B~q\,
	combout => \FSM|Selector0~0_combout\);

-- Location: LABCELL_X51_Y3_N3
\FSM|s[1]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|s\(1) = ( \FSM|Selector0~0_combout\ & ( (\FSM|s\(1)) # (\FSM|WideOr0~0_combout\) ) ) # ( !\FSM|Selector0~0_combout\ & ( (!\FSM|WideOr0~0_combout\ & \FSM|s\(1)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000010101010000000001010101001010101111111110101010111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_WideOr0~0_combout\,
	datad => \FSM|ALT_INV_s\(1),
	dataf => \FSM|ALT_INV_Selector0~0_combout\,
	combout => \FSM|s\(1));

-- Location: LABCELL_X50_Y4_N36
\RegC|internal_d~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegC|internal_d~3_combout\ = ( \FSM|enableAdd~combout\ & ( (!\FSM|shiftReg~combout\ & (!\FSM|loadReg~combout\ & (\Adder|Add0~13_sumout\))) # (\FSM|shiftReg~combout\ & (((\RegC|internal_d\(5))))) ) ) # ( !\FSM|enableAdd~combout\ & ( 
-- (\FSM|shiftReg~combout\ & \RegC|internal_d\(5)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000110011000000000011001100001000001110110000100000111011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_loadReg~combout\,
	datab => \FSM|ALT_INV_shiftReg~combout\,
	datac => \Adder|ALT_INV_Add0~13_sumout\,
	datad => \RegC|ALT_INV_internal_d\(5),
	dataf => \FSM|ALT_INV_enableAdd~combout\,
	combout => \RegC|internal_d~3_combout\);

-- Location: LABCELL_X50_Y4_N48
\RegC|internal_d[3]\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegC|internal_d\(3) = (!\RegC|Equal0~0_combout\ & ((\RegC|internal_d\(3)))) # (\RegC|Equal0~0_combout\ & (\RegC|internal_d~3_combout\))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111101010101000011110101010100001111010101010000111101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \RegC|ALT_INV_internal_d~3_combout\,
	datac => \RegC|ALT_INV_internal_d\(3),
	datad => \RegC|ALT_INV_Equal0~0_combout\,
	combout => \RegC|internal_d\(3));

-- Location: MLABCELL_X52_Y4_N48
\RegC|internal_d~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegC|internal_d~1_combout\ = ( \FSM|enableAdd~combout\ & ( (!\FSM|shiftReg~combout\ & (((\Adder|Add0~5_sumout\ & !\FSM|loadReg~combout\)))) # (\FSM|shiftReg~combout\ & (\RegC|internal_d\(3))) ) ) # ( !\FSM|enableAdd~combout\ & ( (\RegC|internal_d\(3) & 
-- \FSM|shiftReg~combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000100010001000100010001000100011101000100010001110100010001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \RegC|ALT_INV_internal_d\(3),
	datab => \FSM|ALT_INV_shiftReg~combout\,
	datac => \Adder|ALT_INV_Add0~5_sumout\,
	datad => \FSM|ALT_INV_loadReg~combout\,
	dataf => \FSM|ALT_INV_enableAdd~combout\,
	combout => \RegC|internal_d~1_combout\);

-- Location: MLABCELL_X52_Y4_N21
\RegC|internal_d[1]\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegC|internal_d\(1) = ( \RegC|internal_d~1_combout\ & ( (\RegC|internal_d\(1)) # (\RegC|Equal0~0_combout\) ) ) # ( !\RegC|internal_d~1_combout\ & ( (!\RegC|Equal0~0_combout\ & \RegC|internal_d\(1)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011110000000000001111000000001111111111110000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \RegC|ALT_INV_Equal0~0_combout\,
	datad => \RegC|ALT_INV_internal_d\(1),
	dataf => \RegC|ALT_INV_internal_d~1_combout\,
	combout => \RegC|internal_d\(1));

-- Location: LABCELL_X50_Y3_N12
\RegB|internal_d[7]~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegB|internal_d[7]~29_combout\ = ( \RegB|internal_d[7]~29_combout\ & ( (!\FSM|shiftReg~combout\) # (\RegC|internal_d\(1)) ) ) # ( !\RegB|internal_d[7]~29_combout\ & ( (\RegC|internal_d\(1) & \FSM|shiftReg~combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111111111111000011111111111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \RegC|ALT_INV_internal_d\(1),
	datad => \FSM|ALT_INV_shiftReg~combout\,
	dataf => \RegB|ALT_INV_internal_d[7]~29_combout\,
	combout => \RegB|internal_d[7]~29_combout\);

-- Location: IOIBUF_X50_Y0_N92
\multiplier[7]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_multiplier(7),
	o => \multiplier[7]~input_o\);

-- Location: LABCELL_X50_Y3_N9
\RegB|internal_d[7]~31\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegB|internal_d[7]~31_combout\ = ( \RegB|internal_d[7]~29_combout\ & ( !\multiplier[7]~input_o\ ) ) # ( !\RegB|internal_d[7]~29_combout\ & ( \multiplier[7]~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111111110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_multiplier[7]~input_o\,
	dataf => \RegB|ALT_INV_internal_d[7]~29_combout\,
	combout => \RegB|internal_d[7]~31_combout\);

-- Location: FF_X50_Y3_N11
\RegB|internal_d[7]~_emulated\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \FSM|loadReg~combout\,
	d => \RegB|internal_d[7]~31_combout\,
	clrn => \FSM|ALT_INV_shiftReg~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \RegB|internal_d[7]~_emulated_q\);

-- Location: LABCELL_X50_Y3_N27
\RegB|internal_d[7]~30\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegB|internal_d[7]~30_combout\ = ( \RegB|internal_d[7]~_emulated_q\ & ( (!\FSM|shiftReg~combout\ & (!\RegB|internal_d[7]~29_combout\)) # (\FSM|shiftReg~combout\ & ((\RegC|internal_d\(1)))) ) ) # ( !\RegB|internal_d[7]~_emulated_q\ & ( 
-- (!\FSM|shiftReg~combout\ & (\RegB|internal_d[7]~29_combout\)) # (\FSM|shiftReg~combout\ & ((\RegC|internal_d\(1)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000101001011111000010100101111110100000111101011010000011110101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_shiftReg~combout\,
	datac => \RegB|ALT_INV_internal_d[7]~29_combout\,
	datad => \RegC|ALT_INV_internal_d\(1),
	dataf => \RegB|ALT_INV_internal_d[7]~_emulated_q\,
	combout => \RegB|internal_d[7]~30_combout\);

-- Location: LABCELL_X50_Y3_N0
\RegB|internal_d[5]~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegB|internal_d[5]~21_combout\ = ( \RegB|internal_d[5]~21_combout\ & ( (!\FSM|shiftReg~combout\) # (\RegB|internal_d[7]~30_combout\) ) ) # ( !\RegB|internal_d[5]~21_combout\ & ( (\RegB|internal_d[7]~30_combout\ & \FSM|shiftReg~combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000110011000000000011001111111111001100111111111100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \RegB|ALT_INV_internal_d[7]~30_combout\,
	datad => \FSM|ALT_INV_shiftReg~combout\,
	dataf => \RegB|ALT_INV_internal_d[5]~21_combout\,
	combout => \RegB|internal_d[5]~21_combout\);

-- Location: IOIBUF_X40_Y0_N35
\multiplier[5]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_multiplier(5),
	o => \multiplier[5]~input_o\);

-- Location: LABCELL_X50_Y3_N15
\RegB|internal_d[5]~23\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegB|internal_d[5]~23_combout\ = ( \multiplier[5]~input_o\ & ( !\RegB|internal_d[5]~21_combout\ ) ) # ( !\multiplier[5]~input_o\ & ( \RegB|internal_d[5]~21_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010110101010101010101010101010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \RegB|ALT_INV_internal_d[5]~21_combout\,
	dataf => \ALT_INV_multiplier[5]~input_o\,
	combout => \RegB|internal_d[5]~23_combout\);

-- Location: FF_X50_Y3_N16
\RegB|internal_d[5]~_emulated\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \FSM|loadReg~combout\,
	d => \RegB|internal_d[5]~23_combout\,
	clrn => \FSM|ALT_INV_shiftReg~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \RegB|internal_d[5]~_emulated_q\);

-- Location: LABCELL_X50_Y3_N30
\RegB|internal_d[5]~22\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegB|internal_d[5]~22_combout\ = ( \RegB|internal_d[5]~_emulated_q\ & ( (!\FSM|shiftReg~combout\ & (!\RegB|internal_d[5]~21_combout\)) # (\FSM|shiftReg~combout\ & ((\RegB|internal_d[7]~30_combout\))) ) ) # ( !\RegB|internal_d[5]~_emulated_q\ & ( 
-- (!\FSM|shiftReg~combout\ & (\RegB|internal_d[5]~21_combout\)) # (\FSM|shiftReg~combout\ & ((\RegB|internal_d[7]~30_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101000001011111010100000101111110100000101011111010000010101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \RegB|ALT_INV_internal_d[5]~21_combout\,
	datac => \FSM|ALT_INV_shiftReg~combout\,
	datad => \RegB|ALT_INV_internal_d[7]~30_combout\,
	dataf => \RegB|ALT_INV_internal_d[5]~_emulated_q\,
	combout => \RegB|internal_d[5]~22_combout\);

-- Location: LABCELL_X50_Y3_N42
\RegB|internal_d[3]~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegB|internal_d[3]~13_combout\ = ( \RegB|internal_d[3]~13_combout\ & ( (!\FSM|shiftReg~combout\) # (\RegB|internal_d[5]~22_combout\) ) ) # ( !\RegB|internal_d[3]~13_combout\ & ( (\RegB|internal_d[5]~22_combout\ & \FSM|shiftReg~combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000110011000000000011001111111111001100111111111100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \RegB|ALT_INV_internal_d[5]~22_combout\,
	datad => \FSM|ALT_INV_shiftReg~combout\,
	dataf => \RegB|ALT_INV_internal_d[3]~13_combout\,
	combout => \RegB|internal_d[3]~13_combout\);

-- Location: IOIBUF_X50_Y0_N58
\multiplier[3]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_multiplier(3),
	o => \multiplier[3]~input_o\);

-- Location: LABCELL_X50_Y3_N39
\RegB|internal_d[3]~15\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegB|internal_d[3]~15_combout\ = ( \RegB|internal_d[3]~13_combout\ & ( !\multiplier[3]~input_o\ ) ) # ( !\RegB|internal_d[3]~13_combout\ & ( \multiplier[3]~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010110101010101010101010101010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_multiplier[3]~input_o\,
	dataf => \RegB|ALT_INV_internal_d[3]~13_combout\,
	combout => \RegB|internal_d[3]~15_combout\);

-- Location: FF_X50_Y3_N40
\RegB|internal_d[3]~_emulated\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \FSM|loadReg~combout\,
	d => \RegB|internal_d[3]~15_combout\,
	clrn => \FSM|ALT_INV_shiftReg~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \RegB|internal_d[3]~_emulated_q\);

-- Location: LABCELL_X50_Y3_N21
\RegB|internal_d[3]~14\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegB|internal_d[3]~14_combout\ = ( \RegB|internal_d[5]~22_combout\ & ( (!\RegB|internal_d[3]~13_combout\ $ (!\RegB|internal_d[3]~_emulated_q\)) # (\FSM|shiftReg~combout\) ) ) # ( !\RegB|internal_d[5]~22_combout\ & ( (!\FSM|shiftReg~combout\ & 
-- (!\RegB|internal_d[3]~13_combout\ $ (!\RegB|internal_d[3]~_emulated_q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101101000000000010110100000000001011010111111110101101011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \RegB|ALT_INV_internal_d[3]~13_combout\,
	datac => \RegB|ALT_INV_internal_d[3]~_emulated_q\,
	datad => \FSM|ALT_INV_shiftReg~combout\,
	dataf => \RegB|ALT_INV_internal_d[5]~22_combout\,
	combout => \RegB|internal_d[3]~14_combout\);

-- Location: LABCELL_X50_Y3_N54
\RegB|internal_d[1]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegB|internal_d[1]~5_combout\ = ( \RegB|internal_d[3]~14_combout\ & ( (\FSM|shiftReg~combout\) # (\RegB|internal_d[1]~5_combout\) ) ) # ( !\RegB|internal_d[3]~14_combout\ & ( (\RegB|internal_d[1]~5_combout\ & !\FSM|shiftReg~combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100000000001100110000000000110011111111110011001111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \RegB|ALT_INV_internal_d[1]~5_combout\,
	datad => \FSM|ALT_INV_shiftReg~combout\,
	dataf => \RegB|ALT_INV_internal_d[3]~14_combout\,
	combout => \RegB|internal_d[1]~5_combout\);

-- Location: IOIBUF_X36_Y0_N52
\multiplier[1]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_multiplier(1),
	o => \multiplier[1]~input_o\);

-- Location: LABCELL_X50_Y3_N18
\RegB|internal_d[1]~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegB|internal_d[1]~7_combout\ = ( \multiplier[1]~input_o\ & ( !\RegB|internal_d[1]~5_combout\ ) ) # ( !\multiplier[1]~input_o\ & ( \RegB|internal_d[1]~5_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001111001100110011001100110011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \RegB|ALT_INV_internal_d[1]~5_combout\,
	dataf => \ALT_INV_multiplier[1]~input_o\,
	combout => \RegB|internal_d[1]~7_combout\);

-- Location: FF_X50_Y3_N19
\RegB|internal_d[1]~_emulated\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \FSM|loadReg~combout\,
	d => \RegB|internal_d[1]~7_combout\,
	clrn => \FSM|ALT_INV_shiftReg~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \RegB|internal_d[1]~_emulated_q\);

-- Location: LABCELL_X50_Y3_N6
\RegB|internal_d[1]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegB|internal_d[1]~6_combout\ = ( \RegB|internal_d[3]~14_combout\ & ( (!\RegB|internal_d[1]~_emulated_q\ $ (!\RegB|internal_d[1]~5_combout\)) # (\FSM|shiftReg~combout\) ) ) # ( !\RegB|internal_d[3]~14_combout\ & ( (!\FSM|shiftReg~combout\ & 
-- (!\RegB|internal_d[1]~_emulated_q\ $ (!\RegB|internal_d[1]~5_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011000011000000001100001100000000111111110011110011111111001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \RegB|ALT_INV_internal_d[1]~_emulated_q\,
	datac => \FSM|ALT_INV_shiftReg~combout\,
	datad => \RegB|ALT_INV_internal_d[1]~5_combout\,
	dataf => \RegB|ALT_INV_internal_d[3]~14_combout\,
	combout => \RegB|internal_d[1]~6_combout\);

-- Location: LABCELL_X50_Y3_N45
\FSM|Selector5~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector5~0_combout\ = ( \RegB|internal_d[1]~6_combout\ & ( \FSM|current_state.C~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_current_state.C~q\,
	dataf => \RegB|ALT_INV_internal_d[1]~6_combout\,
	combout => \FSM|Selector5~0_combout\);

-- Location: LABCELL_X50_Y3_N57
\FSM|WideOr3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|WideOr3~0_combout\ = ( \FSM|current_state.A~q\ & ( \FSM|current_state.C~q\ ) ) # ( !\FSM|current_state.A~q\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \FSM|ALT_INV_current_state.C~q\,
	dataf => \FSM|ALT_INV_current_state.A~q\,
	combout => \FSM|WideOr3~0_combout\);

-- Location: LABCELL_X50_Y3_N36
\FSM|previousMostSigShift\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|previousMostSigShift~combout\ = (!\FSM|WideOr3~0_combout\ & ((\FSM|previousMostSigShift~combout\))) # (\FSM|WideOr3~0_combout\ & (\FSM|Selector5~0_combout\))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100110011000011110011001100001111001100110000111100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_Selector5~0_combout\,
	datac => \FSM|ALT_INV_previousMostSigShift~combout\,
	datad => \FSM|ALT_INV_WideOr3~0_combout\,
	combout => \FSM|previousMostSigShift~combout\);

-- Location: LABCELL_X50_Y3_N3
\FSM|Selector1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector1~0_combout\ = ( \FSM|current_state.B~q\ & ( \FSM|previousMostSigShift~combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_previousMostSigShift~combout\,
	dataf => \FSM|ALT_INV_current_state.B~q\,
	combout => \FSM|Selector1~0_combout\);

-- Location: LABCELL_X51_Y3_N0
\FSM|s[0]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|s\(0) = (!\FSM|WideOr0~0_combout\ & ((\FSM|s\(0)))) # (\FSM|WideOr0~0_combout\ & (\FSM|Selector1~0_combout\))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000110111011000100011011101100010001101110110001000110111011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_WideOr0~0_combout\,
	datab => \FSM|ALT_INV_Selector1~0_combout\,
	datad => \FSM|ALT_INV_s\(0),
	combout => \FSM|s\(0));

-- Location: MLABCELL_X52_Y4_N36
\FSM|Selector14~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector14~0_combout\ = ( \FSM|current_state.A~q\ & ( \FSM|LessThan0~5_combout\ & ( \FSM|current_state.E~q\ ) ) ) # ( !\FSM|current_state.A~q\ & ( \FSM|LessThan0~5_combout\ ) ) # ( !\FSM|current_state.A~q\ & ( !\FSM|LessThan0~5_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111000000000000000011111111111111110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_current_state.E~q\,
	datae => \FSM|ALT_INV_current_state.A~q\,
	dataf => \FSM|ALT_INV_LessThan0~5_combout\,
	combout => \FSM|Selector14~0_combout\);

-- Location: MLABCELL_X52_Y4_N6
\FSM|Selector48~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector48~0_combout\ = ( \start~input_o\ & ( !\FSM|current_state.E~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_current_state.E~q\,
	dataf => \ALT_INV_start~input_o\,
	combout => \FSM|Selector48~0_combout\);

-- Location: MLABCELL_X52_Y4_N9
\FSM|busy\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|busy~combout\ = ( \FSM|Selector48~0_combout\ & ( (\FSM|Selector14~0_combout\) # (\FSM|busy~combout\) ) ) # ( !\FSM|Selector48~0_combout\ & ( (\FSM|busy~combout\ & !\FSM|Selector14~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100000000000011110000000000001111111111110000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_busy~combout\,
	datad => \FSM|ALT_INV_Selector14~0_combout\,
	dataf => \FSM|ALT_INV_Selector48~0_combout\,
	combout => \FSM|busy~combout\);

-- Location: LABCELL_X51_Y4_N36
\FSM|done\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|done~combout\ = ( \FSM|current_state.E~q\ & ( (\FSM|Selector14~0_combout\) # (\FSM|done~combout\) ) ) # ( !\FSM|current_state.E~q\ & ( (\FSM|done~combout\ & !\FSM|Selector14~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100000000000011110000000000001111111111110000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_done~combout\,
	datad => \FSM|ALT_INV_Selector14~0_combout\,
	dataf => \FSM|ALT_INV_current_state.E~q\,
	combout => \FSM|done~combout\);

-- Location: MLABCELL_X52_Y4_N18
\RegC|upperOutputOfProduct[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegC|upperOutputOfProduct[0]~0_combout\ = ( \FSM|done~combout\ & ( \RegC|internal_d\(0) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \RegC|ALT_INV_internal_d\(0),
	dataf => \FSM|ALT_INV_done~combout\,
	combout => \RegC|upperOutputOfProduct[0]~0_combout\);

-- Location: MLABCELL_X52_Y4_N51
\RegC|upperOutputOfProduct[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegC|upperOutputOfProduct[1]~1_combout\ = ( \FSM|done~combout\ & ( \RegC|internal_d\(1) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \RegC|ALT_INV_internal_d\(1),
	dataf => \FSM|ALT_INV_done~combout\,
	combout => \RegC|upperOutputOfProduct[1]~1_combout\);

-- Location: MLABCELL_X52_Y4_N30
\RegC|upperOutputOfProduct[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegC|upperOutputOfProduct[2]~2_combout\ = ( \FSM|done~combout\ & ( \RegC|internal_d\(2) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \RegC|ALT_INV_internal_d\(2),
	dataf => \FSM|ALT_INV_done~combout\,
	combout => \RegC|upperOutputOfProduct[2]~2_combout\);

-- Location: LABCELL_X48_Y4_N51
\RegC|upperOutputOfProduct[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegC|upperOutputOfProduct[3]~3_combout\ = ( \RegC|internal_d\(3) & ( \FSM|done~combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_done~combout\,
	dataf => \RegC|ALT_INV_internal_d\(3),
	combout => \RegC|upperOutputOfProduct[3]~3_combout\);

-- Location: MLABCELL_X52_Y5_N54
\RegC|upperOutputOfProduct[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegC|upperOutputOfProduct[4]~4_combout\ = ( \RegC|internal_d\(4) & ( \FSM|done~combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_done~combout\,
	dataf => \RegC|ALT_INV_internal_d\(4),
	combout => \RegC|upperOutputOfProduct[4]~4_combout\);

-- Location: MLABCELL_X52_Y4_N45
\RegC|upperOutputOfProduct[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegC|upperOutputOfProduct[5]~5_combout\ = ( \FSM|done~combout\ & ( \RegC|internal_d\(5) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \RegC|ALT_INV_internal_d\(5),
	dataf => \FSM|ALT_INV_done~combout\,
	combout => \RegC|upperOutputOfProduct[5]~5_combout\);

-- Location: MLABCELL_X52_Y2_N27
\RegC|upperOutputOfProduct[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegC|upperOutputOfProduct[6]~6_combout\ = ( \RegC|internal_d\(6) & ( \FSM|done~combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_done~combout\,
	dataf => \RegC|ALT_INV_internal_d\(6),
	combout => \RegC|upperOutputOfProduct[6]~6_combout\);

-- Location: MLABCELL_X52_Y4_N54
\RegC|upperOutputOfProduct[7]~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \RegC|upperOutputOfProduct[7]~7_combout\ = ( \FSM|done~combout\ & ( \RegC|internal_d\(7) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \RegC|ALT_INV_internal_d\(7),
	dataf => \FSM|ALT_INV_done~combout\,
	combout => \RegC|upperOutputOfProduct[7]~7_combout\);

-- Location: LABCELL_X40_Y10_N3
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


