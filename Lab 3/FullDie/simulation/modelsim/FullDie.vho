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

-- DATE "11/17/2023 21:16:53"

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
	run : IN std_logic;
	rst : IN std_logic;
	clk : IN std_logic;
	dataIn : IN std_logic_vector(15 DOWNTO 0);
	outputBus : BUFFER std_logic_vector(15 DOWNTO 0);
	done : BUFFER std_logic
	);
END FullDie;

-- Design Ports Information
-- outputBus[0]	=>  Location: PIN_AA20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- outputBus[1]	=>  Location: PIN_V18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- outputBus[2]	=>  Location: PIN_AJ27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- outputBus[3]	=>  Location: PIN_Y19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- outputBus[4]	=>  Location: PIN_AG26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- outputBus[5]	=>  Location: PIN_Y21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- outputBus[6]	=>  Location: PIN_W19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- outputBus[7]	=>  Location: PIN_AH28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- outputBus[8]	=>  Location: PIN_W20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- outputBus[9]	=>  Location: PIN_AF26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- outputBus[10]	=>  Location: PIN_AD21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- outputBus[11]	=>  Location: PIN_AK27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- outputBus[12]	=>  Location: PIN_AK28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- outputBus[13]	=>  Location: PIN_AD20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- outputBus[14]	=>  Location: PIN_AK29,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- outputBus[15]	=>  Location: PIN_AJ29,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- done	=>  Location: PIN_AB21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dataIn[0]	=>  Location: PIN_AD25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dataIn[1]	=>  Location: PIN_W21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dataIn[2]	=>  Location: PIN_AC22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dataIn[3]	=>  Location: PIN_AD24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dataIn[4]	=>  Location: PIN_AD27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dataIn[5]	=>  Location: PIN_AB23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dataIn[6]	=>  Location: PIN_AH27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dataIn[7]	=>  Location: PIN_AE26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dataIn[8]	=>  Location: PIN_W22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dataIn[9]	=>  Location: PIN_AF25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dataIn[10]	=>  Location: PIN_AC23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dataIn[11]	=>  Location: PIN_AA25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dataIn[12]	=>  Location: PIN_AE23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dataIn[13]	=>  Location: PIN_AH25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dataIn[14]	=>  Location: PIN_AB22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dataIn[15]	=>  Location: PIN_AH29,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clk	=>  Location: PIN_Y27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rst	=>  Location: PIN_AC25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- run	=>  Location: PIN_AG27,	 I/O Standard: 2.5 V,	 Current Strength: Default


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
SIGNAL ww_run : std_logic;
SIGNAL ww_rst : std_logic;
SIGNAL ww_clk : std_logic;
SIGNAL ww_dataIn : std_logic_vector(15 DOWNTO 0);
SIGNAL ww_outputBus : std_logic_vector(15 DOWNTO 0);
SIGNAL ww_done : std_logic;
SIGNAL \~QUARTUS_CREATED_GND~I_combout\ : std_logic;
SIGNAL \clk~input_o\ : std_logic;
SIGNAL \clk~inputCLKENA0_outclk\ : std_logic;
SIGNAL \dataIn[7]~input_o\ : std_logic;
SIGNAL \run~input_o\ : std_logic;
SIGNAL \dataIn[6]~input_o\ : std_logic;
SIGNAL \FSM|current_state~12_combout\ : std_logic;
SIGNAL \rst~input_o\ : std_logic;
SIGNAL \FSM|current_state.C~q\ : std_logic;
SIGNAL \FSM|current_state~13_combout\ : std_logic;
SIGNAL \FSM|current_state.D~q\ : std_logic;
SIGNAL \FSM|WideOr1~combout\ : std_logic;
SIGNAL \FSM|Selector0~0_combout\ : std_logic;
SIGNAL \FSM|current_state.A~q\ : std_logic;
SIGNAL \FSM|current_state~14_combout\ : std_logic;
SIGNAL \FSM|current_state.B~q\ : std_logic;
SIGNAL \FSM|WideOr2~0_combout\ : std_logic;
SIGNAL \FSM|IRin~combout\ : std_logic;
SIGNAL \FSM|current_state~15_combout\ : std_logic;
SIGNAL \FSM|current_state.E~q\ : std_logic;
SIGNAL \FSM|current_state~17_combout\ : std_logic;
SIGNAL \FSM|current_state.G~q\ : std_logic;
SIGNAL \FSM|current_state~16_combout\ : std_logic;
SIGNAL \FSM|current_state.F~q\ : std_logic;
SIGNAL \FSM|enable~0_combout\ : std_logic;
SIGNAL \FSM|current_state.H~0_combout\ : std_logic;
SIGNAL \FSM|current_state.H~q\ : std_logic;
SIGNAL \dataIn[0]~input_o\ : std_logic;
SIGNAL \dataIn[1]~input_o\ : std_logic;
SIGNAL \FSM|Selector22~1_combout\ : std_logic;
SIGNAL \dataIn[4]~input_o\ : std_logic;
SIGNAL \dataIn[3]~input_o\ : std_logic;
SIGNAL \dataIn[5]~input_o\ : std_logic;
SIGNAL \IRegister|internal_d[5]~feeder_combout\ : std_logic;
SIGNAL \dataIn[2]~input_o\ : std_logic;
SIGNAL \FSM|Selector22~0_combout\ : std_logic;
SIGNAL \FSM|Selector21~1_combout\ : std_logic;
SIGNAL \FSM|Selector21~0_combout\ : std_logic;
SIGNAL \FSM|multiplexerSelect~0_combout\ : std_logic;
SIGNAL \FSM|Selector23~1_combout\ : std_logic;
SIGNAL \FSM|Selector23~0_combout\ : std_logic;
SIGNAL \multiplexer|Equal1~0_combout\ : std_logic;
SIGNAL \FSM|Selector20~1_combout\ : std_logic;
SIGNAL \FSM|Selector20~0_combout\ : std_logic;
SIGNAL \FSM|WideOr5~combout\ : std_logic;
SIGNAL \FSM|Selector4~0_combout\ : std_logic;
SIGNAL \FSM|Selector19~1_combout\ : std_logic;
SIGNAL \FSM|Selector17~0_combout\ : std_logic;
SIGNAL \FSM|Selector7~0_combout\ : std_logic;
SIGNAL \FSM|Selector16~1_combout\ : std_logic;
SIGNAL \FSM|Selector16~0_combout\ : std_logic;
SIGNAL \FSM|Selector19~0_combout\ : std_logic;
SIGNAL \FSM|Selector18~1_combout\ : std_logic;
SIGNAL \FSM|Selector18~0_combout\ : std_logic;
SIGNAL \multiplexer|Equal2~0_combout\ : std_logic;
SIGNAL \multiplexer|Selector15~0_combout\ : std_logic;
SIGNAL \FSM|Selector5~0_combout\ : std_logic;
SIGNAL \reg3|internal_d[0]~feeder_combout\ : std_logic;
SIGNAL \FSM|Selector6~0_combout\ : std_logic;
SIGNAL \multiplexer|Selector15~5_combout\ : std_logic;
SIGNAL \multiplexer|Selector15~4_combout\ : std_logic;
SIGNAL \FSM|Selector10~0_combout\ : std_logic;
SIGNAL \multiplexer|Equal0~0_combout\ : std_logic;
SIGNAL \multiplexer|Equal6~0_combout\ : std_logic;
SIGNAL \multiplexer|Equal0~1_combout\ : std_logic;
SIGNAL \FSM|Selector8~0_combout\ : std_logic;
SIGNAL \reg6|internal_d[0]~feeder_combout\ : std_logic;
SIGNAL \FSM|Selector9~0_combout\ : std_logic;
SIGNAL \FSM|ADDSUBselect~combout\ : std_logic;
SIGNAL \adder|Add0~66_cout\ : std_logic;
SIGNAL \adder|Add0~1_sumout\ : std_logic;
SIGNAL \multiplexer|Selector15~6_combout\ : std_logic;
SIGNAL \multiplexer|Selector15~3_combout\ : std_logic;
SIGNAL \multiplexer|Equal1~1_combout\ : std_logic;
SIGNAL \FSM|Selector3~0_combout\ : std_logic;
SIGNAL \multiplexer|Selector15~2_combout\ : std_logic;
SIGNAL \multiplexer|Equal8~0_combout\ : std_logic;
SIGNAL \multiplexer|Selector15~1_combout\ : std_logic;
SIGNAL \multiplexer|Equal3~0_combout\ : std_logic;
SIGNAL \multiplexer|Equal4~0_combout\ : std_logic;
SIGNAL \multiplexer|Selector14~5_combout\ : std_logic;
SIGNAL \reg7|internal_d[1]~feeder_combout\ : std_logic;
SIGNAL \multiplexer|Equal7~0_combout\ : std_logic;
SIGNAL \multiplexer|Selector14~1_combout\ : std_logic;
SIGNAL \multiplexer|Selector14~3_combout\ : std_logic;
SIGNAL \multiplexer|Selector14~2_combout\ : std_logic;
SIGNAL \adder|Add0~2\ : std_logic;
SIGNAL \adder|Add0~5_sumout\ : std_logic;
SIGNAL \multiplexer|Equal9~0_combout\ : std_logic;
SIGNAL \multiplexer|Selector14~0_combout\ : std_logic;
SIGNAL \multiplexer|Selector14~4_combout\ : std_logic;
SIGNAL \multiplexer|Selector14~6_combout\ : std_logic;
SIGNAL \reg3|internal_d[2]~feeder_combout\ : std_logic;
SIGNAL \multiplexer|Selector13~5_combout\ : std_logic;
SIGNAL \multiplexer|Selector13~3_combout\ : std_logic;
SIGNAL \multiplexer|Selector13~1_combout\ : std_logic;
SIGNAL \multiplexer|Selector13~2_combout\ : std_logic;
SIGNAL \adder|Add0~6\ : std_logic;
SIGNAL \adder|Add0~9_sumout\ : std_logic;
SIGNAL \multiplexer|Selector13~0_combout\ : std_logic;
SIGNAL \multiplexer|Selector13~4_combout\ : std_logic;
SIGNAL \reg7|internal_d[2]~feeder_combout\ : std_logic;
SIGNAL \multiplexer|Selector13~6_combout\ : std_logic;
SIGNAL \multiplexer|Selector12~3_combout\ : std_logic;
SIGNAL \multiplexer|Selector12~1_combout\ : std_logic;
SIGNAL \multiplexer|Selector12~2_combout\ : std_logic;
SIGNAL \regA|internal_d[3]~feeder_combout\ : std_logic;
SIGNAL \adder|Add0~10\ : std_logic;
SIGNAL \adder|Add0~13_sumout\ : std_logic;
SIGNAL \multiplexer|Selector12~0_combout\ : std_logic;
SIGNAL \multiplexer|Selector12~4_combout\ : std_logic;
SIGNAL \reg3|internal_d[3]~feeder_combout\ : std_logic;
SIGNAL \multiplexer|Selector12~5_combout\ : std_logic;
SIGNAL \reg7|internal_d[3]~feeder_combout\ : std_logic;
SIGNAL \multiplexer|Selector12~6_combout\ : std_logic;
SIGNAL \multiplexer|Selector11~5_combout\ : std_logic;
SIGNAL \multiplexer|Selector11~3_combout\ : std_logic;
SIGNAL \multiplexer|Selector11~2_combout\ : std_logic;
SIGNAL \multiplexer|Selector11~1_combout\ : std_logic;
SIGNAL \adder|Add0~14\ : std_logic;
SIGNAL \adder|Add0~17_sumout\ : std_logic;
SIGNAL \multiplexer|Selector11~0_combout\ : std_logic;
SIGNAL \multiplexer|Selector11~4_combout\ : std_logic;
SIGNAL \multiplexer|Selector11~6_combout\ : std_logic;
SIGNAL \multiplexer|Selector10~2_combout\ : std_logic;
SIGNAL \reg4|internal_d[5]~feeder_combout\ : std_logic;
SIGNAL \multiplexer|Selector10~3_combout\ : std_logic;
SIGNAL \reg6|internal_d[5]~feeder_combout\ : std_logic;
SIGNAL \multiplexer|Selector10~1_combout\ : std_logic;
SIGNAL \adder|Add0~18\ : std_logic;
SIGNAL \adder|Add0~21_sumout\ : std_logic;
SIGNAL \multiplexer|Selector10~0_combout\ : std_logic;
SIGNAL \multiplexer|Selector10~4_combout\ : std_logic;
SIGNAL \reg3|internal_d[5]~feeder_combout\ : std_logic;
SIGNAL \multiplexer|Selector10~5_combout\ : std_logic;
SIGNAL \multiplexer|Selector10~6_combout\ : std_logic;
SIGNAL \multiplexer|Selector9~1_combout\ : std_logic;
SIGNAL \reg4|internal_d[6]~feeder_combout\ : std_logic;
SIGNAL \multiplexer|Selector9~3_combout\ : std_logic;
SIGNAL \multiplexer|Selector9~2_combout\ : std_logic;
SIGNAL \adder|Add0~22\ : std_logic;
SIGNAL \adder|Add0~25_sumout\ : std_logic;
SIGNAL \multiplexer|Selector9~0_combout\ : std_logic;
SIGNAL \multiplexer|Selector9~4_combout\ : std_logic;
SIGNAL \reg3|internal_d[6]~feeder_combout\ : std_logic;
SIGNAL \multiplexer|Selector9~5_combout\ : std_logic;
SIGNAL \multiplexer|Selector9~6_combout\ : std_logic;
SIGNAL \multiplexer|Selector8~3_combout\ : std_logic;
SIGNAL \multiplexer|Selector8~1_combout\ : std_logic;
SIGNAL \multiplexer|Selector8~2_combout\ : std_logic;
SIGNAL \adder|Add0~26\ : std_logic;
SIGNAL \adder|Add0~29_sumout\ : std_logic;
SIGNAL \multiplexer|Selector8~0_combout\ : std_logic;
SIGNAL \multiplexer|Selector8~4_combout\ : std_logic;
SIGNAL \reg3|internal_d[7]~feeder_combout\ : std_logic;
SIGNAL \multiplexer|Selector8~5_combout\ : std_logic;
SIGNAL \multiplexer|Selector8~6_combout\ : std_logic;
SIGNAL \regA|internal_d[8]~feeder_combout\ : std_logic;
SIGNAL \adder|Add0~30\ : std_logic;
SIGNAL \adder|Add0~33_sumout\ : std_logic;
SIGNAL \multiplexer|Selector7~0_combout\ : std_logic;
SIGNAL \multiplexer|Selector7~2_combout\ : std_logic;
SIGNAL \dataIn[8]~input_o\ : std_logic;
SIGNAL \reg4|internal_d[8]~feeder_combout\ : std_logic;
SIGNAL \reg1|internal_d[8]~feeder_combout\ : std_logic;
SIGNAL \multiplexer|Selector7~3_combout\ : std_logic;
SIGNAL \multiplexer|Selector7~1_combout\ : std_logic;
SIGNAL \multiplexer|Selector7~4_combout\ : std_logic;
SIGNAL \multiplexer|Selector7~5_combout\ : std_logic;
SIGNAL \multiplexer|Selector7~6_combout\ : std_logic;
SIGNAL \reg7|internal_d[9]~feeder_combout\ : std_logic;
SIGNAL \multiplexer|Selector6~3_combout\ : std_logic;
SIGNAL \multiplexer|Selector6~1_combout\ : std_logic;
SIGNAL \regA|internal_d[9]~feeder_combout\ : std_logic;
SIGNAL \adder|Add0~34\ : std_logic;
SIGNAL \adder|Add0~37_sumout\ : std_logic;
SIGNAL \multiplexer|Selector6~0_combout\ : std_logic;
SIGNAL \dataIn[9]~input_o\ : std_logic;
SIGNAL \multiplexer|Selector6~2_combout\ : std_logic;
SIGNAL \multiplexer|Selector6~4_combout\ : std_logic;
SIGNAL \reg3|internal_d[9]~feeder_combout\ : std_logic;
SIGNAL \multiplexer|Selector6~5_combout\ : std_logic;
SIGNAL \multiplexer|Selector6~6_combout\ : std_logic;
SIGNAL \multiplexer|Selector5~5_combout\ : std_logic;
SIGNAL \multiplexer|Selector5~2_combout\ : std_logic;
SIGNAL \adder|Add0~38\ : std_logic;
SIGNAL \adder|Add0~41_sumout\ : std_logic;
SIGNAL \multiplexer|Selector5~0_combout\ : std_logic;
SIGNAL \dataIn[10]~input_o\ : std_logic;
SIGNAL \multiplexer|Selector5~3_combout\ : std_logic;
SIGNAL \multiplexer|Selector5~1_combout\ : std_logic;
SIGNAL \multiplexer|Selector5~4_combout\ : std_logic;
SIGNAL \multiplexer|Selector5~6_combout\ : std_logic;
SIGNAL \reg3|internal_d[11]~feeder_combout\ : std_logic;
SIGNAL \multiplexer|Selector4~5_combout\ : std_logic;
SIGNAL \multiplexer|Selector4~2_combout\ : std_logic;
SIGNAL \multiplexer|Selector4~1_combout\ : std_logic;
SIGNAL \multiplexer|Selector4~3_combout\ : std_logic;
SIGNAL \dataIn[11]~input_o\ : std_logic;
SIGNAL \regA|internal_d[11]~feeder_combout\ : std_logic;
SIGNAL \adder|Add0~42\ : std_logic;
SIGNAL \adder|Add0~45_sumout\ : std_logic;
SIGNAL \multiplexer|Selector4~0_combout\ : std_logic;
SIGNAL \multiplexer|Selector4~4_combout\ : std_logic;
SIGNAL \reg7|internal_d[11]~feeder_combout\ : std_logic;
SIGNAL \multiplexer|Selector4~6_combout\ : std_logic;
SIGNAL \reg3|internal_d[12]~feeder_combout\ : std_logic;
SIGNAL \multiplexer|Selector3~5_combout\ : std_logic;
SIGNAL \multiplexer|Selector3~3_combout\ : std_logic;
SIGNAL \reg0|internal_d[12]~feeder_combout\ : std_logic;
SIGNAL \multiplexer|Selector3~2_combout\ : std_logic;
SIGNAL \dataIn[12]~input_o\ : std_logic;
SIGNAL \reg6|internal_d[12]~feeder_combout\ : std_logic;
SIGNAL \multiplexer|Selector3~1_combout\ : std_logic;
SIGNAL \regA|internal_d[12]~feeder_combout\ : std_logic;
SIGNAL \adder|Add0~46\ : std_logic;
SIGNAL \adder|Add0~49_sumout\ : std_logic;
SIGNAL \multiplexer|Selector3~0_combout\ : std_logic;
SIGNAL \multiplexer|Selector3~4_combout\ : std_logic;
SIGNAL \multiplexer|Selector3~6_combout\ : std_logic;
SIGNAL \reg3|internal_d[13]~feeder_combout\ : std_logic;
SIGNAL \multiplexer|Selector2~5_combout\ : std_logic;
SIGNAL \multiplexer|Selector2~2_combout\ : std_logic;
SIGNAL \multiplexer|Selector2~3_combout\ : std_logic;
SIGNAL \dataIn[13]~input_o\ : std_logic;
SIGNAL \reg6|internal_d[13]~feeder_combout\ : std_logic;
SIGNAL \multiplexer|Selector2~1_combout\ : std_logic;
SIGNAL \adder|Add0~50\ : std_logic;
SIGNAL \adder|Add0~53_sumout\ : std_logic;
SIGNAL \multiplexer|Selector2~0_combout\ : std_logic;
SIGNAL \multiplexer|Selector2~4_combout\ : std_logic;
SIGNAL \multiplexer|Selector2~6_combout\ : std_logic;
SIGNAL \multiplexer|Selector1~2_combout\ : std_logic;
SIGNAL \regA|internal_d[14]~feeder_combout\ : std_logic;
SIGNAL \adder|Add0~54\ : std_logic;
SIGNAL \adder|Add0~57_sumout\ : std_logic;
SIGNAL \multiplexer|Selector1~0_combout\ : std_logic;
SIGNAL \multiplexer|Selector1~3_combout\ : std_logic;
SIGNAL \dataIn[14]~input_o\ : std_logic;
SIGNAL \multiplexer|Selector1~1_combout\ : std_logic;
SIGNAL \multiplexer|Selector1~4_combout\ : std_logic;
SIGNAL \reg3|internal_d[14]~feeder_combout\ : std_logic;
SIGNAL \multiplexer|Selector1~5_combout\ : std_logic;
SIGNAL \reg7|internal_d[14]~feeder_combout\ : std_logic;
SIGNAL \multiplexer|Selector1~6_combout\ : std_logic;
SIGNAL \reg3|internal_d[15]~feeder_combout\ : std_logic;
SIGNAL \multiplexer|Selector0~5_combout\ : std_logic;
SIGNAL \multiplexer|Selector0~2_combout\ : std_logic;
SIGNAL \multiplexer|Selector0~1_combout\ : std_logic;
SIGNAL \multiplexer|Selector0~3_combout\ : std_logic;
SIGNAL \dataIn[15]~input_o\ : std_logic;
SIGNAL \regA|internal_d[15]~feeder_combout\ : std_logic;
SIGNAL \adder|Add0~58\ : std_logic;
SIGNAL \adder|Add0~61_sumout\ : std_logic;
SIGNAL \multiplexer|Selector0~0_combout\ : std_logic;
SIGNAL \multiplexer|Selector0~4_combout\ : std_logic;
SIGNAL \multiplexer|Selector0~6_combout\ : std_logic;
SIGNAL \reg7|internal_d\ : std_logic_vector(15 DOWNTO 0);
SIGNAL \FSM|RegY\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \reg5|internal_d\ : std_logic_vector(15 DOWNTO 0);
SIGNAL \reg1|internal_d\ : std_logic_vector(15 DOWNTO 0);
SIGNAL \regG|internal_d\ : std_logic_vector(15 DOWNTO 0);
SIGNAL \reg6|internal_d\ : std_logic_vector(15 DOWNTO 0);
SIGNAL \reg0|internal_d\ : std_logic_vector(15 DOWNTO 0);
SIGNAL \reg4|internal_d\ : std_logic_vector(15 DOWNTO 0);
SIGNAL \reg3|internal_d\ : std_logic_vector(15 DOWNTO 0);
SIGNAL \reg2|internal_d\ : std_logic_vector(15 DOWNTO 0);
SIGNAL \IRegister|internal_d\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \regA|internal_d\ : std_logic_vector(15 DOWNTO 0);
SIGNAL \FSM|multiplexerSelect\ : std_logic_vector(9 DOWNTO 0);
SIGNAL \FSM|enable\ : std_logic_vector(9 DOWNTO 0);
SIGNAL \FSM|RegX\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \multiplexer|ALT_INV_Selector9~2_combout\ : std_logic;
SIGNAL \reg0|ALT_INV_internal_d\ : std_logic_vector(15 DOWNTO 0);
SIGNAL \multiplexer|ALT_INV_Selector9~1_combout\ : std_logic;
SIGNAL \reg6|ALT_INV_internal_d\ : std_logic_vector(15 DOWNTO 0);
SIGNAL \multiplexer|ALT_INV_Selector9~0_combout\ : std_logic;
SIGNAL \regG|ALT_INV_internal_d\ : std_logic_vector(15 DOWNTO 0);
SIGNAL \reg5|ALT_INV_internal_d\ : std_logic_vector(15 DOWNTO 0);
SIGNAL \reg7|ALT_INV_internal_d\ : std_logic_vector(15 DOWNTO 0);
SIGNAL \multiplexer|ALT_INV_Selector10~6_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector10~5_combout\ : std_logic;
SIGNAL \reg2|ALT_INV_internal_d\ : std_logic_vector(15 DOWNTO 0);
SIGNAL \reg3|ALT_INV_internal_d\ : std_logic_vector(15 DOWNTO 0);
SIGNAL \multiplexer|ALT_INV_Selector10~4_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector10~3_combout\ : std_logic;
SIGNAL \reg1|ALT_INV_internal_d\ : std_logic_vector(15 DOWNTO 0);
SIGNAL \reg4|ALT_INV_internal_d\ : std_logic_vector(15 DOWNTO 0);
SIGNAL \multiplexer|ALT_INV_Selector10~2_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector10~1_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector10~0_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector11~6_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector11~5_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector11~4_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector11~3_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector11~2_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector11~1_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector11~0_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector12~6_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector12~5_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector12~4_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector12~3_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector12~2_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector12~1_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector12~0_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector13~6_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector13~5_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector13~4_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector13~3_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector13~2_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector13~1_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector13~0_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector14~6_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector14~5_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector14~4_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector14~3_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector14~2_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector14~1_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector14~0_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector15~1_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Equal3~0_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Equal4~0_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector15~0_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Equal2~0_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Equal0~1_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Equal1~1_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Equal1~0_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Equal7~0_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Equal9~0_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Equal6~0_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Equal8~0_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Equal0~0_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector15~6_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector1~1_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector1~0_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector2~6_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector2~5_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector2~4_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector2~3_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector2~2_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector2~1_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector2~0_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector3~6_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector3~5_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector3~4_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector3~3_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector3~2_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector3~1_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector3~0_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector4~6_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector4~5_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector4~4_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector4~3_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector4~2_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector4~1_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector4~0_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector5~6_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector5~5_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector5~4_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector5~3_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector5~2_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector5~1_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector5~0_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector6~6_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector6~5_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector6~4_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector6~3_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector6~2_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector6~1_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector6~0_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector7~6_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector7~5_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector7~4_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector7~3_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector7~2_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector7~1_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector7~0_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector8~6_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector8~5_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector8~4_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector8~3_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector8~2_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector8~1_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector8~0_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector9~6_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector9~5_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector9~4_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector9~3_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_enable\ : std_logic_vector(9 DOWNTO 0);
SIGNAL \FSM|ALT_INV_RegY\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \FSM|ALT_INV_RegX\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \FSM|ALT_INV_multiplexerSelect\ : std_logic_vector(9 DOWNTO 0);
SIGNAL \multiplexer|ALT_INV_Selector15~5_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector15~4_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector15~3_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector19~1_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector18~1_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector23~1_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector21~1_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector22~1_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector20~1_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector16~1_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector15~2_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_WideOr2~0_combout\ : std_logic;
SIGNAL \regA|ALT_INV_internal_d\ : std_logic_vector(15 DOWNTO 0);
SIGNAL \FSM|ALT_INV_Selector5~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector6~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector4~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector7~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector3~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector9~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector8~0_combout\ : std_logic;
SIGNAL \IRegister|ALT_INV_internal_d\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \FSM|ALT_INV_Selector10~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_WideOr5~combout\ : std_logic;
SIGNAL \FSM|ALT_INV_enable~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_current_state.G~q\ : std_logic;
SIGNAL \FSM|ALT_INV_current_state.F~q\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector20~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector17~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector19~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector18~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector16~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_multiplexerSelect~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector23~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector21~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_Selector22~0_combout\ : std_logic;
SIGNAL \FSM|ALT_INV_current_state.A~q\ : std_logic;
SIGNAL \FSM|ALT_INV_current_state.E~q\ : std_logic;
SIGNAL \FSM|ALT_INV_current_state.B~q\ : std_logic;
SIGNAL \FSM|ALT_INV_WideOr1~combout\ : std_logic;
SIGNAL \FSM|ALT_INV_current_state.H~q\ : std_logic;
SIGNAL \FSM|ALT_INV_current_state.D~q\ : std_logic;
SIGNAL \FSM|ALT_INV_current_state.C~q\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector0~6_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector0~5_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector0~4_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector0~3_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector0~2_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector0~1_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector0~0_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector1~6_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector1~5_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector1~4_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector1~3_combout\ : std_logic;
SIGNAL \multiplexer|ALT_INV_Selector1~2_combout\ : std_logic;
SIGNAL \ALT_INV_run~input_o\ : std_logic;
SIGNAL \ALT_INV_rst~input_o\ : std_logic;
SIGNAL \ALT_INV_dataIn[15]~input_o\ : std_logic;
SIGNAL \ALT_INV_dataIn[14]~input_o\ : std_logic;
SIGNAL \ALT_INV_dataIn[13]~input_o\ : std_logic;
SIGNAL \ALT_INV_dataIn[12]~input_o\ : std_logic;
SIGNAL \ALT_INV_dataIn[11]~input_o\ : std_logic;
SIGNAL \ALT_INV_dataIn[10]~input_o\ : std_logic;
SIGNAL \ALT_INV_dataIn[9]~input_o\ : std_logic;
SIGNAL \ALT_INV_dataIn[8]~input_o\ : std_logic;
SIGNAL \ALT_INV_dataIn[7]~input_o\ : std_logic;
SIGNAL \ALT_INV_dataIn[6]~input_o\ : std_logic;
SIGNAL \ALT_INV_dataIn[5]~input_o\ : std_logic;
SIGNAL \ALT_INV_dataIn[4]~input_o\ : std_logic;
SIGNAL \ALT_INV_dataIn[3]~input_o\ : std_logic;
SIGNAL \ALT_INV_dataIn[2]~input_o\ : std_logic;
SIGNAL \ALT_INV_dataIn[1]~input_o\ : std_logic;
SIGNAL \ALT_INV_dataIn[0]~input_o\ : std_logic;
SIGNAL \FSM|ALT_INV_IRin~combout\ : std_logic;
SIGNAL \FSM|ALT_INV_ADDSUBselect~combout\ : std_logic;

BEGIN

ww_run <= run;
ww_rst <= rst;
ww_clk <= clk;
ww_dataIn <= dataIn;
outputBus <= ww_outputBus;
done <= ww_done;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;
\multiplexer|ALT_INV_Selector9~2_combout\ <= NOT \multiplexer|Selector9~2_combout\;
\reg0|ALT_INV_internal_d\(6) <= NOT \reg0|internal_d\(6);
\multiplexer|ALT_INV_Selector9~1_combout\ <= NOT \multiplexer|Selector9~1_combout\;
\reg6|ALT_INV_internal_d\(6) <= NOT \reg6|internal_d\(6);
\multiplexer|ALT_INV_Selector9~0_combout\ <= NOT \multiplexer|Selector9~0_combout\;
\regG|ALT_INV_internal_d\(6) <= NOT \regG|internal_d\(6);
\reg5|ALT_INV_internal_d\(6) <= NOT \reg5|internal_d\(6);
\reg7|ALT_INV_internal_d\(6) <= NOT \reg7|internal_d\(6);
\multiplexer|ALT_INV_Selector10~6_combout\ <= NOT \multiplexer|Selector10~6_combout\;
\multiplexer|ALT_INV_Selector10~5_combout\ <= NOT \multiplexer|Selector10~5_combout\;
\reg2|ALT_INV_internal_d\(5) <= NOT \reg2|internal_d\(5);
\reg3|ALT_INV_internal_d\(5) <= NOT \reg3|internal_d\(5);
\multiplexer|ALT_INV_Selector10~4_combout\ <= NOT \multiplexer|Selector10~4_combout\;
\multiplexer|ALT_INV_Selector10~3_combout\ <= NOT \multiplexer|Selector10~3_combout\;
\reg1|ALT_INV_internal_d\(5) <= NOT \reg1|internal_d\(5);
\reg4|ALT_INV_internal_d\(5) <= NOT \reg4|internal_d\(5);
\multiplexer|ALT_INV_Selector10~2_combout\ <= NOT \multiplexer|Selector10~2_combout\;
\reg0|ALT_INV_internal_d\(5) <= NOT \reg0|internal_d\(5);
\multiplexer|ALT_INV_Selector10~1_combout\ <= NOT \multiplexer|Selector10~1_combout\;
\reg6|ALT_INV_internal_d\(5) <= NOT \reg6|internal_d\(5);
\multiplexer|ALT_INV_Selector10~0_combout\ <= NOT \multiplexer|Selector10~0_combout\;
\regG|ALT_INV_internal_d\(5) <= NOT \regG|internal_d\(5);
\reg5|ALT_INV_internal_d\(5) <= NOT \reg5|internal_d\(5);
\reg7|ALT_INV_internal_d\(5) <= NOT \reg7|internal_d\(5);
\multiplexer|ALT_INV_Selector11~6_combout\ <= NOT \multiplexer|Selector11~6_combout\;
\multiplexer|ALT_INV_Selector11~5_combout\ <= NOT \multiplexer|Selector11~5_combout\;
\reg2|ALT_INV_internal_d\(4) <= NOT \reg2|internal_d\(4);
\reg3|ALT_INV_internal_d\(4) <= NOT \reg3|internal_d\(4);
\multiplexer|ALT_INV_Selector11~4_combout\ <= NOT \multiplexer|Selector11~4_combout\;
\multiplexer|ALT_INV_Selector11~3_combout\ <= NOT \multiplexer|Selector11~3_combout\;
\reg1|ALT_INV_internal_d\(4) <= NOT \reg1|internal_d\(4);
\reg4|ALT_INV_internal_d\(4) <= NOT \reg4|internal_d\(4);
\multiplexer|ALT_INV_Selector11~2_combout\ <= NOT \multiplexer|Selector11~2_combout\;
\reg0|ALT_INV_internal_d\(4) <= NOT \reg0|internal_d\(4);
\multiplexer|ALT_INV_Selector11~1_combout\ <= NOT \multiplexer|Selector11~1_combout\;
\reg6|ALT_INV_internal_d\(4) <= NOT \reg6|internal_d\(4);
\multiplexer|ALT_INV_Selector11~0_combout\ <= NOT \multiplexer|Selector11~0_combout\;
\regG|ALT_INV_internal_d\(4) <= NOT \regG|internal_d\(4);
\reg5|ALT_INV_internal_d\(4) <= NOT \reg5|internal_d\(4);
\reg7|ALT_INV_internal_d\(4) <= NOT \reg7|internal_d\(4);
\multiplexer|ALT_INV_Selector12~6_combout\ <= NOT \multiplexer|Selector12~6_combout\;
\multiplexer|ALT_INV_Selector12~5_combout\ <= NOT \multiplexer|Selector12~5_combout\;
\reg2|ALT_INV_internal_d\(3) <= NOT \reg2|internal_d\(3);
\reg3|ALT_INV_internal_d\(3) <= NOT \reg3|internal_d\(3);
\multiplexer|ALT_INV_Selector12~4_combout\ <= NOT \multiplexer|Selector12~4_combout\;
\multiplexer|ALT_INV_Selector12~3_combout\ <= NOT \multiplexer|Selector12~3_combout\;
\reg1|ALT_INV_internal_d\(3) <= NOT \reg1|internal_d\(3);
\reg4|ALT_INV_internal_d\(3) <= NOT \reg4|internal_d\(3);
\multiplexer|ALT_INV_Selector12~2_combout\ <= NOT \multiplexer|Selector12~2_combout\;
\reg0|ALT_INV_internal_d\(3) <= NOT \reg0|internal_d\(3);
\multiplexer|ALT_INV_Selector12~1_combout\ <= NOT \multiplexer|Selector12~1_combout\;
\reg6|ALT_INV_internal_d\(3) <= NOT \reg6|internal_d\(3);
\multiplexer|ALT_INV_Selector12~0_combout\ <= NOT \multiplexer|Selector12~0_combout\;
\regG|ALT_INV_internal_d\(3) <= NOT \regG|internal_d\(3);
\reg5|ALT_INV_internal_d\(3) <= NOT \reg5|internal_d\(3);
\reg7|ALT_INV_internal_d\(3) <= NOT \reg7|internal_d\(3);
\multiplexer|ALT_INV_Selector13~6_combout\ <= NOT \multiplexer|Selector13~6_combout\;
\multiplexer|ALT_INV_Selector13~5_combout\ <= NOT \multiplexer|Selector13~5_combout\;
\reg2|ALT_INV_internal_d\(2) <= NOT \reg2|internal_d\(2);
\reg3|ALT_INV_internal_d\(2) <= NOT \reg3|internal_d\(2);
\multiplexer|ALT_INV_Selector13~4_combout\ <= NOT \multiplexer|Selector13~4_combout\;
\multiplexer|ALT_INV_Selector13~3_combout\ <= NOT \multiplexer|Selector13~3_combout\;
\reg1|ALT_INV_internal_d\(2) <= NOT \reg1|internal_d\(2);
\reg4|ALT_INV_internal_d\(2) <= NOT \reg4|internal_d\(2);
\multiplexer|ALT_INV_Selector13~2_combout\ <= NOT \multiplexer|Selector13~2_combout\;
\reg0|ALT_INV_internal_d\(2) <= NOT \reg0|internal_d\(2);
\multiplexer|ALT_INV_Selector13~1_combout\ <= NOT \multiplexer|Selector13~1_combout\;
\reg6|ALT_INV_internal_d\(2) <= NOT \reg6|internal_d\(2);
\multiplexer|ALT_INV_Selector13~0_combout\ <= NOT \multiplexer|Selector13~0_combout\;
\regG|ALT_INV_internal_d\(2) <= NOT \regG|internal_d\(2);
\reg5|ALT_INV_internal_d\(2) <= NOT \reg5|internal_d\(2);
\reg7|ALT_INV_internal_d\(2) <= NOT \reg7|internal_d\(2);
\multiplexer|ALT_INV_Selector14~6_combout\ <= NOT \multiplexer|Selector14~6_combout\;
\multiplexer|ALT_INV_Selector14~5_combout\ <= NOT \multiplexer|Selector14~5_combout\;
\reg2|ALT_INV_internal_d\(1) <= NOT \reg2|internal_d\(1);
\reg3|ALT_INV_internal_d\(1) <= NOT \reg3|internal_d\(1);
\multiplexer|ALT_INV_Selector14~4_combout\ <= NOT \multiplexer|Selector14~4_combout\;
\multiplexer|ALT_INV_Selector14~3_combout\ <= NOT \multiplexer|Selector14~3_combout\;
\reg1|ALT_INV_internal_d\(1) <= NOT \reg1|internal_d\(1);
\reg4|ALT_INV_internal_d\(1) <= NOT \reg4|internal_d\(1);
\multiplexer|ALT_INV_Selector14~2_combout\ <= NOT \multiplexer|Selector14~2_combout\;
\reg0|ALT_INV_internal_d\(1) <= NOT \reg0|internal_d\(1);
\multiplexer|ALT_INV_Selector14~1_combout\ <= NOT \multiplexer|Selector14~1_combout\;
\reg6|ALT_INV_internal_d\(1) <= NOT \reg6|internal_d\(1);
\multiplexer|ALT_INV_Selector14~0_combout\ <= NOT \multiplexer|Selector14~0_combout\;
\regG|ALT_INV_internal_d\(1) <= NOT \regG|internal_d\(1);
\reg5|ALT_INV_internal_d\(1) <= NOT \reg5|internal_d\(1);
\reg7|ALT_INV_internal_d\(1) <= NOT \reg7|internal_d\(1);
\multiplexer|ALT_INV_Selector15~1_combout\ <= NOT \multiplexer|Selector15~1_combout\;
\multiplexer|ALT_INV_Equal3~0_combout\ <= NOT \multiplexer|Equal3~0_combout\;
\reg2|ALT_INV_internal_d\(0) <= NOT \reg2|internal_d\(0);
\multiplexer|ALT_INV_Equal4~0_combout\ <= NOT \multiplexer|Equal4~0_combout\;
\reg3|ALT_INV_internal_d\(0) <= NOT \reg3|internal_d\(0);
\multiplexer|ALT_INV_Selector15~0_combout\ <= NOT \multiplexer|Selector15~0_combout\;
\reg1|ALT_INV_internal_d\(0) <= NOT \reg1|internal_d\(0);
\reg4|ALT_INV_internal_d\(0) <= NOT \reg4|internal_d\(0);
\multiplexer|ALT_INV_Equal2~0_combout\ <= NOT \multiplexer|Equal2~0_combout\;
\multiplexer|ALT_INV_Equal0~1_combout\ <= NOT \multiplexer|Equal0~1_combout\;
\multiplexer|ALT_INV_Equal1~1_combout\ <= NOT \multiplexer|Equal1~1_combout\;
\reg0|ALT_INV_internal_d\(0) <= NOT \reg0|internal_d\(0);
\multiplexer|ALT_INV_Equal1~0_combout\ <= NOT \multiplexer|Equal1~0_combout\;
\multiplexer|ALT_INV_Equal7~0_combout\ <= NOT \multiplexer|Equal7~0_combout\;
\reg6|ALT_INV_internal_d\(0) <= NOT \reg6|internal_d\(0);
\multiplexer|ALT_INV_Equal9~0_combout\ <= NOT \multiplexer|Equal9~0_combout\;
\regG|ALT_INV_internal_d\(0) <= NOT \regG|internal_d\(0);
\multiplexer|ALT_INV_Equal6~0_combout\ <= NOT \multiplexer|Equal6~0_combout\;
\reg5|ALT_INV_internal_d\(0) <= NOT \reg5|internal_d\(0);
\multiplexer|ALT_INV_Equal8~0_combout\ <= NOT \multiplexer|Equal8~0_combout\;
\multiplexer|ALT_INV_Equal0~0_combout\ <= NOT \multiplexer|Equal0~0_combout\;
\reg7|ALT_INV_internal_d\(0) <= NOT \reg7|internal_d\(0);
\multiplexer|ALT_INV_Selector15~6_combout\ <= NOT \multiplexer|Selector15~6_combout\;
\reg0|ALT_INV_internal_d\(14) <= NOT \reg0|internal_d\(14);
\multiplexer|ALT_INV_Selector1~1_combout\ <= NOT \multiplexer|Selector1~1_combout\;
\reg6|ALT_INV_internal_d\(14) <= NOT \reg6|internal_d\(14);
\multiplexer|ALT_INV_Selector1~0_combout\ <= NOT \multiplexer|Selector1~0_combout\;
\regG|ALT_INV_internal_d\(14) <= NOT \regG|internal_d\(14);
\reg5|ALT_INV_internal_d\(14) <= NOT \reg5|internal_d\(14);
\reg7|ALT_INV_internal_d\(14) <= NOT \reg7|internal_d\(14);
\multiplexer|ALT_INV_Selector2~6_combout\ <= NOT \multiplexer|Selector2~6_combout\;
\multiplexer|ALT_INV_Selector2~5_combout\ <= NOT \multiplexer|Selector2~5_combout\;
\reg2|ALT_INV_internal_d\(13) <= NOT \reg2|internal_d\(13);
\reg3|ALT_INV_internal_d\(13) <= NOT \reg3|internal_d\(13);
\multiplexer|ALT_INV_Selector2~4_combout\ <= NOT \multiplexer|Selector2~4_combout\;
\multiplexer|ALT_INV_Selector2~3_combout\ <= NOT \multiplexer|Selector2~3_combout\;
\reg1|ALT_INV_internal_d\(13) <= NOT \reg1|internal_d\(13);
\reg4|ALT_INV_internal_d\(13) <= NOT \reg4|internal_d\(13);
\multiplexer|ALT_INV_Selector2~2_combout\ <= NOT \multiplexer|Selector2~2_combout\;
\reg0|ALT_INV_internal_d\(13) <= NOT \reg0|internal_d\(13);
\multiplexer|ALT_INV_Selector2~1_combout\ <= NOT \multiplexer|Selector2~1_combout\;
\reg6|ALT_INV_internal_d\(13) <= NOT \reg6|internal_d\(13);
\multiplexer|ALT_INV_Selector2~0_combout\ <= NOT \multiplexer|Selector2~0_combout\;
\regG|ALT_INV_internal_d\(13) <= NOT \regG|internal_d\(13);
\reg5|ALT_INV_internal_d\(13) <= NOT \reg5|internal_d\(13);
\reg7|ALT_INV_internal_d\(13) <= NOT \reg7|internal_d\(13);
\multiplexer|ALT_INV_Selector3~6_combout\ <= NOT \multiplexer|Selector3~6_combout\;
\multiplexer|ALT_INV_Selector3~5_combout\ <= NOT \multiplexer|Selector3~5_combout\;
\reg2|ALT_INV_internal_d\(12) <= NOT \reg2|internal_d\(12);
\reg3|ALT_INV_internal_d\(12) <= NOT \reg3|internal_d\(12);
\multiplexer|ALT_INV_Selector3~4_combout\ <= NOT \multiplexer|Selector3~4_combout\;
\multiplexer|ALT_INV_Selector3~3_combout\ <= NOT \multiplexer|Selector3~3_combout\;
\reg1|ALT_INV_internal_d\(12) <= NOT \reg1|internal_d\(12);
\reg4|ALT_INV_internal_d\(12) <= NOT \reg4|internal_d\(12);
\multiplexer|ALT_INV_Selector3~2_combout\ <= NOT \multiplexer|Selector3~2_combout\;
\reg0|ALT_INV_internal_d\(12) <= NOT \reg0|internal_d\(12);
\multiplexer|ALT_INV_Selector3~1_combout\ <= NOT \multiplexer|Selector3~1_combout\;
\reg6|ALT_INV_internal_d\(12) <= NOT \reg6|internal_d\(12);
\multiplexer|ALT_INV_Selector3~0_combout\ <= NOT \multiplexer|Selector3~0_combout\;
\regG|ALT_INV_internal_d\(12) <= NOT \regG|internal_d\(12);
\reg5|ALT_INV_internal_d\(12) <= NOT \reg5|internal_d\(12);
\reg7|ALT_INV_internal_d\(12) <= NOT \reg7|internal_d\(12);
\multiplexer|ALT_INV_Selector4~6_combout\ <= NOT \multiplexer|Selector4~6_combout\;
\multiplexer|ALT_INV_Selector4~5_combout\ <= NOT \multiplexer|Selector4~5_combout\;
\reg2|ALT_INV_internal_d\(11) <= NOT \reg2|internal_d\(11);
\reg3|ALT_INV_internal_d\(11) <= NOT \reg3|internal_d\(11);
\multiplexer|ALT_INV_Selector4~4_combout\ <= NOT \multiplexer|Selector4~4_combout\;
\multiplexer|ALT_INV_Selector4~3_combout\ <= NOT \multiplexer|Selector4~3_combout\;
\reg1|ALT_INV_internal_d\(11) <= NOT \reg1|internal_d\(11);
\reg4|ALT_INV_internal_d\(11) <= NOT \reg4|internal_d\(11);
\multiplexer|ALT_INV_Selector4~2_combout\ <= NOT \multiplexer|Selector4~2_combout\;
\reg0|ALT_INV_internal_d\(11) <= NOT \reg0|internal_d\(11);
\multiplexer|ALT_INV_Selector4~1_combout\ <= NOT \multiplexer|Selector4~1_combout\;
\reg6|ALT_INV_internal_d\(11) <= NOT \reg6|internal_d\(11);
\multiplexer|ALT_INV_Selector4~0_combout\ <= NOT \multiplexer|Selector4~0_combout\;
\regG|ALT_INV_internal_d\(11) <= NOT \regG|internal_d\(11);
\reg5|ALT_INV_internal_d\(11) <= NOT \reg5|internal_d\(11);
\reg7|ALT_INV_internal_d\(11) <= NOT \reg7|internal_d\(11);
\multiplexer|ALT_INV_Selector5~6_combout\ <= NOT \multiplexer|Selector5~6_combout\;
\multiplexer|ALT_INV_Selector5~5_combout\ <= NOT \multiplexer|Selector5~5_combout\;
\reg2|ALT_INV_internal_d\(10) <= NOT \reg2|internal_d\(10);
\reg3|ALT_INV_internal_d\(10) <= NOT \reg3|internal_d\(10);
\multiplexer|ALT_INV_Selector5~4_combout\ <= NOT \multiplexer|Selector5~4_combout\;
\multiplexer|ALT_INV_Selector5~3_combout\ <= NOT \multiplexer|Selector5~3_combout\;
\reg1|ALT_INV_internal_d\(10) <= NOT \reg1|internal_d\(10);
\reg4|ALT_INV_internal_d\(10) <= NOT \reg4|internal_d\(10);
\multiplexer|ALT_INV_Selector5~2_combout\ <= NOT \multiplexer|Selector5~2_combout\;
\reg0|ALT_INV_internal_d\(10) <= NOT \reg0|internal_d\(10);
\multiplexer|ALT_INV_Selector5~1_combout\ <= NOT \multiplexer|Selector5~1_combout\;
\reg6|ALT_INV_internal_d\(10) <= NOT \reg6|internal_d\(10);
\multiplexer|ALT_INV_Selector5~0_combout\ <= NOT \multiplexer|Selector5~0_combout\;
\regG|ALT_INV_internal_d\(10) <= NOT \regG|internal_d\(10);
\reg5|ALT_INV_internal_d\(10) <= NOT \reg5|internal_d\(10);
\reg7|ALT_INV_internal_d\(10) <= NOT \reg7|internal_d\(10);
\multiplexer|ALT_INV_Selector6~6_combout\ <= NOT \multiplexer|Selector6~6_combout\;
\multiplexer|ALT_INV_Selector6~5_combout\ <= NOT \multiplexer|Selector6~5_combout\;
\reg2|ALT_INV_internal_d\(9) <= NOT \reg2|internal_d\(9);
\reg3|ALT_INV_internal_d\(9) <= NOT \reg3|internal_d\(9);
\multiplexer|ALT_INV_Selector6~4_combout\ <= NOT \multiplexer|Selector6~4_combout\;
\multiplexer|ALT_INV_Selector6~3_combout\ <= NOT \multiplexer|Selector6~3_combout\;
\reg1|ALT_INV_internal_d\(9) <= NOT \reg1|internal_d\(9);
\reg4|ALT_INV_internal_d\(9) <= NOT \reg4|internal_d\(9);
\multiplexer|ALT_INV_Selector6~2_combout\ <= NOT \multiplexer|Selector6~2_combout\;
\reg0|ALT_INV_internal_d\(9) <= NOT \reg0|internal_d\(9);
\multiplexer|ALT_INV_Selector6~1_combout\ <= NOT \multiplexer|Selector6~1_combout\;
\reg6|ALT_INV_internal_d\(9) <= NOT \reg6|internal_d\(9);
\multiplexer|ALT_INV_Selector6~0_combout\ <= NOT \multiplexer|Selector6~0_combout\;
\regG|ALT_INV_internal_d\(9) <= NOT \regG|internal_d\(9);
\reg5|ALT_INV_internal_d\(9) <= NOT \reg5|internal_d\(9);
\reg7|ALT_INV_internal_d\(9) <= NOT \reg7|internal_d\(9);
\multiplexer|ALT_INV_Selector7~6_combout\ <= NOT \multiplexer|Selector7~6_combout\;
\multiplexer|ALT_INV_Selector7~5_combout\ <= NOT \multiplexer|Selector7~5_combout\;
\reg2|ALT_INV_internal_d\(8) <= NOT \reg2|internal_d\(8);
\reg3|ALT_INV_internal_d\(8) <= NOT \reg3|internal_d\(8);
\multiplexer|ALT_INV_Selector7~4_combout\ <= NOT \multiplexer|Selector7~4_combout\;
\multiplexer|ALT_INV_Selector7~3_combout\ <= NOT \multiplexer|Selector7~3_combout\;
\reg1|ALT_INV_internal_d\(8) <= NOT \reg1|internal_d\(8);
\reg4|ALT_INV_internal_d\(8) <= NOT \reg4|internal_d\(8);
\multiplexer|ALT_INV_Selector7~2_combout\ <= NOT \multiplexer|Selector7~2_combout\;
\reg0|ALT_INV_internal_d\(8) <= NOT \reg0|internal_d\(8);
\multiplexer|ALT_INV_Selector7~1_combout\ <= NOT \multiplexer|Selector7~1_combout\;
\reg6|ALT_INV_internal_d\(8) <= NOT \reg6|internal_d\(8);
\multiplexer|ALT_INV_Selector7~0_combout\ <= NOT \multiplexer|Selector7~0_combout\;
\regG|ALT_INV_internal_d\(8) <= NOT \regG|internal_d\(8);
\reg5|ALT_INV_internal_d\(8) <= NOT \reg5|internal_d\(8);
\reg7|ALT_INV_internal_d\(8) <= NOT \reg7|internal_d\(8);
\multiplexer|ALT_INV_Selector8~6_combout\ <= NOT \multiplexer|Selector8~6_combout\;
\multiplexer|ALT_INV_Selector8~5_combout\ <= NOT \multiplexer|Selector8~5_combout\;
\reg2|ALT_INV_internal_d\(7) <= NOT \reg2|internal_d\(7);
\reg3|ALT_INV_internal_d\(7) <= NOT \reg3|internal_d\(7);
\multiplexer|ALT_INV_Selector8~4_combout\ <= NOT \multiplexer|Selector8~4_combout\;
\multiplexer|ALT_INV_Selector8~3_combout\ <= NOT \multiplexer|Selector8~3_combout\;
\reg1|ALT_INV_internal_d\(7) <= NOT \reg1|internal_d\(7);
\reg4|ALT_INV_internal_d\(7) <= NOT \reg4|internal_d\(7);
\multiplexer|ALT_INV_Selector8~2_combout\ <= NOT \multiplexer|Selector8~2_combout\;
\reg0|ALT_INV_internal_d\(7) <= NOT \reg0|internal_d\(7);
\multiplexer|ALT_INV_Selector8~1_combout\ <= NOT \multiplexer|Selector8~1_combout\;
\reg6|ALT_INV_internal_d\(7) <= NOT \reg6|internal_d\(7);
\multiplexer|ALT_INV_Selector8~0_combout\ <= NOT \multiplexer|Selector8~0_combout\;
\regG|ALT_INV_internal_d\(7) <= NOT \regG|internal_d\(7);
\reg5|ALT_INV_internal_d\(7) <= NOT \reg5|internal_d\(7);
\reg7|ALT_INV_internal_d\(7) <= NOT \reg7|internal_d\(7);
\multiplexer|ALT_INV_Selector9~6_combout\ <= NOT \multiplexer|Selector9~6_combout\;
\multiplexer|ALT_INV_Selector9~5_combout\ <= NOT \multiplexer|Selector9~5_combout\;
\reg2|ALT_INV_internal_d\(6) <= NOT \reg2|internal_d\(6);
\reg3|ALT_INV_internal_d\(6) <= NOT \reg3|internal_d\(6);
\multiplexer|ALT_INV_Selector9~4_combout\ <= NOT \multiplexer|Selector9~4_combout\;
\multiplexer|ALT_INV_Selector9~3_combout\ <= NOT \multiplexer|Selector9~3_combout\;
\reg1|ALT_INV_internal_d\(6) <= NOT \reg1|internal_d\(6);
\reg4|ALT_INV_internal_d\(6) <= NOT \reg4|internal_d\(6);
\FSM|ALT_INV_enable\(3) <= NOT \FSM|enable\(3);
\FSM|ALT_INV_enable\(1) <= NOT \FSM|enable\(1);
\FSM|ALT_INV_enable\(4) <= NOT \FSM|enable\(4);
\FSM|ALT_INV_enable\(0) <= NOT \FSM|enable\(0);
\FSM|ALT_INV_enable\(6) <= NOT \FSM|enable\(6);
\FSM|ALT_INV_enable\(8) <= NOT \FSM|enable\(8);
\FSM|ALT_INV_enable\(5) <= NOT \FSM|enable\(5);
\FSM|ALT_INV_RegY\(0) <= NOT \FSM|RegY\(0);
\FSM|ALT_INV_RegY\(1) <= NOT \FSM|RegY\(1);
\FSM|ALT_INV_RegX\(2) <= NOT \FSM|RegX\(2);
\FSM|ALT_INV_RegX\(0) <= NOT \FSM|RegX\(0);
\FSM|ALT_INV_RegX\(1) <= NOT \FSM|RegX\(1);
\FSM|ALT_INV_RegY\(2) <= NOT \FSM|RegY\(2);
\FSM|ALT_INV_enable\(7) <= NOT \FSM|enable\(7);
\FSM|ALT_INV_multiplexerSelect\(4) <= NOT \FSM|multiplexerSelect\(4);
\FSM|ALT_INV_multiplexerSelect\(1) <= NOT \FSM|multiplexerSelect\(1);
\FSM|ALT_INV_multiplexerSelect\(3) <= NOT \FSM|multiplexerSelect\(3);
\FSM|ALT_INV_multiplexerSelect\(2) <= NOT \FSM|multiplexerSelect\(2);
\FSM|ALT_INV_multiplexerSelect\(0) <= NOT \FSM|multiplexerSelect\(0);
\FSM|ALT_INV_multiplexerSelect\(9) <= NOT \FSM|multiplexerSelect\(9);
\FSM|ALT_INV_multiplexerSelect\(7) <= NOT \FSM|multiplexerSelect\(7);
\FSM|ALT_INV_multiplexerSelect\(5) <= NOT \FSM|multiplexerSelect\(5);
\FSM|ALT_INV_multiplexerSelect\(6) <= NOT \FSM|multiplexerSelect\(6);
\FSM|ALT_INV_multiplexerSelect\(8) <= NOT \FSM|multiplexerSelect\(8);
\multiplexer|ALT_INV_Selector15~5_combout\ <= NOT \multiplexer|Selector15~5_combout\;
\multiplexer|ALT_INV_Selector15~4_combout\ <= NOT \multiplexer|Selector15~4_combout\;
\multiplexer|ALT_INV_Selector15~3_combout\ <= NOT \multiplexer|Selector15~3_combout\;
\FSM|ALT_INV_Selector19~1_combout\ <= NOT \FSM|Selector19~1_combout\;
\FSM|ALT_INV_Selector18~1_combout\ <= NOT \FSM|Selector18~1_combout\;
\FSM|ALT_INV_Selector23~1_combout\ <= NOT \FSM|Selector23~1_combout\;
\FSM|ALT_INV_Selector21~1_combout\ <= NOT \FSM|Selector21~1_combout\;
\FSM|ALT_INV_Selector22~1_combout\ <= NOT \FSM|Selector22~1_combout\;
\FSM|ALT_INV_Selector20~1_combout\ <= NOT \FSM|Selector20~1_combout\;
\FSM|ALT_INV_Selector16~1_combout\ <= NOT \FSM|Selector16~1_combout\;
\multiplexer|ALT_INV_Selector15~2_combout\ <= NOT \multiplexer|Selector15~2_combout\;
\FSM|ALT_INV_WideOr2~0_combout\ <= NOT \FSM|WideOr2~0_combout\;
\regA|ALT_INV_internal_d\(15) <= NOT \regA|internal_d\(15);
\regA|ALT_INV_internal_d\(14) <= NOT \regA|internal_d\(14);
\regA|ALT_INV_internal_d\(13) <= NOT \regA|internal_d\(13);
\regA|ALT_INV_internal_d\(12) <= NOT \regA|internal_d\(12);
\regA|ALT_INV_internal_d\(11) <= NOT \regA|internal_d\(11);
\regA|ALT_INV_internal_d\(10) <= NOT \regA|internal_d\(10);
\regA|ALT_INV_internal_d\(9) <= NOT \regA|internal_d\(9);
\regA|ALT_INV_internal_d\(8) <= NOT \regA|internal_d\(8);
\regA|ALT_INV_internal_d\(7) <= NOT \regA|internal_d\(7);
\regA|ALT_INV_internal_d\(6) <= NOT \regA|internal_d\(6);
\regA|ALT_INV_internal_d\(5) <= NOT \regA|internal_d\(5);
\regA|ALT_INV_internal_d\(4) <= NOT \regA|internal_d\(4);
\regA|ALT_INV_internal_d\(3) <= NOT \regA|internal_d\(3);
\regA|ALT_INV_internal_d\(2) <= NOT \regA|internal_d\(2);
\regA|ALT_INV_internal_d\(1) <= NOT \regA|internal_d\(1);
\FSM|ALT_INV_Selector5~0_combout\ <= NOT \FSM|Selector5~0_combout\;
\FSM|ALT_INV_Selector6~0_combout\ <= NOT \FSM|Selector6~0_combout\;
\FSM|ALT_INV_Selector4~0_combout\ <= NOT \FSM|Selector4~0_combout\;
\FSM|ALT_INV_Selector7~0_combout\ <= NOT \FSM|Selector7~0_combout\;
\FSM|ALT_INV_Selector3~0_combout\ <= NOT \FSM|Selector3~0_combout\;
\FSM|ALT_INV_Selector9~0_combout\ <= NOT \FSM|Selector9~0_combout\;
\regA|ALT_INV_internal_d\(0) <= NOT \regA|internal_d\(0);
\FSM|ALT_INV_Selector8~0_combout\ <= NOT \FSM|Selector8~0_combout\;
\IRegister|ALT_INV_internal_d\(0) <= NOT \IRegister|internal_d\(0);
\IRegister|ALT_INV_internal_d\(1) <= NOT \IRegister|internal_d\(1);
\IRegister|ALT_INV_internal_d\(5) <= NOT \IRegister|internal_d\(5);
\IRegister|ALT_INV_internal_d\(3) <= NOT \IRegister|internal_d\(3);
\IRegister|ALT_INV_internal_d\(4) <= NOT \IRegister|internal_d\(4);
\IRegister|ALT_INV_internal_d\(2) <= NOT \IRegister|internal_d\(2);
\FSM|ALT_INV_Selector10~0_combout\ <= NOT \FSM|Selector10~0_combout\;
\FSM|ALT_INV_WideOr5~combout\ <= NOT \FSM|WideOr5~combout\;
\FSM|ALT_INV_enable~0_combout\ <= NOT \FSM|enable~0_combout\;
\FSM|ALT_INV_current_state.G~q\ <= NOT \FSM|current_state.G~q\;
\FSM|ALT_INV_current_state.F~q\ <= NOT \FSM|current_state.F~q\;
\IRegister|ALT_INV_internal_d\(7) <= NOT \IRegister|internal_d\(7);
\IRegister|ALT_INV_internal_d\(6) <= NOT \IRegister|internal_d\(6);
\FSM|ALT_INV_Selector20~0_combout\ <= NOT \FSM|Selector20~0_combout\;
\FSM|ALT_INV_Selector17~0_combout\ <= NOT \FSM|Selector17~0_combout\;
\FSM|ALT_INV_Selector19~0_combout\ <= NOT \FSM|Selector19~0_combout\;
\FSM|ALT_INV_Selector18~0_combout\ <= NOT \FSM|Selector18~0_combout\;
\FSM|ALT_INV_Selector16~0_combout\ <= NOT \FSM|Selector16~0_combout\;
\FSM|ALT_INV_multiplexerSelect~0_combout\ <= NOT \FSM|multiplexerSelect~0_combout\;
\FSM|ALT_INV_Selector23~0_combout\ <= NOT \FSM|Selector23~0_combout\;
\FSM|ALT_INV_Selector21~0_combout\ <= NOT \FSM|Selector21~0_combout\;
\FSM|ALT_INV_Selector22~0_combout\ <= NOT \FSM|Selector22~0_combout\;
\FSM|ALT_INV_current_state.A~q\ <= NOT \FSM|current_state.A~q\;
\FSM|ALT_INV_current_state.E~q\ <= NOT \FSM|current_state.E~q\;
\FSM|ALT_INV_current_state.B~q\ <= NOT \FSM|current_state.B~q\;
\FSM|ALT_INV_WideOr1~combout\ <= NOT \FSM|WideOr1~combout\;
\FSM|ALT_INV_current_state.H~q\ <= NOT \FSM|current_state.H~q\;
\FSM|ALT_INV_current_state.D~q\ <= NOT \FSM|current_state.D~q\;
\FSM|ALT_INV_current_state.C~q\ <= NOT \FSM|current_state.C~q\;
\multiplexer|ALT_INV_Selector0~6_combout\ <= NOT \multiplexer|Selector0~6_combout\;
\multiplexer|ALT_INV_Selector0~5_combout\ <= NOT \multiplexer|Selector0~5_combout\;
\reg2|ALT_INV_internal_d\(15) <= NOT \reg2|internal_d\(15);
\reg3|ALT_INV_internal_d\(15) <= NOT \reg3|internal_d\(15);
\multiplexer|ALT_INV_Selector0~4_combout\ <= NOT \multiplexer|Selector0~4_combout\;
\multiplexer|ALT_INV_Selector0~3_combout\ <= NOT \multiplexer|Selector0~3_combout\;
\reg1|ALT_INV_internal_d\(15) <= NOT \reg1|internal_d\(15);
\reg4|ALT_INV_internal_d\(15) <= NOT \reg4|internal_d\(15);
\multiplexer|ALT_INV_Selector0~2_combout\ <= NOT \multiplexer|Selector0~2_combout\;
\reg0|ALT_INV_internal_d\(15) <= NOT \reg0|internal_d\(15);
\multiplexer|ALT_INV_Selector0~1_combout\ <= NOT \multiplexer|Selector0~1_combout\;
\reg6|ALT_INV_internal_d\(15) <= NOT \reg6|internal_d\(15);
\multiplexer|ALT_INV_Selector0~0_combout\ <= NOT \multiplexer|Selector0~0_combout\;
\regG|ALT_INV_internal_d\(15) <= NOT \regG|internal_d\(15);
\reg5|ALT_INV_internal_d\(15) <= NOT \reg5|internal_d\(15);
\reg7|ALT_INV_internal_d\(15) <= NOT \reg7|internal_d\(15);
\multiplexer|ALT_INV_Selector1~6_combout\ <= NOT \multiplexer|Selector1~6_combout\;
\multiplexer|ALT_INV_Selector1~5_combout\ <= NOT \multiplexer|Selector1~5_combout\;
\reg2|ALT_INV_internal_d\(14) <= NOT \reg2|internal_d\(14);
\reg3|ALT_INV_internal_d\(14) <= NOT \reg3|internal_d\(14);
\multiplexer|ALT_INV_Selector1~4_combout\ <= NOT \multiplexer|Selector1~4_combout\;
\multiplexer|ALT_INV_Selector1~3_combout\ <= NOT \multiplexer|Selector1~3_combout\;
\reg1|ALT_INV_internal_d\(14) <= NOT \reg1|internal_d\(14);
\reg4|ALT_INV_internal_d\(14) <= NOT \reg4|internal_d\(14);
\multiplexer|ALT_INV_Selector1~2_combout\ <= NOT \multiplexer|Selector1~2_combout\;
\ALT_INV_run~input_o\ <= NOT \run~input_o\;
\ALT_INV_rst~input_o\ <= NOT \rst~input_o\;
\ALT_INV_dataIn[15]~input_o\ <= NOT \dataIn[15]~input_o\;
\ALT_INV_dataIn[14]~input_o\ <= NOT \dataIn[14]~input_o\;
\ALT_INV_dataIn[13]~input_o\ <= NOT \dataIn[13]~input_o\;
\ALT_INV_dataIn[12]~input_o\ <= NOT \dataIn[12]~input_o\;
\ALT_INV_dataIn[11]~input_o\ <= NOT \dataIn[11]~input_o\;
\ALT_INV_dataIn[10]~input_o\ <= NOT \dataIn[10]~input_o\;
\ALT_INV_dataIn[9]~input_o\ <= NOT \dataIn[9]~input_o\;
\ALT_INV_dataIn[8]~input_o\ <= NOT \dataIn[8]~input_o\;
\ALT_INV_dataIn[7]~input_o\ <= NOT \dataIn[7]~input_o\;
\ALT_INV_dataIn[6]~input_o\ <= NOT \dataIn[6]~input_o\;
\ALT_INV_dataIn[5]~input_o\ <= NOT \dataIn[5]~input_o\;
\ALT_INV_dataIn[4]~input_o\ <= NOT \dataIn[4]~input_o\;
\ALT_INV_dataIn[3]~input_o\ <= NOT \dataIn[3]~input_o\;
\ALT_INV_dataIn[2]~input_o\ <= NOT \dataIn[2]~input_o\;
\ALT_INV_dataIn[1]~input_o\ <= NOT \dataIn[1]~input_o\;
\ALT_INV_dataIn[0]~input_o\ <= NOT \dataIn[0]~input_o\;
\FSM|ALT_INV_enable\(9) <= NOT \FSM|enable\(9);
\FSM|ALT_INV_IRin~combout\ <= NOT \FSM|IRin~combout\;
\FSM|ALT_INV_ADDSUBselect~combout\ <= NOT \FSM|ADDSUBselect~combout\;
\FSM|ALT_INV_enable\(2) <= NOT \FSM|enable\(2);

-- Location: IOOBUF_X84_Y0_N19
\outputBus[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \multiplexer|Selector15~1_combout\,
	devoe => ww_devoe,
	o => ww_outputBus(0));

-- Location: IOOBUF_X80_Y0_N2
\outputBus[1]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \multiplexer|Selector14~6_combout\,
	devoe => ww_devoe,
	o => ww_outputBus(1));

-- Location: IOOBUF_X80_Y0_N36
\outputBus[2]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \multiplexer|Selector13~6_combout\,
	devoe => ww_devoe,
	o => ww_outputBus(2));

-- Location: IOOBUF_X84_Y0_N2
\outputBus[3]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \multiplexer|Selector12~6_combout\,
	devoe => ww_devoe,
	o => ww_outputBus(3));

-- Location: IOOBUF_X84_Y0_N36
\outputBus[4]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \multiplexer|Selector11~6_combout\,
	devoe => ww_devoe,
	o => ww_outputBus(4));

-- Location: IOOBUF_X89_Y6_N22
\outputBus[5]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \multiplexer|Selector10~6_combout\,
	devoe => ww_devoe,
	o => ww_outputBus(5));

-- Location: IOOBUF_X80_Y0_N19
\outputBus[6]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \multiplexer|Selector9~6_combout\,
	devoe => ww_devoe,
	o => ww_outputBus(6));

-- Location: IOOBUF_X89_Y4_N96
\outputBus[7]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \multiplexer|Selector8~6_combout\,
	devoe => ww_devoe,
	o => ww_outputBus(7));

-- Location: IOOBUF_X89_Y6_N5
\outputBus[8]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \multiplexer|Selector7~6_combout\,
	devoe => ww_devoe,
	o => ww_outputBus(8));

-- Location: IOOBUF_X86_Y0_N53
\outputBus[9]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \multiplexer|Selector6~6_combout\,
	devoe => ww_devoe,
	o => ww_outputBus(9));

-- Location: IOOBUF_X82_Y0_N59
\outputBus[10]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \multiplexer|Selector5~6_combout\,
	devoe => ww_devoe,
	o => ww_outputBus(10));

-- Location: IOOBUF_X80_Y0_N53
\outputBus[11]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \multiplexer|Selector4~6_combout\,
	devoe => ww_devoe,
	o => ww_outputBus(11));

-- Location: IOOBUF_X82_Y0_N76
\outputBus[12]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \multiplexer|Selector3~6_combout\,
	devoe => ww_devoe,
	o => ww_outputBus(12));

-- Location: IOOBUF_X82_Y0_N42
\outputBus[13]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \multiplexer|Selector2~6_combout\,
	devoe => ww_devoe,
	o => ww_outputBus(13));

-- Location: IOOBUF_X82_Y0_N93
\outputBus[14]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \multiplexer|Selector1~6_combout\,
	devoe => ww_devoe,
	o => ww_outputBus(14));

-- Location: IOOBUF_X89_Y6_N39
\outputBus[15]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \multiplexer|Selector0~6_combout\,
	devoe => ww_devoe,
	o => ww_outputBus(15));

-- Location: IOOBUF_X88_Y0_N20
\done~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \FSM|WideOr1~combout\,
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

-- Location: IOIBUF_X89_Y8_N38
\dataIn[7]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_dataIn(7),
	o => \dataIn[7]~input_o\);

-- Location: IOIBUF_X89_Y4_N78
\run~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_run,
	o => \run~input_o\);

-- Location: IOIBUF_X84_Y0_N52
\dataIn[6]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_dataIn(6),
	o => \dataIn[6]~input_o\);

-- Location: FF_X85_Y4_N2
\IRegister|internal_d[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \dataIn[6]~input_o\,
	sload => VCC,
	ena => \FSM|IRin~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \IRegister|internal_d\(6));

-- Location: LABCELL_X85_Y4_N36
\FSM|current_state~12\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|current_state~12_combout\ = ( !\IRegister|internal_d\(7) & ( (\FSM|current_state.B~q\ & !\IRegister|internal_d\(6)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100000000001100110000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_current_state.B~q\,
	datad => \IRegister|ALT_INV_internal_d\(6),
	dataf => \IRegister|ALT_INV_internal_d\(7),
	combout => \FSM|current_state~12_combout\);

-- Location: IOIBUF_X89_Y4_N61
\rst~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_rst,
	o => \rst~input_o\);

-- Location: FF_X85_Y4_N38
\FSM|current_state.C\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \FSM|current_state~12_combout\,
	clrn => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \FSM|current_state.C~q\);

-- Location: MLABCELL_X84_Y4_N33
\FSM|current_state~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|current_state~13_combout\ = ( !\IRegister|internal_d\(7) & ( (\IRegister|internal_d\(6) & \FSM|current_state.B~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010100000101000001010000010100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \IRegister|ALT_INV_internal_d\(6),
	datac => \FSM|ALT_INV_current_state.B~q\,
	dataf => \IRegister|ALT_INV_internal_d\(7),
	combout => \FSM|current_state~13_combout\);

-- Location: FF_X84_Y4_N17
\FSM|current_state.D\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \FSM|current_state~13_combout\,
	clrn => \ALT_INV_rst~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \FSM|current_state.D~q\);

-- Location: LABCELL_X85_Y4_N9
\FSM|WideOr1\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|WideOr1~combout\ = ( \FSM|current_state.D~q\ ) # ( !\FSM|current_state.D~q\ & ( (\FSM|current_state.H~q\) # (\FSM|current_state.C~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010111111111010101011111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_current_state.C~q\,
	datad => \FSM|ALT_INV_current_state.H~q\,
	dataf => \FSM|ALT_INV_current_state.D~q\,
	combout => \FSM|WideOr1~combout\);

-- Location: LABCELL_X85_Y4_N39
\FSM|Selector0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector0~0_combout\ = ( !\FSM|WideOr1~combout\ & ( (\run~input_o\) # (\FSM|current_state.A~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111111111111000011111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_current_state.A~q\,
	datad => \ALT_INV_run~input_o\,
	dataf => \FSM|ALT_INV_WideOr1~combout\,
	combout => \FSM|Selector0~0_combout\);

-- Location: FF_X84_Y4_N44
\FSM|current_state.A\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \FSM|Selector0~0_combout\,
	clrn => \ALT_INV_rst~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \FSM|current_state.A~q\);

-- Location: MLABCELL_X82_Y4_N12
\FSM|current_state~14\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|current_state~14_combout\ = ( !\FSM|current_state.A~q\ & ( \run~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_run~input_o\,
	dataf => \FSM|ALT_INV_current_state.A~q\,
	combout => \FSM|current_state~14_combout\);

-- Location: FF_X85_Y5_N56
\FSM|current_state.B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \FSM|current_state~14_combout\,
	clrn => \ALT_INV_rst~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \FSM|current_state.B~q\);

-- Location: LABCELL_X85_Y5_N21
\FSM|WideOr2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|WideOr2~0_combout\ = ( \FSM|current_state.A~q\ & ( \FSM|current_state.B~q\ ) ) # ( !\FSM|current_state.A~q\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \FSM|ALT_INV_current_state.B~q\,
	dataf => \FSM|ALT_INV_current_state.A~q\,
	combout => \FSM|WideOr2~0_combout\);

-- Location: LABCELL_X85_Y5_N39
\FSM|IRin\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|IRin~combout\ = ( \FSM|WideOr2~0_combout\ & ( !\FSM|current_state.B~q\ ) ) # ( !\FSM|WideOr2~0_combout\ & ( \FSM|IRin~combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111111111111000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_IRin~combout\,
	datad => \FSM|ALT_INV_current_state.B~q\,
	dataf => \FSM|ALT_INV_WideOr2~0_combout\,
	combout => \FSM|IRin~combout\);

-- Location: FF_X85_Y5_N53
\IRegister|internal_d[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \dataIn[7]~input_o\,
	sload => VCC,
	ena => \FSM|IRin~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \IRegister|internal_d\(7));

-- Location: LABCELL_X85_Y5_N3
\FSM|current_state~15\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|current_state~15_combout\ = ( \FSM|current_state.B~q\ & ( \IRegister|internal_d\(7) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \IRegister|ALT_INV_internal_d\(7),
	datae => \FSM|ALT_INV_current_state.B~q\,
	combout => \FSM|current_state~15_combout\);

-- Location: FF_X85_Y5_N5
\FSM|current_state.E\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \FSM|current_state~15_combout\,
	clrn => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \FSM|current_state.E~q\);

-- Location: LABCELL_X81_Y5_N42
\FSM|current_state~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|current_state~17_combout\ = ( \IRegister|internal_d\(7) & ( (\FSM|current_state.E~q\ & \IRegister|internal_d\(6)) ) ) # ( !\IRegister|internal_d\(7) & ( \FSM|current_state.E~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100000000000011110000000000001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_current_state.E~q\,
	datad => \IRegister|ALT_INV_internal_d\(6),
	dataf => \IRegister|ALT_INV_internal_d\(7),
	combout => \FSM|current_state~17_combout\);

-- Location: FF_X81_Y5_N44
\FSM|current_state.G\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \FSM|current_state~17_combout\,
	clrn => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \FSM|current_state.G~q\);

-- Location: LABCELL_X81_Y5_N36
\FSM|current_state~16\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|current_state~16_combout\ = ( \IRegister|internal_d\(7) & ( (\FSM|current_state.E~q\ & !\IRegister|internal_d\(6)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001111000000000000111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_current_state.E~q\,
	datad => \IRegister|ALT_INV_internal_d\(6),
	dataf => \IRegister|ALT_INV_internal_d\(7),
	combout => \FSM|current_state~16_combout\);

-- Location: FF_X81_Y5_N38
\FSM|current_state.F\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \FSM|current_state~16_combout\,
	clrn => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \FSM|current_state.F~q\);

-- Location: LABCELL_X85_Y5_N18
\FSM|enable~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|enable~0_combout\ = ( !\FSM|current_state.F~q\ & ( !\FSM|current_state.G~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111100000000111111110000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \FSM|ALT_INV_current_state.G~q\,
	dataf => \FSM|ALT_INV_current_state.F~q\,
	combout => \FSM|enable~0_combout\);

-- Location: LABCELL_X85_Y4_N27
\FSM|current_state.H~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|current_state.H~0_combout\ = ( !\FSM|enable~0_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \FSM|ALT_INV_enable~0_combout\,
	combout => \FSM|current_state.H~0_combout\);

-- Location: FF_X85_Y4_N29
\FSM|current_state.H\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \FSM|current_state.H~0_combout\,
	clrn => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \FSM|current_state.H~q\);

-- Location: IOIBUF_X89_Y4_N44
\dataIn[0]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_dataIn(0),
	o => \dataIn[0]~input_o\);

-- Location: FF_X84_Y4_N8
\IRegister|internal_d[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \dataIn[0]~input_o\,
	sload => VCC,
	ena => \FSM|IRin~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \IRegister|internal_d\(0));

-- Location: MLABCELL_X84_Y4_N48
\FSM|RegY[0]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|RegY\(0) = ( \IRegister|internal_d\(0) & ( (\FSM|current_state.B~q\) # (\FSM|RegY\(0)) ) ) # ( !\IRegister|internal_d\(0) & ( (\FSM|RegY\(0) & !\FSM|current_state.B~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100000000000011110000000000001111111111110000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_RegY\(0),
	datad => \FSM|ALT_INV_current_state.B~q\,
	dataf => \IRegister|ALT_INV_internal_d\(0),
	combout => \FSM|RegY\(0));

-- Location: IOIBUF_X89_Y8_N4
\dataIn[1]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_dataIn(1),
	o => \dataIn[1]~input_o\);

-- Location: FF_X85_Y4_N44
\IRegister|internal_d[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \dataIn[1]~input_o\,
	sload => VCC,
	ena => \FSM|IRin~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \IRegister|internal_d\(1));

-- Location: LABCELL_X85_Y4_N57
\FSM|RegY[1]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|RegY\(1) = ( \IRegister|internal_d\(1) & ( (\FSM|RegY\(1)) # (\FSM|current_state.B~q\) ) ) # ( !\IRegister|internal_d\(1) & ( (!\FSM|current_state.B~q\ & \FSM|RegY\(1)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011110000000000001111000000001111111111110000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_current_state.B~q\,
	datad => \FSM|ALT_INV_RegY\(1),
	dataf => \IRegister|ALT_INV_internal_d\(1),
	combout => \FSM|RegY\(1));

-- Location: LABCELL_X85_Y4_N24
\FSM|Selector22~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector22~1_combout\ = ( !\FSM|current_state.D~q\ & ( (!\FSM|current_state.H~q\ & (!\FSM|RegY\(0) & (\FSM|current_state.A~q\ & \FSM|RegY\(1)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001000000000000000100000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_current_state.H~q\,
	datab => \FSM|ALT_INV_RegY\(0),
	datac => \FSM|ALT_INV_current_state.A~q\,
	datad => \FSM|ALT_INV_RegY\(1),
	dataf => \FSM|ALT_INV_current_state.D~q\,
	combout => \FSM|Selector22~1_combout\);

-- Location: IOIBUF_X89_Y8_N55
\dataIn[4]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_dataIn(4),
	o => \dataIn[4]~input_o\);

-- Location: FF_X85_Y4_N35
\IRegister|internal_d[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \dataIn[4]~input_o\,
	sload => VCC,
	ena => \FSM|IRin~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \IRegister|internal_d\(4));

-- Location: LABCELL_X85_Y4_N6
\FSM|RegX[1]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|RegX\(1) = ( \IRegister|internal_d\(4) & ( (\FSM|current_state.B~q\) # (\FSM|RegX\(1)) ) ) # ( !\IRegister|internal_d\(4) & ( (\FSM|RegX\(1) & !\FSM|current_state.B~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100000000001100110000000000110011111111110011001111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_RegX\(1),
	datad => \FSM|ALT_INV_current_state.B~q\,
	dataf => \IRegister|ALT_INV_internal_d\(4),
	combout => \FSM|RegX\(1));

-- Location: IOIBUF_X88_Y0_N36
\dataIn[3]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_dataIn(3),
	o => \dataIn[3]~input_o\);

-- Location: FF_X84_Y4_N35
\IRegister|internal_d[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \dataIn[3]~input_o\,
	sload => VCC,
	ena => \FSM|IRin~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \IRegister|internal_d\(3));

-- Location: MLABCELL_X84_Y4_N39
\FSM|RegX[0]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|RegX\(0) = ( \IRegister|internal_d\(3) & ( (\FSM|current_state.B~q\) # (\FSM|RegX\(0)) ) ) # ( !\IRegister|internal_d\(3) & ( (\FSM|RegX\(0) & !\FSM|current_state.B~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100000000000011110000000000001111111111110000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_RegX\(0),
	datad => \FSM|ALT_INV_current_state.B~q\,
	dataf => \IRegister|ALT_INV_internal_d\(3),
	combout => \FSM|RegX\(0));

-- Location: IOIBUF_X89_Y9_N21
\dataIn[5]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_dataIn(5),
	o => \dataIn[5]~input_o\);

-- Location: LABCELL_X85_Y5_N30
\IRegister|internal_d[5]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \IRegister|internal_d[5]~feeder_combout\ = ( \dataIn[5]~input_o\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_dataIn[5]~input_o\,
	combout => \IRegister|internal_d[5]~feeder_combout\);

-- Location: FF_X85_Y5_N32
\IRegister|internal_d[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \IRegister|internal_d[5]~feeder_combout\,
	ena => \FSM|IRin~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \IRegister|internal_d\(5));

-- Location: LABCELL_X85_Y5_N6
\FSM|RegX[2]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|RegX\(2) = ( \IRegister|internal_d\(5) & ( (\FSM|RegX\(2)) # (\FSM|current_state.B~q\) ) ) # ( !\IRegister|internal_d\(5) & ( (!\FSM|current_state.B~q\ & \FSM|RegX\(2)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011110000000000001111000000001111111111110000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_current_state.B~q\,
	datad => \FSM|ALT_INV_RegX\(2),
	dataf => \IRegister|ALT_INV_internal_d\(5),
	combout => \FSM|RegX\(2));

-- Location: IOIBUF_X86_Y0_N1
\dataIn[2]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_dataIn(2),
	o => \dataIn[2]~input_o\);

-- Location: FF_X85_Y4_N53
\IRegister|internal_d[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \dataIn[2]~input_o\,
	sload => VCC,
	ena => \FSM|IRin~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \IRegister|internal_d\(2));

-- Location: LABCELL_X85_Y4_N12
\FSM|RegY[2]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|RegY\(2) = ( \FSM|current_state.B~q\ & ( \IRegister|internal_d\(2) ) ) # ( !\FSM|current_state.B~q\ & ( \FSM|RegY\(2) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_RegY\(2),
	datac => \IRegister|ALT_INV_internal_d\(2),
	dataf => \FSM|ALT_INV_current_state.B~q\,
	combout => \FSM|RegY\(2));

-- Location: LABCELL_X85_Y4_N18
\FSM|Selector22~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector22~0_combout\ = ( \FSM|RegX\(2) & ( \FSM|RegY\(2) & ( (!\FSM|current_state.E~q\ & (\FSM|Selector22~1_combout\)) # (\FSM|current_state.E~q\ & (((\FSM|RegX\(1) & !\FSM|RegX\(0))))) ) ) ) # ( !\FSM|RegX\(2) & ( \FSM|RegY\(2) & ( 
-- (\FSM|Selector22~1_combout\ & !\FSM|current_state.E~q\) ) ) ) # ( \FSM|RegX\(2) & ( !\FSM|RegY\(2) & ( (\FSM|RegX\(1) & (!\FSM|RegX\(0) & \FSM|current_state.E~q\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000011000001010101000000000101010100110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_Selector22~1_combout\,
	datab => \FSM|ALT_INV_RegX\(1),
	datac => \FSM|ALT_INV_RegX\(0),
	datad => \FSM|ALT_INV_current_state.E~q\,
	datae => \FSM|ALT_INV_RegX\(2),
	dataf => \FSM|ALT_INV_RegY\(2),
	combout => \FSM|Selector22~0_combout\);

-- Location: LABCELL_X83_Y4_N12
\FSM|multiplexerSelect[6]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|multiplexerSelect\(6) = ( \FSM|multiplexerSelect\(6) & ( (\FSM|current_state.B~q\) # (\FSM|Selector22~0_combout\) ) ) # ( !\FSM|multiplexerSelect\(6) & ( (\FSM|Selector22~0_combout\ & !\FSM|current_state.B~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100000000000011110000000000001111111111110000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_Selector22~0_combout\,
	datad => \FSM|ALT_INV_current_state.B~q\,
	dataf => \FSM|ALT_INV_multiplexerSelect\(6),
	combout => \FSM|multiplexerSelect\(6));

-- Location: LABCELL_X83_Y4_N33
\FSM|multiplexerSelect[8]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|multiplexerSelect\(8) = (!\FSM|current_state.B~q\ & ((\FSM|current_state.H~q\))) # (\FSM|current_state.B~q\ & (\FSM|multiplexerSelect\(8)))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111101010101000011110101010100001111010101010000111101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_multiplexerSelect\(8),
	datac => \FSM|ALT_INV_current_state.H~q\,
	datad => \FSM|ALT_INV_current_state.B~q\,
	combout => \FSM|multiplexerSelect\(8));

-- Location: LABCELL_X85_Y5_N27
\FSM|Selector21~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector21~1_combout\ = ( \FSM|RegY\(0) & ( !\FSM|RegY\(1) & ( (!\FSM|current_state.H~q\ & (!\FSM|current_state.D~q\ & \FSM|current_state.A~q\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001010000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_current_state.H~q\,
	datac => \FSM|ALT_INV_current_state.D~q\,
	datad => \FSM|ALT_INV_current_state.A~q\,
	datae => \FSM|ALT_INV_RegY\(0),
	dataf => \FSM|ALT_INV_RegY\(1),
	combout => \FSM|Selector21~1_combout\);

-- Location: LABCELL_X85_Y5_N48
\FSM|Selector21~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector21~0_combout\ = ( \FSM|RegX\(2) & ( \FSM|Selector21~1_combout\ & ( (!\FSM|current_state.E~q\ & (\FSM|RegY\(2))) # (\FSM|current_state.E~q\ & (((\FSM|RegX\(0) & !\FSM|RegX\(1))))) ) ) ) # ( !\FSM|RegX\(2) & ( \FSM|Selector21~1_combout\ & ( 
-- (!\FSM|current_state.E~q\ & \FSM|RegY\(2)) ) ) ) # ( \FSM|RegX\(2) & ( !\FSM|Selector21~1_combout\ & ( (\FSM|current_state.E~q\ & (\FSM|RegX\(0) & !\FSM|RegX\(1))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000001010000000000100010001000100010011100100010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_current_state.E~q\,
	datab => \FSM|ALT_INV_RegY\(2),
	datac => \FSM|ALT_INV_RegX\(0),
	datad => \FSM|ALT_INV_RegX\(1),
	datae => \FSM|ALT_INV_RegX\(2),
	dataf => \FSM|ALT_INV_Selector21~1_combout\,
	combout => \FSM|Selector21~0_combout\);

-- Location: LABCELL_X83_Y4_N6
\FSM|multiplexerSelect[5]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|multiplexerSelect\(5) = ( \FSM|Selector21~0_combout\ & ( (!\FSM|current_state.B~q\) # (\FSM|multiplexerSelect\(5)) ) ) # ( !\FSM|Selector21~0_combout\ & ( (\FSM|multiplexerSelect\(5) & \FSM|current_state.B~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000110011000000000011001111111111001100111111111100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_multiplexerSelect\(5),
	datad => \FSM|ALT_INV_current_state.B~q\,
	dataf => \FSM|ALT_INV_Selector21~0_combout\,
	combout => \FSM|multiplexerSelect\(5));

-- Location: MLABCELL_X84_Y4_N6
\FSM|multiplexerSelect~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|multiplexerSelect~0_combout\ = ( !\FSM|current_state.D~q\ & ( \FSM|current_state.A~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_current_state.A~q\,
	dataf => \FSM|ALT_INV_current_state.D~q\,
	combout => \FSM|multiplexerSelect~0_combout\);

-- Location: LABCELL_X83_Y4_N57
\FSM|multiplexerSelect[9]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|multiplexerSelect\(9) = ( \FSM|multiplexerSelect~0_combout\ & ( (\FSM|multiplexerSelect\(9) & \FSM|current_state.B~q\) ) ) # ( !\FSM|multiplexerSelect~0_combout\ & ( (!\FSM|current_state.B~q\) # (\FSM|multiplexerSelect\(9)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111100001111111111110000111100000000000011110000000000001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_multiplexerSelect\(9),
	datad => \FSM|ALT_INV_current_state.B~q\,
	dataf => \FSM|ALT_INV_multiplexerSelect~0_combout\,
	combout => \FSM|multiplexerSelect\(9));

-- Location: LABCELL_X85_Y5_N15
\FSM|Selector23~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector23~1_combout\ = ( \FSM|RegY\(1) & ( (!\FSM|current_state.H~q\ & (!\FSM|current_state.D~q\ & (\FSM|RegY\(0) & \FSM|current_state.A~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000010000000000000001000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_current_state.H~q\,
	datab => \FSM|ALT_INV_current_state.D~q\,
	datac => \FSM|ALT_INV_RegY\(0),
	datad => \FSM|ALT_INV_current_state.A~q\,
	dataf => \FSM|ALT_INV_RegY\(1),
	combout => \FSM|Selector23~1_combout\);

-- Location: MLABCELL_X84_Y5_N48
\FSM|Selector23~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector23~0_combout\ = ( \FSM|RegX\(1) & ( \FSM|Selector23~1_combout\ & ( (!\FSM|current_state.E~q\ & (((\FSM|RegY\(2))))) # (\FSM|current_state.E~q\ & (\FSM|RegX\(2) & ((\FSM|RegX\(0))))) ) ) ) # ( !\FSM|RegX\(1) & ( \FSM|Selector23~1_combout\ & ( 
-- (!\FSM|current_state.E~q\ & \FSM|RegY\(2)) ) ) ) # ( \FSM|RegX\(1) & ( !\FSM|Selector23~1_combout\ & ( (\FSM|RegX\(2) & (\FSM|current_state.E~q\ & \FSM|RegX\(0))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000001000100001100000011000000110000011101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_RegX\(2),
	datab => \FSM|ALT_INV_current_state.E~q\,
	datac => \FSM|ALT_INV_RegY\(2),
	datad => \FSM|ALT_INV_RegX\(0),
	datae => \FSM|ALT_INV_RegX\(1),
	dataf => \FSM|ALT_INV_Selector23~1_combout\,
	combout => \FSM|Selector23~0_combout\);

-- Location: LABCELL_X83_Y4_N51
\FSM|multiplexerSelect[7]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|multiplexerSelect\(7) = ( \FSM|Selector23~0_combout\ & ( (!\FSM|current_state.B~q\) # (\FSM|multiplexerSelect\(7)) ) ) # ( !\FSM|Selector23~0_combout\ & ( (\FSM|multiplexerSelect\(7) & \FSM|current_state.B~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111111111111000011111111111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_multiplexerSelect\(7),
	datad => \FSM|ALT_INV_current_state.B~q\,
	dataf => \FSM|ALT_INV_Selector23~0_combout\,
	combout => \FSM|multiplexerSelect\(7));

-- Location: LABCELL_X83_Y4_N54
\multiplexer|Equal1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Equal1~0_combout\ = ( !\FSM|multiplexerSelect\(7) & ( (!\FSM|multiplexerSelect\(6) & (!\FSM|multiplexerSelect\(8) & (!\FSM|multiplexerSelect\(5) & !\FSM|multiplexerSelect\(9)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_multiplexerSelect\(6),
	datab => \FSM|ALT_INV_multiplexerSelect\(8),
	datac => \FSM|ALT_INV_multiplexerSelect\(5),
	datad => \FSM|ALT_INV_multiplexerSelect\(9),
	dataf => \FSM|ALT_INV_multiplexerSelect\(7),
	combout => \multiplexer|Equal1~0_combout\);

-- Location: MLABCELL_X84_Y4_N45
\FSM|Selector20~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector20~1_combout\ = ( !\FSM|current_state.E~q\ & ( \FSM|RegX\(0) & ( (!\FSM|current_state.H~q\ & (\FSM|current_state.A~q\ & !\FSM|current_state.D~q\)) ) ) ) # ( \FSM|current_state.E~q\ & ( !\FSM|RegX\(0) & ( \FSM|RegX\(2) ) ) ) # ( 
-- !\FSM|current_state.E~q\ & ( !\FSM|RegX\(0) & ( (!\FSM|current_state.H~q\ & (\FSM|current_state.A~q\ & !\FSM|current_state.D~q\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010000000100000000000001111111100100000001000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_current_state.H~q\,
	datab => \FSM|ALT_INV_current_state.A~q\,
	datac => \FSM|ALT_INV_current_state.D~q\,
	datad => \FSM|ALT_INV_RegX\(2),
	datae => \FSM|ALT_INV_current_state.E~q\,
	dataf => \FSM|ALT_INV_RegX\(0),
	combout => \FSM|Selector20~1_combout\);

-- Location: MLABCELL_X84_Y4_N54
\FSM|Selector20~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector20~0_combout\ = ( \FSM|RegX\(1) & ( \FSM|RegY\(1) ) ) # ( !\FSM|RegX\(1) & ( \FSM|RegY\(1) & ( (!\FSM|Selector20~1_combout\) # (!\FSM|current_state.E~q\) ) ) ) # ( \FSM|RegX\(1) & ( !\FSM|RegY\(1) & ( ((!\FSM|Selector20~1_combout\) # 
-- ((!\FSM|RegY\(2)) # (\FSM|current_state.E~q\))) # (\FSM|RegY\(0)) ) ) ) # ( !\FSM|RegX\(1) & ( !\FSM|RegY\(1) & ( (!\FSM|Selector20~1_combout\) # ((!\FSM|current_state.E~q\ & ((!\FSM|RegY\(2)) # (\FSM|RegY\(0))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111110011011100111111111101111111111100111111001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_RegY\(0),
	datab => \FSM|ALT_INV_Selector20~1_combout\,
	datac => \FSM|ALT_INV_current_state.E~q\,
	datad => \FSM|ALT_INV_RegY\(2),
	datae => \FSM|ALT_INV_RegX\(1),
	dataf => \FSM|ALT_INV_RegY\(1),
	combout => \FSM|Selector20~0_combout\);

-- Location: MLABCELL_X84_Y4_N24
\FSM|multiplexerSelect[4]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|multiplexerSelect\(4) = ( \FSM|multiplexerSelect\(4) & ( (!\FSM|Selector20~0_combout\) # (\FSM|current_state.B~q\) ) ) # ( !\FSM|multiplexerSelect\(4) & ( (!\FSM|current_state.B~q\ & !\FSM|Selector20~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000000000000111100000000000011111111000011111111111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_current_state.B~q\,
	datad => \FSM|ALT_INV_Selector20~0_combout\,
	dataf => \FSM|ALT_INV_multiplexerSelect\(4),
	combout => \FSM|multiplexerSelect\(4));

-- Location: LABCELL_X81_Y5_N3
\FSM|WideOr5\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|WideOr5~combout\ = ( \FSM|current_state.A~q\ & ( (!\FSM|current_state.G~q\ & (!\FSM|current_state.F~q\ & !\FSM|current_state.E~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000010100000000000001010000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_current_state.G~q\,
	datac => \FSM|ALT_INV_current_state.F~q\,
	datad => \FSM|ALT_INV_current_state.E~q\,
	dataf => \FSM|ALT_INV_current_state.A~q\,
	combout => \FSM|WideOr5~combout\);

-- Location: LABCELL_X81_Y5_N33
\FSM|Selector4~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector4~0_combout\ = ( \FSM|WideOr5~combout\ & ( (!\FSM|RegX\(2) & (\FSM|RegX\(0) & !\FSM|RegX\(1))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001010000000000000101000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_RegX\(2),
	datac => \FSM|ALT_INV_RegX\(0),
	datad => \FSM|ALT_INV_RegX\(1),
	dataf => \FSM|ALT_INV_WideOr5~combout\,
	combout => \FSM|Selector4~0_combout\);

-- Location: LABCELL_X81_Y5_N54
\FSM|enable[1]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|enable\(1) = ( \FSM|Selector4~0_combout\ & ( (!\FSM|current_state.B~q\) # (\FSM|enable\(1)) ) ) # ( !\FSM|Selector4~0_combout\ & ( (\FSM|current_state.B~q\ & \FSM|enable\(1)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111111110000111111111111000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_current_state.B~q\,
	datad => \FSM|ALT_INV_enable\(1),
	dataf => \FSM|ALT_INV_Selector4~0_combout\,
	combout => \FSM|enable\(1));

-- Location: FF_X84_Y5_N47
\reg1|internal_d[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector15~1_combout\,
	sload => VCC,
	ena => \FSM|enable\(1),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg1|internal_d\(0));

-- Location: MLABCELL_X84_Y4_N27
\FSM|Selector19~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector19~1_combout\ = ( !\FSM|RegY\(2) & ( (!\FSM|current_state.H~q\ & (\FSM|current_state.A~q\ & (!\FSM|current_state.D~q\ & \FSM|RegY\(0)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000100000000000000010000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_current_state.H~q\,
	datab => \FSM|ALT_INV_current_state.A~q\,
	datac => \FSM|ALT_INV_current_state.D~q\,
	datad => \FSM|ALT_INV_RegY\(0),
	dataf => \FSM|ALT_INV_RegY\(2),
	combout => \FSM|Selector19~1_combout\);

-- Location: MLABCELL_X84_Y4_N12
\FSM|Selector17~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector17~0_combout\ = ( !\FSM|RegX\(1) & ( \FSM|RegY\(1) & ( (!\FSM|RegX\(2) & (\FSM|current_state.E~q\ & \FSM|RegX\(0))) ) ) ) # ( \FSM|RegX\(1) & ( !\FSM|RegY\(1) & ( (\FSM|Selector19~1_combout\ & !\FSM|current_state.E~q\) ) ) ) # ( 
-- !\FSM|RegX\(1) & ( !\FSM|RegY\(1) & ( (!\FSM|current_state.E~q\ & (((\FSM|Selector19~1_combout\)))) # (\FSM|current_state.E~q\ & (!\FSM|RegX\(2) & ((\FSM|RegX\(0))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011000000111010001100000011000000000000000010100000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_RegX\(2),
	datab => \FSM|ALT_INV_Selector19~1_combout\,
	datac => \FSM|ALT_INV_current_state.E~q\,
	datad => \FSM|ALT_INV_RegX\(0),
	datae => \FSM|ALT_INV_RegX\(1),
	dataf => \FSM|ALT_INV_RegY\(1),
	combout => \FSM|Selector17~0_combout\);

-- Location: MLABCELL_X84_Y4_N21
\FSM|multiplexerSelect[1]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|multiplexerSelect\(1) = ( \FSM|multiplexerSelect\(1) & ( (\FSM|current_state.B~q\) # (\FSM|Selector17~0_combout\) ) ) # ( !\FSM|multiplexerSelect\(1) & ( (\FSM|Selector17~0_combout\ & !\FSM|current_state.B~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100000000001100110000000000110011111111110011001111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_Selector17~0_combout\,
	datad => \FSM|ALT_INV_current_state.B~q\,
	dataf => \FSM|ALT_INV_multiplexerSelect\(1),
	combout => \FSM|multiplexerSelect\(1));

-- Location: LABCELL_X81_Y5_N45
\FSM|Selector7~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector7~0_combout\ = ( \FSM|RegX\(0) ) # ( !\FSM|RegX\(0) & ( (!\FSM|WideOr5~combout\) # ((!\FSM|RegX\(2)) # (\FSM|RegX\(1))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111101011111111111110101111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_WideOr5~combout\,
	datac => \FSM|ALT_INV_RegX\(2),
	datad => \FSM|ALT_INV_RegX\(1),
	dataf => \FSM|ALT_INV_RegX\(0),
	combout => \FSM|Selector7~0_combout\);

-- Location: LABCELL_X81_Y5_N30
\FSM|enable[4]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|enable\(4) = ( \FSM|enable\(4) & ( (!\FSM|Selector7~0_combout\) # (\FSM|current_state.B~q\) ) ) # ( !\FSM|enable\(4) & ( (!\FSM|Selector7~0_combout\ & !\FSM|current_state.B~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100000011000000110000001100000011001111110011111100111111001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_Selector7~0_combout\,
	datac => \FSM|ALT_INV_current_state.B~q\,
	dataf => \FSM|ALT_INV_enable\(4),
	combout => \FSM|enable\(4));

-- Location: FF_X84_Y5_N23
\reg4|internal_d[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector15~1_combout\,
	sload => VCC,
	ena => \FSM|enable\(4),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg4|internal_d\(0));

-- Location: LABCELL_X85_Y4_N45
\FSM|Selector16~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector16~1_combout\ = ( \FSM|RegX\(2) & ( \FSM|RegX\(0) & ( (!\FSM|current_state.H~q\ & (\FSM|current_state.A~q\ & (!\FSM|current_state.E~q\ & !\FSM|current_state.D~q\))) ) ) ) # ( !\FSM|RegX\(2) & ( \FSM|RegX\(0) & ( (!\FSM|current_state.H~q\ & 
-- (\FSM|current_state.A~q\ & (!\FSM|current_state.E~q\ & !\FSM|current_state.D~q\))) ) ) ) # ( \FSM|RegX\(2) & ( !\FSM|RegX\(0) & ( (!\FSM|current_state.H~q\ & (\FSM|current_state.A~q\ & (!\FSM|current_state.E~q\ & !\FSM|current_state.D~q\))) ) ) ) # ( 
-- !\FSM|RegX\(2) & ( !\FSM|RegX\(0) & ( ((!\FSM|current_state.H~q\ & (\FSM|current_state.A~q\ & !\FSM|current_state.D~q\))) # (\FSM|current_state.E~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010111100001111001000000000000000100000000000000010000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_current_state.H~q\,
	datab => \FSM|ALT_INV_current_state.A~q\,
	datac => \FSM|ALT_INV_current_state.E~q\,
	datad => \FSM|ALT_INV_current_state.D~q\,
	datae => \FSM|ALT_INV_RegX\(2),
	dataf => \FSM|ALT_INV_RegX\(0),
	combout => \FSM|Selector16~1_combout\);

-- Location: LABCELL_X85_Y4_N48
\FSM|Selector16~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector16~0_combout\ = ( \FSM|RegY\(0) & ( \FSM|RegX\(1) ) ) # ( !\FSM|RegY\(0) & ( \FSM|RegX\(1) & ( ((!\FSM|Selector16~1_combout\) # ((\FSM|RegY\(2)) # (\FSM|current_state.E~q\))) # (\FSM|RegY\(1)) ) ) ) # ( \FSM|RegY\(0) & ( !\FSM|RegX\(1) & ( 
-- (!\FSM|Selector16~1_combout\) # (!\FSM|current_state.E~q\) ) ) ) # ( !\FSM|RegY\(0) & ( !\FSM|RegX\(1) & ( (!\FSM|Selector16~1_combout\) # ((!\FSM|current_state.E~q\ & ((\FSM|RegY\(2)) # (\FSM|RegY\(1))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1101110011111100111111001111110011011111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_RegY\(1),
	datab => \FSM|ALT_INV_Selector16~1_combout\,
	datac => \FSM|ALT_INV_current_state.E~q\,
	datad => \FSM|ALT_INV_RegY\(2),
	datae => \FSM|ALT_INV_RegY\(0),
	dataf => \FSM|ALT_INV_RegX\(1),
	combout => \FSM|Selector16~0_combout\);

-- Location: MLABCELL_X84_Y4_N36
\FSM|multiplexerSelect[0]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|multiplexerSelect\(0) = ( \FSM|current_state.B~q\ & ( \FSM|multiplexerSelect\(0) ) ) # ( !\FSM|current_state.B~q\ & ( !\FSM|Selector16~0_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000001010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_multiplexerSelect\(0),
	datac => \FSM|ALT_INV_Selector16~0_combout\,
	dataf => \FSM|ALT_INV_current_state.B~q\,
	combout => \FSM|multiplexerSelect\(0));

-- Location: LABCELL_X85_Y4_N3
\FSM|Selector19~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector19~0_combout\ = ( \FSM|RegX\(2) & ( \FSM|RegX\(1) & ( (\FSM|Selector19~1_combout\ & (!\FSM|current_state.E~q\ & \FSM|RegY\(1))) ) ) ) # ( !\FSM|RegX\(2) & ( \FSM|RegX\(1) & ( (!\FSM|current_state.E~q\ & (\FSM|Selector19~1_combout\ & 
-- (\FSM|RegY\(1)))) # (\FSM|current_state.E~q\ & (((\FSM|RegX\(0))))) ) ) ) # ( \FSM|RegX\(2) & ( !\FSM|RegX\(1) & ( (\FSM|Selector19~1_combout\ & (!\FSM|current_state.E~q\ & \FSM|RegY\(1))) ) ) ) # ( !\FSM|RegX\(2) & ( !\FSM|RegX\(1) & ( 
-- (\FSM|Selector19~1_combout\ & (!\FSM|current_state.E~q\ & \FSM|RegY\(1))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010000000100000001000000010000000100001101110000010000000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_Selector19~1_combout\,
	datab => \FSM|ALT_INV_current_state.E~q\,
	datac => \FSM|ALT_INV_RegY\(1),
	datad => \FSM|ALT_INV_RegX\(0),
	datae => \FSM|ALT_INV_RegX\(2),
	dataf => \FSM|ALT_INV_RegX\(1),
	combout => \FSM|Selector19~0_combout\);

-- Location: LABCELL_X85_Y4_N54
\FSM|multiplexerSelect[3]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|multiplexerSelect\(3) = ( \FSM|Selector19~0_combout\ & ( (!\FSM|current_state.B~q\) # (\FSM|multiplexerSelect\(3)) ) ) # ( !\FSM|Selector19~0_combout\ & ( (\FSM|current_state.B~q\ & \FSM|multiplexerSelect\(3)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000110011000000000011001111001100111111111100110011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_current_state.B~q\,
	datad => \FSM|ALT_INV_multiplexerSelect\(3),
	dataf => \FSM|ALT_INV_Selector19~0_combout\,
	combout => \FSM|multiplexerSelect\(3));

-- Location: LABCELL_X85_Y4_N15
\FSM|Selector18~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector18~1_combout\ = ( !\FSM|current_state.D~q\ & ( (\FSM|current_state.A~q\ & (!\FSM|RegY\(2) & (!\FSM|RegY\(0) & !\FSM|current_state.H~q\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100000000000000010000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_current_state.A~q\,
	datab => \FSM|ALT_INV_RegY\(2),
	datac => \FSM|ALT_INV_RegY\(0),
	datad => \FSM|ALT_INV_current_state.H~q\,
	dataf => \FSM|ALT_INV_current_state.D~q\,
	combout => \FSM|Selector18~1_combout\);

-- Location: LABCELL_X85_Y4_N30
\FSM|Selector18~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector18~0_combout\ = ( \FSM|RegY\(1) & ( \FSM|RegX\(1) & ( (!\FSM|current_state.E~q\ & (((\FSM|Selector18~1_combout\)))) # (\FSM|current_state.E~q\ & (!\FSM|RegX\(0) & ((!\FSM|RegX\(2))))) ) ) ) # ( !\FSM|RegY\(1) & ( \FSM|RegX\(1) & ( 
-- (!\FSM|RegX\(0) & (\FSM|current_state.E~q\ & !\FSM|RegX\(2))) ) ) ) # ( \FSM|RegY\(1) & ( !\FSM|RegX\(1) & ( (\FSM|Selector18~1_combout\ & !\FSM|current_state.E~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100000011000000001010000000000011101000110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_RegX\(0),
	datab => \FSM|ALT_INV_Selector18~1_combout\,
	datac => \FSM|ALT_INV_current_state.E~q\,
	datad => \FSM|ALT_INV_RegX\(2),
	datae => \FSM|ALT_INV_RegY\(1),
	dataf => \FSM|ALT_INV_RegX\(1),
	combout => \FSM|Selector18~0_combout\);

-- Location: MLABCELL_X84_Y4_N18
\FSM|multiplexerSelect[2]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|multiplexerSelect\(2) = ( \FSM|multiplexerSelect\(2) & ( (\FSM|current_state.B~q\) # (\FSM|Selector18~0_combout\) ) ) # ( !\FSM|multiplexerSelect\(2) & ( (\FSM|Selector18~0_combout\ & !\FSM|current_state.B~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100000000000011110000000000001111111111110000111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_Selector18~0_combout\,
	datad => \FSM|ALT_INV_current_state.B~q\,
	dataf => \FSM|ALT_INV_multiplexerSelect\(2),
	combout => \FSM|multiplexerSelect\(2));

-- Location: MLABCELL_X84_Y4_N30
\multiplexer|Equal2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Equal2~0_combout\ = ( !\FSM|multiplexerSelect\(2) & ( (!\FSM|multiplexerSelect\(0) & !\FSM|multiplexerSelect\(3)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100000011000000110000001100000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_multiplexerSelect\(0),
	datac => \FSM|ALT_INV_multiplexerSelect\(3),
	dataf => \FSM|ALT_INV_multiplexerSelect\(2),
	combout => \multiplexer|Equal2~0_combout\);

-- Location: MLABCELL_X84_Y5_N15
\multiplexer|Selector15~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector15~0_combout\ = ( \reg4|internal_d\(0) & ( \multiplexer|Equal2~0_combout\ & ( (\multiplexer|Equal1~0_combout\ & ((!\FSM|multiplexerSelect\(4) & (\reg1|internal_d\(0) & \FSM|multiplexerSelect\(1))) # (\FSM|multiplexerSelect\(4) & 
-- ((!\FSM|multiplexerSelect\(1)))))) ) ) ) # ( !\reg4|internal_d\(0) & ( \multiplexer|Equal2~0_combout\ & ( (\multiplexer|Equal1~0_combout\ & (!\FSM|multiplexerSelect\(4) & (\reg1|internal_d\(0) & \FSM|multiplexerSelect\(1)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000001000001000100000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal1~0_combout\,
	datab => \FSM|ALT_INV_multiplexerSelect\(4),
	datac => \reg1|ALT_INV_internal_d\(0),
	datad => \FSM|ALT_INV_multiplexerSelect\(1),
	datae => \reg4|ALT_INV_internal_d\(0),
	dataf => \multiplexer|ALT_INV_Equal2~0_combout\,
	combout => \multiplexer|Selector15~0_combout\);

-- Location: LABCELL_X81_Y5_N27
\FSM|Selector5~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector5~0_combout\ = ( \FSM|WideOr5~combout\ & ( (!\FSM|RegX\(2) & (!\FSM|RegX\(0) & \FSM|RegX\(1))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000101000000000000010100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_RegX\(2),
	datac => \FSM|ALT_INV_RegX\(0),
	datad => \FSM|ALT_INV_RegX\(1),
	dataf => \FSM|ALT_INV_WideOr5~combout\,
	combout => \FSM|Selector5~0_combout\);

-- Location: LABCELL_X81_Y5_N39
\FSM|enable[2]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|enable\(2) = ( \FSM|enable\(2) & ( (\FSM|Selector5~0_combout\) # (\FSM|current_state.B~q\) ) ) # ( !\FSM|enable\(2) & ( (!\FSM|current_state.B~q\ & \FSM|Selector5~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010001000100010001000100010001001110111011101110111011101110111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_current_state.B~q\,
	datab => \FSM|ALT_INV_Selector5~0_combout\,
	dataf => \FSM|ALT_INV_enable\(2),
	combout => \FSM|enable\(2));

-- Location: FF_X83_Y4_N5
\reg2|internal_d[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector15~1_combout\,
	sload => VCC,
	ena => \FSM|enable\(2),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg2|internal_d\(0));

-- Location: MLABCELL_X82_Y3_N9
\reg3|internal_d[0]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \reg3|internal_d[0]~feeder_combout\ = ( \multiplexer|Selector15~1_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \multiplexer|ALT_INV_Selector15~1_combout\,
	combout => \reg3|internal_d[0]~feeder_combout\);

-- Location: LABCELL_X81_Y5_N48
\FSM|Selector6~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector6~0_combout\ = ( \FSM|WideOr5~combout\ & ( (!\FSM|RegX\(2) & (\FSM|RegX\(1) & \FSM|RegX\(0))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000010100000000000001010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_RegX\(2),
	datac => \FSM|ALT_INV_RegX\(1),
	datad => \FSM|ALT_INV_RegX\(0),
	dataf => \FSM|ALT_INV_WideOr5~combout\,
	combout => \FSM|Selector6~0_combout\);

-- Location: LABCELL_X81_Y5_N21
\FSM|enable[3]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|enable\(3) = ( \FSM|Selector6~0_combout\ & ( (!\FSM|current_state.B~q\) # (\FSM|enable\(3)) ) ) # ( !\FSM|Selector6~0_combout\ & ( (\FSM|current_state.B~q\ & \FSM|enable\(3)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010100000101000001010000010110101111101011111010111110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_current_state.B~q\,
	datac => \FSM|ALT_INV_enable\(3),
	dataf => \FSM|ALT_INV_Selector6~0_combout\,
	combout => \FSM|enable\(3));

-- Location: FF_X82_Y3_N11
\reg3|internal_d[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \reg3|internal_d[0]~feeder_combout\,
	ena => \FSM|enable\(3),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg3|internal_d\(0));

-- Location: LABCELL_X83_Y4_N9
\multiplexer|Selector15~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector15~5_combout\ = ( \reg3|internal_d\(0) & ( (!\FSM|multiplexerSelect\(4) & ((\reg2|internal_d\(0)) # (\FSM|multiplexerSelect\(3)))) ) ) # ( !\reg3|internal_d\(0) & ( (!\FSM|multiplexerSelect\(3) & (!\FSM|multiplexerSelect\(4) & 
-- \reg2|internal_d\(0))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000010100000000000001010000001010000111100000101000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_multiplexerSelect\(3),
	datac => \FSM|ALT_INV_multiplexerSelect\(4),
	datad => \reg2|ALT_INV_internal_d\(0),
	dataf => \reg3|ALT_INV_internal_d\(0),
	combout => \multiplexer|Selector15~5_combout\);

-- Location: LABCELL_X83_Y4_N18
\multiplexer|Selector15~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector15~4_combout\ = ( !\FSM|multiplexerSelect\(1) & ( \FSM|multiplexerSelect\(2) & ( (!\FSM|multiplexerSelect\(3) & (\multiplexer|Selector15~5_combout\ & (\multiplexer|Equal1~0_combout\ & !\FSM|multiplexerSelect\(0)))) ) ) ) # ( 
-- !\FSM|multiplexerSelect\(1) & ( !\FSM|multiplexerSelect\(2) & ( (\FSM|multiplexerSelect\(3) & (\multiplexer|Selector15~5_combout\ & (\multiplexer|Equal1~0_combout\ & !\FSM|multiplexerSelect\(0)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000100000000000000000000000000000010000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_multiplexerSelect\(3),
	datab => \multiplexer|ALT_INV_Selector15~5_combout\,
	datac => \multiplexer|ALT_INV_Equal1~0_combout\,
	datad => \FSM|ALT_INV_multiplexerSelect\(0),
	datae => \FSM|ALT_INV_multiplexerSelect\(1),
	dataf => \FSM|ALT_INV_multiplexerSelect\(2),
	combout => \multiplexer|Selector15~4_combout\);

-- Location: LABCELL_X81_Y5_N12
\FSM|Selector10~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector10~0_combout\ = (\FSM|WideOr5~combout\ & (\FSM|RegX\(2) & (\FSM|RegX\(1) & \FSM|RegX\(0))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000001000000000000000100000000000000010000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_WideOr5~combout\,
	datab => \FSM|ALT_INV_RegX\(2),
	datac => \FSM|ALT_INV_RegX\(1),
	datad => \FSM|ALT_INV_RegX\(0),
	combout => \FSM|Selector10~0_combout\);

-- Location: LABCELL_X81_Y5_N24
\FSM|enable[7]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|enable\(7) = ( \FSM|enable\(7) & ( (\FSM|current_state.B~q\) # (\FSM|Selector10~0_combout\) ) ) # ( !\FSM|enable\(7) & ( (\FSM|Selector10~0_combout\ & !\FSM|current_state.B~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011000000110000001100000011000000111111001111110011111100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_Selector10~0_combout\,
	datac => \FSM|ALT_INV_current_state.B~q\,
	dataf => \FSM|ALT_INV_enable\(7),
	combout => \FSM|enable\(7));

-- Location: FF_X83_Y4_N32
\reg7|internal_d[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector15~1_combout\,
	sload => VCC,
	ena => \FSM|enable\(7),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg7|internal_d\(0));

-- Location: MLABCELL_X84_Y4_N51
\multiplexer|Equal0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Equal0~0_combout\ = ( !\FSM|multiplexerSelect\(3) & ( (!\FSM|multiplexerSelect\(2) & (!\FSM|multiplexerSelect\(1) & (!\FSM|multiplexerSelect\(4) & !\FSM|multiplexerSelect\(0)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_multiplexerSelect\(2),
	datab => \FSM|ALT_INV_multiplexerSelect\(1),
	datac => \FSM|ALT_INV_multiplexerSelect\(4),
	datad => \FSM|ALT_INV_multiplexerSelect\(0),
	dataf => \FSM|ALT_INV_multiplexerSelect\(3),
	combout => \multiplexer|Equal0~0_combout\);

-- Location: LABCELL_X83_Y4_N27
\multiplexer|Equal6~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Equal6~0_combout\ = ( !\FSM|multiplexerSelect\(7) & ( \FSM|multiplexerSelect\(5) & ( (\multiplexer|Equal0~0_combout\ & (!\FSM|multiplexerSelect\(6) & (!\FSM|multiplexerSelect\(9) & !\FSM|multiplexerSelect\(8)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal0~0_combout\,
	datab => \FSM|ALT_INV_multiplexerSelect\(6),
	datac => \FSM|ALT_INV_multiplexerSelect\(9),
	datad => \FSM|ALT_INV_multiplexerSelect\(8),
	datae => \FSM|ALT_INV_multiplexerSelect\(7),
	dataf => \FSM|ALT_INV_multiplexerSelect\(5),
	combout => \multiplexer|Equal6~0_combout\);

-- Location: LABCELL_X83_Y4_N0
\multiplexer|Equal0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Equal0~1_combout\ = ( !\FSM|multiplexerSelect\(7) & ( !\FSM|multiplexerSelect\(5) & ( (\multiplexer|Equal0~0_combout\ & (\FSM|multiplexerSelect\(9) & (!\FSM|multiplexerSelect\(8) & !\FSM|multiplexerSelect\(6)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal0~0_combout\,
	datab => \FSM|ALT_INV_multiplexerSelect\(9),
	datac => \FSM|ALT_INV_multiplexerSelect\(8),
	datad => \FSM|ALT_INV_multiplexerSelect\(6),
	datae => \FSM|ALT_INV_multiplexerSelect\(7),
	dataf => \FSM|ALT_INV_multiplexerSelect\(5),
	combout => \multiplexer|Equal0~1_combout\);

-- Location: LABCELL_X81_Y5_N57
\FSM|Selector8~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector8~0_combout\ = ( \FSM|WideOr5~combout\ & ( (!\FSM|RegX\(1) & (\FSM|RegX\(0) & \FSM|RegX\(2))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000010000000100000001000000010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_RegX\(1),
	datab => \FSM|ALT_INV_RegX\(0),
	datac => \FSM|ALT_INV_RegX\(2),
	dataf => \FSM|ALT_INV_WideOr5~combout\,
	combout => \FSM|Selector8~0_combout\);

-- Location: LABCELL_X81_Y5_N0
\FSM|enable[5]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|enable\(5) = ( \FSM|current_state.B~q\ & ( \FSM|enable\(5) ) ) # ( !\FSM|current_state.B~q\ & ( \FSM|Selector8~0_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_Selector8~0_combout\,
	datac => \FSM|ALT_INV_enable\(5),
	dataf => \FSM|ALT_INV_current_state.B~q\,
	combout => \FSM|enable\(5));

-- Location: FF_X83_Y4_N38
\reg5|internal_d[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector15~1_combout\,
	sload => VCC,
	ena => \FSM|enable\(5),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg5|internal_d\(0));

-- Location: MLABCELL_X82_Y3_N54
\reg6|internal_d[0]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \reg6|internal_d[0]~feeder_combout\ = ( \multiplexer|Selector15~1_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \multiplexer|ALT_INV_Selector15~1_combout\,
	combout => \reg6|internal_d[0]~feeder_combout\);

-- Location: LABCELL_X81_Y5_N9
\FSM|Selector9~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector9~0_combout\ = ( \FSM|WideOr5~combout\ & ( (\FSM|RegX\(1) & (!\FSM|RegX\(0) & \FSM|RegX\(2))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000100000001000000010000000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_RegX\(1),
	datab => \FSM|ALT_INV_RegX\(0),
	datac => \FSM|ALT_INV_RegX\(2),
	dataf => \FSM|ALT_INV_WideOr5~combout\,
	combout => \FSM|Selector9~0_combout\);

-- Location: LABCELL_X81_Y5_N51
\FSM|enable[6]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|enable\(6) = ( \FSM|enable\(6) & ( (\FSM|current_state.B~q\) # (\FSM|Selector9~0_combout\) ) ) # ( !\FSM|enable\(6) & ( (\FSM|Selector9~0_combout\ & !\FSM|current_state.B~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011000000110000001100000011000000111111001111110011111100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_Selector9~0_combout\,
	datac => \FSM|ALT_INV_current_state.B~q\,
	dataf => \FSM|ALT_INV_enable\(6),
	combout => \FSM|enable\(6));

-- Location: FF_X82_Y3_N56
\reg6|internal_d[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \reg6|internal_d[0]~feeder_combout\,
	ena => \FSM|enable\(6),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg6|internal_d\(0));

-- Location: LABCELL_X81_Y5_N18
\FSM|ADDSUBselect\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|ADDSUBselect~combout\ = ( \FSM|current_state.G~q\ & ( (!\FSM|enable~0_combout\) # (\FSM|ADDSUBselect~combout\) ) ) # ( !\FSM|current_state.G~q\ & ( (\FSM|ADDSUBselect~combout\ & \FSM|enable~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111111111111000011111111111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_ADDSUBselect~combout\,
	datad => \FSM|ALT_INV_enable~0_combout\,
	dataf => \FSM|ALT_INV_current_state.G~q\,
	combout => \FSM|ADDSUBselect~combout\);

-- Location: LABCELL_X85_Y5_N9
\FSM|enable[9]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|enable\(9) = ( \FSM|enable\(9) & ( (\FSM|current_state.E~q\) # (\FSM|current_state.B~q\) ) ) # ( !\FSM|enable\(9) & ( (!\FSM|current_state.B~q\ & \FSM|current_state.E~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000010101010000000001010101001010101111111110101010111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_current_state.B~q\,
	datad => \FSM|ALT_INV_current_state.E~q\,
	dataf => \FSM|ALT_INV_enable\(9),
	combout => \FSM|enable\(9));

-- Location: FF_X81_Y5_N23
\regA|internal_d[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector15~1_combout\,
	sload => VCC,
	ena => \FSM|enable\(9),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \regA|internal_d\(0));

-- Location: MLABCELL_X82_Y5_N0
\adder|Add0~66\ : cyclonev_lcell_comb
-- Equation(s):
-- \adder|Add0~66_cout\ = CARRY(( \FSM|ADDSUBselect~combout\ ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_ADDSUBselect~combout\,
	cin => GND,
	cout => \adder|Add0~66_cout\);

-- Location: MLABCELL_X82_Y5_N3
\adder|Add0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \adder|Add0~1_sumout\ = SUM(( !\FSM|ADDSUBselect~combout\ $ (!\multiplexer|Selector15~1_combout\) ) + ( \regA|internal_d\(0) ) + ( \adder|Add0~66_cout\ ))
-- \adder|Add0~2\ = CARRY(( !\FSM|ADDSUBselect~combout\ $ (!\multiplexer|Selector15~1_combout\) ) + ( \regA|internal_d\(0) ) + ( \adder|Add0~66_cout\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111110000000000000000000000000000111111110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_ADDSUBselect~combout\,
	datad => \multiplexer|ALT_INV_Selector15~1_combout\,
	dataf => \regA|ALT_INV_internal_d\(0),
	cin => \adder|Add0~66_cout\,
	sumout => \adder|Add0~1_sumout\,
	cout => \adder|Add0~2\);

-- Location: LABCELL_X85_Y5_N57
\FSM|enable[8]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|enable\(8) = ( \FSM|enable\(8) & ( \FSM|enable~0_combout\ & ( \FSM|current_state.B~q\ ) ) ) # ( \FSM|enable\(8) & ( !\FSM|enable~0_combout\ ) ) # ( !\FSM|enable\(8) & ( !\FSM|enable~0_combout\ & ( !\FSM|current_state.B~q\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111100000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \FSM|ALT_INV_current_state.B~q\,
	datae => \FSM|ALT_INV_enable\(8),
	dataf => \FSM|ALT_INV_enable~0_combout\,
	combout => \FSM|enable\(8));

-- Location: FF_X82_Y5_N4
\regG|internal_d[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \adder|Add0~1_sumout\,
	ena => \FSM|enable\(8),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \regG|internal_d\(0));

-- Location: MLABCELL_X82_Y3_N45
\multiplexer|Selector15~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector15~6_combout\ = ( !\FSM|multiplexerSelect\(6) & ( (!\FSM|multiplexerSelect\(9) & (!\FSM|multiplexerSelect\(5) & (\regG|internal_d\(0) & (!\FSM|multiplexerSelect\(7) & \FSM|multiplexerSelect\(8))))) ) ) # ( \FSM|multiplexerSelect\(6) & 
-- ( (!\FSM|multiplexerSelect\(9) & (!\FSM|multiplexerSelect\(5) & (\reg6|internal_d\(0) & (!\FSM|multiplexerSelect\(7) & !\FSM|multiplexerSelect\(8))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0000000000000000000010000000000000001000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_multiplexerSelect\(9),
	datab => \FSM|ALT_INV_multiplexerSelect\(5),
	datac => \reg6|ALT_INV_internal_d\(0),
	datad => \FSM|ALT_INV_multiplexerSelect\(7),
	datae => \FSM|ALT_INV_multiplexerSelect\(6),
	dataf => \FSM|ALT_INV_multiplexerSelect\(8),
	datag => \regG|ALT_INV_internal_d\(0),
	combout => \multiplexer|Selector15~6_combout\);

-- Location: LABCELL_X83_Y4_N39
\multiplexer|Selector15~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector15~3_combout\ = ( \reg5|internal_d\(0) & ( \multiplexer|Selector15~6_combout\ & ( (!\multiplexer|Equal6~0_combout\ & (!\multiplexer|Equal0~0_combout\ & ((!\multiplexer|Equal0~1_combout\) # (!\dataIn[0]~input_o\)))) ) ) ) # ( 
-- !\reg5|internal_d\(0) & ( \multiplexer|Selector15~6_combout\ & ( (!\multiplexer|Equal0~0_combout\ & ((!\multiplexer|Equal0~1_combout\) # (!\dataIn[0]~input_o\))) ) ) ) # ( \reg5|internal_d\(0) & ( !\multiplexer|Selector15~6_combout\ & ( 
-- (!\multiplexer|Equal6~0_combout\ & ((!\multiplexer|Equal0~1_combout\) # (!\dataIn[0]~input_o\))) ) ) ) # ( !\reg5|internal_d\(0) & ( !\multiplexer|Selector15~6_combout\ & ( (!\multiplexer|Equal0~1_combout\) # (!\dataIn[0]~input_o\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111001100101010101000100011110000110000001010000010000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal6~0_combout\,
	datab => \multiplexer|ALT_INV_Equal0~1_combout\,
	datac => \multiplexer|ALT_INV_Equal0~0_combout\,
	datad => \ALT_INV_dataIn[0]~input_o\,
	datae => \reg5|ALT_INV_internal_d\(0),
	dataf => \multiplexer|ALT_INV_Selector15~6_combout\,
	combout => \multiplexer|Selector15~3_combout\);

-- Location: MLABCELL_X84_Y4_N9
\multiplexer|Equal1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Equal1~1_combout\ = ( !\FSM|multiplexerSelect\(2) & ( (!\FSM|multiplexerSelect\(3) & \FSM|multiplexerSelect\(0)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011001100000000001100110000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_multiplexerSelect\(3),
	datad => \FSM|ALT_INV_multiplexerSelect\(0),
	dataf => \FSM|ALT_INV_multiplexerSelect\(2),
	combout => \multiplexer|Equal1~1_combout\);

-- Location: LABCELL_X81_Y5_N15
\FSM|Selector3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|Selector3~0_combout\ = ( \FSM|RegX\(0) ) # ( !\FSM|RegX\(0) & ( (!\FSM|WideOr5~combout\) # ((\FSM|RegX\(1)) # (\FSM|RegX\(2))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010111111111111101011111111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_WideOr5~combout\,
	datac => \FSM|ALT_INV_RegX\(2),
	datad => \FSM|ALT_INV_RegX\(1),
	dataf => \FSM|ALT_INV_RegX\(0),
	combout => \FSM|Selector3~0_combout\);

-- Location: LABCELL_X81_Y5_N6
\FSM|enable[0]\ : cyclonev_lcell_comb
-- Equation(s):
-- \FSM|enable\(0) = ( \FSM|enable\(0) & ( (!\FSM|Selector3~0_combout\) # (\FSM|current_state.B~q\) ) ) # ( !\FSM|enable\(0) & ( (!\FSM|current_state.B~q\ & !\FSM|Selector3~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000000000000111100000000000011111111000011111111111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_current_state.B~q\,
	datad => \FSM|ALT_INV_Selector3~0_combout\,
	dataf => \FSM|ALT_INV_enable\(0),
	combout => \FSM|enable\(0));

-- Location: FF_X82_Y4_N23
\reg0|internal_d[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector15~1_combout\,
	sload => VCC,
	ena => \FSM|enable\(0),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg0|internal_d\(0));

-- Location: MLABCELL_X82_Y4_N57
\multiplexer|Selector15~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector15~2_combout\ = ( \multiplexer|Equal1~0_combout\ & ( (\multiplexer|Equal1~1_combout\ & (!\FSM|multiplexerSelect\(1) & (!\FSM|multiplexerSelect\(4) & \reg0|internal_d\(0)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000010000000000000001000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal1~1_combout\,
	datab => \FSM|ALT_INV_multiplexerSelect\(1),
	datac => \FSM|ALT_INV_multiplexerSelect\(4),
	datad => \reg0|ALT_INV_internal_d\(0),
	dataf => \multiplexer|ALT_INV_Equal1~0_combout\,
	combout => \multiplexer|Selector15~2_combout\);

-- Location: LABCELL_X83_Y4_N24
\multiplexer|Equal8~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Equal8~0_combout\ = ( !\FSM|multiplexerSelect\(5) & ( \FSM|multiplexerSelect\(7) & ( (\multiplexer|Equal0~0_combout\ & (!\FSM|multiplexerSelect\(6) & (!\FSM|multiplexerSelect\(8) & !\FSM|multiplexerSelect\(9)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal0~0_combout\,
	datab => \FSM|ALT_INV_multiplexerSelect\(6),
	datac => \FSM|ALT_INV_multiplexerSelect\(8),
	datad => \FSM|ALT_INV_multiplexerSelect\(9),
	datae => \FSM|ALT_INV_multiplexerSelect\(5),
	dataf => \FSM|ALT_INV_multiplexerSelect\(7),
	combout => \multiplexer|Equal8~0_combout\);

-- Location: LABCELL_X83_Y4_N45
\multiplexer|Selector15~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector15~1_combout\ = ( \multiplexer|Selector15~2_combout\ & ( \multiplexer|Equal8~0_combout\ ) ) # ( !\multiplexer|Selector15~2_combout\ & ( \multiplexer|Equal8~0_combout\ & ( (((!\multiplexer|Selector15~3_combout\) # 
-- (\reg7|internal_d\(0))) # (\multiplexer|Selector15~4_combout\)) # (\multiplexer|Selector15~0_combout\) ) ) ) # ( \multiplexer|Selector15~2_combout\ & ( !\multiplexer|Equal8~0_combout\ ) ) # ( !\multiplexer|Selector15~2_combout\ & ( 
-- !\multiplexer|Equal8~0_combout\ & ( ((!\multiplexer|Selector15~3_combout\) # (\multiplexer|Selector15~4_combout\)) # (\multiplexer|Selector15~0_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111101110111111111111111111111111111011111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Selector15~0_combout\,
	datab => \multiplexer|ALT_INV_Selector15~4_combout\,
	datac => \reg7|ALT_INV_internal_d\(0),
	datad => \multiplexer|ALT_INV_Selector15~3_combout\,
	datae => \multiplexer|ALT_INV_Selector15~2_combout\,
	dataf => \multiplexer|ALT_INV_Equal8~0_combout\,
	combout => \multiplexer|Selector15~1_combout\);

-- Location: FF_X83_Y4_N44
\reg2|internal_d[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector14~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(2),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg2|internal_d\(1));

-- Location: MLABCELL_X84_Y4_N3
\multiplexer|Equal3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Equal3~0_combout\ = ( !\FSM|multiplexerSelect\(3) & ( \FSM|multiplexerSelect\(2) & ( (\multiplexer|Equal1~0_combout\ & (!\FSM|multiplexerSelect\(4) & (!\FSM|multiplexerSelect\(1) & !\FSM|multiplexerSelect\(0)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal1~0_combout\,
	datab => \FSM|ALT_INV_multiplexerSelect\(4),
	datac => \FSM|ALT_INV_multiplexerSelect\(1),
	datad => \FSM|ALT_INV_multiplexerSelect\(0),
	datae => \FSM|ALT_INV_multiplexerSelect\(3),
	dataf => \FSM|ALT_INV_multiplexerSelect\(2),
	combout => \multiplexer|Equal3~0_combout\);

-- Location: FF_X82_Y3_N38
\reg3|internal_d[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector14~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(3),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg3|internal_d\(1));

-- Location: MLABCELL_X84_Y4_N0
\multiplexer|Equal4~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Equal4~0_combout\ = ( !\FSM|multiplexerSelect\(2) & ( \FSM|multiplexerSelect\(3) & ( (\multiplexer|Equal1~0_combout\ & (!\FSM|multiplexerSelect\(4) & (!\FSM|multiplexerSelect\(0) & !\FSM|multiplexerSelect\(1)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal1~0_combout\,
	datab => \FSM|ALT_INV_multiplexerSelect\(4),
	datac => \FSM|ALT_INV_multiplexerSelect\(0),
	datad => \FSM|ALT_INV_multiplexerSelect\(1),
	datae => \FSM|ALT_INV_multiplexerSelect\(2),
	dataf => \FSM|ALT_INV_multiplexerSelect\(3),
	combout => \multiplexer|Equal4~0_combout\);

-- Location: LABCELL_X83_Y4_N15
\multiplexer|Selector14~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector14~5_combout\ = ( \multiplexer|Equal4~0_combout\ & ( ((\reg2|internal_d\(1) & \multiplexer|Equal3~0_combout\)) # (\reg3|internal_d\(1)) ) ) # ( !\multiplexer|Equal4~0_combout\ & ( (\reg2|internal_d\(1) & 
-- \multiplexer|Equal3~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001100000011000000110000001100000011111111110000001111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \reg2|ALT_INV_internal_d\(1),
	datac => \multiplexer|ALT_INV_Equal3~0_combout\,
	datad => \reg3|ALT_INV_internal_d\(1),
	dataf => \multiplexer|ALT_INV_Equal4~0_combout\,
	combout => \multiplexer|Selector14~5_combout\);

-- Location: LABCELL_X80_Y5_N15
\reg7|internal_d[1]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \reg7|internal_d[1]~feeder_combout\ = \multiplexer|Selector14~6_combout\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \multiplexer|ALT_INV_Selector14~6_combout\,
	combout => \reg7|internal_d[1]~feeder_combout\);

-- Location: FF_X80_Y5_N17
\reg7|internal_d[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \reg7|internal_d[1]~feeder_combout\,
	ena => \FSM|enable\(7),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg7|internal_d\(1));

-- Location: FF_X82_Y5_N56
\reg5|internal_d[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \multiplexer|Selector14~6_combout\,
	ena => \FSM|enable\(5),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg5|internal_d\(1));

-- Location: FF_X82_Y4_N26
\reg6|internal_d[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector14~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(6),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg6|internal_d\(1));

-- Location: LABCELL_X83_Y4_N48
\multiplexer|Equal7~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Equal7~0_combout\ = ( \FSM|multiplexerSelect\(6) & ( (!\FSM|multiplexerSelect\(5) & !\FSM|multiplexerSelect\(7)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000010001000100010001000100010001000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_multiplexerSelect\(5),
	datab => \FSM|ALT_INV_multiplexerSelect\(7),
	dataf => \FSM|ALT_INV_multiplexerSelect\(6),
	combout => \multiplexer|Equal7~0_combout\);

-- Location: MLABCELL_X82_Y4_N36
\multiplexer|Selector14~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector14~1_combout\ = ( !\FSM|multiplexerSelect\(8) & ( (\multiplexer|Equal0~0_combout\ & (!\FSM|multiplexerSelect\(9) & (\reg6|internal_d\(1) & \multiplexer|Equal7~0_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000100000000000000010000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal0~0_combout\,
	datab => \FSM|ALT_INV_multiplexerSelect\(9),
	datac => \reg6|ALT_INV_internal_d\(1),
	datad => \multiplexer|ALT_INV_Equal7~0_combout\,
	dataf => \FSM|ALT_INV_multiplexerSelect\(8),
	combout => \multiplexer|Selector14~1_combout\);

-- Location: FF_X82_Y4_N40
\reg1|internal_d[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector14~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(1),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg1|internal_d\(1));

-- Location: FF_X81_Y3_N16
\reg4|internal_d[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector14~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(4),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg4|internal_d\(1));

-- Location: MLABCELL_X82_Y4_N0
\multiplexer|Selector14~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector14~3_combout\ = ( \reg1|internal_d\(1) & ( \reg4|internal_d\(1) & ( (\multiplexer|Equal1~0_combout\ & (\multiplexer|Equal2~0_combout\ & (!\FSM|multiplexerSelect\(4) $ (!\FSM|multiplexerSelect\(1))))) ) ) ) # ( !\reg1|internal_d\(1) & 
-- ( \reg4|internal_d\(1) & ( (\multiplexer|Equal1~0_combout\ & (\FSM|multiplexerSelect\(4) & (\multiplexer|Equal2~0_combout\ & !\FSM|multiplexerSelect\(1)))) ) ) ) # ( \reg1|internal_d\(1) & ( !\reg4|internal_d\(1) & ( (\multiplexer|Equal1~0_combout\ & 
-- (!\FSM|multiplexerSelect\(4) & (\multiplexer|Equal2~0_combout\ & \FSM|multiplexerSelect\(1)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000010000000001000000000000000100000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal1~0_combout\,
	datab => \FSM|ALT_INV_multiplexerSelect\(4),
	datac => \multiplexer|ALT_INV_Equal2~0_combout\,
	datad => \FSM|ALT_INV_multiplexerSelect\(1),
	datae => \reg1|ALT_INV_internal_d\(1),
	dataf => \reg4|ALT_INV_internal_d\(1),
	combout => \multiplexer|Selector14~3_combout\);

-- Location: FF_X82_Y4_N53
\reg0|internal_d[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector14~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(0),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg0|internal_d\(1));

-- Location: MLABCELL_X82_Y4_N42
\multiplexer|Selector14~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector14~2_combout\ = ( \multiplexer|Equal1~0_combout\ & ( (\multiplexer|Equal1~1_combout\ & (!\FSM|multiplexerSelect\(1) & (\reg0|internal_d\(1) & !\FSM|multiplexerSelect\(4)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000100000000000000010000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal1~1_combout\,
	datab => \FSM|ALT_INV_multiplexerSelect\(1),
	datac => \reg0|ALT_INV_internal_d\(1),
	datad => \FSM|ALT_INV_multiplexerSelect\(4),
	dataf => \multiplexer|ALT_INV_Equal1~0_combout\,
	combout => \multiplexer|Selector14~2_combout\);

-- Location: FF_X82_Y3_N52
\regA|internal_d[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector14~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(9),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \regA|internal_d\(1));

-- Location: MLABCELL_X82_Y5_N6
\adder|Add0~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \adder|Add0~5_sumout\ = SUM(( !\FSM|ADDSUBselect~combout\ $ (!\multiplexer|Selector14~6_combout\) ) + ( \regA|internal_d\(1) ) + ( \adder|Add0~2\ ))
-- \adder|Add0~6\ = CARRY(( !\FSM|ADDSUBselect~combout\ $ (!\multiplexer|Selector14~6_combout\) ) + ( \regA|internal_d\(1) ) + ( \adder|Add0~2\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111100001111000000000000000000000011001111001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_ADDSUBselect~combout\,
	datac => \regA|ALT_INV_internal_d\(1),
	datad => \multiplexer|ALT_INV_Selector14~6_combout\,
	cin => \adder|Add0~2\,
	sumout => \adder|Add0~5_sumout\,
	cout => \adder|Add0~6\);

-- Location: FF_X82_Y5_N8
\regG|internal_d[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \adder|Add0~5_sumout\,
	ena => \FSM|enable\(8),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \regG|internal_d\(1));

-- Location: LABCELL_X83_Y4_N30
\multiplexer|Equal9~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Equal9~0_combout\ = ( !\FSM|multiplexerSelect\(5) & ( (\FSM|multiplexerSelect\(8) & (!\FSM|multiplexerSelect\(7) & !\FSM|multiplexerSelect\(6))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100010000000000010001000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_multiplexerSelect\(8),
	datab => \FSM|ALT_INV_multiplexerSelect\(7),
	datad => \FSM|ALT_INV_multiplexerSelect\(6),
	dataf => \FSM|ALT_INV_multiplexerSelect\(5),
	combout => \multiplexer|Equal9~0_combout\);

-- Location: MLABCELL_X82_Y4_N39
\multiplexer|Selector14~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector14~0_combout\ = ( \multiplexer|Equal9~0_combout\ & ( (\multiplexer|Equal0~0_combout\ & (!\FSM|multiplexerSelect\(9) & \regG|internal_d\(1))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000100000001000000010000000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal0~0_combout\,
	datab => \FSM|ALT_INV_multiplexerSelect\(9),
	datac => \regG|ALT_INV_internal_d\(1),
	dataf => \multiplexer|ALT_INV_Equal9~0_combout\,
	combout => \multiplexer|Selector14~0_combout\);

-- Location: MLABCELL_X82_Y4_N30
\multiplexer|Selector14~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector14~4_combout\ = ( \multiplexer|Equal0~1_combout\ & ( !\multiplexer|Selector14~0_combout\ & ( (!\dataIn[1]~input_o\ & (!\multiplexer|Selector14~1_combout\ & (!\multiplexer|Selector14~3_combout\ & !\multiplexer|Selector14~2_combout\))) 
-- ) ) ) # ( !\multiplexer|Equal0~1_combout\ & ( !\multiplexer|Selector14~0_combout\ & ( (!\multiplexer|Selector14~1_combout\ & (!\multiplexer|Selector14~3_combout\ & !\multiplexer|Selector14~2_combout\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100000000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_dataIn[1]~input_o\,
	datab => \multiplexer|ALT_INV_Selector14~1_combout\,
	datac => \multiplexer|ALT_INV_Selector14~3_combout\,
	datad => \multiplexer|ALT_INV_Selector14~2_combout\,
	datae => \multiplexer|ALT_INV_Equal0~1_combout\,
	dataf => \multiplexer|ALT_INV_Selector14~0_combout\,
	combout => \multiplexer|Selector14~4_combout\);

-- Location: MLABCELL_X82_Y5_N54
\multiplexer|Selector14~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector14~6_combout\ = ( \reg5|internal_d\(1) & ( \multiplexer|Selector14~4_combout\ & ( (((\multiplexer|Equal8~0_combout\ & \reg7|internal_d\(1))) # (\multiplexer|Equal6~0_combout\)) # (\multiplexer|Selector14~5_combout\) ) ) ) # ( 
-- !\reg5|internal_d\(1) & ( \multiplexer|Selector14~4_combout\ & ( ((\multiplexer|Equal8~0_combout\ & \reg7|internal_d\(1))) # (\multiplexer|Selector14~5_combout\) ) ) ) # ( \reg5|internal_d\(1) & ( !\multiplexer|Selector14~4_combout\ ) ) # ( 
-- !\reg5|internal_d\(1) & ( !\multiplexer|Selector14~4_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111101010101010111110111011101111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Selector14~5_combout\,
	datab => \multiplexer|ALT_INV_Equal6~0_combout\,
	datac => \multiplexer|ALT_INV_Equal8~0_combout\,
	datad => \reg7|ALT_INV_internal_d\(1),
	datae => \reg5|ALT_INV_internal_d\(1),
	dataf => \multiplexer|ALT_INV_Selector14~4_combout\,
	combout => \multiplexer|Selector14~6_combout\);

-- Location: LABCELL_X80_Y5_N39
\reg3|internal_d[2]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \reg3|internal_d[2]~feeder_combout\ = ( \multiplexer|Selector13~6_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \multiplexer|ALT_INV_Selector13~6_combout\,
	combout => \reg3|internal_d[2]~feeder_combout\);

-- Location: FF_X80_Y5_N40
\reg3|internal_d[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \reg3|internal_d[2]~feeder_combout\,
	ena => \FSM|enable\(3),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg3|internal_d\(2));

-- Location: FF_X83_Y5_N47
\reg2|internal_d[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector13~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(2),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg2|internal_d\(2));

-- Location: LABCELL_X83_Y5_N45
\multiplexer|Selector13~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector13~5_combout\ = (!\multiplexer|Equal3~0_combout\ & (\multiplexer|Equal4~0_combout\ & (\reg3|internal_d\(2)))) # (\multiplexer|Equal3~0_combout\ & (((\multiplexer|Equal4~0_combout\ & \reg3|internal_d\(2))) # (\reg2|internal_d\(2))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001101010111000000110101011100000011010101110000001101010111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal3~0_combout\,
	datab => \multiplexer|ALT_INV_Equal4~0_combout\,
	datac => \reg3|ALT_INV_internal_d\(2),
	datad => \reg2|ALT_INV_internal_d\(2),
	combout => \multiplexer|Selector13~5_combout\);

-- Location: FF_X84_Y3_N35
\reg1|internal_d[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector13~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(1),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg1|internal_d\(2));

-- Location: FF_X84_Y3_N17
\reg4|internal_d[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector13~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(4),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg4|internal_d\(2));

-- Location: MLABCELL_X84_Y3_N0
\multiplexer|Selector13~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector13~3_combout\ = ( !\FSM|multiplexerSelect\(4) & ( \FSM|multiplexerSelect\(1) & ( (\multiplexer|Equal2~0_combout\ & (\multiplexer|Equal1~0_combout\ & \reg1|internal_d\(2))) ) ) ) # ( \FSM|multiplexerSelect\(4) & ( 
-- !\FSM|multiplexerSelect\(1) & ( (\multiplexer|Equal2~0_combout\ & (\multiplexer|Equal1~0_combout\ & \reg4|internal_d\(2))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000001000100000001000000010000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal2~0_combout\,
	datab => \multiplexer|ALT_INV_Equal1~0_combout\,
	datac => \reg1|ALT_INV_internal_d\(2),
	datad => \reg4|ALT_INV_internal_d\(2),
	datae => \FSM|ALT_INV_multiplexerSelect\(4),
	dataf => \FSM|ALT_INV_multiplexerSelect\(1),
	combout => \multiplexer|Selector13~3_combout\);

-- Location: FF_X83_Y3_N35
\reg6|internal_d[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector13~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(6),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg6|internal_d\(2));

-- Location: LABCELL_X83_Y3_N57
\multiplexer|Selector13~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector13~1_combout\ = ( !\FSM|multiplexerSelect\(8) & ( !\FSM|multiplexerSelect\(9) & ( (\multiplexer|Equal0~0_combout\ & (\multiplexer|Equal7~0_combout\ & \reg6|internal_d\(2))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000101000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal0~0_combout\,
	datac => \multiplexer|ALT_INV_Equal7~0_combout\,
	datad => \reg6|ALT_INV_internal_d\(2),
	datae => \FSM|ALT_INV_multiplexerSelect\(8),
	dataf => \FSM|ALT_INV_multiplexerSelect\(9),
	combout => \multiplexer|Selector13~1_combout\);

-- Location: FF_X84_Y3_N38
\reg0|internal_d[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector13~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(0),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg0|internal_d\(2));

-- Location: MLABCELL_X84_Y3_N18
\multiplexer|Selector13~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector13~2_combout\ = ( !\FSM|multiplexerSelect\(4) & ( (\multiplexer|Equal1~1_combout\ & (!\FSM|multiplexerSelect\(1) & (\reg0|internal_d\(2) & \multiplexer|Equal1~0_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000100000000000000010000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal1~1_combout\,
	datab => \FSM|ALT_INV_multiplexerSelect\(1),
	datac => \reg0|ALT_INV_internal_d\(2),
	datad => \multiplexer|ALT_INV_Equal1~0_combout\,
	dataf => \FSM|ALT_INV_multiplexerSelect\(4),
	combout => \multiplexer|Selector13~2_combout\);

-- Location: FF_X82_Y3_N22
\regA|internal_d[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector13~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(9),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \regA|internal_d\(2));

-- Location: MLABCELL_X82_Y5_N9
\adder|Add0~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \adder|Add0~9_sumout\ = SUM(( !\FSM|ADDSUBselect~combout\ $ (!\multiplexer|Selector13~6_combout\) ) + ( \regA|internal_d\(2) ) + ( \adder|Add0~6\ ))
-- \adder|Add0~10\ = CARRY(( !\FSM|ADDSUBselect~combout\ $ (!\multiplexer|Selector13~6_combout\) ) + ( \regA|internal_d\(2) ) + ( \adder|Add0~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111110000000000000000000000000011110000111100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_ADDSUBselect~combout\,
	datac => \multiplexer|ALT_INV_Selector13~6_combout\,
	dataf => \regA|ALT_INV_internal_d\(2),
	cin => \adder|Add0~6\,
	sumout => \adder|Add0~9_sumout\,
	cout => \adder|Add0~10\);

-- Location: FF_X82_Y5_N10
\regG|internal_d[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \adder|Add0~9_sumout\,
	ena => \FSM|enable\(8),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \regG|internal_d\(2));

-- Location: LABCELL_X83_Y3_N18
\multiplexer|Selector13~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector13~0_combout\ = ( !\FSM|multiplexerSelect\(9) & ( (\regG|internal_d\(2) & (\multiplexer|Equal9~0_combout\ & \multiplexer|Equal0~0_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000011000000000000001100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \regG|ALT_INV_internal_d\(2),
	datac => \multiplexer|ALT_INV_Equal9~0_combout\,
	datad => \multiplexer|ALT_INV_Equal0~0_combout\,
	dataf => \FSM|ALT_INV_multiplexerSelect\(9),
	combout => \multiplexer|Selector13~0_combout\);

-- Location: LABCELL_X83_Y3_N6
\multiplexer|Selector13~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector13~4_combout\ = ( !\multiplexer|Selector13~2_combout\ & ( !\multiplexer|Selector13~0_combout\ & ( (!\multiplexer|Selector13~3_combout\ & (!\multiplexer|Selector13~1_combout\ & ((!\multiplexer|Equal0~1_combout\) # 
-- (!\dataIn[2]~input_o\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010000010000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Selector13~3_combout\,
	datab => \multiplexer|ALT_INV_Equal0~1_combout\,
	datac => \multiplexer|ALT_INV_Selector13~1_combout\,
	datad => \ALT_INV_dataIn[2]~input_o\,
	datae => \multiplexer|ALT_INV_Selector13~2_combout\,
	dataf => \multiplexer|ALT_INV_Selector13~0_combout\,
	combout => \multiplexer|Selector13~4_combout\);

-- Location: LABCELL_X80_Y5_N57
\reg7|internal_d[2]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \reg7|internal_d[2]~feeder_combout\ = ( \multiplexer|Selector13~6_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \multiplexer|ALT_INV_Selector13~6_combout\,
	combout => \reg7|internal_d[2]~feeder_combout\);

-- Location: FF_X80_Y5_N58
\reg7|internal_d[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \reg7|internal_d[2]~feeder_combout\,
	ena => \FSM|enable\(7),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg7|internal_d\(2));

-- Location: FF_X83_Y5_N20
\reg5|internal_d[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \multiplexer|Selector13~6_combout\,
	ena => \FSM|enable\(5),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg5|internal_d\(2));

-- Location: LABCELL_X83_Y5_N18
\multiplexer|Selector13~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector13~6_combout\ = ( \reg5|internal_d\(2) & ( \multiplexer|Equal8~0_combout\ & ( ((!\multiplexer|Selector13~4_combout\) # ((\reg7|internal_d\(2)) # (\multiplexer|Equal6~0_combout\))) # (\multiplexer|Selector13~5_combout\) ) ) ) # ( 
-- !\reg5|internal_d\(2) & ( \multiplexer|Equal8~0_combout\ & ( ((!\multiplexer|Selector13~4_combout\) # (\reg7|internal_d\(2))) # (\multiplexer|Selector13~5_combout\) ) ) ) # ( \reg5|internal_d\(2) & ( !\multiplexer|Equal8~0_combout\ & ( 
-- ((!\multiplexer|Selector13~4_combout\) # (\multiplexer|Equal6~0_combout\)) # (\multiplexer|Selector13~5_combout\) ) ) ) # ( !\reg5|internal_d\(2) & ( !\multiplexer|Equal8~0_combout\ & ( (!\multiplexer|Selector13~4_combout\) # 
-- (\multiplexer|Selector13~5_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1101110111011101110111111101111111011101111111111101111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Selector13~5_combout\,
	datab => \multiplexer|ALT_INV_Selector13~4_combout\,
	datac => \multiplexer|ALT_INV_Equal6~0_combout\,
	datad => \reg7|ALT_INV_internal_d\(2),
	datae => \reg5|ALT_INV_internal_d\(2),
	dataf => \multiplexer|ALT_INV_Equal8~0_combout\,
	combout => \multiplexer|Selector13~6_combout\);

-- Location: FF_X82_Y4_N8
\reg1|internal_d[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector12~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(1),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg1|internal_d\(3));

-- Location: FF_X84_Y4_N59
\reg4|internal_d[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector12~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(4),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg4|internal_d\(3));

-- Location: MLABCELL_X82_Y4_N6
\multiplexer|Selector12~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector12~3_combout\ = ( \reg1|internal_d\(3) & ( \reg4|internal_d\(3) & ( (\multiplexer|Equal1~0_combout\ & (\multiplexer|Equal2~0_combout\ & (!\FSM|multiplexerSelect\(1) $ (!\FSM|multiplexerSelect\(4))))) ) ) ) # ( !\reg1|internal_d\(3) & 
-- ( \reg4|internal_d\(3) & ( (\multiplexer|Equal1~0_combout\ & (!\FSM|multiplexerSelect\(1) & (\multiplexer|Equal2~0_combout\ & \FSM|multiplexerSelect\(4)))) ) ) ) # ( \reg1|internal_d\(3) & ( !\reg4|internal_d\(3) & ( (\multiplexer|Equal1~0_combout\ & 
-- (\FSM|multiplexerSelect\(1) & (\multiplexer|Equal2~0_combout\ & !\FSM|multiplexerSelect\(4)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000010000000000000000000001000000000100000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal1~0_combout\,
	datab => \FSM|ALT_INV_multiplexerSelect\(1),
	datac => \multiplexer|ALT_INV_Equal2~0_combout\,
	datad => \FSM|ALT_INV_multiplexerSelect\(4),
	datae => \reg1|ALT_INV_internal_d\(3),
	dataf => \reg4|ALT_INV_internal_d\(3),
	combout => \multiplexer|Selector12~3_combout\);

-- Location: FF_X82_Y4_N14
\reg6|internal_d[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector12~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(6),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg6|internal_d\(3));

-- Location: MLABCELL_X82_Y4_N15
\multiplexer|Selector12~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector12~1_combout\ = ( !\FSM|multiplexerSelect\(8) & ( (\multiplexer|Equal0~0_combout\ & (!\FSM|multiplexerSelect\(9) & (\reg6|internal_d\(3) & \multiplexer|Equal7~0_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000100000000000000010000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal0~0_combout\,
	datab => \FSM|ALT_INV_multiplexerSelect\(9),
	datac => \reg6|ALT_INV_internal_d\(3),
	datad => \multiplexer|ALT_INV_Equal7~0_combout\,
	dataf => \FSM|ALT_INV_multiplexerSelect\(8),
	combout => \multiplexer|Selector12~1_combout\);

-- Location: FF_X82_Y4_N35
\reg0|internal_d[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector12~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(0),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg0|internal_d\(3));

-- Location: MLABCELL_X82_Y4_N54
\multiplexer|Selector12~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector12~2_combout\ = ( \multiplexer|Equal1~0_combout\ & ( (\multiplexer|Equal1~1_combout\ & (!\FSM|multiplexerSelect\(1) & (\reg0|internal_d\(3) & !\FSM|multiplexerSelect\(4)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000100000000000000010000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal1~1_combout\,
	datab => \FSM|ALT_INV_multiplexerSelect\(1),
	datac => \reg0|ALT_INV_internal_d\(3),
	datad => \FSM|ALT_INV_multiplexerSelect\(4),
	dataf => \multiplexer|ALT_INV_Equal1~0_combout\,
	combout => \multiplexer|Selector12~2_combout\);

-- Location: MLABCELL_X82_Y3_N24
\regA|internal_d[3]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \regA|internal_d[3]~feeder_combout\ = \multiplexer|Selector12~6_combout\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \multiplexer|ALT_INV_Selector12~6_combout\,
	combout => \regA|internal_d[3]~feeder_combout\);

-- Location: FF_X82_Y3_N25
\regA|internal_d[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \regA|internal_d[3]~feeder_combout\,
	ena => \FSM|enable\(9),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \regA|internal_d\(3));

-- Location: MLABCELL_X82_Y5_N12
\adder|Add0~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \adder|Add0~13_sumout\ = SUM(( \regA|internal_d\(3) ) + ( !\FSM|ADDSUBselect~combout\ $ (!\multiplexer|Selector12~6_combout\) ) + ( \adder|Add0~10\ ))
-- \adder|Add0~14\ = CARRY(( \regA|internal_d\(3) ) + ( !\FSM|ADDSUBselect~combout\ $ (!\multiplexer|Selector12~6_combout\) ) + ( \adder|Add0~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000110000111100001100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_ADDSUBselect~combout\,
	datac => \multiplexer|ALT_INV_Selector12~6_combout\,
	datad => \regA|ALT_INV_internal_d\(3),
	cin => \adder|Add0~10\,
	sumout => \adder|Add0~13_sumout\,
	cout => \adder|Add0~14\);

-- Location: FF_X82_Y5_N13
\regG|internal_d[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \adder|Add0~13_sumout\,
	ena => \FSM|enable\(8),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \regG|internal_d\(3));

-- Location: LABCELL_X81_Y4_N51
\multiplexer|Selector12~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector12~0_combout\ = ( \multiplexer|Equal0~0_combout\ & ( !\FSM|multiplexerSelect\(9) & ( (\regG|internal_d\(3) & \multiplexer|Equal9~0_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000110000001100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \regG|ALT_INV_internal_d\(3),
	datac => \multiplexer|ALT_INV_Equal9~0_combout\,
	datae => \multiplexer|ALT_INV_Equal0~0_combout\,
	dataf => \FSM|ALT_INV_multiplexerSelect\(9),
	combout => \multiplexer|Selector12~0_combout\);

-- Location: MLABCELL_X82_Y4_N48
\multiplexer|Selector12~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector12~4_combout\ = ( !\multiplexer|Selector12~2_combout\ & ( !\multiplexer|Selector12~0_combout\ & ( (!\multiplexer|Selector12~3_combout\ & (!\multiplexer|Selector12~1_combout\ & ((!\multiplexer|Equal0~1_combout\) # 
-- (!\dataIn[3]~input_o\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000100010000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Selector12~3_combout\,
	datab => \multiplexer|ALT_INV_Selector12~1_combout\,
	datac => \multiplexer|ALT_INV_Equal0~1_combout\,
	datad => \ALT_INV_dataIn[3]~input_o\,
	datae => \multiplexer|ALT_INV_Selector12~2_combout\,
	dataf => \multiplexer|ALT_INV_Selector12~0_combout\,
	combout => \multiplexer|Selector12~4_combout\);

-- Location: FF_X83_Y5_N8
\reg2|internal_d[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector12~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(2),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg2|internal_d\(3));

-- Location: LABCELL_X80_Y5_N27
\reg3|internal_d[3]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \reg3|internal_d[3]~feeder_combout\ = ( \multiplexer|Selector12~6_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \multiplexer|ALT_INV_Selector12~6_combout\,
	combout => \reg3|internal_d[3]~feeder_combout\);

-- Location: FF_X80_Y5_N29
\reg3|internal_d[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \reg3|internal_d[3]~feeder_combout\,
	ena => \FSM|enable\(3),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg3|internal_d\(3));

-- Location: LABCELL_X83_Y5_N6
\multiplexer|Selector12~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector12~5_combout\ = ( \reg3|internal_d\(3) & ( ((\multiplexer|Equal3~0_combout\ & \reg2|internal_d\(3))) # (\multiplexer|Equal4~0_combout\) ) ) # ( !\reg3|internal_d\(3) & ( (\multiplexer|Equal3~0_combout\ & \reg2|internal_d\(3)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111100110011001111110011001100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \multiplexer|ALT_INV_Equal4~0_combout\,
	datac => \multiplexer|ALT_INV_Equal3~0_combout\,
	datad => \reg2|ALT_INV_internal_d\(3),
	dataf => \reg3|ALT_INV_internal_d\(3),
	combout => \multiplexer|Selector12~5_combout\);

-- Location: LABCELL_X80_Y5_N6
\reg7|internal_d[3]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \reg7|internal_d[3]~feeder_combout\ = ( \multiplexer|Selector12~6_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \multiplexer|ALT_INV_Selector12~6_combout\,
	combout => \reg7|internal_d[3]~feeder_combout\);

-- Location: FF_X80_Y5_N7
\reg7|internal_d[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \reg7|internal_d[3]~feeder_combout\,
	ena => \FSM|enable\(7),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg7|internal_d\(3));

-- Location: FF_X83_Y5_N26
\reg5|internal_d[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \multiplexer|Selector12~6_combout\,
	ena => \FSM|enable\(5),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg5|internal_d\(3));

-- Location: LABCELL_X83_Y5_N24
\multiplexer|Selector12~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector12~6_combout\ = ( \reg5|internal_d\(3) & ( \multiplexer|Equal8~0_combout\ & ( (!\multiplexer|Selector12~4_combout\) # (((\reg7|internal_d\(3)) # (\multiplexer|Equal6~0_combout\)) # (\multiplexer|Selector12~5_combout\)) ) ) ) # ( 
-- !\reg5|internal_d\(3) & ( \multiplexer|Equal8~0_combout\ & ( (!\multiplexer|Selector12~4_combout\) # ((\reg7|internal_d\(3)) # (\multiplexer|Selector12~5_combout\)) ) ) ) # ( \reg5|internal_d\(3) & ( !\multiplexer|Equal8~0_combout\ & ( 
-- (!\multiplexer|Selector12~4_combout\) # ((\multiplexer|Equal6~0_combout\) # (\multiplexer|Selector12~5_combout\)) ) ) ) # ( !\reg5|internal_d\(3) & ( !\multiplexer|Equal8~0_combout\ & ( (!\multiplexer|Selector12~4_combout\) # 
-- (\multiplexer|Selector12~5_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1011101110111011101111111011111110111011111111111011111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Selector12~4_combout\,
	datab => \multiplexer|ALT_INV_Selector12~5_combout\,
	datac => \multiplexer|ALT_INV_Equal6~0_combout\,
	datad => \reg7|ALT_INV_internal_d\(3),
	datae => \reg5|ALT_INV_internal_d\(3),
	dataf => \multiplexer|ALT_INV_Equal8~0_combout\,
	combout => \multiplexer|Selector12~6_combout\);

-- Location: FF_X81_Y5_N52
\reg3|internal_d[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector11~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(3),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg3|internal_d\(4));

-- Location: FF_X83_Y5_N44
\reg2|internal_d[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector11~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(2),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg2|internal_d\(4));

-- Location: LABCELL_X83_Y5_N42
\multiplexer|Selector11~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector11~5_combout\ = (!\multiplexer|Equal3~0_combout\ & (\multiplexer|Equal4~0_combout\ & (\reg3|internal_d\(4)))) # (\multiplexer|Equal3~0_combout\ & (((\multiplexer|Equal4~0_combout\ & \reg3|internal_d\(4))) # (\reg2|internal_d\(4))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001101010111000000110101011100000011010101110000001101010111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal3~0_combout\,
	datab => \multiplexer|ALT_INV_Equal4~0_combout\,
	datac => \reg3|ALT_INV_internal_d\(4),
	datad => \reg2|ALT_INV_internal_d\(4),
	combout => \multiplexer|Selector11~5_combout\);

-- Location: FF_X84_Y5_N29
\reg4|internal_d[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector11~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(4),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg4|internal_d\(4));

-- Location: FF_X84_Y5_N14
\reg1|internal_d[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector11~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(1),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg1|internal_d\(4));

-- Location: MLABCELL_X84_Y5_N18
\multiplexer|Selector11~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector11~3_combout\ = ( \multiplexer|Equal1~0_combout\ & ( \multiplexer|Equal2~0_combout\ & ( (!\FSM|multiplexerSelect\(1) & (\FSM|multiplexerSelect\(4) & (\reg4|internal_d\(4)))) # (\FSM|multiplexerSelect\(1) & (!\FSM|multiplexerSelect\(4) 
-- & ((\reg1|internal_d\(4))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000001001000110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_multiplexerSelect\(1),
	datab => \FSM|ALT_INV_multiplexerSelect\(4),
	datac => \reg4|ALT_INV_internal_d\(4),
	datad => \reg1|ALT_INV_internal_d\(4),
	datae => \multiplexer|ALT_INV_Equal1~0_combout\,
	dataf => \multiplexer|ALT_INV_Equal2~0_combout\,
	combout => \multiplexer|Selector11~3_combout\);

-- Location: FF_X84_Y5_N31
\reg0|internal_d[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector11~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(0),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg0|internal_d\(4));

-- Location: LABCELL_X83_Y5_N12
\multiplexer|Selector11~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector11~2_combout\ = ( !\FSM|multiplexerSelect\(1) & ( !\FSM|multiplexerSelect\(4) & ( (\multiplexer|Equal1~1_combout\ & (\multiplexer|Equal1~0_combout\ & \reg0|internal_d\(4))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000011000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \multiplexer|ALT_INV_Equal1~1_combout\,
	datac => \multiplexer|ALT_INV_Equal1~0_combout\,
	datad => \reg0|ALT_INV_internal_d\(4),
	datae => \FSM|ALT_INV_multiplexerSelect\(1),
	dataf => \FSM|ALT_INV_multiplexerSelect\(4),
	combout => \multiplexer|Selector11~2_combout\);

-- Location: FF_X83_Y3_N47
\reg6|internal_d[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector11~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(6),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg6|internal_d\(4));

-- Location: LABCELL_X83_Y3_N45
\multiplexer|Selector11~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector11~1_combout\ = ( \multiplexer|Equal0~0_combout\ & ( (!\FSM|multiplexerSelect\(9) & (!\FSM|multiplexerSelect\(8) & (\multiplexer|Equal7~0_combout\ & \reg6|internal_d\(4)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000010000000000000001000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_multiplexerSelect\(9),
	datab => \FSM|ALT_INV_multiplexerSelect\(8),
	datac => \multiplexer|ALT_INV_Equal7~0_combout\,
	datad => \reg6|ALT_INV_internal_d\(4),
	dataf => \multiplexer|ALT_INV_Equal0~0_combout\,
	combout => \multiplexer|Selector11~1_combout\);

-- Location: FF_X81_Y5_N58
\regA|internal_d[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector11~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(9),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \regA|internal_d\(4));

-- Location: MLABCELL_X82_Y5_N15
\adder|Add0~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \adder|Add0~17_sumout\ = SUM(( \regA|internal_d\(4) ) + ( !\multiplexer|Selector11~6_combout\ $ (!\FSM|ADDSUBselect~combout\) ) + ( \adder|Add0~14\ ))
-- \adder|Add0~18\ = CARRY(( \regA|internal_d\(4) ) + ( !\multiplexer|Selector11~6_combout\ $ (!\FSM|ADDSUBselect~combout\) ) + ( \adder|Add0~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000101001011010010100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Selector11~6_combout\,
	datac => \FSM|ALT_INV_ADDSUBselect~combout\,
	datad => \regA|ALT_INV_internal_d\(4),
	cin => \adder|Add0~14\,
	sumout => \adder|Add0~17_sumout\,
	cout => \adder|Add0~18\);

-- Location: FF_X82_Y5_N16
\regG|internal_d[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \adder|Add0~17_sumout\,
	ena => \FSM|enable\(8),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \regG|internal_d\(4));

-- Location: MLABCELL_X84_Y5_N24
\multiplexer|Selector11~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector11~0_combout\ = ( \regG|internal_d\(4) & ( !\FSM|multiplexerSelect\(9) & ( (\multiplexer|Equal9~0_combout\ & \multiplexer|Equal0~0_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000001010000010100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal9~0_combout\,
	datac => \multiplexer|ALT_INV_Equal0~0_combout\,
	datae => \regG|ALT_INV_internal_d\(4),
	dataf => \FSM|ALT_INV_multiplexerSelect\(9),
	combout => \multiplexer|Selector11~0_combout\);

-- Location: MLABCELL_X84_Y5_N42
\multiplexer|Selector11~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector11~4_combout\ = ( \dataIn[4]~input_o\ & ( !\multiplexer|Selector11~0_combout\ & ( (!\multiplexer|Selector11~3_combout\ & (!\multiplexer|Selector11~2_combout\ & (!\multiplexer|Selector11~1_combout\ & !\multiplexer|Equal0~1_combout\))) 
-- ) ) ) # ( !\dataIn[4]~input_o\ & ( !\multiplexer|Selector11~0_combout\ & ( (!\multiplexer|Selector11~3_combout\ & (!\multiplexer|Selector11~2_combout\ & !\multiplexer|Selector11~1_combout\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000010000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Selector11~3_combout\,
	datab => \multiplexer|ALT_INV_Selector11~2_combout\,
	datac => \multiplexer|ALT_INV_Selector11~1_combout\,
	datad => \multiplexer|ALT_INV_Equal0~1_combout\,
	datae => \ALT_INV_dataIn[4]~input_o\,
	dataf => \multiplexer|ALT_INV_Selector11~0_combout\,
	combout => \multiplexer|Selector11~4_combout\);

-- Location: FF_X83_Y5_N32
\reg5|internal_d[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \multiplexer|Selector11~6_combout\,
	ena => \FSM|enable\(5),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg5|internal_d\(4));

-- Location: FF_X83_Y5_N14
\reg7|internal_d[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector11~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(7),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg7|internal_d\(4));

-- Location: LABCELL_X83_Y5_N30
\multiplexer|Selector11~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector11~6_combout\ = ( \reg5|internal_d\(4) & ( \reg7|internal_d\(4) & ( (((!\multiplexer|Selector11~4_combout\) # (\multiplexer|Equal6~0_combout\)) # (\multiplexer|Equal8~0_combout\)) # (\multiplexer|Selector11~5_combout\) ) ) ) # ( 
-- !\reg5|internal_d\(4) & ( \reg7|internal_d\(4) & ( ((!\multiplexer|Selector11~4_combout\) # (\multiplexer|Equal8~0_combout\)) # (\multiplexer|Selector11~5_combout\) ) ) ) # ( \reg5|internal_d\(4) & ( !\reg7|internal_d\(4) & ( 
-- ((!\multiplexer|Selector11~4_combout\) # (\multiplexer|Equal6~0_combout\)) # (\multiplexer|Selector11~5_combout\) ) ) ) # ( !\reg5|internal_d\(4) & ( !\reg7|internal_d\(4) & ( (!\multiplexer|Selector11~4_combout\) # (\multiplexer|Selector11~5_combout\) ) 
-- ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111101010101111111110101111111111111011101111111111101111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Selector11~5_combout\,
	datab => \multiplexer|ALT_INV_Equal8~0_combout\,
	datac => \multiplexer|ALT_INV_Equal6~0_combout\,
	datad => \multiplexer|ALT_INV_Selector11~4_combout\,
	datae => \reg5|ALT_INV_internal_d\(4),
	dataf => \reg7|ALT_INV_internal_d\(4),
	combout => \multiplexer|Selector11~6_combout\);

-- Location: FF_X84_Y5_N53
\reg0|internal_d[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector10~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(0),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg0|internal_d\(5));

-- Location: MLABCELL_X84_Y5_N0
\multiplexer|Selector10~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector10~2_combout\ = ( \reg0|internal_d\(5) & ( (\multiplexer|Equal1~0_combout\ & (\multiplexer|Equal1~1_combout\ & (!\FSM|multiplexerSelect\(1) & !\FSM|multiplexerSelect\(4)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000010000000000000001000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal1~0_combout\,
	datab => \multiplexer|ALT_INV_Equal1~1_combout\,
	datac => \FSM|ALT_INV_multiplexerSelect\(1),
	datad => \FSM|ALT_INV_multiplexerSelect\(4),
	dataf => \reg0|ALT_INV_internal_d\(5),
	combout => \multiplexer|Selector10~2_combout\);

-- Location: FF_X84_Y5_N8
\reg1|internal_d[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector10~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(1),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg1|internal_d\(5));

-- Location: MLABCELL_X84_Y6_N27
\reg4|internal_d[5]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \reg4|internal_d[5]~feeder_combout\ = ( \multiplexer|Selector10~6_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \multiplexer|ALT_INV_Selector10~6_combout\,
	combout => \reg4|internal_d[5]~feeder_combout\);

-- Location: FF_X84_Y6_N28
\reg4|internal_d[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \reg4|internal_d[5]~feeder_combout\,
	ena => \FSM|enable\(4),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg4|internal_d\(5));

-- Location: MLABCELL_X84_Y5_N6
\multiplexer|Selector10~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector10~3_combout\ = ( \reg1|internal_d\(5) & ( \reg4|internal_d\(5) & ( (\multiplexer|Equal1~0_combout\ & (\multiplexer|Equal2~0_combout\ & (!\FSM|multiplexerSelect\(1) $ (!\FSM|multiplexerSelect\(4))))) ) ) ) # ( !\reg1|internal_d\(5) & 
-- ( \reg4|internal_d\(5) & ( (!\FSM|multiplexerSelect\(1) & (\FSM|multiplexerSelect\(4) & (\multiplexer|Equal1~0_combout\ & \multiplexer|Equal2~0_combout\))) ) ) ) # ( \reg1|internal_d\(5) & ( !\reg4|internal_d\(5) & ( (\FSM|multiplexerSelect\(1) & 
-- (!\FSM|multiplexerSelect\(4) & (\multiplexer|Equal1~0_combout\ & \multiplexer|Equal2~0_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000010000000000000000100000000000000110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_multiplexerSelect\(1),
	datab => \FSM|ALT_INV_multiplexerSelect\(4),
	datac => \multiplexer|ALT_INV_Equal1~0_combout\,
	datad => \multiplexer|ALT_INV_Equal2~0_combout\,
	datae => \reg1|ALT_INV_internal_d\(5),
	dataf => \reg4|ALT_INV_internal_d\(5),
	combout => \multiplexer|Selector10~3_combout\);

-- Location: LABCELL_X85_Y6_N54
\reg6|internal_d[5]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \reg6|internal_d[5]~feeder_combout\ = ( \multiplexer|Selector10~6_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \multiplexer|ALT_INV_Selector10~6_combout\,
	combout => \reg6|internal_d[5]~feeder_combout\);

-- Location: FF_X85_Y6_N55
\reg6|internal_d[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \reg6|internal_d[5]~feeder_combout\,
	ena => \FSM|enable\(6),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg6|internal_d\(5));

-- Location: LABCELL_X85_Y6_N24
\multiplexer|Selector10~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector10~1_combout\ = ( \multiplexer|Equal0~0_combout\ & ( \multiplexer|Equal7~0_combout\ & ( (!\FSM|multiplexerSelect\(9) & (!\FSM|multiplexerSelect\(8) & \reg6|internal_d\(5))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000011000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_multiplexerSelect\(9),
	datac => \FSM|ALT_INV_multiplexerSelect\(8),
	datad => \reg6|ALT_INV_internal_d\(5),
	datae => \multiplexer|ALT_INV_Equal0~0_combout\,
	dataf => \multiplexer|ALT_INV_Equal7~0_combout\,
	combout => \multiplexer|Selector10~1_combout\);

-- Location: FF_X81_Y5_N2
\regA|internal_d[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector10~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(9),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \regA|internal_d\(5));

-- Location: MLABCELL_X82_Y5_N18
\adder|Add0~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \adder|Add0~21_sumout\ = SUM(( \regA|internal_d\(5) ) + ( !\multiplexer|Selector10~6_combout\ $ (!\FSM|ADDSUBselect~combout\) ) + ( \adder|Add0~18\ ))
-- \adder|Add0~22\ = CARRY(( \regA|internal_d\(5) ) + ( !\multiplexer|Selector10~6_combout\ $ (!\FSM|ADDSUBselect~combout\) ) + ( \adder|Add0~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000100110011001100100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Selector10~6_combout\,
	datab => \FSM|ALT_INV_ADDSUBselect~combout\,
	datad => \regA|ALT_INV_internal_d\(5),
	cin => \adder|Add0~18\,
	sumout => \adder|Add0~21_sumout\,
	cout => \adder|Add0~22\);

-- Location: FF_X82_Y5_N19
\regG|internal_d[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \adder|Add0~21_sumout\,
	ena => \FSM|enable\(8),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \regG|internal_d\(5));

-- Location: LABCELL_X85_Y5_N45
\multiplexer|Selector10~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector10~0_combout\ = ( \multiplexer|Equal0~0_combout\ & ( \multiplexer|Equal9~0_combout\ & ( (!\FSM|multiplexerSelect\(9) & \regG|internal_d\(5)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000110000001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_multiplexerSelect\(9),
	datac => \regG|ALT_INV_internal_d\(5),
	datae => \multiplexer|ALT_INV_Equal0~0_combout\,
	dataf => \multiplexer|ALT_INV_Equal9~0_combout\,
	combout => \multiplexer|Selector10~0_combout\);

-- Location: MLABCELL_X84_Y5_N33
\multiplexer|Selector10~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector10~4_combout\ = ( !\multiplexer|Selector10~1_combout\ & ( !\multiplexer|Selector10~0_combout\ & ( (!\multiplexer|Selector10~2_combout\ & (!\multiplexer|Selector10~3_combout\ & ((!\multiplexer|Equal0~1_combout\) # 
-- (!\dataIn[5]~input_o\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100000010000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal0~1_combout\,
	datab => \multiplexer|ALT_INV_Selector10~2_combout\,
	datac => \multiplexer|ALT_INV_Selector10~3_combout\,
	datad => \ALT_INV_dataIn[5]~input_o\,
	datae => \multiplexer|ALT_INV_Selector10~1_combout\,
	dataf => \multiplexer|ALT_INV_Selector10~0_combout\,
	combout => \multiplexer|Selector10~4_combout\);

-- Location: LABCELL_X79_Y5_N15
\reg3|internal_d[5]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \reg3|internal_d[5]~feeder_combout\ = ( \multiplexer|Selector10~6_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \multiplexer|ALT_INV_Selector10~6_combout\,
	combout => \reg3|internal_d[5]~feeder_combout\);

-- Location: FF_X79_Y5_N16
\reg3|internal_d[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \reg3|internal_d[5]~feeder_combout\,
	ena => \FSM|enable\(3),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg3|internal_d\(5));

-- Location: FF_X83_Y5_N38
\reg2|internal_d[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector10~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(2),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg2|internal_d\(5));

-- Location: LABCELL_X83_Y5_N36
\multiplexer|Selector10~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector10~5_combout\ = ( \multiplexer|Equal4~0_combout\ & ( ((\multiplexer|Equal3~0_combout\ & \reg2|internal_d\(5))) # (\reg3|internal_d\(5)) ) ) # ( !\multiplexer|Equal4~0_combout\ & ( (\multiplexer|Equal3~0_combout\ & 
-- \reg2|internal_d\(5)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000001010101000000000101010100001111010111110000111101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal3~0_combout\,
	datac => \reg3|ALT_INV_internal_d\(5),
	datad => \reg2|ALT_INV_internal_d\(5),
	dataf => \multiplexer|ALT_INV_Equal4~0_combout\,
	combout => \multiplexer|Selector10~5_combout\);

-- Location: FF_X85_Y5_N25
\reg5|internal_d[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector10~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(5),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg5|internal_d\(5));

-- Location: FF_X83_Y5_N58
\reg7|internal_d[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector10~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(7),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg7|internal_d\(5));

-- Location: MLABCELL_X84_Y5_N39
\multiplexer|Selector10~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector10~6_combout\ = ( \multiplexer|Equal8~0_combout\ & ( \multiplexer|Equal6~0_combout\ & ( (!\multiplexer|Selector10~4_combout\) # (((\reg7|internal_d\(5)) # (\reg5|internal_d\(5))) # (\multiplexer|Selector10~5_combout\)) ) ) ) # ( 
-- !\multiplexer|Equal8~0_combout\ & ( \multiplexer|Equal6~0_combout\ & ( (!\multiplexer|Selector10~4_combout\) # ((\reg5|internal_d\(5)) # (\multiplexer|Selector10~5_combout\)) ) ) ) # ( \multiplexer|Equal8~0_combout\ & ( !\multiplexer|Equal6~0_combout\ & ( 
-- (!\multiplexer|Selector10~4_combout\) # ((\reg7|internal_d\(5)) # (\multiplexer|Selector10~5_combout\)) ) ) ) # ( !\multiplexer|Equal8~0_combout\ & ( !\multiplexer|Equal6~0_combout\ & ( (!\multiplexer|Selector10~4_combout\) # 
-- (\multiplexer|Selector10~5_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1011101110111011101110111111111110111111101111111011111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Selector10~4_combout\,
	datab => \multiplexer|ALT_INV_Selector10~5_combout\,
	datac => \reg5|ALT_INV_internal_d\(5),
	datad => \reg7|ALT_INV_internal_d\(5),
	datae => \multiplexer|ALT_INV_Equal8~0_combout\,
	dataf => \multiplexer|ALT_INV_Equal6~0_combout\,
	combout => \multiplexer|Selector10~6_combout\);

-- Location: FF_X82_Y4_N29
\reg6|internal_d[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector9~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(6),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg6|internal_d\(6));

-- Location: MLABCELL_X82_Y4_N27
\multiplexer|Selector9~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector9~1_combout\ = ( !\FSM|multiplexerSelect\(8) & ( (\multiplexer|Equal0~0_combout\ & (!\FSM|multiplexerSelect\(9) & (\multiplexer|Equal7~0_combout\ & \reg6|internal_d\(6)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000100000000000000010000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal0~0_combout\,
	datab => \FSM|ALT_INV_multiplexerSelect\(9),
	datac => \multiplexer|ALT_INV_Equal7~0_combout\,
	datad => \reg6|ALT_INV_internal_d\(6),
	dataf => \FSM|ALT_INV_multiplexerSelect\(8),
	combout => \multiplexer|Selector9~1_combout\);

-- Location: FF_X82_Y4_N5
\reg1|internal_d[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector9~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(1),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg1|internal_d\(6));

-- Location: LABCELL_X79_Y4_N12
\reg4|internal_d[6]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \reg4|internal_d[6]~feeder_combout\ = \multiplexer|Selector9~6_combout\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \multiplexer|ALT_INV_Selector9~6_combout\,
	combout => \reg4|internal_d[6]~feeder_combout\);

-- Location: FF_X79_Y4_N13
\reg4|internal_d[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \reg4|internal_d[6]~feeder_combout\,
	ena => \FSM|enable\(4),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg4|internal_d\(6));

-- Location: MLABCELL_X82_Y4_N3
\multiplexer|Selector9~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector9~3_combout\ = ( \reg1|internal_d\(6) & ( \reg4|internal_d\(6) & ( (\multiplexer|Equal1~0_combout\ & (\multiplexer|Equal2~0_combout\ & (!\FSM|multiplexerSelect\(4) $ (!\FSM|multiplexerSelect\(1))))) ) ) ) # ( !\reg1|internal_d\(6) & ( 
-- \reg4|internal_d\(6) & ( (\multiplexer|Equal1~0_combout\ & (\FSM|multiplexerSelect\(4) & (!\FSM|multiplexerSelect\(1) & \multiplexer|Equal2~0_combout\))) ) ) ) # ( \reg1|internal_d\(6) & ( !\reg4|internal_d\(6) & ( (\multiplexer|Equal1~0_combout\ & 
-- (!\FSM|multiplexerSelect\(4) & (\FSM|multiplexerSelect\(1) & \multiplexer|Equal2~0_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000010000000000000100000000000000010100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal1~0_combout\,
	datab => \FSM|ALT_INV_multiplexerSelect\(4),
	datac => \FSM|ALT_INV_multiplexerSelect\(1),
	datad => \multiplexer|ALT_INV_Equal2~0_combout\,
	datae => \reg1|ALT_INV_internal_d\(6),
	dataf => \reg4|ALT_INV_internal_d\(6),
	combout => \multiplexer|Selector9~3_combout\);

-- Location: FF_X82_Y4_N47
\reg0|internal_d[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector9~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(0),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg0|internal_d\(6));

-- Location: MLABCELL_X82_Y4_N45
\multiplexer|Selector9~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector9~2_combout\ = ( \multiplexer|Equal1~0_combout\ & ( (\multiplexer|Equal1~1_combout\ & (!\FSM|multiplexerSelect\(1) & (!\FSM|multiplexerSelect\(4) & \reg0|internal_d\(6)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000010000000000000001000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal1~1_combout\,
	datab => \FSM|ALT_INV_multiplexerSelect\(1),
	datac => \FSM|ALT_INV_multiplexerSelect\(4),
	datad => \reg0|ALT_INV_internal_d\(6),
	dataf => \multiplexer|ALT_INV_Equal1~0_combout\,
	combout => \multiplexer|Selector9~2_combout\);

-- Location: FF_X82_Y3_N1
\regA|internal_d[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector9~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(9),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \regA|internal_d\(6));

-- Location: MLABCELL_X82_Y5_N21
\adder|Add0~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \adder|Add0~25_sumout\ = SUM(( !\FSM|ADDSUBselect~combout\ $ (!\multiplexer|Selector9~6_combout\) ) + ( \regA|internal_d\(6) ) + ( \adder|Add0~22\ ))
-- \adder|Add0~26\ = CARRY(( !\FSM|ADDSUBselect~combout\ $ (!\multiplexer|Selector9~6_combout\) ) + ( \regA|internal_d\(6) ) + ( \adder|Add0~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111100001111000000000000000000000011001111001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_ADDSUBselect~combout\,
	datac => \regA|ALT_INV_internal_d\(6),
	datad => \multiplexer|ALT_INV_Selector9~6_combout\,
	cin => \adder|Add0~22\,
	sumout => \adder|Add0~25_sumout\,
	cout => \adder|Add0~26\);

-- Location: FF_X82_Y5_N23
\regG|internal_d[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \adder|Add0~25_sumout\,
	ena => \FSM|enable\(8),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \regG|internal_d\(6));

-- Location: MLABCELL_X82_Y4_N24
\multiplexer|Selector9~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector9~0_combout\ = ( \multiplexer|Equal9~0_combout\ & ( (\multiplexer|Equal0~0_combout\ & (!\FSM|multiplexerSelect\(9) & \regG|internal_d\(6))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000100000001000000010000000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal0~0_combout\,
	datab => \FSM|ALT_INV_multiplexerSelect\(9),
	datac => \regG|ALT_INV_internal_d\(6),
	dataf => \multiplexer|ALT_INV_Equal9~0_combout\,
	combout => \multiplexer|Selector9~0_combout\);

-- Location: MLABCELL_X82_Y4_N18
\multiplexer|Selector9~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector9~4_combout\ = ( \multiplexer|Equal0~1_combout\ & ( !\multiplexer|Selector9~0_combout\ & ( (!\multiplexer|Selector9~1_combout\ & (!\multiplexer|Selector9~3_combout\ & (!\dataIn[6]~input_o\ & !\multiplexer|Selector9~2_combout\))) ) ) ) 
-- # ( !\multiplexer|Equal0~1_combout\ & ( !\multiplexer|Selector9~0_combout\ & ( (!\multiplexer|Selector9~1_combout\ & (!\multiplexer|Selector9~3_combout\ & !\multiplexer|Selector9~2_combout\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000100000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Selector9~1_combout\,
	datab => \multiplexer|ALT_INV_Selector9~3_combout\,
	datac => \ALT_INV_dataIn[6]~input_o\,
	datad => \multiplexer|ALT_INV_Selector9~2_combout\,
	datae => \multiplexer|ALT_INV_Equal0~1_combout\,
	dataf => \multiplexer|ALT_INV_Selector9~0_combout\,
	combout => \multiplexer|Selector9~4_combout\);

-- Location: FF_X81_Y4_N20
\reg7|internal_d[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector9~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(7),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg7|internal_d\(6));

-- Location: LABCELL_X80_Y4_N3
\reg3|internal_d[6]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \reg3|internal_d[6]~feeder_combout\ = \multiplexer|Selector9~6_combout\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \multiplexer|ALT_INV_Selector9~6_combout\,
	combout => \reg3|internal_d[6]~feeder_combout\);

-- Location: FF_X80_Y4_N4
\reg3|internal_d[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \reg3|internal_d[6]~feeder_combout\,
	ena => \FSM|enable\(3),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg3|internal_d\(6));

-- Location: FF_X81_Y4_N44
\reg2|internal_d[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector9~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(2),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg2|internal_d\(6));

-- Location: LABCELL_X81_Y4_N45
\multiplexer|Selector9~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector9~5_combout\ = ( \multiplexer|Equal3~0_combout\ & ( \multiplexer|Equal4~0_combout\ & ( (\reg2|internal_d\(6)) # (\reg3|internal_d\(6)) ) ) ) # ( !\multiplexer|Equal3~0_combout\ & ( \multiplexer|Equal4~0_combout\ & ( 
-- \reg3|internal_d\(6) ) ) ) # ( \multiplexer|Equal3~0_combout\ & ( !\multiplexer|Equal4~0_combout\ & ( \reg2|internal_d\(6) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000111100110011001100110011111100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \reg3|ALT_INV_internal_d\(6),
	datac => \reg2|ALT_INV_internal_d\(6),
	datae => \multiplexer|ALT_INV_Equal3~0_combout\,
	dataf => \multiplexer|ALT_INV_Equal4~0_combout\,
	combout => \multiplexer|Selector9~5_combout\);

-- Location: FF_X81_Y4_N2
\reg5|internal_d[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \multiplexer|Selector9~6_combout\,
	ena => \FSM|enable\(5),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg5|internal_d\(6));

-- Location: LABCELL_X81_Y4_N0
\multiplexer|Selector9~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector9~6_combout\ = ( \reg5|internal_d\(6) & ( \multiplexer|Equal8~0_combout\ & ( (!\multiplexer|Selector9~4_combout\) # (((\multiplexer|Selector9~5_combout\) # (\reg7|internal_d\(6))) # (\multiplexer|Equal6~0_combout\)) ) ) ) # ( 
-- !\reg5|internal_d\(6) & ( \multiplexer|Equal8~0_combout\ & ( (!\multiplexer|Selector9~4_combout\) # ((\multiplexer|Selector9~5_combout\) # (\reg7|internal_d\(6))) ) ) ) # ( \reg5|internal_d\(6) & ( !\multiplexer|Equal8~0_combout\ & ( 
-- (!\multiplexer|Selector9~4_combout\) # ((\multiplexer|Selector9~5_combout\) # (\multiplexer|Equal6~0_combout\)) ) ) ) # ( !\reg5|internal_d\(6) & ( !\multiplexer|Equal8~0_combout\ & ( (!\multiplexer|Selector9~4_combout\) # 
-- (\multiplexer|Selector9~5_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101011111111101110111111111110101111111111111011111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Selector9~4_combout\,
	datab => \multiplexer|ALT_INV_Equal6~0_combout\,
	datac => \reg7|ALT_INV_internal_d\(6),
	datad => \multiplexer|ALT_INV_Selector9~5_combout\,
	datae => \reg5|ALT_INV_internal_d\(6),
	dataf => \multiplexer|ALT_INV_Equal8~0_combout\,
	combout => \multiplexer|Selector9~6_combout\);

-- Location: FF_X84_Y5_N11
\reg1|internal_d[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector8~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(1),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg1|internal_d\(7));

-- Location: FF_X84_Y5_N59
\reg4|internal_d[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector8~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(4),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg4|internal_d\(7));

-- Location: MLABCELL_X84_Y5_N9
\multiplexer|Selector8~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector8~3_combout\ = ( \reg1|internal_d\(7) & ( \reg4|internal_d\(7) & ( (\multiplexer|Equal2~0_combout\ & (\multiplexer|Equal1~0_combout\ & (!\FSM|multiplexerSelect\(1) $ (!\FSM|multiplexerSelect\(4))))) ) ) ) # ( !\reg1|internal_d\(7) & ( 
-- \reg4|internal_d\(7) & ( (!\FSM|multiplexerSelect\(1) & (\FSM|multiplexerSelect\(4) & (\multiplexer|Equal2~0_combout\ & \multiplexer|Equal1~0_combout\))) ) ) ) # ( \reg1|internal_d\(7) & ( !\reg4|internal_d\(7) & ( (\FSM|multiplexerSelect\(1) & 
-- (!\FSM|multiplexerSelect\(4) & (\multiplexer|Equal2~0_combout\ & \multiplexer|Equal1~0_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000010000000000000000100000000000000110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_multiplexerSelect\(1),
	datab => \FSM|ALT_INV_multiplexerSelect\(4),
	datac => \multiplexer|ALT_INV_Equal2~0_combout\,
	datad => \multiplexer|ALT_INV_Equal1~0_combout\,
	datae => \reg1|ALT_INV_internal_d\(7),
	dataf => \reg4|ALT_INV_internal_d\(7),
	combout => \multiplexer|Selector8~3_combout\);

-- Location: FF_X83_Y3_N10
\reg6|internal_d[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector8~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(6),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg6|internal_d\(7));

-- Location: LABCELL_X83_Y3_N42
\multiplexer|Selector8~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector8~1_combout\ = ( \multiplexer|Equal7~0_combout\ & ( (!\FSM|multiplexerSelect\(9) & (!\FSM|multiplexerSelect\(8) & (\multiplexer|Equal0~0_combout\ & \reg6|internal_d\(7)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000010000000000000001000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_multiplexerSelect\(9),
	datab => \FSM|ALT_INV_multiplexerSelect\(8),
	datac => \multiplexer|ALT_INV_Equal0~0_combout\,
	datad => \reg6|ALT_INV_internal_d\(7),
	dataf => \multiplexer|ALT_INV_Equal7~0_combout\,
	combout => \multiplexer|Selector8~1_combout\);

-- Location: FF_X84_Y5_N38
\reg0|internal_d[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector8~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(0),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg0|internal_d\(7));

-- Location: MLABCELL_X84_Y5_N3
\multiplexer|Selector8~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector8~2_combout\ = ( !\FSM|multiplexerSelect\(1) & ( (\multiplexer|Equal1~0_combout\ & (\multiplexer|Equal1~1_combout\ & (!\FSM|multiplexerSelect\(4) & \reg0|internal_d\(7)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000010000000000000001000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal1~0_combout\,
	datab => \multiplexer|ALT_INV_Equal1~1_combout\,
	datac => \FSM|ALT_INV_multiplexerSelect\(4),
	datad => \reg0|ALT_INV_internal_d\(7),
	dataf => \FSM|ALT_INV_multiplexerSelect\(1),
	combout => \multiplexer|Selector8~2_combout\);

-- Location: FF_X82_Y3_N4
\regA|internal_d[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector8~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(9),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \regA|internal_d\(7));

-- Location: MLABCELL_X82_Y5_N24
\adder|Add0~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \adder|Add0~29_sumout\ = SUM(( \regA|internal_d\(7) ) + ( !\FSM|ADDSUBselect~combout\ $ (!\multiplexer|Selector8~6_combout\) ) + ( \adder|Add0~26\ ))
-- \adder|Add0~30\ = CARRY(( \regA|internal_d\(7) ) + ( !\FSM|ADDSUBselect~combout\ $ (!\multiplexer|Selector8~6_combout\) ) + ( \adder|Add0~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000110000111100001100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_ADDSUBselect~combout\,
	datac => \multiplexer|ALT_INV_Selector8~6_combout\,
	datad => \regA|ALT_INV_internal_d\(7),
	cin => \adder|Add0~26\,
	sumout => \adder|Add0~29_sumout\,
	cout => \adder|Add0~30\);

-- Location: FF_X82_Y5_N25
\regG|internal_d[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \adder|Add0~29_sumout\,
	ena => \FSM|enable\(8),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \regG|internal_d\(7));

-- Location: LABCELL_X85_Y5_N36
\multiplexer|Selector8~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector8~0_combout\ = ( \regG|internal_d\(7) & ( (\multiplexer|Equal9~0_combout\ & (\multiplexer|Equal0~0_combout\ & !\FSM|multiplexerSelect\(9))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000010001000000000001000100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal9~0_combout\,
	datab => \multiplexer|ALT_INV_Equal0~0_combout\,
	datad => \FSM|ALT_INV_multiplexerSelect\(9),
	dataf => \regG|ALT_INV_internal_d\(7),
	combout => \multiplexer|Selector8~0_combout\);

-- Location: MLABCELL_X84_Y5_N54
\multiplexer|Selector8~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector8~4_combout\ = ( \dataIn[7]~input_o\ & ( !\multiplexer|Selector8~0_combout\ & ( (!\multiplexer|Selector8~3_combout\ & (!\multiplexer|Selector8~1_combout\ & (!\multiplexer|Equal0~1_combout\ & !\multiplexer|Selector8~2_combout\))) ) ) ) 
-- # ( !\dataIn[7]~input_o\ & ( !\multiplexer|Selector8~0_combout\ & ( (!\multiplexer|Selector8~3_combout\ & (!\multiplexer|Selector8~1_combout\ & !\multiplexer|Selector8~2_combout\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000100000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Selector8~3_combout\,
	datab => \multiplexer|ALT_INV_Selector8~1_combout\,
	datac => \multiplexer|ALT_INV_Equal0~1_combout\,
	datad => \multiplexer|ALT_INV_Selector8~2_combout\,
	datae => \ALT_INV_dataIn[7]~input_o\,
	dataf => \multiplexer|ALT_INV_Selector8~0_combout\,
	combout => \multiplexer|Selector8~4_combout\);

-- Location: MLABCELL_X82_Y3_N33
\reg3|internal_d[7]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \reg3|internal_d[7]~feeder_combout\ = \multiplexer|Selector8~6_combout\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Selector8~6_combout\,
	combout => \reg3|internal_d[7]~feeder_combout\);

-- Location: FF_X82_Y3_N34
\reg3|internal_d[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \reg3|internal_d[7]~feeder_combout\,
	ena => \FSM|enable\(3),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg3|internal_d\(7));

-- Location: FF_X83_Y5_N41
\reg2|internal_d[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector8~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(2),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg2|internal_d\(7));

-- Location: LABCELL_X83_Y5_N39
\multiplexer|Selector8~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector8~5_combout\ = (!\multiplexer|Equal3~0_combout\ & (\multiplexer|Equal4~0_combout\ & (\reg3|internal_d\(7)))) # (\multiplexer|Equal3~0_combout\ & (((\multiplexer|Equal4~0_combout\ & \reg3|internal_d\(7))) # (\reg2|internal_d\(7))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001101010111000000110101011100000011010101110000001101010111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal3~0_combout\,
	datab => \multiplexer|ALT_INV_Equal4~0_combout\,
	datac => \reg3|ALT_INV_internal_d\(7),
	datad => \reg2|ALT_INV_internal_d\(7),
	combout => \multiplexer|Selector8~5_combout\);

-- Location: FF_X83_Y5_N50
\reg5|internal_d[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \multiplexer|Selector8~6_combout\,
	ena => \FSM|enable\(5),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg5|internal_d\(7));

-- Location: FF_X83_Y5_N16
\reg7|internal_d[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector8~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(7),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg7|internal_d\(7));

-- Location: LABCELL_X83_Y5_N48
\multiplexer|Selector8~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector8~6_combout\ = ( \reg5|internal_d\(7) & ( \reg7|internal_d\(7) & ( (!\multiplexer|Selector8~4_combout\) # (((\multiplexer|Equal8~0_combout\) # (\multiplexer|Equal6~0_combout\)) # (\multiplexer|Selector8~5_combout\)) ) ) ) # ( 
-- !\reg5|internal_d\(7) & ( \reg7|internal_d\(7) & ( (!\multiplexer|Selector8~4_combout\) # ((\multiplexer|Equal8~0_combout\) # (\multiplexer|Selector8~5_combout\)) ) ) ) # ( \reg5|internal_d\(7) & ( !\reg7|internal_d\(7) & ( 
-- (!\multiplexer|Selector8~4_combout\) # ((\multiplexer|Equal6~0_combout\) # (\multiplexer|Selector8~5_combout\)) ) ) ) # ( !\reg5|internal_d\(7) & ( !\reg7|internal_d\(7) & ( (!\multiplexer|Selector8~4_combout\) # (\multiplexer|Selector8~5_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1011101110111011101111111011111110111011111111111011111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Selector8~4_combout\,
	datab => \multiplexer|ALT_INV_Selector8~5_combout\,
	datac => \multiplexer|ALT_INV_Equal6~0_combout\,
	datad => \multiplexer|ALT_INV_Equal8~0_combout\,
	datae => \reg5|ALT_INV_internal_d\(7),
	dataf => \reg7|ALT_INV_internal_d\(7),
	combout => \multiplexer|Selector8~6_combout\);

-- Location: MLABCELL_X82_Y3_N18
\regA|internal_d[8]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \regA|internal_d[8]~feeder_combout\ = ( \multiplexer|Selector7~6_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \multiplexer|ALT_INV_Selector7~6_combout\,
	combout => \regA|internal_d[8]~feeder_combout\);

-- Location: FF_X82_Y3_N19
\regA|internal_d[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \regA|internal_d[8]~feeder_combout\,
	ena => \FSM|enable\(9),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \regA|internal_d\(8));

-- Location: MLABCELL_X82_Y5_N27
\adder|Add0~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \adder|Add0~33_sumout\ = SUM(( !\FSM|ADDSUBselect~combout\ $ (!\multiplexer|Selector7~6_combout\) ) + ( \regA|internal_d\(8) ) + ( \adder|Add0~30\ ))
-- \adder|Add0~34\ = CARRY(( !\FSM|ADDSUBselect~combout\ $ (!\multiplexer|Selector7~6_combout\) ) + ( \regA|internal_d\(8) ) + ( \adder|Add0~30\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111110000000000000000000000000000111111110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \FSM|ALT_INV_ADDSUBselect~combout\,
	datad => \multiplexer|ALT_INV_Selector7~6_combout\,
	dataf => \regA|ALT_INV_internal_d\(8),
	cin => \adder|Add0~30\,
	sumout => \adder|Add0~33_sumout\,
	cout => \adder|Add0~34\);

-- Location: FF_X82_Y5_N29
\regG|internal_d[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \adder|Add0~33_sumout\,
	ena => \FSM|enable\(8),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \regG|internal_d\(8));

-- Location: LABCELL_X83_Y5_N54
\multiplexer|Selector7~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector7~0_combout\ = ( \regG|internal_d\(8) & ( (!\FSM|multiplexerSelect\(9) & (\multiplexer|Equal9~0_combout\ & \multiplexer|Equal0~0_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000101000000000000000000000000000001010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_multiplexerSelect\(9),
	datac => \multiplexer|ALT_INV_Equal9~0_combout\,
	datad => \multiplexer|ALT_INV_Equal0~0_combout\,
	datae => \regG|ALT_INV_internal_d\(8),
	combout => \multiplexer|Selector7~0_combout\);

-- Location: FF_X83_Y6_N47
\reg0|internal_d[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector7~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(0),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg0|internal_d\(8));

-- Location: LABCELL_X83_Y6_N6
\multiplexer|Selector7~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector7~2_combout\ = ( !\FSM|multiplexerSelect\(4) & ( (!\FSM|multiplexerSelect\(1) & (\multiplexer|Equal1~0_combout\ & (\reg0|internal_d\(8) & \multiplexer|Equal1~1_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000010000000000000001000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_multiplexerSelect\(1),
	datab => \multiplexer|ALT_INV_Equal1~0_combout\,
	datac => \reg0|ALT_INV_internal_d\(8),
	datad => \multiplexer|ALT_INV_Equal1~1_combout\,
	dataf => \FSM|ALT_INV_multiplexerSelect\(4),
	combout => \multiplexer|Selector7~2_combout\);

-- Location: IOIBUF_X89_Y8_N21
\dataIn[8]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_dataIn(8),
	o => \dataIn[8]~input_o\);

-- Location: MLABCELL_X84_Y6_N12
\reg4|internal_d[8]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \reg4|internal_d[8]~feeder_combout\ = \multiplexer|Selector7~6_combout\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \multiplexer|ALT_INV_Selector7~6_combout\,
	combout => \reg4|internal_d[8]~feeder_combout\);

-- Location: FF_X84_Y6_N14
\reg4|internal_d[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \reg4|internal_d[8]~feeder_combout\,
	ena => \FSM|enable\(4),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg4|internal_d\(8));

-- Location: MLABCELL_X84_Y6_N57
\reg1|internal_d[8]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \reg1|internal_d[8]~feeder_combout\ = \multiplexer|Selector7~6_combout\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \multiplexer|ALT_INV_Selector7~6_combout\,
	combout => \reg1|internal_d[8]~feeder_combout\);

-- Location: FF_X84_Y6_N59
\reg1|internal_d[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \reg1|internal_d[8]~feeder_combout\,
	ena => \FSM|enable\(1),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg1|internal_d\(8));

-- Location: MLABCELL_X84_Y6_N45
\multiplexer|Selector7~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector7~3_combout\ = ( \reg1|internal_d\(8) & ( \multiplexer|Equal2~0_combout\ & ( (\multiplexer|Equal1~0_combout\ & ((!\FSM|multiplexerSelect\(4) & (\FSM|multiplexerSelect\(1))) # (\FSM|multiplexerSelect\(4) & (!\FSM|multiplexerSelect\(1) 
-- & \reg4|internal_d\(8))))) ) ) ) # ( !\reg1|internal_d\(8) & ( \multiplexer|Equal2~0_combout\ & ( (\FSM|multiplexerSelect\(4) & (!\FSM|multiplexerSelect\(1) & (\reg4|internal_d\(8) & \multiplexer|Equal1~0_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000001000000000000100110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_multiplexerSelect\(4),
	datab => \FSM|ALT_INV_multiplexerSelect\(1),
	datac => \reg4|ALT_INV_internal_d\(8),
	datad => \multiplexer|ALT_INV_Equal1~0_combout\,
	datae => \reg1|ALT_INV_internal_d\(8),
	dataf => \multiplexer|ALT_INV_Equal2~0_combout\,
	combout => \multiplexer|Selector7~3_combout\);

-- Location: FF_X83_Y6_N29
\reg6|internal_d[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector7~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(6),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg6|internal_d\(8));

-- Location: LABCELL_X83_Y6_N54
\multiplexer|Selector7~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector7~1_combout\ = ( !\FSM|multiplexerSelect\(8) & ( (\multiplexer|Equal0~0_combout\ & (!\FSM|multiplexerSelect\(9) & (\multiplexer|Equal7~0_combout\ & \reg6|internal_d\(8)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000100000000000000010000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal0~0_combout\,
	datab => \FSM|ALT_INV_multiplexerSelect\(9),
	datac => \multiplexer|ALT_INV_Equal7~0_combout\,
	datad => \reg6|ALT_INV_internal_d\(8),
	dataf => \FSM|ALT_INV_multiplexerSelect\(8),
	combout => \multiplexer|Selector7~1_combout\);

-- Location: LABCELL_X83_Y6_N24
\multiplexer|Selector7~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector7~4_combout\ = ( !\multiplexer|Selector7~3_combout\ & ( !\multiplexer|Selector7~1_combout\ & ( (!\multiplexer|Selector7~0_combout\ & (!\multiplexer|Selector7~2_combout\ & ((!\dataIn[8]~input_o\) # (!\multiplexer|Equal0~1_combout\)))) 
-- ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000100010000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Selector7~0_combout\,
	datab => \multiplexer|ALT_INV_Selector7~2_combout\,
	datac => \ALT_INV_dataIn[8]~input_o\,
	datad => \multiplexer|ALT_INV_Equal0~1_combout\,
	datae => \multiplexer|ALT_INV_Selector7~3_combout\,
	dataf => \multiplexer|ALT_INV_Selector7~1_combout\,
	combout => \multiplexer|Selector7~4_combout\);

-- Location: FF_X81_Y5_N31
\reg3|internal_d[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector7~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(3),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg3|internal_d\(8));

-- Location: FF_X83_Y5_N5
\reg2|internal_d[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector7~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(2),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg2|internal_d\(8));

-- Location: LABCELL_X83_Y5_N3
\multiplexer|Selector7~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector7~5_combout\ = ( \multiplexer|Equal4~0_combout\ & ( ((\multiplexer|Equal3~0_combout\ & \reg2|internal_d\(8))) # (\reg3|internal_d\(8)) ) ) # ( !\multiplexer|Equal4~0_combout\ & ( (\multiplexer|Equal3~0_combout\ & \reg2|internal_d\(8)) 
-- ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000001010101000000000101010100001111010111110000111101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal3~0_combout\,
	datac => \reg3|ALT_INV_internal_d\(8),
	datad => \reg2|ALT_INV_internal_d\(8),
	dataf => \multiplexer|ALT_INV_Equal4~0_combout\,
	combout => \multiplexer|Selector7~5_combout\);

-- Location: FF_X84_Y6_N44
\reg7|internal_d[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector7~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(7),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg7|internal_d\(8));

-- Location: FF_X83_Y6_N32
\reg5|internal_d[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \multiplexer|Selector7~6_combout\,
	ena => \FSM|enable\(5),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg5|internal_d\(8));

-- Location: LABCELL_X83_Y6_N30
\multiplexer|Selector7~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector7~6_combout\ = ( \reg5|internal_d\(8) & ( \multiplexer|Equal8~0_combout\ & ( (!\multiplexer|Selector7~4_combout\) # (((\reg7|internal_d\(8)) # (\multiplexer|Equal6~0_combout\)) # (\multiplexer|Selector7~5_combout\)) ) ) ) # ( 
-- !\reg5|internal_d\(8) & ( \multiplexer|Equal8~0_combout\ & ( (!\multiplexer|Selector7~4_combout\) # ((\reg7|internal_d\(8)) # (\multiplexer|Selector7~5_combout\)) ) ) ) # ( \reg5|internal_d\(8) & ( !\multiplexer|Equal8~0_combout\ & ( 
-- (!\multiplexer|Selector7~4_combout\) # ((\multiplexer|Equal6~0_combout\) # (\multiplexer|Selector7~5_combout\)) ) ) ) # ( !\reg5|internal_d\(8) & ( !\multiplexer|Equal8~0_combout\ & ( (!\multiplexer|Selector7~4_combout\) # 
-- (\multiplexer|Selector7~5_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1011101110111011101111111011111110111011111111111011111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Selector7~4_combout\,
	datab => \multiplexer|ALT_INV_Selector7~5_combout\,
	datac => \multiplexer|ALT_INV_Equal6~0_combout\,
	datad => \reg7|ALT_INV_internal_d\(8),
	datae => \reg5|ALT_INV_internal_d\(8),
	dataf => \multiplexer|ALT_INV_Equal8~0_combout\,
	combout => \multiplexer|Selector7~6_combout\);

-- Location: LABCELL_X81_Y3_N57
\reg7|internal_d[9]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \reg7|internal_d[9]~feeder_combout\ = \multiplexer|Selector6~6_combout\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Selector6~6_combout\,
	combout => \reg7|internal_d[9]~feeder_combout\);

-- Location: FF_X81_Y3_N58
\reg7|internal_d[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \reg7|internal_d[9]~feeder_combout\,
	ena => \FSM|enable\(7),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg7|internal_d\(9));

-- Location: FF_X84_Y3_N44
\reg1|internal_d[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector6~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(1),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg1|internal_d\(9));

-- Location: FF_X84_Y3_N29
\reg4|internal_d[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector6~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(4),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg4|internal_d\(9));

-- Location: MLABCELL_X84_Y3_N45
\multiplexer|Selector6~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector6~3_combout\ = ( \multiplexer|Equal1~0_combout\ & ( \FSM|multiplexerSelect\(4) & ( (\multiplexer|Equal2~0_combout\ & (!\FSM|multiplexerSelect\(1) & \reg4|internal_d\(9))) ) ) ) # ( \multiplexer|Equal1~0_combout\ & ( 
-- !\FSM|multiplexerSelect\(4) & ( (\multiplexer|Equal2~0_combout\ & (\FSM|multiplexerSelect\(1) & \reg1|internal_d\(9))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000010000000100000000000000000000000001000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal2~0_combout\,
	datab => \FSM|ALT_INV_multiplexerSelect\(1),
	datac => \reg1|ALT_INV_internal_d\(9),
	datad => \reg4|ALT_INV_internal_d\(9),
	datae => \multiplexer|ALT_INV_Equal1~0_combout\,
	dataf => \FSM|ALT_INV_multiplexerSelect\(4),
	combout => \multiplexer|Selector6~3_combout\);

-- Location: FF_X83_Y3_N32
\reg6|internal_d[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector6~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(6),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg6|internal_d\(9));

-- Location: LABCELL_X83_Y3_N30
\multiplexer|Selector6~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector6~1_combout\ = ( \reg6|internal_d\(9) & ( (!\FSM|multiplexerSelect\(9) & (\multiplexer|Equal7~0_combout\ & (\multiplexer|Equal0~0_combout\ & !\FSM|multiplexerSelect\(8)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000100000000000000000000000000000001000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_multiplexerSelect\(9),
	datab => \multiplexer|ALT_INV_Equal7~0_combout\,
	datac => \multiplexer|ALT_INV_Equal0~0_combout\,
	datad => \FSM|ALT_INV_multiplexerSelect\(8),
	datae => \reg6|ALT_INV_internal_d\(9),
	combout => \multiplexer|Selector6~1_combout\);

-- Location: MLABCELL_X82_Y3_N27
\regA|internal_d[9]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \regA|internal_d[9]~feeder_combout\ = \multiplexer|Selector6~6_combout\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Selector6~6_combout\,
	combout => \regA|internal_d[9]~feeder_combout\);

-- Location: FF_X82_Y3_N28
\regA|internal_d[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \regA|internal_d[9]~feeder_combout\,
	ena => \FSM|enable\(9),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \regA|internal_d\(9));

-- Location: MLABCELL_X82_Y5_N30
\adder|Add0~37\ : cyclonev_lcell_comb
-- Equation(s):
-- \adder|Add0~37_sumout\ = SUM(( \regA|internal_d\(9) ) + ( !\FSM|ADDSUBselect~combout\ $ (!\multiplexer|Selector6~6_combout\) ) + ( \adder|Add0~34\ ))
-- \adder|Add0~38\ = CARRY(( \regA|internal_d\(9) ) + ( !\FSM|ADDSUBselect~combout\ $ (!\multiplexer|Selector6~6_combout\) ) + ( \adder|Add0~34\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000110000111100001100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_ADDSUBselect~combout\,
	datac => \multiplexer|ALT_INV_Selector6~6_combout\,
	datad => \regA|ALT_INV_internal_d\(9),
	cin => \adder|Add0~34\,
	sumout => \adder|Add0~37_sumout\,
	cout => \adder|Add0~38\);

-- Location: FF_X82_Y5_N31
\regG|internal_d[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \adder|Add0~37_sumout\,
	ena => \FSM|enable\(8),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \regG|internal_d\(9));

-- Location: LABCELL_X83_Y5_N0
\multiplexer|Selector6~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector6~0_combout\ = ( !\FSM|multiplexerSelect\(9) & ( (\multiplexer|Equal0~0_combout\ & (\regG|internal_d\(9) & \multiplexer|Equal9~0_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000011000000000000001100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \multiplexer|ALT_INV_Equal0~0_combout\,
	datac => \regG|ALT_INV_internal_d\(9),
	datad => \multiplexer|ALT_INV_Equal9~0_combout\,
	dataf => \FSM|ALT_INV_multiplexerSelect\(9),
	combout => \multiplexer|Selector6~0_combout\);

-- Location: IOIBUF_X86_Y0_N35
\dataIn[9]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_dataIn(9),
	o => \dataIn[9]~input_o\);

-- Location: FF_X84_Y3_N41
\reg0|internal_d[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector6~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(0),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg0|internal_d\(9));

-- Location: MLABCELL_X84_Y3_N57
\multiplexer|Selector6~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector6~2_combout\ = ( \multiplexer|Equal1~0_combout\ & ( !\FSM|multiplexerSelect\(4) & ( (\multiplexer|Equal1~1_combout\ & (!\FSM|multiplexerSelect\(1) & \reg0|internal_d\(9))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000001000000010000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal1~1_combout\,
	datab => \FSM|ALT_INV_multiplexerSelect\(1),
	datac => \reg0|ALT_INV_internal_d\(9),
	datae => \multiplexer|ALT_INV_Equal1~0_combout\,
	dataf => \FSM|ALT_INV_multiplexerSelect\(4),
	combout => \multiplexer|Selector6~2_combout\);

-- Location: LABCELL_X83_Y3_N24
\multiplexer|Selector6~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector6~4_combout\ = ( \dataIn[9]~input_o\ & ( !\multiplexer|Selector6~2_combout\ & ( (!\multiplexer|Selector6~3_combout\ & (!\multiplexer|Selector6~1_combout\ & (!\multiplexer|Selector6~0_combout\ & !\multiplexer|Equal0~1_combout\))) ) ) ) 
-- # ( !\dataIn[9]~input_o\ & ( !\multiplexer|Selector6~2_combout\ & ( (!\multiplexer|Selector6~3_combout\ & (!\multiplexer|Selector6~1_combout\ & !\multiplexer|Selector6~0_combout\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000010000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Selector6~3_combout\,
	datab => \multiplexer|ALT_INV_Selector6~1_combout\,
	datac => \multiplexer|ALT_INV_Selector6~0_combout\,
	datad => \multiplexer|ALT_INV_Equal0~1_combout\,
	datae => \ALT_INV_dataIn[9]~input_o\,
	dataf => \multiplexer|ALT_INV_Selector6~2_combout\,
	combout => \multiplexer|Selector6~4_combout\);

-- Location: FF_X83_Y3_N2
\reg5|internal_d[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \multiplexer|Selector6~6_combout\,
	ena => \FSM|enable\(5),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg5|internal_d\(9));

-- Location: MLABCELL_X82_Y3_N15
\reg3|internal_d[9]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \reg3|internal_d[9]~feeder_combout\ = \multiplexer|Selector6~6_combout\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Selector6~6_combout\,
	combout => \reg3|internal_d[9]~feeder_combout\);

-- Location: FF_X82_Y3_N16
\reg3|internal_d[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \reg3|internal_d[9]~feeder_combout\,
	ena => \FSM|enable\(3),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg3|internal_d\(9));

-- Location: FF_X83_Y3_N53
\reg2|internal_d[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector6~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(2),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg2|internal_d\(9));

-- Location: LABCELL_X83_Y3_N39
\multiplexer|Selector6~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector6~5_combout\ = ( \reg2|internal_d\(9) & ( ((\multiplexer|Equal4~0_combout\ & \reg3|internal_d\(9))) # (\multiplexer|Equal3~0_combout\) ) ) # ( !\reg2|internal_d\(9) & ( (\multiplexer|Equal4~0_combout\ & \reg3|internal_d\(9)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000001010101000000000101010100001111010111110000111101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal4~0_combout\,
	datac => \multiplexer|ALT_INV_Equal3~0_combout\,
	datad => \reg3|ALT_INV_internal_d\(9),
	dataf => \reg2|ALT_INV_internal_d\(9),
	combout => \multiplexer|Selector6~5_combout\);

-- Location: LABCELL_X83_Y3_N0
\multiplexer|Selector6~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector6~6_combout\ = ( \reg5|internal_d\(9) & ( \multiplexer|Selector6~5_combout\ ) ) # ( !\reg5|internal_d\(9) & ( \multiplexer|Selector6~5_combout\ ) ) # ( \reg5|internal_d\(9) & ( !\multiplexer|Selector6~5_combout\ & ( 
-- (!\multiplexer|Selector6~4_combout\) # (((\reg7|internal_d\(9) & \multiplexer|Equal8~0_combout\)) # (\multiplexer|Equal6~0_combout\)) ) ) ) # ( !\reg5|internal_d\(9) & ( !\multiplexer|Selector6~5_combout\ & ( (!\multiplexer|Selector6~4_combout\) # 
-- ((\reg7|internal_d\(9) & \multiplexer|Equal8~0_combout\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110011011101110011111101111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \reg7|ALT_INV_internal_d\(9),
	datab => \multiplexer|ALT_INV_Selector6~4_combout\,
	datac => \multiplexer|ALT_INV_Equal6~0_combout\,
	datad => \multiplexer|ALT_INV_Equal8~0_combout\,
	datae => \reg5|ALT_INV_internal_d\(9),
	dataf => \multiplexer|ALT_INV_Selector6~5_combout\,
	combout => \multiplexer|Selector6~6_combout\);

-- Location: FF_X83_Y3_N56
\reg2|internal_d[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector5~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(2),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg2|internal_d\(10));

-- Location: FF_X82_Y3_N13
\reg3|internal_d[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector5~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(3),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg3|internal_d\(10));

-- Location: LABCELL_X83_Y3_N21
\multiplexer|Selector5~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector5~5_combout\ = ( \reg3|internal_d\(10) & ( ((\multiplexer|Equal3~0_combout\ & \reg2|internal_d\(10))) # (\multiplexer|Equal4~0_combout\) ) ) # ( !\reg3|internal_d\(10) & ( (\multiplexer|Equal3~0_combout\ & \reg2|internal_d\(10)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111101010101010111110101010101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal4~0_combout\,
	datac => \multiplexer|ALT_INV_Equal3~0_combout\,
	datad => \reg2|ALT_INV_internal_d\(10),
	dataf => \reg3|ALT_INV_internal_d\(10),
	combout => \multiplexer|Selector5~5_combout\);

-- Location: FF_X81_Y3_N29
\reg7|internal_d[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector5~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(7),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg7|internal_d\(10));

-- Location: FF_X83_Y3_N14
\reg5|internal_d[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \multiplexer|Selector5~6_combout\,
	ena => \FSM|enable\(5),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg5|internal_d\(10));

-- Location: FF_X84_Y3_N56
\reg0|internal_d[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector5~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(0),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg0|internal_d\(10));

-- Location: MLABCELL_X84_Y3_N51
\multiplexer|Selector5~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector5~2_combout\ = ( !\FSM|multiplexerSelect\(1) & ( (\multiplexer|Equal1~1_combout\ & (!\FSM|multiplexerSelect\(4) & (\multiplexer|Equal1~0_combout\ & \reg0|internal_d\(10)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000100000000000000010000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal1~1_combout\,
	datab => \FSM|ALT_INV_multiplexerSelect\(4),
	datac => \multiplexer|ALT_INV_Equal1~0_combout\,
	datad => \reg0|ALT_INV_internal_d\(10),
	dataf => \FSM|ALT_INV_multiplexerSelect\(1),
	combout => \multiplexer|Selector5~2_combout\);

-- Location: FF_X82_Y3_N26
\regA|internal_d[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector5~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(9),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \regA|internal_d\(10));

-- Location: MLABCELL_X82_Y5_N33
\adder|Add0~41\ : cyclonev_lcell_comb
-- Equation(s):
-- \adder|Add0~41_sumout\ = SUM(( !\FSM|ADDSUBselect~combout\ $ (!\multiplexer|Selector5~6_combout\) ) + ( \regA|internal_d\(10) ) + ( \adder|Add0~38\ ))
-- \adder|Add0~42\ = CARRY(( !\FSM|ADDSUBselect~combout\ $ (!\multiplexer|Selector5~6_combout\) ) + ( \regA|internal_d\(10) ) + ( \adder|Add0~38\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111100001111000000000000000000000011001111001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_ADDSUBselect~combout\,
	datac => \regA|ALT_INV_internal_d\(10),
	datad => \multiplexer|ALT_INV_Selector5~6_combout\,
	cin => \adder|Add0~38\,
	sumout => \adder|Add0~41_sumout\,
	cout => \adder|Add0~42\);

-- Location: FF_X82_Y5_N35
\regG|internal_d[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \adder|Add0~41_sumout\,
	ena => \FSM|enable\(8),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \regG|internal_d\(10));

-- Location: LABCELL_X83_Y3_N36
\multiplexer|Selector5~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector5~0_combout\ = ( !\FSM|multiplexerSelect\(9) & ( (\multiplexer|Equal9~0_combout\ & (\multiplexer|Equal0~0_combout\ & \regG|internal_d\(10))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000011000000000000001100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \multiplexer|ALT_INV_Equal9~0_combout\,
	datac => \multiplexer|ALT_INV_Equal0~0_combout\,
	datad => \regG|ALT_INV_internal_d\(10),
	dataf => \FSM|ALT_INV_multiplexerSelect\(9),
	combout => \multiplexer|Selector5~0_combout\);

-- Location: IOIBUF_X86_Y0_N18
\dataIn[10]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_dataIn(10),
	o => \dataIn[10]~input_o\);

-- Location: FF_X82_Y4_N11
\reg1|internal_d[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector5~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(1),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg1|internal_d\(10));

-- Location: FF_X84_Y4_N37
\reg4|internal_d[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector5~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(4),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg4|internal_d\(10));

-- Location: MLABCELL_X82_Y4_N9
\multiplexer|Selector5~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector5~3_combout\ = ( \reg1|internal_d\(10) & ( \reg4|internal_d\(10) & ( (\multiplexer|Equal1~0_combout\ & (\multiplexer|Equal2~0_combout\ & (!\FSM|multiplexerSelect\(1) $ (!\FSM|multiplexerSelect\(4))))) ) ) ) # ( !\reg1|internal_d\(10) 
-- & ( \reg4|internal_d\(10) & ( (\multiplexer|Equal1~0_combout\ & (!\FSM|multiplexerSelect\(1) & (\FSM|multiplexerSelect\(4) & \multiplexer|Equal2~0_combout\))) ) ) ) # ( \reg1|internal_d\(10) & ( !\reg4|internal_d\(10) & ( (\multiplexer|Equal1~0_combout\ & 
-- (\FSM|multiplexerSelect\(1) & (!\FSM|multiplexerSelect\(4) & \multiplexer|Equal2~0_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000001000000000000000001000000000000010100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal1~0_combout\,
	datab => \FSM|ALT_INV_multiplexerSelect\(1),
	datac => \FSM|ALT_INV_multiplexerSelect\(4),
	datad => \multiplexer|ALT_INV_Equal2~0_combout\,
	datae => \reg1|ALT_INV_internal_d\(10),
	dataf => \reg4|ALT_INV_internal_d\(10),
	combout => \multiplexer|Selector5~3_combout\);

-- Location: FF_X83_Y3_N28
\reg6|internal_d[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector5~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(6),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg6|internal_d\(10));

-- Location: MLABCELL_X84_Y3_N24
\multiplexer|Selector5~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector5~1_combout\ = ( !\FSM|multiplexerSelect\(9) & ( (\multiplexer|Equal0~0_combout\ & (!\FSM|multiplexerSelect\(8) & (\reg6|internal_d\(10) & \multiplexer|Equal7~0_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000100000000000000010000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal0~0_combout\,
	datab => \FSM|ALT_INV_multiplexerSelect\(8),
	datac => \reg6|ALT_INV_internal_d\(10),
	datad => \multiplexer|ALT_INV_Equal7~0_combout\,
	dataf => \FSM|ALT_INV_multiplexerSelect\(9),
	combout => \multiplexer|Selector5~1_combout\);

-- Location: LABCELL_X83_Y3_N48
\multiplexer|Selector5~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector5~4_combout\ = ( !\multiplexer|Selector5~3_combout\ & ( !\multiplexer|Selector5~1_combout\ & ( (!\multiplexer|Selector5~2_combout\ & (!\multiplexer|Selector5~0_combout\ & ((!\dataIn[10]~input_o\) # (!\multiplexer|Equal0~1_combout\)))) 
-- ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000100010000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Selector5~2_combout\,
	datab => \multiplexer|ALT_INV_Selector5~0_combout\,
	datac => \ALT_INV_dataIn[10]~input_o\,
	datad => \multiplexer|ALT_INV_Equal0~1_combout\,
	datae => \multiplexer|ALT_INV_Selector5~3_combout\,
	dataf => \multiplexer|ALT_INV_Selector5~1_combout\,
	combout => \multiplexer|Selector5~4_combout\);

-- Location: LABCELL_X83_Y3_N12
\multiplexer|Selector5~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector5~6_combout\ = ( \reg5|internal_d\(10) & ( \multiplexer|Selector5~4_combout\ & ( (((\reg7|internal_d\(10) & \multiplexer|Equal8~0_combout\)) # (\multiplexer|Equal6~0_combout\)) # (\multiplexer|Selector5~5_combout\) ) ) ) # ( 
-- !\reg5|internal_d\(10) & ( \multiplexer|Selector5~4_combout\ & ( ((\reg7|internal_d\(10) & \multiplexer|Equal8~0_combout\)) # (\multiplexer|Selector5~5_combout\) ) ) ) # ( \reg5|internal_d\(10) & ( !\multiplexer|Selector5~4_combout\ ) ) # ( 
-- !\reg5|internal_d\(10) & ( !\multiplexer|Selector5~4_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111101010101011101110101111101111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Selector5~5_combout\,
	datab => \reg7|ALT_INV_internal_d\(10),
	datac => \multiplexer|ALT_INV_Equal6~0_combout\,
	datad => \multiplexer|ALT_INV_Equal8~0_combout\,
	datae => \reg5|ALT_INV_internal_d\(10),
	dataf => \multiplexer|ALT_INV_Selector5~4_combout\,
	combout => \multiplexer|Selector5~6_combout\);

-- Location: MLABCELL_X82_Y3_N6
\reg3|internal_d[11]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \reg3|internal_d[11]~feeder_combout\ = ( \multiplexer|Selector4~6_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \multiplexer|ALT_INV_Selector4~6_combout\,
	combout => \reg3|internal_d[11]~feeder_combout\);

-- Location: FF_X82_Y3_N7
\reg3|internal_d[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \reg3|internal_d[11]~feeder_combout\,
	ena => \FSM|enable\(3),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg3|internal_d\(11));

-- Location: FF_X81_Y4_N26
\reg2|internal_d[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector4~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(2),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg2|internal_d\(11));

-- Location: LABCELL_X81_Y4_N24
\multiplexer|Selector4~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector4~5_combout\ = ( \multiplexer|Equal3~0_combout\ & ( ((\reg3|internal_d\(11) & \multiplexer|Equal4~0_combout\)) # (\reg2|internal_d\(11)) ) ) # ( !\multiplexer|Equal3~0_combout\ & ( (\reg3|internal_d\(11) & 
-- \multiplexer|Equal4~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001100000011000000110000001100000011111111110000001111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \reg3|ALT_INV_internal_d\(11),
	datac => \multiplexer|ALT_INV_Equal4~0_combout\,
	datad => \reg2|ALT_INV_internal_d\(11),
	dataf => \multiplexer|ALT_INV_Equal3~0_combout\,
	combout => \multiplexer|Selector4~5_combout\);

-- Location: FF_X83_Y6_N44
\reg0|internal_d[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector4~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(0),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg0|internal_d\(11));

-- Location: LABCELL_X83_Y6_N0
\multiplexer|Selector4~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector4~2_combout\ = ( !\FSM|multiplexerSelect\(4) & ( (\multiplexer|Equal1~1_combout\ & (\multiplexer|Equal1~0_combout\ & (!\FSM|multiplexerSelect\(1) & \reg0|internal_d\(11)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000010000000000000001000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal1~1_combout\,
	datab => \multiplexer|ALT_INV_Equal1~0_combout\,
	datac => \FSM|ALT_INV_multiplexerSelect\(1),
	datad => \reg0|ALT_INV_internal_d\(11),
	dataf => \FSM|ALT_INV_multiplexerSelect\(4),
	combout => \multiplexer|Selector4~2_combout\);

-- Location: FF_X83_Y6_N13
\reg6|internal_d[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector4~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(6),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg6|internal_d\(11));

-- Location: MLABCELL_X82_Y6_N15
\multiplexer|Selector4~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector4~1_combout\ = ( \reg6|internal_d\(11) & ( !\FSM|multiplexerSelect\(8) & ( (\multiplexer|Equal0~0_combout\ & (\multiplexer|Equal7~0_combout\ & !\FSM|multiplexerSelect\(9))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000100000001000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal0~0_combout\,
	datab => \multiplexer|ALT_INV_Equal7~0_combout\,
	datac => \FSM|ALT_INV_multiplexerSelect\(9),
	datae => \reg6|ALT_INV_internal_d\(11),
	dataf => \FSM|ALT_INV_multiplexerSelect\(8),
	combout => \multiplexer|Selector4~1_combout\);

-- Location: FF_X82_Y6_N26
\reg1|internal_d[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector4~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(1),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg1|internal_d\(11));

-- Location: FF_X82_Y6_N59
\reg4|internal_d[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector4~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(4),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg4|internal_d\(11));

-- Location: MLABCELL_X82_Y6_N24
\multiplexer|Selector4~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector4~3_combout\ = ( \reg1|internal_d\(11) & ( \reg4|internal_d\(11) & ( (\multiplexer|Equal2~0_combout\ & (\multiplexer|Equal1~0_combout\ & (!\FSM|multiplexerSelect\(4) $ (!\FSM|multiplexerSelect\(1))))) ) ) ) # ( !\reg1|internal_d\(11) 
-- & ( \reg4|internal_d\(11) & ( (\FSM|multiplexerSelect\(4) & (\multiplexer|Equal2~0_combout\ & (!\FSM|multiplexerSelect\(1) & \multiplexer|Equal1~0_combout\))) ) ) ) # ( \reg1|internal_d\(11) & ( !\reg4|internal_d\(11) & ( (!\FSM|multiplexerSelect\(4) & 
-- (\multiplexer|Equal2~0_combout\ & (\FSM|multiplexerSelect\(1) & \multiplexer|Equal1~0_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000001000000000000100000000000000010010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_multiplexerSelect\(4),
	datab => \multiplexer|ALT_INV_Equal2~0_combout\,
	datac => \FSM|ALT_INV_multiplexerSelect\(1),
	datad => \multiplexer|ALT_INV_Equal1~0_combout\,
	datae => \reg1|ALT_INV_internal_d\(11),
	dataf => \reg4|ALT_INV_internal_d\(11),
	combout => \multiplexer|Selector4~3_combout\);

-- Location: IOIBUF_X89_Y9_N38
\dataIn[11]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_dataIn(11),
	o => \dataIn[11]~input_o\);

-- Location: MLABCELL_X82_Y3_N48
\regA|internal_d[11]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \regA|internal_d[11]~feeder_combout\ = ( \multiplexer|Selector4~6_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \multiplexer|ALT_INV_Selector4~6_combout\,
	combout => \regA|internal_d[11]~feeder_combout\);

-- Location: FF_X82_Y3_N50
\regA|internal_d[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \regA|internal_d[11]~feeder_combout\,
	ena => \FSM|enable\(9),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \regA|internal_d\(11));

-- Location: MLABCELL_X82_Y5_N36
\adder|Add0~45\ : cyclonev_lcell_comb
-- Equation(s):
-- \adder|Add0~45_sumout\ = SUM(( \regA|internal_d\(11) ) + ( !\multiplexer|Selector4~6_combout\ $ (!\FSM|ADDSUBselect~combout\) ) + ( \adder|Add0~42\ ))
-- \adder|Add0~46\ = CARRY(( \regA|internal_d\(11) ) + ( !\multiplexer|Selector4~6_combout\ $ (!\FSM|ADDSUBselect~combout\) ) + ( \adder|Add0~42\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000100110011001100100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Selector4~6_combout\,
	datab => \FSM|ALT_INV_ADDSUBselect~combout\,
	datad => \regA|ALT_INV_internal_d\(11),
	cin => \adder|Add0~42\,
	sumout => \adder|Add0~45_sumout\,
	cout => \adder|Add0~46\);

-- Location: FF_X82_Y5_N37
\regG|internal_d[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \adder|Add0~45_sumout\,
	ena => \FSM|enable\(8),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \regG|internal_d\(11));

-- Location: MLABCELL_X82_Y6_N30
\multiplexer|Selector4~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector4~0_combout\ = (\multiplexer|Equal0~0_combout\ & (\multiplexer|Equal9~0_combout\ & (\regG|internal_d\(11) & !\FSM|multiplexerSelect\(9))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000100000000000000010000000000000001000000000000000100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal0~0_combout\,
	datab => \multiplexer|ALT_INV_Equal9~0_combout\,
	datac => \regG|ALT_INV_internal_d\(11),
	datad => \FSM|ALT_INV_multiplexerSelect\(9),
	combout => \multiplexer|Selector4~0_combout\);

-- Location: MLABCELL_X82_Y6_N54
\multiplexer|Selector4~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector4~4_combout\ = ( \multiplexer|Equal0~1_combout\ & ( !\multiplexer|Selector4~0_combout\ & ( (!\multiplexer|Selector4~2_combout\ & (!\multiplexer|Selector4~1_combout\ & (!\multiplexer|Selector4~3_combout\ & !\dataIn[11]~input_o\))) ) ) 
-- ) # ( !\multiplexer|Equal0~1_combout\ & ( !\multiplexer|Selector4~0_combout\ & ( (!\multiplexer|Selector4~2_combout\ & (!\multiplexer|Selector4~1_combout\ & !\multiplexer|Selector4~3_combout\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000010000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Selector4~2_combout\,
	datab => \multiplexer|ALT_INV_Selector4~1_combout\,
	datac => \multiplexer|ALT_INV_Selector4~3_combout\,
	datad => \ALT_INV_dataIn[11]~input_o\,
	datae => \multiplexer|ALT_INV_Equal0~1_combout\,
	dataf => \multiplexer|ALT_INV_Selector4~0_combout\,
	combout => \multiplexer|Selector4~4_combout\);

-- Location: FF_X82_Y6_N50
\reg5|internal_d[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \multiplexer|Selector4~6_combout\,
	ena => \FSM|enable\(5),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg5|internal_d\(11));

-- Location: LABCELL_X81_Y6_N36
\reg7|internal_d[11]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \reg7|internal_d[11]~feeder_combout\ = \multiplexer|Selector4~6_combout\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \multiplexer|ALT_INV_Selector4~6_combout\,
	combout => \reg7|internal_d[11]~feeder_combout\);

-- Location: FF_X81_Y6_N37
\reg7|internal_d[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \reg7|internal_d[11]~feeder_combout\,
	ena => \FSM|enable\(7),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg7|internal_d\(11));

-- Location: MLABCELL_X82_Y6_N48
\multiplexer|Selector4~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector4~6_combout\ = ( \reg5|internal_d\(11) & ( \reg7|internal_d\(11) & ( (((!\multiplexer|Selector4~4_combout\) # (\multiplexer|Equal8~0_combout\)) # (\multiplexer|Selector4~5_combout\)) # (\multiplexer|Equal6~0_combout\) ) ) ) # ( 
-- !\reg5|internal_d\(11) & ( \reg7|internal_d\(11) & ( ((!\multiplexer|Selector4~4_combout\) # (\multiplexer|Equal8~0_combout\)) # (\multiplexer|Selector4~5_combout\) ) ) ) # ( \reg5|internal_d\(11) & ( !\reg7|internal_d\(11) & ( 
-- ((!\multiplexer|Selector4~4_combout\) # (\multiplexer|Selector4~5_combout\)) # (\multiplexer|Equal6~0_combout\) ) ) ) # ( !\reg5|internal_d\(11) & ( !\reg7|internal_d\(11) & ( (!\multiplexer|Selector4~4_combout\) # (\multiplexer|Selector4~5_combout\) ) ) 
-- )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111001111110011111101111111011111110011111111111111011111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal6~0_combout\,
	datab => \multiplexer|ALT_INV_Selector4~5_combout\,
	datac => \multiplexer|ALT_INV_Selector4~4_combout\,
	datad => \multiplexer|ALT_INV_Equal8~0_combout\,
	datae => \reg5|ALT_INV_internal_d\(11),
	dataf => \reg7|ALT_INV_internal_d\(11),
	combout => \multiplexer|Selector4~6_combout\);

-- Location: LABCELL_X80_Y4_N36
\reg3|internal_d[12]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \reg3|internal_d[12]~feeder_combout\ = \multiplexer|Selector3~6_combout\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \multiplexer|ALT_INV_Selector3~6_combout\,
	combout => \reg3|internal_d[12]~feeder_combout\);

-- Location: FF_X80_Y4_N37
\reg3|internal_d[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \reg3|internal_d[12]~feeder_combout\,
	ena => \FSM|enable\(3),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg3|internal_d\(12));

-- Location: FF_X81_Y4_N14
\reg2|internal_d[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector3~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(2),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg2|internal_d\(12));

-- Location: LABCELL_X81_Y4_N18
\multiplexer|Selector3~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector3~5_combout\ = ( \multiplexer|Equal4~0_combout\ & ( ((\multiplexer|Equal3~0_combout\ & \reg2|internal_d\(12))) # (\reg3|internal_d\(12)) ) ) # ( !\multiplexer|Equal4~0_combout\ & ( (\multiplexer|Equal3~0_combout\ & 
-- \reg2|internal_d\(12)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000001010101000000000101010100001111010111110000111101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal3~0_combout\,
	datac => \reg3|ALT_INV_internal_d\(12),
	datad => \reg2|ALT_INV_internal_d\(12),
	dataf => \multiplexer|ALT_INV_Equal4~0_combout\,
	combout => \multiplexer|Selector3~5_combout\);

-- Location: FF_X84_Y3_N5
\reg4|internal_d[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector3~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(4),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg4|internal_d\(12));

-- Location: FF_X84_Y3_N8
\reg1|internal_d[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector3~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(1),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg1|internal_d\(12));

-- Location: MLABCELL_X84_Y3_N9
\multiplexer|Selector3~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector3~3_combout\ = ( \reg4|internal_d\(12) & ( \reg1|internal_d\(12) & ( (\multiplexer|Equal1~0_combout\ & (\multiplexer|Equal2~0_combout\ & (!\FSM|multiplexerSelect\(4) $ (!\FSM|multiplexerSelect\(1))))) ) ) ) # ( !\reg4|internal_d\(12) 
-- & ( \reg1|internal_d\(12) & ( (!\FSM|multiplexerSelect\(4) & (\FSM|multiplexerSelect\(1) & (\multiplexer|Equal1~0_combout\ & \multiplexer|Equal2~0_combout\))) ) ) ) # ( \reg4|internal_d\(12) & ( !\reg1|internal_d\(12) & ( (\FSM|multiplexerSelect\(4) & 
-- (!\FSM|multiplexerSelect\(1) & (\multiplexer|Equal1~0_combout\ & \multiplexer|Equal2~0_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000010000000000000000100000000000000110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_multiplexerSelect\(4),
	datab => \FSM|ALT_INV_multiplexerSelect\(1),
	datac => \multiplexer|ALT_INV_Equal1~0_combout\,
	datad => \multiplexer|ALT_INV_Equal2~0_combout\,
	datae => \reg4|ALT_INV_internal_d\(12),
	dataf => \reg1|ALT_INV_internal_d\(12),
	combout => \multiplexer|Selector3~3_combout\);

-- Location: LABCELL_X80_Y4_N54
\reg0|internal_d[12]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \reg0|internal_d[12]~feeder_combout\ = \multiplexer|Selector3~6_combout\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \multiplexer|ALT_INV_Selector3~6_combout\,
	combout => \reg0|internal_d[12]~feeder_combout\);

-- Location: FF_X80_Y4_N56
\reg0|internal_d[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \reg0|internal_d[12]~feeder_combout\,
	ena => \FSM|enable\(0),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg0|internal_d\(12));

-- Location: LABCELL_X81_Y4_N9
\multiplexer|Selector3~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector3~2_combout\ = ( \multiplexer|Equal1~0_combout\ & ( !\FSM|multiplexerSelect\(1) & ( (\multiplexer|Equal1~1_combout\ & (!\FSM|multiplexerSelect\(4) & \reg0|internal_d\(12))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000001000000010000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal1~1_combout\,
	datab => \FSM|ALT_INV_multiplexerSelect\(4),
	datac => \reg0|ALT_INV_internal_d\(12),
	datae => \multiplexer|ALT_INV_Equal1~0_combout\,
	dataf => \FSM|ALT_INV_multiplexerSelect\(1),
	combout => \multiplexer|Selector3~2_combout\);

-- Location: IOIBUF_X78_Y0_N18
\dataIn[12]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_dataIn(12),
	o => \dataIn[12]~input_o\);

-- Location: LABCELL_X80_Y4_N21
\reg6|internal_d[12]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \reg6|internal_d[12]~feeder_combout\ = \multiplexer|Selector3~6_combout\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \multiplexer|ALT_INV_Selector3~6_combout\,
	combout => \reg6|internal_d[12]~feeder_combout\);

-- Location: FF_X80_Y4_N23
\reg6|internal_d[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \reg6|internal_d[12]~feeder_combout\,
	ena => \FSM|enable\(6),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg6|internal_d\(12));

-- Location: LABCELL_X80_Y4_N24
\multiplexer|Selector3~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector3~1_combout\ = ( !\FSM|multiplexerSelect\(9) & ( !\FSM|multiplexerSelect\(8) & ( (\reg6|internal_d\(12) & (\multiplexer|Equal7~0_combout\ & \multiplexer|Equal0~0_combout\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000100000001000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \reg6|ALT_INV_internal_d\(12),
	datab => \multiplexer|ALT_INV_Equal7~0_combout\,
	datac => \multiplexer|ALT_INV_Equal0~0_combout\,
	datae => \FSM|ALT_INV_multiplexerSelect\(9),
	dataf => \FSM|ALT_INV_multiplexerSelect\(8),
	combout => \multiplexer|Selector3~1_combout\);

-- Location: LABCELL_X80_Y5_N18
\regA|internal_d[12]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \regA|internal_d[12]~feeder_combout\ = ( \multiplexer|Selector3~6_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \multiplexer|ALT_INV_Selector3~6_combout\,
	combout => \regA|internal_d[12]~feeder_combout\);

-- Location: FF_X80_Y5_N19
\regA|internal_d[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \regA|internal_d[12]~feeder_combout\,
	ena => \FSM|enable\(9),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \regA|internal_d\(12));

-- Location: MLABCELL_X82_Y5_N39
\adder|Add0~49\ : cyclonev_lcell_comb
-- Equation(s):
-- \adder|Add0~49_sumout\ = SUM(( !\FSM|ADDSUBselect~combout\ $ (!\multiplexer|Selector3~6_combout\) ) + ( \regA|internal_d\(12) ) + ( \adder|Add0~46\ ))
-- \adder|Add0~50\ = CARRY(( !\FSM|ADDSUBselect~combout\ $ (!\multiplexer|Selector3~6_combout\) ) + ( \regA|internal_d\(12) ) + ( \adder|Add0~46\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111110000000000000000000000000011110000111100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_ADDSUBselect~combout\,
	datac => \multiplexer|ALT_INV_Selector3~6_combout\,
	dataf => \regA|ALT_INV_internal_d\(12),
	cin => \adder|Add0~46\,
	sumout => \adder|Add0~49_sumout\,
	cout => \adder|Add0~50\);

-- Location: FF_X82_Y5_N40
\regG|internal_d[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \adder|Add0~49_sumout\,
	ena => \FSM|enable\(8),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \regG|internal_d\(12));

-- Location: LABCELL_X81_Y4_N27
\multiplexer|Selector3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector3~0_combout\ = ( !\FSM|multiplexerSelect\(9) & ( (\multiplexer|Equal0~0_combout\ & (\multiplexer|Equal9~0_combout\ & \regG|internal_d\(12))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000101000000000000010100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal0~0_combout\,
	datac => \multiplexer|ALT_INV_Equal9~0_combout\,
	datad => \regG|ALT_INV_internal_d\(12),
	dataf => \FSM|ALT_INV_multiplexerSelect\(9),
	combout => \multiplexer|Selector3~0_combout\);

-- Location: LABCELL_X81_Y4_N54
\multiplexer|Selector3~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector3~4_combout\ = ( \multiplexer|Equal0~1_combout\ & ( !\multiplexer|Selector3~0_combout\ & ( (!\multiplexer|Selector3~3_combout\ & (!\multiplexer|Selector3~2_combout\ & (!\dataIn[12]~input_o\ & !\multiplexer|Selector3~1_combout\))) ) ) 
-- ) # ( !\multiplexer|Equal0~1_combout\ & ( !\multiplexer|Selector3~0_combout\ & ( (!\multiplexer|Selector3~3_combout\ & (!\multiplexer|Selector3~2_combout\ & !\multiplexer|Selector3~1_combout\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000100000000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Selector3~3_combout\,
	datab => \multiplexer|ALT_INV_Selector3~2_combout\,
	datac => \ALT_INV_dataIn[12]~input_o\,
	datad => \multiplexer|ALT_INV_Selector3~1_combout\,
	datae => \multiplexer|ALT_INV_Equal0~1_combout\,
	dataf => \multiplexer|ALT_INV_Selector3~0_combout\,
	combout => \multiplexer|Selector3~4_combout\);

-- Location: FF_X81_Y4_N59
\reg7|internal_d[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector3~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(7),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg7|internal_d\(12));

-- Location: FF_X81_Y4_N38
\reg5|internal_d[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \multiplexer|Selector3~6_combout\,
	ena => \FSM|enable\(5),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg5|internal_d\(12));

-- Location: LABCELL_X81_Y4_N36
\multiplexer|Selector3~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector3~6_combout\ = ( \reg5|internal_d\(12) & ( \multiplexer|Equal8~0_combout\ & ( (((!\multiplexer|Selector3~4_combout\) # (\reg7|internal_d\(12))) # (\multiplexer|Equal6~0_combout\)) # (\multiplexer|Selector3~5_combout\) ) ) ) # ( 
-- !\reg5|internal_d\(12) & ( \multiplexer|Equal8~0_combout\ & ( ((!\multiplexer|Selector3~4_combout\) # (\reg7|internal_d\(12))) # (\multiplexer|Selector3~5_combout\) ) ) ) # ( \reg5|internal_d\(12) & ( !\multiplexer|Equal8~0_combout\ & ( 
-- ((!\multiplexer|Selector3~4_combout\) # (\multiplexer|Equal6~0_combout\)) # (\multiplexer|Selector3~5_combout\) ) ) ) # ( !\reg5|internal_d\(12) & ( !\multiplexer|Equal8~0_combout\ & ( (!\multiplexer|Selector3~4_combout\) # 
-- (\multiplexer|Selector3~5_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111010111110101111101111111011111110101111111111111011111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Selector3~5_combout\,
	datab => \multiplexer|ALT_INV_Equal6~0_combout\,
	datac => \multiplexer|ALT_INV_Selector3~4_combout\,
	datad => \reg7|ALT_INV_internal_d\(12),
	datae => \reg5|ALT_INV_internal_d\(12),
	dataf => \multiplexer|ALT_INV_Equal8~0_combout\,
	combout => \multiplexer|Selector3~6_combout\);

-- Location: LABCELL_X81_Y3_N9
\reg3|internal_d[13]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \reg3|internal_d[13]~feeder_combout\ = ( \multiplexer|Selector2~6_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \multiplexer|ALT_INV_Selector2~6_combout\,
	combout => \reg3|internal_d[13]~feeder_combout\);

-- Location: FF_X81_Y3_N10
\reg3|internal_d[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \reg3|internal_d[13]~feeder_combout\,
	ena => \FSM|enable\(3),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg3|internal_d\(13));

-- Location: FF_X81_Y4_N35
\reg2|internal_d[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector2~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(2),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg2|internal_d\(13));

-- Location: LABCELL_X81_Y4_N30
\multiplexer|Selector2~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector2~5_combout\ = ( \multiplexer|Equal3~0_combout\ & ( \reg2|internal_d\(13) ) ) # ( !\multiplexer|Equal3~0_combout\ & ( \reg2|internal_d\(13) & ( (\multiplexer|Equal4~0_combout\ & \reg3|internal_d\(13)) ) ) ) # ( 
-- \multiplexer|Equal3~0_combout\ & ( !\reg2|internal_d\(13) & ( (\multiplexer|Equal4~0_combout\ & \reg3|internal_d\(13)) ) ) ) # ( !\multiplexer|Equal3~0_combout\ & ( !\reg2|internal_d\(13) & ( (\multiplexer|Equal4~0_combout\ & \reg3|internal_d\(13)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010100000101000001010000010100000101000001011111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal4~0_combout\,
	datac => \reg3|ALT_INV_internal_d\(13),
	datae => \multiplexer|ALT_INV_Equal3~0_combout\,
	dataf => \reg2|ALT_INV_internal_d\(13),
	combout => \multiplexer|Selector2~5_combout\);

-- Location: FF_X81_Y4_N7
\reg7|internal_d[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector2~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(7),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg7|internal_d\(13));

-- Location: FF_X82_Y6_N8
\reg5|internal_d[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \multiplexer|Selector2~6_combout\,
	ena => \FSM|enable\(5),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg5|internal_d\(13));

-- Location: FF_X83_Y6_N11
\reg0|internal_d[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector2~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(0),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg0|internal_d\(13));

-- Location: LABCELL_X83_Y6_N9
\multiplexer|Selector2~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector2~2_combout\ = ( !\FSM|multiplexerSelect\(4) & ( (!\FSM|multiplexerSelect\(1) & (\multiplexer|Equal1~0_combout\ & (\multiplexer|Equal1~1_combout\ & \reg0|internal_d\(13)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000010000000000000001000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_multiplexerSelect\(1),
	datab => \multiplexer|ALT_INV_Equal1~0_combout\,
	datac => \multiplexer|ALT_INV_Equal1~1_combout\,
	datad => \reg0|ALT_INV_internal_d\(13),
	dataf => \FSM|ALT_INV_multiplexerSelect\(4),
	combout => \multiplexer|Selector2~2_combout\);

-- Location: FF_X82_Y6_N29
\reg1|internal_d[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector2~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(1),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg1|internal_d\(13));

-- Location: FF_X82_Y6_N41
\reg4|internal_d[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector2~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(4),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg4|internal_d\(13));

-- Location: MLABCELL_X82_Y6_N27
\multiplexer|Selector2~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector2~3_combout\ = ( \reg1|internal_d\(13) & ( \reg4|internal_d\(13) & ( (\multiplexer|Equal2~0_combout\ & (\multiplexer|Equal1~0_combout\ & (!\FSM|multiplexerSelect\(4) $ (!\FSM|multiplexerSelect\(1))))) ) ) ) # ( !\reg1|internal_d\(13) 
-- & ( \reg4|internal_d\(13) & ( (\FSM|multiplexerSelect\(4) & (\multiplexer|Equal2~0_combout\ & (\multiplexer|Equal1~0_combout\ & !\FSM|multiplexerSelect\(1)))) ) ) ) # ( \reg1|internal_d\(13) & ( !\reg4|internal_d\(13) & ( (!\FSM|multiplexerSelect\(4) & 
-- (\multiplexer|Equal2~0_combout\ & (\multiplexer|Equal1~0_combout\ & \FSM|multiplexerSelect\(1)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000001000000001000000000000000100000010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_multiplexerSelect\(4),
	datab => \multiplexer|ALT_INV_Equal2~0_combout\,
	datac => \multiplexer|ALT_INV_Equal1~0_combout\,
	datad => \FSM|ALT_INV_multiplexerSelect\(1),
	datae => \reg1|ALT_INV_internal_d\(13),
	dataf => \reg4|ALT_INV_internal_d\(13),
	combout => \multiplexer|Selector2~3_combout\);

-- Location: IOIBUF_X78_Y0_N52
\dataIn[13]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_dataIn(13),
	o => \dataIn[13]~input_o\);

-- Location: LABCELL_X81_Y6_N21
\reg6|internal_d[13]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \reg6|internal_d[13]~feeder_combout\ = \multiplexer|Selector2~6_combout\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101010101010101010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Selector2~6_combout\,
	combout => \reg6|internal_d[13]~feeder_combout\);

-- Location: FF_X81_Y6_N22
\reg6|internal_d[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \reg6|internal_d[13]~feeder_combout\,
	ena => \FSM|enable\(6),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg6|internal_d\(13));

-- Location: LABCELL_X81_Y6_N48
\multiplexer|Selector2~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector2~1_combout\ = ( \multiplexer|Equal7~0_combout\ & ( !\FSM|multiplexerSelect\(8) & ( (!\FSM|multiplexerSelect\(9) & (\reg6|internal_d\(13) & \multiplexer|Equal0~0_combout\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000100000001000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_multiplexerSelect\(9),
	datab => \reg6|ALT_INV_internal_d\(13),
	datac => \multiplexer|ALT_INV_Equal0~0_combout\,
	datae => \multiplexer|ALT_INV_Equal7~0_combout\,
	dataf => \FSM|ALT_INV_multiplexerSelect\(8),
	combout => \multiplexer|Selector2~1_combout\);

-- Location: FF_X81_Y5_N11
\regA|internal_d[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector2~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(9),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \regA|internal_d\(13));

-- Location: MLABCELL_X82_Y5_N42
\adder|Add0~53\ : cyclonev_lcell_comb
-- Equation(s):
-- \adder|Add0~53_sumout\ = SUM(( !\FSM|ADDSUBselect~combout\ $ (!\multiplexer|Selector2~6_combout\) ) + ( \regA|internal_d\(13) ) + ( \adder|Add0~50\ ))
-- \adder|Add0~54\ = CARRY(( !\FSM|ADDSUBselect~combout\ $ (!\multiplexer|Selector2~6_combout\) ) + ( \regA|internal_d\(13) ) + ( \adder|Add0~50\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111100001111000000000000000000000011001111001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_ADDSUBselect~combout\,
	datac => \regA|ALT_INV_internal_d\(13),
	datad => \multiplexer|ALT_INV_Selector2~6_combout\,
	cin => \adder|Add0~50\,
	sumout => \adder|Add0~53_sumout\,
	cout => \adder|Add0~54\);

-- Location: FF_X82_Y5_N43
\regG|internal_d[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \adder|Add0~53_sumout\,
	ena => \FSM|enable\(8),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \regG|internal_d\(13));

-- Location: LABCELL_X83_Y6_N15
\multiplexer|Selector2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector2~0_combout\ = (\multiplexer|Equal0~0_combout\ & (!\FSM|multiplexerSelect\(9) & (\multiplexer|Equal9~0_combout\ & \regG|internal_d\(13))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000100000000000000010000000000000001000000000000000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal0~0_combout\,
	datab => \FSM|ALT_INV_multiplexerSelect\(9),
	datac => \multiplexer|ALT_INV_Equal9~0_combout\,
	datad => \regG|ALT_INV_internal_d\(13),
	combout => \multiplexer|Selector2~0_combout\);

-- Location: MLABCELL_X82_Y6_N36
\multiplexer|Selector2~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector2~4_combout\ = ( !\multiplexer|Selector2~1_combout\ & ( !\multiplexer|Selector2~0_combout\ & ( (!\multiplexer|Selector2~2_combout\ & (!\multiplexer|Selector2~3_combout\ & ((!\multiplexer|Equal0~1_combout\) # (!\dataIn[13]~input_o\)))) 
-- ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000100010000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Selector2~2_combout\,
	datab => \multiplexer|ALT_INV_Selector2~3_combout\,
	datac => \multiplexer|ALT_INV_Equal0~1_combout\,
	datad => \ALT_INV_dataIn[13]~input_o\,
	datae => \multiplexer|ALT_INV_Selector2~1_combout\,
	dataf => \multiplexer|ALT_INV_Selector2~0_combout\,
	combout => \multiplexer|Selector2~4_combout\);

-- Location: MLABCELL_X82_Y6_N6
\multiplexer|Selector2~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector2~6_combout\ = ( \reg5|internal_d\(13) & ( \multiplexer|Selector2~4_combout\ & ( (((\multiplexer|Equal8~0_combout\ & \reg7|internal_d\(13))) # (\multiplexer|Selector2~5_combout\)) # (\multiplexer|Equal6~0_combout\) ) ) ) # ( 
-- !\reg5|internal_d\(13) & ( \multiplexer|Selector2~4_combout\ & ( ((\multiplexer|Equal8~0_combout\ & \reg7|internal_d\(13))) # (\multiplexer|Selector2~5_combout\) ) ) ) # ( \reg5|internal_d\(13) & ( !\multiplexer|Selector2~4_combout\ ) ) # ( 
-- !\reg5|internal_d\(13) & ( !\multiplexer|Selector2~4_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100001111001111110101111101111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal6~0_combout\,
	datab => \multiplexer|ALT_INV_Equal8~0_combout\,
	datac => \multiplexer|ALT_INV_Selector2~5_combout\,
	datad => \reg7|ALT_INV_internal_d\(13),
	datae => \reg5|ALT_INV_internal_d\(13),
	dataf => \multiplexer|ALT_INV_Selector2~4_combout\,
	combout => \multiplexer|Selector2~6_combout\);

-- Location: FF_X83_Y6_N23
\reg0|internal_d[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector1~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(0),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg0|internal_d\(14));

-- Location: LABCELL_X83_Y6_N36
\multiplexer|Selector1~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector1~2_combout\ = ( !\FSM|multiplexerSelect\(4) & ( (!\FSM|multiplexerSelect\(1) & (\multiplexer|Equal1~0_combout\ & (\reg0|internal_d\(14) & \multiplexer|Equal1~1_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000010000000000000001000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_multiplexerSelect\(1),
	datab => \multiplexer|ALT_INV_Equal1~0_combout\,
	datac => \reg0|ALT_INV_internal_d\(14),
	datad => \multiplexer|ALT_INV_Equal1~1_combout\,
	dataf => \FSM|ALT_INV_multiplexerSelect\(4),
	combout => \multiplexer|Selector1~2_combout\);

-- Location: MLABCELL_X82_Y3_N21
\regA|internal_d[14]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \regA|internal_d[14]~feeder_combout\ = ( \multiplexer|Selector1~6_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \multiplexer|ALT_INV_Selector1~6_combout\,
	combout => \regA|internal_d[14]~feeder_combout\);

-- Location: FF_X82_Y3_N23
\regA|internal_d[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \regA|internal_d[14]~feeder_combout\,
	ena => \FSM|enable\(9),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \regA|internal_d\(14));

-- Location: MLABCELL_X82_Y5_N45
\adder|Add0~57\ : cyclonev_lcell_comb
-- Equation(s):
-- \adder|Add0~57_sumout\ = SUM(( !\FSM|ADDSUBselect~combout\ $ (!\multiplexer|Selector1~6_combout\) ) + ( \regA|internal_d\(14) ) + ( \adder|Add0~54\ ))
-- \adder|Add0~58\ = CARRY(( !\FSM|ADDSUBselect~combout\ $ (!\multiplexer|Selector1~6_combout\) ) + ( \regA|internal_d\(14) ) + ( \adder|Add0~54\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111110000000000000000000000000011110000111100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_ADDSUBselect~combout\,
	datac => \multiplexer|ALT_INV_Selector1~6_combout\,
	dataf => \regA|ALT_INV_internal_d\(14),
	cin => \adder|Add0~54\,
	sumout => \adder|Add0~57_sumout\,
	cout => \adder|Add0~58\);

-- Location: FF_X82_Y5_N47
\regG|internal_d[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \adder|Add0~57_sumout\,
	ena => \FSM|enable\(8),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \regG|internal_d\(14));

-- Location: MLABCELL_X82_Y6_N33
\multiplexer|Selector1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector1~0_combout\ = ( \regG|internal_d\(14) & ( (\multiplexer|Equal0~0_combout\ & (\multiplexer|Equal9~0_combout\ & !\FSM|multiplexerSelect\(9))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000101000000000000010100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal0~0_combout\,
	datac => \multiplexer|ALT_INV_Equal9~0_combout\,
	datad => \FSM|ALT_INV_multiplexerSelect\(9),
	dataf => \regG|ALT_INV_internal_d\(14),
	combout => \multiplexer|Selector1~0_combout\);

-- Location: FF_X82_Y6_N2
\reg1|internal_d[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector1~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(1),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg1|internal_d\(14));

-- Location: FF_X82_Y6_N14
\reg4|internal_d[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector1~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(4),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg4|internal_d\(14));

-- Location: MLABCELL_X82_Y6_N0
\multiplexer|Selector1~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector1~3_combout\ = ( \reg1|internal_d\(14) & ( \reg4|internal_d\(14) & ( (\multiplexer|Equal2~0_combout\ & (\multiplexer|Equal1~0_combout\ & (!\FSM|multiplexerSelect\(1) $ (!\FSM|multiplexerSelect\(4))))) ) ) ) # ( !\reg1|internal_d\(14) 
-- & ( \reg4|internal_d\(14) & ( (!\FSM|multiplexerSelect\(1) & (\multiplexer|Equal2~0_combout\ & (\FSM|multiplexerSelect\(4) & \multiplexer|Equal1~0_combout\))) ) ) ) # ( \reg1|internal_d\(14) & ( !\reg4|internal_d\(14) & ( (\FSM|multiplexerSelect\(1) & 
-- (\multiplexer|Equal2~0_combout\ & (!\FSM|multiplexerSelect\(4) & \multiplexer|Equal1~0_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000001000000000000000000100000000000010010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_multiplexerSelect\(1),
	datab => \multiplexer|ALT_INV_Equal2~0_combout\,
	datac => \FSM|ALT_INV_multiplexerSelect\(4),
	datad => \multiplexer|ALT_INV_Equal1~0_combout\,
	datae => \reg1|ALT_INV_internal_d\(14),
	dataf => \reg4|ALT_INV_internal_d\(14),
	combout => \multiplexer|Selector1~3_combout\);

-- Location: IOIBUF_X89_Y9_N4
\dataIn[14]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_dataIn(14),
	o => \dataIn[14]~input_o\);

-- Location: FF_X83_Y6_N50
\reg6|internal_d[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector1~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(6),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg6|internal_d\(14));

-- Location: LABCELL_X83_Y6_N51
\multiplexer|Selector1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector1~1_combout\ = ( !\FSM|multiplexerSelect\(8) & ( (\reg6|internal_d\(14) & (!\FSM|multiplexerSelect\(9) & (\multiplexer|Equal7~0_combout\ & \multiplexer|Equal0~0_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000100000000000000010000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \reg6|ALT_INV_internal_d\(14),
	datab => \FSM|ALT_INV_multiplexerSelect\(9),
	datac => \multiplexer|ALT_INV_Equal7~0_combout\,
	datad => \multiplexer|ALT_INV_Equal0~0_combout\,
	dataf => \FSM|ALT_INV_multiplexerSelect\(8),
	combout => \multiplexer|Selector1~1_combout\);

-- Location: MLABCELL_X82_Y6_N18
\multiplexer|Selector1~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector1~4_combout\ = ( \multiplexer|Equal0~1_combout\ & ( !\multiplexer|Selector1~1_combout\ & ( (!\multiplexer|Selector1~2_combout\ & (!\multiplexer|Selector1~0_combout\ & (!\multiplexer|Selector1~3_combout\ & !\dataIn[14]~input_o\))) ) ) 
-- ) # ( !\multiplexer|Equal0~1_combout\ & ( !\multiplexer|Selector1~1_combout\ & ( (!\multiplexer|Selector1~2_combout\ & (!\multiplexer|Selector1~0_combout\ & !\multiplexer|Selector1~3_combout\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000010000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Selector1~2_combout\,
	datab => \multiplexer|ALT_INV_Selector1~0_combout\,
	datac => \multiplexer|ALT_INV_Selector1~3_combout\,
	datad => \ALT_INV_dataIn[14]~input_o\,
	datae => \multiplexer|ALT_INV_Equal0~1_combout\,
	dataf => \multiplexer|ALT_INV_Selector1~1_combout\,
	combout => \multiplexer|Selector1~4_combout\);

-- Location: MLABCELL_X82_Y3_N30
\reg3|internal_d[14]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \reg3|internal_d[14]~feeder_combout\ = ( \multiplexer|Selector1~6_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \multiplexer|ALT_INV_Selector1~6_combout\,
	combout => \reg3|internal_d[14]~feeder_combout\);

-- Location: FF_X82_Y3_N32
\reg3|internal_d[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \reg3|internal_d[14]~feeder_combout\,
	ena => \FSM|enable\(3),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg3|internal_d\(14));

-- Location: FF_X81_Y4_N17
\reg2|internal_d[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector1~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(2),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg2|internal_d\(14));

-- Location: LABCELL_X81_Y4_N15
\multiplexer|Selector1~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector1~5_combout\ = ( \reg2|internal_d\(14) & ( ((\multiplexer|Equal4~0_combout\ & \reg3|internal_d\(14))) # (\multiplexer|Equal3~0_combout\) ) ) # ( !\reg2|internal_d\(14) & ( (\multiplexer|Equal4~0_combout\ & \reg3|internal_d\(14)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010100000101000001011111111100000101000001010000010111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal4~0_combout\,
	datac => \reg3|ALT_INV_internal_d\(14),
	datad => \multiplexer|ALT_INV_Equal3~0_combout\,
	datae => \reg2|ALT_INV_internal_d\(14),
	combout => \multiplexer|Selector1~5_combout\);

-- Location: FF_X82_Y6_N44
\reg5|internal_d[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \multiplexer|Selector1~6_combout\,
	ena => \FSM|enable\(5),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg5|internal_d\(14));

-- Location: LABCELL_X81_Y6_N54
\reg7|internal_d[14]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \reg7|internal_d[14]~feeder_combout\ = \multiplexer|Selector1~6_combout\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \multiplexer|ALT_INV_Selector1~6_combout\,
	combout => \reg7|internal_d[14]~feeder_combout\);

-- Location: FF_X81_Y6_N55
\reg7|internal_d[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \reg7|internal_d[14]~feeder_combout\,
	ena => \FSM|enable\(7),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg7|internal_d\(14));

-- Location: MLABCELL_X82_Y6_N42
\multiplexer|Selector1~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector1~6_combout\ = ( \reg5|internal_d\(14) & ( \reg7|internal_d\(14) & ( (!\multiplexer|Selector1~4_combout\) # (((\multiplexer|Equal8~0_combout\) # (\multiplexer|Equal6~0_combout\)) # (\multiplexer|Selector1~5_combout\)) ) ) ) # ( 
-- !\reg5|internal_d\(14) & ( \reg7|internal_d\(14) & ( (!\multiplexer|Selector1~4_combout\) # ((\multiplexer|Equal8~0_combout\) # (\multiplexer|Selector1~5_combout\)) ) ) ) # ( \reg5|internal_d\(14) & ( !\reg7|internal_d\(14) & ( 
-- (!\multiplexer|Selector1~4_combout\) # ((\multiplexer|Equal6~0_combout\) # (\multiplexer|Selector1~5_combout\)) ) ) ) # ( !\reg5|internal_d\(14) & ( !\reg7|internal_d\(14) & ( (!\multiplexer|Selector1~4_combout\) # (\multiplexer|Selector1~5_combout\) ) ) 
-- )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1011101110111011101111111011111110111011111111111011111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Selector1~4_combout\,
	datab => \multiplexer|ALT_INV_Selector1~5_combout\,
	datac => \multiplexer|ALT_INV_Equal6~0_combout\,
	datad => \multiplexer|ALT_INV_Equal8~0_combout\,
	datae => \reg5|ALT_INV_internal_d\(14),
	dataf => \reg7|ALT_INV_internal_d\(14),
	combout => \multiplexer|Selector1~6_combout\);

-- Location: MLABCELL_X82_Y3_N39
\reg3|internal_d[15]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \reg3|internal_d[15]~feeder_combout\ = \multiplexer|Selector0~6_combout\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \multiplexer|ALT_INV_Selector0~6_combout\,
	combout => \reg3|internal_d[15]~feeder_combout\);

-- Location: FF_X82_Y3_N40
\reg3|internal_d[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \reg3|internal_d[15]~feeder_combout\,
	ena => \FSM|enable\(3),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg3|internal_d\(15));

-- Location: FF_X83_Y5_N11
\reg2|internal_d[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector0~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(2),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg2|internal_d\(15));

-- Location: LABCELL_X83_Y5_N9
\multiplexer|Selector0~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector0~5_combout\ = ( \multiplexer|Equal4~0_combout\ & ( ((\multiplexer|Equal3~0_combout\ & \reg2|internal_d\(15))) # (\reg3|internal_d\(15)) ) ) # ( !\multiplexer|Equal4~0_combout\ & ( (\multiplexer|Equal3~0_combout\ & 
-- \reg2|internal_d\(15)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000001010101000000000101010100001111010111110000111101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal3~0_combout\,
	datac => \reg3|ALT_INV_internal_d\(15),
	datad => \reg2|ALT_INV_internal_d\(15),
	dataf => \multiplexer|ALT_INV_Equal4~0_combout\,
	combout => \multiplexer|Selector0~5_combout\);

-- Location: FF_X83_Y6_N41
\reg0|internal_d[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector0~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(0),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg0|internal_d\(15));

-- Location: LABCELL_X83_Y6_N39
\multiplexer|Selector0~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector0~2_combout\ = ( !\FSM|multiplexerSelect\(4) & ( (!\FSM|multiplexerSelect\(1) & (\multiplexer|Equal1~0_combout\ & (\multiplexer|Equal1~1_combout\ & \reg0|internal_d\(15)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000010000000000000001000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_multiplexerSelect\(1),
	datab => \multiplexer|ALT_INV_Equal1~0_combout\,
	datac => \multiplexer|ALT_INV_Equal1~1_combout\,
	datad => \reg0|ALT_INV_internal_d\(15),
	dataf => \FSM|ALT_INV_multiplexerSelect\(4),
	combout => \multiplexer|Selector0~2_combout\);

-- Location: FF_X83_Y6_N53
\reg6|internal_d[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector0~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(6),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg6|internal_d\(15));

-- Location: LABCELL_X83_Y6_N12
\multiplexer|Selector0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector0~1_combout\ = ( !\FSM|multiplexerSelect\(8) & ( (\multiplexer|Equal0~0_combout\ & (!\FSM|multiplexerSelect\(9) & (\reg6|internal_d\(15) & \multiplexer|Equal7~0_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000100000000000000010000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Equal0~0_combout\,
	datab => \FSM|ALT_INV_multiplexerSelect\(9),
	datac => \reg6|ALT_INV_internal_d\(15),
	datad => \multiplexer|ALT_INV_Equal7~0_combout\,
	dataf => \FSM|ALT_INV_multiplexerSelect\(8),
	combout => \multiplexer|Selector0~1_combout\);

-- Location: FF_X82_Y6_N5
\reg1|internal_d[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector0~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(1),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg1|internal_d\(15));

-- Location: FF_X82_Y6_N22
\reg4|internal_d[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector0~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(4),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg4|internal_d\(15));

-- Location: MLABCELL_X82_Y6_N3
\multiplexer|Selector0~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector0~3_combout\ = ( \reg1|internal_d\(15) & ( \reg4|internal_d\(15) & ( (\multiplexer|Equal2~0_combout\ & (\multiplexer|Equal1~0_combout\ & (!\FSM|multiplexerSelect\(1) $ (!\FSM|multiplexerSelect\(4))))) ) ) ) # ( !\reg1|internal_d\(15) 
-- & ( \reg4|internal_d\(15) & ( (!\FSM|multiplexerSelect\(1) & (\multiplexer|Equal2~0_combout\ & (\multiplexer|Equal1~0_combout\ & \FSM|multiplexerSelect\(4)))) ) ) ) # ( \reg1|internal_d\(15) & ( !\reg4|internal_d\(15) & ( (\FSM|multiplexerSelect\(1) & 
-- (\multiplexer|Equal2~0_combout\ & (\multiplexer|Equal1~0_combout\ & !\FSM|multiplexerSelect\(4)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000010000000000000000000000100000000100000010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \FSM|ALT_INV_multiplexerSelect\(1),
	datab => \multiplexer|ALT_INV_Equal2~0_combout\,
	datac => \multiplexer|ALT_INV_Equal1~0_combout\,
	datad => \FSM|ALT_INV_multiplexerSelect\(4),
	datae => \reg1|ALT_INV_internal_d\(15),
	dataf => \reg4|ALT_INV_internal_d\(15),
	combout => \multiplexer|Selector0~3_combout\);

-- Location: IOIBUF_X89_Y6_N55
\dataIn[15]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_dataIn(15),
	o => \dataIn[15]~input_o\);

-- Location: MLABCELL_X82_Y3_N3
\regA|internal_d[15]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \regA|internal_d[15]~feeder_combout\ = \multiplexer|Selector0~6_combout\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \multiplexer|ALT_INV_Selector0~6_combout\,
	combout => \regA|internal_d[15]~feeder_combout\);

-- Location: FF_X82_Y3_N5
\regA|internal_d[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \regA|internal_d[15]~feeder_combout\,
	ena => \FSM|enable\(9),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \regA|internal_d\(15));

-- Location: MLABCELL_X82_Y5_N48
\adder|Add0~61\ : cyclonev_lcell_comb
-- Equation(s):
-- \adder|Add0~61_sumout\ = SUM(( !\FSM|ADDSUBselect~combout\ $ (!\multiplexer|Selector0~6_combout\) ) + ( \regA|internal_d\(15) ) + ( \adder|Add0~58\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111100001111000000000000000000000011001111001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_ADDSUBselect~combout\,
	datac => \regA|ALT_INV_internal_d\(15),
	datad => \multiplexer|ALT_INV_Selector0~6_combout\,
	cin => \adder|Add0~58\,
	sumout => \adder|Add0~61_sumout\);

-- Location: FF_X82_Y5_N49
\regG|internal_d[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	d => \adder|Add0~61_sumout\,
	ena => \FSM|enable\(8),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \regG|internal_d\(15));

-- Location: LABCELL_X83_Y6_N57
\multiplexer|Selector0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector0~0_combout\ = ( \multiplexer|Equal0~0_combout\ & ( (!\FSM|multiplexerSelect\(9) & (\regG|internal_d\(15) & \multiplexer|Equal9~0_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000011000000000000001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \FSM|ALT_INV_multiplexerSelect\(9),
	datac => \regG|ALT_INV_internal_d\(15),
	datad => \multiplexer|ALT_INV_Equal9~0_combout\,
	dataf => \multiplexer|ALT_INV_Equal0~0_combout\,
	combout => \multiplexer|Selector0~0_combout\);

-- Location: LABCELL_X83_Y6_N18
\multiplexer|Selector0~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector0~4_combout\ = ( \dataIn[15]~input_o\ & ( !\multiplexer|Selector0~0_combout\ & ( (!\multiplexer|Selector0~2_combout\ & (!\multiplexer|Selector0~1_combout\ & (!\multiplexer|Selector0~3_combout\ & !\multiplexer|Equal0~1_combout\))) ) ) 
-- ) # ( !\dataIn[15]~input_o\ & ( !\multiplexer|Selector0~0_combout\ & ( (!\multiplexer|Selector0~2_combout\ & (!\multiplexer|Selector0~1_combout\ & !\multiplexer|Selector0~3_combout\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000010000000100000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Selector0~2_combout\,
	datab => \multiplexer|ALT_INV_Selector0~1_combout\,
	datac => \multiplexer|ALT_INV_Selector0~3_combout\,
	datad => \multiplexer|ALT_INV_Equal0~1_combout\,
	datae => \ALT_INV_dataIn[15]~input_o\,
	dataf => \multiplexer|ALT_INV_Selector0~0_combout\,
	combout => \multiplexer|Selector0~4_combout\);

-- Location: FF_X84_Y6_N1
\reg7|internal_d[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector0~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(7),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg7|internal_d\(15));

-- Location: FF_X83_Y6_N2
\reg5|internal_d[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputCLKENA0_outclk\,
	asdata => \multiplexer|Selector0~6_combout\,
	sload => VCC,
	ena => \FSM|enable\(5),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg5|internal_d\(15));

-- Location: LABCELL_X83_Y6_N45
\multiplexer|Selector0~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \multiplexer|Selector0~6_combout\ = ( \reg5|internal_d\(15) & ( \multiplexer|Equal6~0_combout\ ) ) # ( !\reg5|internal_d\(15) & ( \multiplexer|Equal6~0_combout\ & ( ((!\multiplexer|Selector0~4_combout\) # ((\reg7|internal_d\(15) & 
-- \multiplexer|Equal8~0_combout\))) # (\multiplexer|Selector0~5_combout\) ) ) ) # ( \reg5|internal_d\(15) & ( !\multiplexer|Equal6~0_combout\ & ( ((!\multiplexer|Selector0~4_combout\) # ((\reg7|internal_d\(15) & \multiplexer|Equal8~0_combout\))) # 
-- (\multiplexer|Selector0~5_combout\) ) ) ) # ( !\reg5|internal_d\(15) & ( !\multiplexer|Equal6~0_combout\ & ( ((!\multiplexer|Selector0~4_combout\) # ((\reg7|internal_d\(15) & \multiplexer|Equal8~0_combout\))) # (\multiplexer|Selector0~5_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1101110111011111110111011101111111011101110111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \multiplexer|ALT_INV_Selector0~5_combout\,
	datab => \multiplexer|ALT_INV_Selector0~4_combout\,
	datac => \reg7|ALT_INV_internal_d\(15),
	datad => \multiplexer|ALT_INV_Equal8~0_combout\,
	datae => \reg5|ALT_INV_internal_d\(15),
	dataf => \multiplexer|ALT_INV_Equal6~0_combout\,
	combout => \multiplexer|Selector0~6_combout\);

-- Location: LABCELL_X62_Y6_N3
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


