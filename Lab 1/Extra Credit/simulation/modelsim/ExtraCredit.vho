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

-- DATE "10/27/2023 12:10:58"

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

ENTITY 	ExtraCredit IS
    PORT (
	KEY : IN std_logic_vector(4 DOWNTO 0);
	SW : IN std_logic_vector(9 DOWNTO 0);
	HEX0 : BUFFER std_logic_vector(6 DOWNTO 0);
	HEX1 : BUFFER std_logic_vector(6 DOWNTO 0);
	HEX2 : BUFFER std_logic_vector(6 DOWNTO 0);
	HEX3 : BUFFER std_logic_vector(6 DOWNTO 0);
	HEX4 : BUFFER std_logic_vector(6 DOWNTO 0)
	);
END ExtraCredit;

-- Design Ports Information
-- KEY[4]	=>  Location: PIN_G13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[3]	=>  Location: PIN_AF10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[4]	=>  Location: PIN_AD11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[5]	=>  Location: PIN_AD12,	 I/O Standard: 2.5 V,	 Current Strength: Default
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
-- SW[6]	=>  Location: PIN_AE11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[8]	=>  Location: PIN_AD10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[7]	=>  Location: PIN_AC9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[9]	=>  Location: PIN_AE12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[1]	=>  Location: PIN_AC12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[0]	=>  Location: PIN_AB12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[2]	=>  Location: PIN_AF9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[0]	=>  Location: PIN_AA14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[2]	=>  Location: PIN_W15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[1]	=>  Location: PIN_AA15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[3]	=>  Location: PIN_Y16,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF ExtraCredit IS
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
SIGNAL \~QUARTUS_CREATED_GND~I_combout\ : std_logic;
SIGNAL \KEY[2]~input_o\ : std_logic;
SIGNAL \KEY[2]~inputCLKENA0_outclk\ : std_logic;
SIGNAL \SW[0]~input_o\ : std_logic;
SIGNAL \SW[8]~input_o\ : std_logic;
SIGNAL \SW[9]~input_o\ : std_logic;
SIGNAL \SW[7]~input_o\ : std_logic;
SIGNAL \fiveSM0|Mux1~0_combout\ : std_logic;
SIGNAL \KEY[3]~input_o\ : std_logic;
SIGNAL \KEY[3]~inputCLKENA0_outclk\ : std_logic;
SIGNAL \KEY[1]~input_o\ : std_logic;
SIGNAL \KEY[1]~inputCLKENA0_outclk\ : std_logic;
SIGNAL \fiveSM0|Mux2~0_combout\ : std_logic;
SIGNAL \KEY[0]~input_o\ : std_logic;
SIGNAL \KEY[0]~inputCLKENA0_outclk\ : std_logic;
SIGNAL \fiveSM0|Mux2~1_combout\ : std_logic;
SIGNAL \SW[1]~input_o\ : std_logic;
SIGNAL \fiveSM0|Mux1~1_combout\ : std_logic;
SIGNAL \fiveSM0|Mux1~2_combout\ : std_logic;
SIGNAL \SW[2]~input_o\ : std_logic;
SIGNAL \fiveSM0|Mux0~0_combout\ : std_logic;
SIGNAL \fiveSM0|Mux0~1_combout\ : std_logic;
SIGNAL \SW[6]~input_o\ : std_logic;
SIGNAL \segment0|display[0]~0_combout\ : std_logic;
SIGNAL \segment0|display[1]~1_combout\ : std_logic;
SIGNAL \segment0|display[2]~2_combout\ : std_logic;
SIGNAL \segment0|display[3]~3_combout\ : std_logic;
SIGNAL \segment0|display[4]~4_combout\ : std_logic;
SIGNAL \segment0|display[6]~5_combout\ : std_logic;
SIGNAL \fiveSM1|Mux2~0_combout\ : std_logic;
SIGNAL \fiveSM1|Mux2~1_combout\ : std_logic;
SIGNAL \fiveSM1|Mux1~0_combout\ : std_logic;
SIGNAL \fiveSM1|Mux1~1_combout\ : std_logic;
SIGNAL \fiveSM1|Mux0~0_combout\ : std_logic;
SIGNAL \fiveSM1|Mux0~1_combout\ : std_logic;
SIGNAL \segment1|display[0]~0_combout\ : std_logic;
SIGNAL \segment1|display[1]~1_combout\ : std_logic;
SIGNAL \segment1|display[2]~2_combout\ : std_logic;
SIGNAL \segment1|display[3]~3_combout\ : std_logic;
SIGNAL \segment1|display[4]~4_combout\ : std_logic;
SIGNAL \segment1|display[6]~5_combout\ : std_logic;
SIGNAL \fiveSM2|Mux1~0_combout\ : std_logic;
SIGNAL \fiveSM2|Mux1~1_combout\ : std_logic;
SIGNAL \fiveSM2|Mux0~0_combout\ : std_logic;
SIGNAL \fiveSM2|Mux0~1_combout\ : std_logic;
SIGNAL \fiveSM2|Mux2~0_combout\ : std_logic;
SIGNAL \fiveSM2|Mux2~1_combout\ : std_logic;
SIGNAL \segment2|display[0]~0_combout\ : std_logic;
SIGNAL \segment2|display[1]~1_combout\ : std_logic;
SIGNAL \segment2|display[2]~2_combout\ : std_logic;
SIGNAL \segment2|display[3]~3_combout\ : std_logic;
SIGNAL \segment2|display[4]~4_combout\ : std_logic;
SIGNAL \segment2|display[6]~5_combout\ : std_logic;
SIGNAL \fiveSM3|Mux1~0_combout\ : std_logic;
SIGNAL \fiveSM3|Mux1~1_combout\ : std_logic;
SIGNAL \fiveSM3|Mux2~0_combout\ : std_logic;
SIGNAL \fiveSM3|Mux2~1_combout\ : std_logic;
SIGNAL \fiveSM3|Mux0~0_combout\ : std_logic;
SIGNAL \fiveSM3|Mux0~1_combout\ : std_logic;
SIGNAL \segment3|display[0]~0_combout\ : std_logic;
SIGNAL \segment3|display[1]~1_combout\ : std_logic;
SIGNAL \segment3|display[2]~2_combout\ : std_logic;
SIGNAL \segment3|display[3]~3_combout\ : std_logic;
SIGNAL \segment3|display[4]~4_combout\ : std_logic;
SIGNAL \segment3|display[6]~5_combout\ : std_logic;
SIGNAL \fiveSM4|Mux2~0_combout\ : std_logic;
SIGNAL \fiveSM4|Mux2~1_combout\ : std_logic;
SIGNAL \fiveSM4|Mux1~0_combout\ : std_logic;
SIGNAL \fiveSM4|Mux1~1_combout\ : std_logic;
SIGNAL \fiveSM4|Mux0~0_combout\ : std_logic;
SIGNAL \fiveSM4|Mux0~1_combout\ : std_logic;
SIGNAL \segment4|display[0]~0_combout\ : std_logic;
SIGNAL \segment4|display[1]~1_combout\ : std_logic;
SIGNAL \segment4|display[2]~2_combout\ : std_logic;
SIGNAL \segment4|display[3]~3_combout\ : std_logic;
SIGNAL \segment4|display[4]~4_combout\ : std_logic;
SIGNAL \segment4|display[6]~5_combout\ : std_logic;
SIGNAL \dff2|internal_d\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \dff0|internal_d\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \dff3|internal_d\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \dff1|internal_d\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \ALT_INV_SW[2]~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[0]~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[1]~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[9]~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[7]~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[8]~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[6]~input_o\ : std_logic;
SIGNAL \segment4|ALT_INV_display[4]~4_combout\ : std_logic;
SIGNAL \fiveSM4|ALT_INV_Mux0~0_combout\ : std_logic;
SIGNAL \fiveSM4|ALT_INV_Mux2~0_combout\ : std_logic;
SIGNAL \fiveSM4|ALT_INV_Mux1~0_combout\ : std_logic;
SIGNAL \segment3|ALT_INV_display[4]~4_combout\ : std_logic;
SIGNAL \fiveSM3|ALT_INV_Mux0~1_combout\ : std_logic;
SIGNAL \fiveSM3|ALT_INV_Mux0~0_combout\ : std_logic;
SIGNAL \fiveSM3|ALT_INV_Mux2~1_combout\ : std_logic;
SIGNAL \fiveSM3|ALT_INV_Mux2~0_combout\ : std_logic;
SIGNAL \fiveSM3|ALT_INV_Mux1~1_combout\ : std_logic;
SIGNAL \fiveSM3|ALT_INV_Mux1~0_combout\ : std_logic;
SIGNAL \segment2|ALT_INV_display[4]~4_combout\ : std_logic;
SIGNAL \fiveSM2|ALT_INV_Mux0~0_combout\ : std_logic;
SIGNAL \fiveSM2|ALT_INV_Mux2~0_combout\ : std_logic;
SIGNAL \fiveSM2|ALT_INV_Mux1~0_combout\ : std_logic;
SIGNAL \segment1|ALT_INV_display[4]~4_combout\ : std_logic;
SIGNAL \fiveSM1|ALT_INV_Mux0~1_combout\ : std_logic;
SIGNAL \fiveSM1|ALT_INV_Mux0~0_combout\ : std_logic;
SIGNAL \fiveSM1|ALT_INV_Mux2~1_combout\ : std_logic;
SIGNAL \fiveSM1|ALT_INV_Mux2~0_combout\ : std_logic;
SIGNAL \fiveSM1|ALT_INV_Mux1~1_combout\ : std_logic;
SIGNAL \fiveSM1|ALT_INV_Mux1~0_combout\ : std_logic;
SIGNAL \segment0|ALT_INV_display[4]~4_combout\ : std_logic;
SIGNAL \fiveSM0|ALT_INV_Mux0~1_combout\ : std_logic;
SIGNAL \fiveSM0|ALT_INV_Mux0~0_combout\ : std_logic;
SIGNAL \dff3|ALT_INV_internal_d\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \dff1|ALT_INV_internal_d\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \dff2|ALT_INV_internal_d\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \dff0|ALT_INV_internal_d\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \fiveSM0|ALT_INV_Mux2~1_combout\ : std_logic;
SIGNAL \fiveSM0|ALT_INV_Mux2~0_combout\ : std_logic;
SIGNAL \fiveSM0|ALT_INV_Mux1~2_combout\ : std_logic;
SIGNAL \fiveSM0|ALT_INV_Mux1~1_combout\ : std_logic;
SIGNAL \fiveSM0|ALT_INV_Mux1~0_combout\ : std_logic;
SIGNAL \fiveSM2|ALT_INV_Mux1~1_combout\ : std_logic;
SIGNAL \fiveSM2|ALT_INV_Mux2~1_combout\ : std_logic;
SIGNAL \fiveSM2|ALT_INV_Mux0~1_combout\ : std_logic;
SIGNAL \fiveSM4|ALT_INV_Mux1~1_combout\ : std_logic;
SIGNAL \fiveSM4|ALT_INV_Mux2~1_combout\ : std_logic;
SIGNAL \fiveSM4|ALT_INV_Mux0~1_combout\ : std_logic;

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
\ALT_INV_SW[2]~input_o\ <= NOT \SW[2]~input_o\;
\ALT_INV_SW[0]~input_o\ <= NOT \SW[0]~input_o\;
\ALT_INV_SW[1]~input_o\ <= NOT \SW[1]~input_o\;
\ALT_INV_SW[9]~input_o\ <= NOT \SW[9]~input_o\;
\ALT_INV_SW[7]~input_o\ <= NOT \SW[7]~input_o\;
\ALT_INV_SW[8]~input_o\ <= NOT \SW[8]~input_o\;
\ALT_INV_SW[6]~input_o\ <= NOT \SW[6]~input_o\;
\segment4|ALT_INV_display[4]~4_combout\ <= NOT \segment4|display[4]~4_combout\;
\fiveSM4|ALT_INV_Mux0~0_combout\ <= NOT \fiveSM4|Mux0~0_combout\;
\fiveSM4|ALT_INV_Mux2~0_combout\ <= NOT \fiveSM4|Mux2~0_combout\;
\fiveSM4|ALT_INV_Mux1~0_combout\ <= NOT \fiveSM4|Mux1~0_combout\;
\segment3|ALT_INV_display[4]~4_combout\ <= NOT \segment3|display[4]~4_combout\;
\fiveSM3|ALT_INV_Mux0~1_combout\ <= NOT \fiveSM3|Mux0~1_combout\;
\fiveSM3|ALT_INV_Mux0~0_combout\ <= NOT \fiveSM3|Mux0~0_combout\;
\fiveSM3|ALT_INV_Mux2~1_combout\ <= NOT \fiveSM3|Mux2~1_combout\;
\fiveSM3|ALT_INV_Mux2~0_combout\ <= NOT \fiveSM3|Mux2~0_combout\;
\fiveSM3|ALT_INV_Mux1~1_combout\ <= NOT \fiveSM3|Mux1~1_combout\;
\fiveSM3|ALT_INV_Mux1~0_combout\ <= NOT \fiveSM3|Mux1~0_combout\;
\segment2|ALT_INV_display[4]~4_combout\ <= NOT \segment2|display[4]~4_combout\;
\fiveSM2|ALT_INV_Mux0~0_combout\ <= NOT \fiveSM2|Mux0~0_combout\;
\fiveSM2|ALT_INV_Mux2~0_combout\ <= NOT \fiveSM2|Mux2~0_combout\;
\fiveSM2|ALT_INV_Mux1~0_combout\ <= NOT \fiveSM2|Mux1~0_combout\;
\segment1|ALT_INV_display[4]~4_combout\ <= NOT \segment1|display[4]~4_combout\;
\fiveSM1|ALT_INV_Mux0~1_combout\ <= NOT \fiveSM1|Mux0~1_combout\;
\fiveSM1|ALT_INV_Mux0~0_combout\ <= NOT \fiveSM1|Mux0~0_combout\;
\fiveSM1|ALT_INV_Mux2~1_combout\ <= NOT \fiveSM1|Mux2~1_combout\;
\fiveSM1|ALT_INV_Mux2~0_combout\ <= NOT \fiveSM1|Mux2~0_combout\;
\fiveSM1|ALT_INV_Mux1~1_combout\ <= NOT \fiveSM1|Mux1~1_combout\;
\fiveSM1|ALT_INV_Mux1~0_combout\ <= NOT \fiveSM1|Mux1~0_combout\;
\segment0|ALT_INV_display[4]~4_combout\ <= NOT \segment0|display[4]~4_combout\;
\fiveSM0|ALT_INV_Mux0~1_combout\ <= NOT \fiveSM0|Mux0~1_combout\;
\fiveSM0|ALT_INV_Mux0~0_combout\ <= NOT \fiveSM0|Mux0~0_combout\;
\dff3|ALT_INV_internal_d\(2) <= NOT \dff3|internal_d\(2);
\dff1|ALT_INV_internal_d\(2) <= NOT \dff1|internal_d\(2);
\dff2|ALT_INV_internal_d\(2) <= NOT \dff2|internal_d\(2);
\dff0|ALT_INV_internal_d\(2) <= NOT \dff0|internal_d\(2);
\fiveSM0|ALT_INV_Mux2~1_combout\ <= NOT \fiveSM0|Mux2~1_combout\;
\fiveSM0|ALT_INV_Mux2~0_combout\ <= NOT \fiveSM0|Mux2~0_combout\;
\dff3|ALT_INV_internal_d\(0) <= NOT \dff3|internal_d\(0);
\dff1|ALT_INV_internal_d\(0) <= NOT \dff1|internal_d\(0);
\dff2|ALT_INV_internal_d\(0) <= NOT \dff2|internal_d\(0);
\dff0|ALT_INV_internal_d\(0) <= NOT \dff0|internal_d\(0);
\fiveSM0|ALT_INV_Mux1~2_combout\ <= NOT \fiveSM0|Mux1~2_combout\;
\fiveSM0|ALT_INV_Mux1~1_combout\ <= NOT \fiveSM0|Mux1~1_combout\;
\dff3|ALT_INV_internal_d\(1) <= NOT \dff3|internal_d\(1);
\dff1|ALT_INV_internal_d\(1) <= NOT \dff1|internal_d\(1);
\fiveSM0|ALT_INV_Mux1~0_combout\ <= NOT \fiveSM0|Mux1~0_combout\;
\dff2|ALT_INV_internal_d\(1) <= NOT \dff2|internal_d\(1);
\dff0|ALT_INV_internal_d\(1) <= NOT \dff0|internal_d\(1);
\fiveSM2|ALT_INV_Mux1~1_combout\ <= NOT \fiveSM2|Mux1~1_combout\;
\fiveSM2|ALT_INV_Mux2~1_combout\ <= NOT \fiveSM2|Mux2~1_combout\;
\fiveSM2|ALT_INV_Mux0~1_combout\ <= NOT \fiveSM2|Mux0~1_combout\;
\fiveSM4|ALT_INV_Mux1~1_combout\ <= NOT \fiveSM4|Mux1~1_combout\;
\fiveSM4|ALT_INV_Mux2~1_combout\ <= NOT \fiveSM4|Mux2~1_combout\;
\fiveSM4|ALT_INV_Mux0~1_combout\ <= NOT \fiveSM4|Mux0~1_combout\;

-- Location: IOOBUF_X89_Y8_N39
\HEX0[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \segment0|display[0]~0_combout\,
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
	i => \segment0|display[1]~1_combout\,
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
	i => \segment0|display[2]~2_combout\,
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
	i => \segment0|display[3]~3_combout\,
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
	i => \segment0|ALT_INV_display[4]~4_combout\,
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
	i => \fiveSM0|Mux0~1_combout\,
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
	i => \segment0|display[6]~5_combout\,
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
	i => \segment1|display[0]~0_combout\,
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
	i => \segment1|display[1]~1_combout\,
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
	i => \segment1|display[2]~2_combout\,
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
	i => \segment1|display[3]~3_combout\,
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
	i => \segment1|ALT_INV_display[4]~4_combout\,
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
	i => \fiveSM1|Mux0~1_combout\,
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
	i => \segment1|display[6]~5_combout\,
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
	i => \segment2|display[0]~0_combout\,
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
	i => \segment2|display[1]~1_combout\,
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
	i => \segment2|display[2]~2_combout\,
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
	i => \segment2|display[3]~3_combout\,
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
	i => \segment2|ALT_INV_display[4]~4_combout\,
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
	i => \fiveSM2|Mux0~1_combout\,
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
	i => \segment2|display[6]~5_combout\,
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
	i => \segment3|display[0]~0_combout\,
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
	i => \segment3|display[1]~1_combout\,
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
	i => \segment3|display[2]~2_combout\,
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
	i => \segment3|display[3]~3_combout\,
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
	i => \segment3|ALT_INV_display[4]~4_combout\,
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
	i => \fiveSM3|Mux0~1_combout\,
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
	i => \segment3|display[6]~5_combout\,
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
	i => \segment4|display[0]~0_combout\,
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
	i => \segment4|display[1]~1_combout\,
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
	i => \segment4|display[2]~2_combout\,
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
	i => \segment4|display[3]~3_combout\,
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
	i => \segment4|ALT_INV_display[4]~4_combout\,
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
	i => \fiveSM4|Mux0~1_combout\,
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
	i => \segment4|display[6]~5_combout\,
	devoe => ww_devoe,
	o => ww_HEX4(6));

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

-- Location: FF_X83_Y8_N5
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

-- Location: MLABCELL_X84_Y8_N0
\fiveSM0|Mux1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM0|Mux1~0_combout\ = ( \SW[7]~input_o\ & ( !\SW[9]~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_SW[9]~input_o\,
	dataf => \ALT_INV_SW[7]~input_o\,
	combout => \fiveSM0|Mux1~0_combout\);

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

-- Location: FF_X82_Y8_N41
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

-- Location: FF_X83_Y8_N59
\dff1|internal_d[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \KEY[1]~inputCLKENA0_outclk\,
	asdata => \SW[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dff1|internal_d\(0));

-- Location: LABCELL_X83_Y8_N36
\fiveSM0|Mux2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM0|Mux2~0_combout\ = ( \dff1|internal_d\(0) & ( \SW[0]~input_o\ & ( (!\SW[7]~input_o\ & ((!\SW[9]~input_o\) # ((\dff3|internal_d\(0) & !\SW[8]~input_o\)))) ) ) ) # ( !\dff1|internal_d\(0) & ( \SW[0]~input_o\ & ( (!\SW[7]~input_o\ & (!\SW[8]~input_o\ 
-- & ((!\SW[9]~input_o\) # (\dff3|internal_d\(0))))) ) ) ) # ( \dff1|internal_d\(0) & ( !\SW[0]~input_o\ & ( (!\SW[7]~input_o\ & ((!\SW[9]~input_o\ & ((\SW[8]~input_o\))) # (\SW[9]~input_o\ & (\dff3|internal_d\(0) & !\SW[8]~input_o\)))) ) ) ) # ( 
-- !\dff1|internal_d\(0) & ( !\SW[0]~input_o\ & ( (\dff3|internal_d\(0) & (!\SW[7]~input_o\ & (\SW[9]~input_o\ & !\SW[8]~input_o\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010000000000000001001100000011000100000000001100010011000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \dff3|ALT_INV_internal_d\(0),
	datab => \ALT_INV_SW[7]~input_o\,
	datac => \ALT_INV_SW[9]~input_o\,
	datad => \ALT_INV_SW[8]~input_o\,
	datae => \dff1|ALT_INV_internal_d\(0),
	dataf => \ALT_INV_SW[0]~input_o\,
	combout => \fiveSM0|Mux2~0_combout\);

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

-- Location: FF_X82_Y8_N47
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

-- Location: LABCELL_X83_Y8_N45
\fiveSM0|Mux2~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM0|Mux2~1_combout\ = ( \dff0|internal_d\(0) & ( (!\fiveSM0|Mux2~0_combout\ & ((!\fiveSM0|Mux1~0_combout\) # ((!\dff2|internal_d\(0) & \SW[8]~input_o\)))) ) ) # ( !\dff0|internal_d\(0) & ( (!\fiveSM0|Mux2~0_combout\ & ((!\dff2|internal_d\(0)) # 
-- ((!\SW[8]~input_o\) # (!\fiveSM0|Mux1~0_combout\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111000000000111111100000000011110010000000001111001000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \dff2|ALT_INV_internal_d\(0),
	datab => \ALT_INV_SW[8]~input_o\,
	datac => \fiveSM0|ALT_INV_Mux1~0_combout\,
	datad => \fiveSM0|ALT_INV_Mux2~0_combout\,
	dataf => \dff0|ALT_INV_internal_d\(0),
	combout => \fiveSM0|Mux2~1_combout\);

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

-- Location: FF_X82_Y8_N32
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

-- Location: FF_X82_Y8_N38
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

-- Location: FF_X83_Y8_N17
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

-- Location: LABCELL_X83_Y8_N48
\fiveSM0|Mux1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM0|Mux1~1_combout\ = ( \SW[8]~input_o\ & ( \dff1|internal_d\(1) & ( (!\SW[7]~input_o\ & !\SW[9]~input_o\) ) ) ) # ( !\SW[8]~input_o\ & ( \dff1|internal_d\(1) & ( (!\SW[7]~input_o\ & ((!\SW[9]~input_o\ & ((\SW[1]~input_o\))) # (\SW[9]~input_o\ & 
-- (\dff3|internal_d\(1))))) ) ) ) # ( !\SW[8]~input_o\ & ( !\dff1|internal_d\(1) & ( (!\SW[7]~input_o\ & ((!\SW[9]~input_o\ & ((\SW[1]~input_o\))) # (\SW[9]~input_o\ & (\dff3|internal_d\(1))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001010100010000000000000000000000010101000101010000010100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[7]~input_o\,
	datab => \dff3|ALT_INV_internal_d\(1),
	datac => \ALT_INV_SW[9]~input_o\,
	datad => \ALT_INV_SW[1]~input_o\,
	datae => \ALT_INV_SW[8]~input_o\,
	dataf => \dff1|ALT_INV_internal_d\(1),
	combout => \fiveSM0|Mux1~1_combout\);

-- Location: FF_X83_Y8_N8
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

-- Location: LABCELL_X83_Y8_N54
\fiveSM0|Mux1~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM0|Mux1~2_combout\ = ( \SW[8]~input_o\ & ( \fiveSM0|Mux1~0_combout\ & ( (!\fiveSM0|Mux1~1_combout\ & !\dff2|internal_d\(1)) ) ) ) # ( !\SW[8]~input_o\ & ( \fiveSM0|Mux1~0_combout\ & ( (!\dff0|internal_d\(1) & !\fiveSM0|Mux1~1_combout\) ) ) ) # ( 
-- \SW[8]~input_o\ & ( !\fiveSM0|Mux1~0_combout\ & ( !\fiveSM0|Mux1~1_combout\ ) ) ) # ( !\SW[8]~input_o\ & ( !\fiveSM0|Mux1~0_combout\ & ( !\fiveSM0|Mux1~1_combout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000011000000110000001111000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \dff0|ALT_INV_internal_d\(1),
	datac => \fiveSM0|ALT_INV_Mux1~1_combout\,
	datad => \dff2|ALT_INV_internal_d\(1),
	datae => \ALT_INV_SW[8]~input_o\,
	dataf => \fiveSM0|ALT_INV_Mux1~0_combout\,
	combout => \fiveSM0|Mux1~2_combout\);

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

-- Location: FF_X83_Y8_N41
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

-- Location: FF_X84_Y8_N8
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

-- Location: FF_X84_Y8_N47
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

-- Location: FF_X82_Y8_N20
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

-- Location: MLABCELL_X84_Y8_N42
\fiveSM0|Mux0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM0|Mux0~0_combout\ = ( \dff3|internal_d\(2) & ( !\SW[7]~input_o\ & ( (!\SW[8]~input_o\ & (((\SW[9]~input_o\)) # (\SW[2]~input_o\))) # (\SW[8]~input_o\ & (((!\SW[9]~input_o\ & \dff1|internal_d\(2))))) ) ) ) # ( !\dff3|internal_d\(2) & ( 
-- !\SW[7]~input_o\ & ( (!\SW[9]~input_o\ & ((!\SW[8]~input_o\ & (\SW[2]~input_o\)) # (\SW[8]~input_o\ & ((\dff1|internal_d\(2)))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100000001110000010011000111110000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[2]~input_o\,
	datab => \ALT_INV_SW[8]~input_o\,
	datac => \ALT_INV_SW[9]~input_o\,
	datad => \dff1|ALT_INV_internal_d\(2),
	datae => \dff3|ALT_INV_internal_d\(2),
	dataf => \ALT_INV_SW[7]~input_o\,
	combout => \fiveSM0|Mux0~0_combout\);

-- Location: MLABCELL_X84_Y8_N21
\fiveSM0|Mux0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM0|Mux0~1_combout\ = ( \fiveSM0|Mux0~0_combout\ ) # ( !\fiveSM0|Mux0~0_combout\ & ( (\fiveSM0|Mux1~0_combout\ & ((!\SW[8]~input_o\ & ((\dff0|internal_d\(2)))) # (\SW[8]~input_o\ & (\dff2|internal_d\(2))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000101000101000000010100010111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fiveSM0|ALT_INV_Mux1~0_combout\,
	datab => \ALT_INV_SW[8]~input_o\,
	datac => \dff2|ALT_INV_internal_d\(2),
	datad => \dff0|ALT_INV_internal_d\(2),
	dataf => \fiveSM0|ALT_INV_Mux0~0_combout\,
	combout => \fiveSM0|Mux0~1_combout\);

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

-- Location: MLABCELL_X82_Y8_N54
\segment0|display[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment0|display[0]~0_combout\ = ( \SW[6]~input_o\ & ( (\fiveSM0|Mux0~1_combout\) # (\fiveSM0|Mux1~2_combout\) ) ) # ( !\SW[6]~input_o\ & ( (\fiveSM0|Mux0~1_combout\) # (\fiveSM0|Mux2~1_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101111101011111010111110101111100111111001111110011111100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fiveSM0|ALT_INV_Mux2~1_combout\,
	datab => \fiveSM0|ALT_INV_Mux1~2_combout\,
	datac => \fiveSM0|ALT_INV_Mux0~1_combout\,
	dataf => \ALT_INV_SW[6]~input_o\,
	combout => \segment0|display[0]~0_combout\);

-- Location: MLABCELL_X82_Y8_N3
\segment0|display[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment0|display[1]~1_combout\ = ( \SW[6]~input_o\ ) # ( !\SW[6]~input_o\ & ( (!\fiveSM0|Mux2~1_combout\ $ (!\fiveSM0|Mux1~2_combout\)) # (\fiveSM0|Mux0~1_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0110011011111111011001101111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fiveSM0|ALT_INV_Mux2~1_combout\,
	datab => \fiveSM0|ALT_INV_Mux1~2_combout\,
	datad => \fiveSM0|ALT_INV_Mux0~1_combout\,
	dataf => \ALT_INV_SW[6]~input_o\,
	combout => \segment0|display[1]~1_combout\);

-- Location: MLABCELL_X82_Y8_N6
\segment0|display[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment0|display[2]~2_combout\ = ( \SW[6]~input_o\ & ( ((!\fiveSM0|Mux2~1_combout\) # (\fiveSM0|Mux0~1_combout\)) # (\fiveSM0|Mux1~2_combout\) ) ) # ( !\SW[6]~input_o\ & ( (!\fiveSM0|Mux1~2_combout\ $ (!\fiveSM0|Mux2~1_combout\)) # 
-- (\fiveSM0|Mux0~1_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011110011111111001111001111111111110011111111111111001111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \fiveSM0|ALT_INV_Mux1~2_combout\,
	datac => \fiveSM0|ALT_INV_Mux2~1_combout\,
	datad => \fiveSM0|ALT_INV_Mux0~1_combout\,
	dataf => \ALT_INV_SW[6]~input_o\,
	combout => \segment0|display[2]~2_combout\);

-- Location: MLABCELL_X82_Y8_N57
\segment0|display[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment0|display[3]~3_combout\ = ( \SW[6]~input_o\ & ( ((!\fiveSM0|Mux2~1_combout\ & \fiveSM0|Mux1~2_combout\)) # (\fiveSM0|Mux0~1_combout\) ) ) # ( !\SW[6]~input_o\ & ( ((\fiveSM0|Mux2~1_combout\ & \fiveSM0|Mux1~2_combout\)) # (\fiveSM0|Mux0~1_combout\) 
-- ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000111111111000100011111111100100010111111110010001011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fiveSM0|ALT_INV_Mux2~1_combout\,
	datab => \fiveSM0|ALT_INV_Mux1~2_combout\,
	datad => \fiveSM0|ALT_INV_Mux0~1_combout\,
	dataf => \ALT_INV_SW[6]~input_o\,
	combout => \segment0|display[3]~3_combout\);

-- Location: MLABCELL_X82_Y8_N9
\segment0|display[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment0|display[4]~4_combout\ = ( \SW[6]~input_o\ & ( (!\fiveSM0|Mux0~1_combout\) # ((\fiveSM0|Mux2~1_combout\ & \fiveSM0|Mux1~2_combout\)) ) ) # ( !\SW[6]~input_o\ & ( !\fiveSM0|Mux0~1_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111100000000111111110000000011111111000100011111111100010001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fiveSM0|ALT_INV_Mux2~1_combout\,
	datab => \fiveSM0|ALT_INV_Mux1~2_combout\,
	datad => \fiveSM0|ALT_INV_Mux0~1_combout\,
	dataf => \ALT_INV_SW[6]~input_o\,
	combout => \segment0|display[4]~4_combout\);

-- Location: MLABCELL_X82_Y8_N0
\segment0|display[6]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment0|display[6]~5_combout\ = ( \SW[6]~input_o\ & ( (!\fiveSM0|Mux1~2_combout\ & ((\fiveSM0|Mux0~1_combout\) # (\fiveSM0|Mux2~1_combout\))) # (\fiveSM0|Mux1~2_combout\ & (!\fiveSM0|Mux2~1_combout\)) ) ) # ( !\SW[6]~input_o\ & ( 
-- (!\fiveSM0|Mux1~2_combout\) # (\fiveSM0|Mux0~1_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110011111111110011001111111100111100111111000011110011111100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \fiveSM0|ALT_INV_Mux1~2_combout\,
	datac => \fiveSM0|ALT_INV_Mux2~1_combout\,
	datad => \fiveSM0|ALT_INV_Mux0~1_combout\,
	dataf => \ALT_INV_SW[6]~input_o\,
	combout => \segment0|display[6]~5_combout\);

-- Location: MLABCELL_X82_Y8_N33
\fiveSM1|Mux2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM1|Mux2~0_combout\ = ( \dff2|internal_d\(0) & ( !\SW[7]~input_o\ & ( (!\SW[9]~input_o\ & (((\SW[8]~input_o\)) # (\dff0|internal_d\(0)))) # (\SW[9]~input_o\ & (((!\SW[8]~input_o\ & \SW[0]~input_o\)))) ) ) ) # ( !\dff2|internal_d\(0) & ( 
-- !\SW[7]~input_o\ & ( (!\SW[8]~input_o\ & ((!\SW[9]~input_o\ & (\dff0|internal_d\(0))) # (\SW[9]~input_o\ & ((\SW[0]~input_o\))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010000001110000001010100111101000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[9]~input_o\,
	datab => \dff0|ALT_INV_internal_d\(0),
	datac => \ALT_INV_SW[8]~input_o\,
	datad => \ALT_INV_SW[0]~input_o\,
	datae => \dff2|ALT_INV_internal_d\(0),
	dataf => \ALT_INV_SW[7]~input_o\,
	combout => \fiveSM1|Mux2~0_combout\);

-- Location: LABCELL_X83_Y8_N18
\fiveSM1|Mux2~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM1|Mux2~1_combout\ = ( \fiveSM0|Mux1~0_combout\ & ( (!\fiveSM1|Mux2~0_combout\ & ((!\SW[8]~input_o\ & (!\dff1|internal_d\(0))) # (\SW[8]~input_o\ & ((!\dff3|internal_d\(0)))))) ) ) # ( !\fiveSM0|Mux1~0_combout\ & ( !\fiveSM1|Mux2~0_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111100000000111111110000000010111000000000001011100000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \dff1|ALT_INV_internal_d\(0),
	datab => \ALT_INV_SW[8]~input_o\,
	datac => \dff3|ALT_INV_internal_d\(0),
	datad => \fiveSM1|ALT_INV_Mux2~0_combout\,
	dataf => \fiveSM0|ALT_INV_Mux1~0_combout\,
	combout => \fiveSM1|Mux2~1_combout\);

-- Location: LABCELL_X83_Y8_N9
\fiveSM1|Mux1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM1|Mux1~0_combout\ = ( \SW[8]~input_o\ & ( \SW[1]~input_o\ & ( (!\SW[9]~input_o\ & (\dff2|internal_d\(1) & !\SW[7]~input_o\)) ) ) ) # ( !\SW[8]~input_o\ & ( \SW[1]~input_o\ & ( (!\SW[7]~input_o\ & ((\dff0|internal_d\(1)) # (\SW[9]~input_o\))) ) ) ) 
-- # ( \SW[8]~input_o\ & ( !\SW[1]~input_o\ & ( (!\SW[9]~input_o\ & (\dff2|internal_d\(1) & !\SW[7]~input_o\)) ) ) ) # ( !\SW[8]~input_o\ & ( !\SW[1]~input_o\ & ( (!\SW[9]~input_o\ & (\dff0|internal_d\(1) & !\SW[7]~input_o\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010001000000000000010100000000001110111000000000000101000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[9]~input_o\,
	datab => \dff0|ALT_INV_internal_d\(1),
	datac => \dff2|ALT_INV_internal_d\(1),
	datad => \ALT_INV_SW[7]~input_o\,
	datae => \ALT_INV_SW[8]~input_o\,
	dataf => \ALT_INV_SW[1]~input_o\,
	combout => \fiveSM1|Mux1~0_combout\);

-- Location: MLABCELL_X84_Y8_N3
\fiveSM1|Mux1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM1|Mux1~1_combout\ = ( !\fiveSM1|Mux1~0_combout\ & ( (!\fiveSM0|Mux1~0_combout\) # ((!\SW[8]~input_o\ & (!\dff1|internal_d\(1))) # (\SW[8]~input_o\ & ((!\dff3|internal_d\(1))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111101111101010111110111110101000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fiveSM0|ALT_INV_Mux1~0_combout\,
	datab => \ALT_INV_SW[8]~input_o\,
	datac => \dff1|ALT_INV_internal_d\(1),
	datad => \dff3|ALT_INV_internal_d\(1),
	dataf => \fiveSM1|ALT_INV_Mux1~0_combout\,
	combout => \fiveSM1|Mux1~1_combout\);

-- Location: MLABCELL_X84_Y8_N9
\fiveSM1|Mux0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM1|Mux0~0_combout\ = ( !\SW[7]~input_o\ & ( \dff0|internal_d\(2) & ( (!\SW[9]~input_o\ & (((!\SW[8]~input_o\)) # (\dff2|internal_d\(2)))) # (\SW[9]~input_o\ & (((!\SW[8]~input_o\ & \SW[2]~input_o\)))) ) ) ) # ( !\SW[7]~input_o\ & ( 
-- !\dff0|internal_d\(2) & ( (!\SW[9]~input_o\ & (\dff2|internal_d\(2) & (\SW[8]~input_o\))) # (\SW[9]~input_o\ & (((!\SW[8]~input_o\ & \SW[2]~input_o\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001001010010000000000000000010100010111100100000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[9]~input_o\,
	datab => \dff2|ALT_INV_internal_d\(2),
	datac => \ALT_INV_SW[8]~input_o\,
	datad => \ALT_INV_SW[2]~input_o\,
	datae => \ALT_INV_SW[7]~input_o\,
	dataf => \dff0|ALT_INV_internal_d\(2),
	combout => \fiveSM1|Mux0~0_combout\);

-- Location: MLABCELL_X84_Y8_N18
\fiveSM1|Mux0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM1|Mux0~1_combout\ = ( \fiveSM1|Mux0~0_combout\ ) # ( !\fiveSM1|Mux0~0_combout\ & ( (\fiveSM0|Mux1~0_combout\ & ((!\SW[8]~input_o\ & ((\dff1|internal_d\(2)))) # (\SW[8]~input_o\ & (\dff3|internal_d\(2))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000101000101000000010100010111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fiveSM0|ALT_INV_Mux1~0_combout\,
	datab => \ALT_INV_SW[8]~input_o\,
	datac => \dff3|ALT_INV_internal_d\(2),
	datad => \dff1|ALT_INV_internal_d\(2),
	dataf => \fiveSM1|ALT_INV_Mux0~0_combout\,
	combout => \fiveSM1|Mux0~1_combout\);

-- Location: LABCELL_X88_Y12_N0
\segment1|display[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment1|display[0]~0_combout\ = ( \SW[6]~input_o\ & ( \fiveSM1|Mux0~1_combout\ ) ) # ( !\SW[6]~input_o\ & ( \fiveSM1|Mux0~1_combout\ ) ) # ( \SW[6]~input_o\ & ( !\fiveSM1|Mux0~1_combout\ & ( \fiveSM1|Mux1~1_combout\ ) ) ) # ( !\SW[6]~input_o\ & ( 
-- !\fiveSM1|Mux0~1_combout\ & ( \fiveSM1|Mux2~1_combout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011000011110000111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \fiveSM1|ALT_INV_Mux2~1_combout\,
	datac => \fiveSM1|ALT_INV_Mux1~1_combout\,
	datae => \ALT_INV_SW[6]~input_o\,
	dataf => \fiveSM1|ALT_INV_Mux0~1_combout\,
	combout => \segment1|display[0]~0_combout\);

-- Location: LABCELL_X88_Y12_N9
\segment1|display[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment1|display[1]~1_combout\ = ( \SW[6]~input_o\ & ( \fiveSM1|Mux0~1_combout\ ) ) # ( !\SW[6]~input_o\ & ( \fiveSM1|Mux0~1_combout\ ) ) # ( \SW[6]~input_o\ & ( !\fiveSM1|Mux0~1_combout\ ) ) # ( !\SW[6]~input_o\ & ( !\fiveSM1|Mux0~1_combout\ & ( 
-- !\fiveSM1|Mux1~1_combout\ $ (!\fiveSM1|Mux2~1_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101101001011010111111111111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fiveSM1|ALT_INV_Mux1~1_combout\,
	datac => \fiveSM1|ALT_INV_Mux2~1_combout\,
	datae => \ALT_INV_SW[6]~input_o\,
	dataf => \fiveSM1|ALT_INV_Mux0~1_combout\,
	combout => \segment1|display[1]~1_combout\);

-- Location: LABCELL_X88_Y12_N42
\segment1|display[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment1|display[2]~2_combout\ = ( \fiveSM1|Mux0~1_combout\ ) # ( !\fiveSM1|Mux0~1_combout\ & ( (!\fiveSM1|Mux1~1_combout\ & (!\fiveSM1|Mux2~1_combout\ $ (!\SW[6]~input_o\))) # (\fiveSM1|Mux1~1_combout\ & ((!\fiveSM1|Mux2~1_combout\) # 
-- (\SW[6]~input_o\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0110011011011101011001101101110111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fiveSM1|ALT_INV_Mux1~1_combout\,
	datab => \fiveSM1|ALT_INV_Mux2~1_combout\,
	datad => \ALT_INV_SW[6]~input_o\,
	dataf => \fiveSM1|ALT_INV_Mux0~1_combout\,
	combout => \segment1|display[2]~2_combout\);

-- Location: LABCELL_X88_Y12_N45
\segment1|display[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment1|display[3]~3_combout\ = ( \fiveSM1|Mux0~1_combout\ ) # ( !\fiveSM1|Mux0~1_combout\ & ( (\fiveSM1|Mux1~1_combout\ & (!\fiveSM1|Mux2~1_combout\ $ (!\SW[6]~input_o\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000101000100000100010100010011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fiveSM1|ALT_INV_Mux1~1_combout\,
	datab => \fiveSM1|ALT_INV_Mux2~1_combout\,
	datad => \ALT_INV_SW[6]~input_o\,
	dataf => \fiveSM1|ALT_INV_Mux0~1_combout\,
	combout => \segment1|display[3]~3_combout\);

-- Location: LABCELL_X88_Y12_N48
\segment1|display[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment1|display[4]~4_combout\ = ( \fiveSM1|Mux0~1_combout\ & ( (\fiveSM1|Mux1~1_combout\ & (\fiveSM1|Mux2~1_combout\ & \SW[6]~input_o\)) ) ) # ( !\fiveSM1|Mux0~1_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000100010000000000010001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fiveSM1|ALT_INV_Mux1~1_combout\,
	datab => \fiveSM1|ALT_INV_Mux2~1_combout\,
	datad => \ALT_INV_SW[6]~input_o\,
	dataf => \fiveSM1|ALT_INV_Mux0~1_combout\,
	combout => \segment1|display[4]~4_combout\);

-- Location: LABCELL_X88_Y12_N51
\segment1|display[6]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment1|display[6]~5_combout\ = ( \fiveSM1|Mux0~1_combout\ & ( (!\fiveSM1|Mux1~1_combout\) # ((!\fiveSM1|Mux2~1_combout\) # (!\SW[6]~input_o\)) ) ) # ( !\fiveSM1|Mux0~1_combout\ & ( !\fiveSM1|Mux1~1_combout\ $ (((!\fiveSM1|Mux2~1_combout\ & 
-- \SW[6]~input_o\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101001100110101010100110011011111111111011101111111111101110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fiveSM1|ALT_INV_Mux1~1_combout\,
	datab => \fiveSM1|ALT_INV_Mux2~1_combout\,
	datad => \ALT_INV_SW[6]~input_o\,
	dataf => \fiveSM1|ALT_INV_Mux0~1_combout\,
	combout => \segment1|display[6]~5_combout\);

-- Location: LABCELL_X83_Y8_N27
\fiveSM2|Mux1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM2|Mux1~0_combout\ = ( \dff2|internal_d\(1) & ( (!\SW[9]~input_o\ & (\SW[7]~input_o\ & ((!\SW[8]~input_o\) # (\SW[1]~input_o\)))) ) ) # ( !\dff2|internal_d\(1) & ( (!\SW[9]~input_o\ & (\SW[8]~input_o\ & (\SW[7]~input_o\ & \SW[1]~input_o\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000010000000000000001000001000000010100000100000001010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[9]~input_o\,
	datab => \ALT_INV_SW[8]~input_o\,
	datac => \ALT_INV_SW[7]~input_o\,
	datad => \ALT_INV_SW[1]~input_o\,
	dataf => \dff2|ALT_INV_internal_d\(1),
	combout => \fiveSM2|Mux1~0_combout\);

-- Location: MLABCELL_X84_Y8_N24
\fiveSM2|Mux1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM2|Mux1~1_combout\ = ( !\SW[8]~input_o\ & ( ((!\SW[7]~input_o\ & ((!\SW[9]~input_o\ & (\dff1|internal_d\(1))) # (\SW[9]~input_o\ & ((\dff0|internal_d\(1))))))) # (\fiveSM2|Mux1~0_combout\) ) ) # ( \SW[8]~input_o\ & ( ((!\SW[7]~input_o\ & 
-- (\dff3|internal_d\(1) & (!\SW[9]~input_o\)))) # (\fiveSM2|Mux1~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0101110101010101010111010101010101011101110111010101110101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fiveSM2|ALT_INV_Mux1~0_combout\,
	datab => \ALT_INV_SW[7]~input_o\,
	datac => \dff3|ALT_INV_internal_d\(1),
	datad => \ALT_INV_SW[9]~input_o\,
	datae => \ALT_INV_SW[8]~input_o\,
	dataf => \dff0|ALT_INV_internal_d\(1),
	datag => \dff1|ALT_INV_internal_d\(1),
	combout => \fiveSM2|Mux1~1_combout\);

-- Location: MLABCELL_X84_Y8_N57
\fiveSM2|Mux0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM2|Mux0~0_combout\ = ( !\SW[9]~input_o\ & ( (\SW[7]~input_o\ & ((!\SW[8]~input_o\ & ((\dff2|internal_d\(2)))) # (\SW[8]~input_o\ & (\SW[2]~input_o\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000011101000000000001110100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[2]~input_o\,
	datab => \ALT_INV_SW[8]~input_o\,
	datac => \dff2|ALT_INV_internal_d\(2),
	datad => \ALT_INV_SW[7]~input_o\,
	dataf => \ALT_INV_SW[9]~input_o\,
	combout => \fiveSM2|Mux0~0_combout\);

-- Location: MLABCELL_X84_Y8_N12
\fiveSM2|Mux0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM2|Mux0~1_combout\ = ( !\SW[8]~input_o\ & ( ((!\SW[7]~input_o\ & ((!\SW[9]~input_o\ & (\dff1|internal_d\(2))) # (\SW[9]~input_o\ & ((\dff0|internal_d\(2))))))) # (\fiveSM2|Mux0~0_combout\) ) ) # ( \SW[8]~input_o\ & ( (((!\SW[9]~input_o\ & 
-- (\dff3|internal_d\(2) & !\SW[7]~input_o\))) # (\fiveSM2|Mux0~0_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0010011111111111000010101111111100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[9]~input_o\,
	datab => \dff1|ALT_INV_internal_d\(2),
	datac => \dff3|ALT_INV_internal_d\(2),
	datad => \fiveSM2|ALT_INV_Mux0~0_combout\,
	datae => \ALT_INV_SW[8]~input_o\,
	dataf => \ALT_INV_SW[7]~input_o\,
	datag => \dff0|ALT_INV_internal_d\(2),
	combout => \fiveSM2|Mux0~1_combout\);

-- Location: LABCELL_X83_Y8_N42
\fiveSM2|Mux2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM2|Mux2~0_combout\ = ( \SW[0]~input_o\ & ( (!\SW[9]~input_o\ & (\SW[7]~input_o\ & ((\SW[8]~input_o\) # (\dff2|internal_d\(0))))) ) ) # ( !\SW[0]~input_o\ & ( (\dff2|internal_d\(0) & (!\SW[8]~input_o\ & (!\SW[9]~input_o\ & \SW[7]~input_o\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000001000000000000000100000000000000011100000000000001110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \dff2|ALT_INV_internal_d\(0),
	datab => \ALT_INV_SW[8]~input_o\,
	datac => \ALT_INV_SW[9]~input_o\,
	datad => \ALT_INV_SW[7]~input_o\,
	dataf => \ALT_INV_SW[0]~input_o\,
	combout => \fiveSM2|Mux2~0_combout\);

-- Location: MLABCELL_X84_Y8_N48
\fiveSM2|Mux2~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM2|Mux2~1_combout\ = ( !\SW[8]~input_o\ & ( ((!\SW[7]~input_o\ & ((!\SW[9]~input_o\ & ((\dff1|internal_d\(0)))) # (\SW[9]~input_o\ & (\dff0|internal_d\(0)))))) # (\fiveSM2|Mux2~0_combout\) ) ) # ( \SW[8]~input_o\ & ( (((!\SW[9]~input_o\ & 
-- (!\SW[7]~input_o\ & \dff3|internal_d\(0)))) # (\fiveSM2|Mux2~0_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0000010010001100000010000000100011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[9]~input_o\,
	datab => \ALT_INV_SW[7]~input_o\,
	datac => \dff3|ALT_INV_internal_d\(0),
	datad => \dff1|ALT_INV_internal_d\(0),
	datae => \ALT_INV_SW[8]~input_o\,
	dataf => \fiveSM2|ALT_INV_Mux2~0_combout\,
	datag => \dff0|ALT_INV_internal_d\(0),
	combout => \fiveSM2|Mux2~1_combout\);

-- Location: LABCELL_X88_Y12_N24
\segment2|display[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment2|display[0]~0_combout\ = ( \fiveSM2|Mux2~1_combout\ & ( ((!\fiveSM2|Mux1~1_combout\ & \SW[6]~input_o\)) # (\fiveSM2|Mux0~1_combout\) ) ) # ( !\fiveSM2|Mux2~1_combout\ & ( (!\fiveSM2|Mux1~1_combout\) # ((!\SW[6]~input_o\) # 
-- (\fiveSM2|Mux0~1_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111101111111011111110111111101100111011001110110011101100111011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fiveSM2|ALT_INV_Mux1~1_combout\,
	datab => \fiveSM2|ALT_INV_Mux0~1_combout\,
	datac => \ALT_INV_SW[6]~input_o\,
	dataf => \fiveSM2|ALT_INV_Mux2~1_combout\,
	combout => \segment2|display[0]~0_combout\);

-- Location: LABCELL_X88_Y12_N27
\segment2|display[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment2|display[1]~1_combout\ = ( \fiveSM2|Mux2~1_combout\ & ( (!\fiveSM2|Mux1~1_combout\) # ((\SW[6]~input_o\) # (\fiveSM2|Mux0~1_combout\)) ) ) # ( !\fiveSM2|Mux2~1_combout\ & ( ((\SW[6]~input_o\) # (\fiveSM2|Mux0~1_combout\)) # 
-- (\fiveSM2|Mux1~1_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101111111111111010111111111111110101111111111111010111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fiveSM2|ALT_INV_Mux1~1_combout\,
	datac => \fiveSM2|ALT_INV_Mux0~1_combout\,
	datad => \ALT_INV_SW[6]~input_o\,
	dataf => \fiveSM2|ALT_INV_Mux2~1_combout\,
	combout => \segment2|display[1]~1_combout\);

-- Location: LABCELL_X88_Y12_N30
\segment2|display[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment2|display[2]~2_combout\ = ( \fiveSM2|Mux2~1_combout\ & ( ((!\fiveSM2|Mux1~1_combout\) # (\SW[6]~input_o\)) # (\fiveSM2|Mux0~1_combout\) ) ) # ( !\fiveSM2|Mux2~1_combout\ & ( (!\fiveSM2|Mux1~1_combout\ $ (!\SW[6]~input_o\)) # 
-- (\fiveSM2|Mux0~1_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011111111110011001111111111001111110011111111111111001111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \fiveSM2|ALT_INV_Mux0~1_combout\,
	datac => \fiveSM2|ALT_INV_Mux1~1_combout\,
	datad => \ALT_INV_SW[6]~input_o\,
	dataf => \fiveSM2|ALT_INV_Mux2~1_combout\,
	combout => \segment2|display[2]~2_combout\);

-- Location: LABCELL_X88_Y12_N33
\segment2|display[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment2|display[3]~3_combout\ = ( \fiveSM2|Mux2~1_combout\ & ( ((!\fiveSM2|Mux1~1_combout\ & \SW[6]~input_o\)) # (\fiveSM2|Mux0~1_combout\) ) ) # ( !\fiveSM2|Mux2~1_combout\ & ( ((!\fiveSM2|Mux1~1_combout\ & !\SW[6]~input_o\)) # 
-- (\fiveSM2|Mux0~1_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010111100001111101011110000111100001111101011110000111110101111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fiveSM2|ALT_INV_Mux1~1_combout\,
	datac => \fiveSM2|ALT_INV_Mux0~1_combout\,
	datad => \ALT_INV_SW[6]~input_o\,
	dataf => \fiveSM2|ALT_INV_Mux2~1_combout\,
	combout => \segment2|display[3]~3_combout\);

-- Location: LABCELL_X88_Y12_N36
\segment2|display[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment2|display[4]~4_combout\ = ( \fiveSM2|Mux2~1_combout\ & ( !\fiveSM2|Mux0~1_combout\ ) ) # ( !\fiveSM2|Mux2~1_combout\ & ( (!\fiveSM2|Mux0~1_combout\) # ((!\fiveSM2|Mux1~1_combout\ & \SW[6]~input_o\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110011111100110011001111110011001100110011001100110011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \fiveSM2|ALT_INV_Mux0~1_combout\,
	datac => \fiveSM2|ALT_INV_Mux1~1_combout\,
	datad => \ALT_INV_SW[6]~input_o\,
	dataf => \fiveSM2|ALT_INV_Mux2~1_combout\,
	combout => \segment2|display[4]~4_combout\);

-- Location: LABCELL_X88_Y12_N39
\segment2|display[6]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment2|display[6]~5_combout\ = ( \fiveSM2|Mux2~1_combout\ & ( (!\fiveSM2|Mux1~1_combout\ $ (!\SW[6]~input_o\)) # (\fiveSM2|Mux0~1_combout\) ) ) # ( !\fiveSM2|Mux2~1_combout\ & ( ((\fiveSM2|Mux0~1_combout\ & !\SW[6]~input_o\)) # 
-- (\fiveSM2|Mux1~1_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0111011101010101011101110101010101110111101110110111011110111011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fiveSM2|ALT_INV_Mux1~1_combout\,
	datab => \fiveSM2|ALT_INV_Mux0~1_combout\,
	datad => \ALT_INV_SW[6]~input_o\,
	dataf => \fiveSM2|ALT_INV_Mux2~1_combout\,
	combout => \segment2|display[6]~5_combout\);

-- Location: LABCELL_X83_Y8_N12
\fiveSM3|Mux1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM3|Mux1~0_combout\ = ( \SW[8]~input_o\ & ( \SW[1]~input_o\ & ( (!\SW[9]~input_o\ & !\SW[7]~input_o\) ) ) ) # ( !\SW[8]~input_o\ & ( \SW[1]~input_o\ & ( (!\SW[7]~input_o\ & ((!\SW[9]~input_o\ & ((\dff2|internal_d\(1)))) # (\SW[9]~input_o\ & 
-- (\dff1|internal_d\(1))))) ) ) ) # ( !\SW[8]~input_o\ & ( !\SW[1]~input_o\ & ( (!\SW[7]~input_o\ & ((!\SW[9]~input_o\ & ((\dff2|internal_d\(1)))) # (\SW[9]~input_o\ & (\dff1|internal_d\(1))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000010110000000000000000000000010000101100001010000010100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[9]~input_o\,
	datab => \dff1|ALT_INV_internal_d\(1),
	datac => \ALT_INV_SW[7]~input_o\,
	datad => \dff2|ALT_INV_internal_d\(1),
	datae => \ALT_INV_SW[8]~input_o\,
	dataf => \ALT_INV_SW[1]~input_o\,
	combout => \fiveSM3|Mux1~0_combout\);

-- Location: MLABCELL_X82_Y8_N21
\fiveSM3|Mux1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM3|Mux1~1_combout\ = ( !\fiveSM3|Mux1~0_combout\ & ( (!\fiveSM0|Mux1~0_combout\) # ((!\SW[8]~input_o\ & (!\dff3|internal_d\(1))) # (\SW[8]~input_o\ & ((!\dff0|internal_d\(1))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111101111101010111110111110101000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fiveSM0|ALT_INV_Mux1~0_combout\,
	datab => \ALT_INV_SW[8]~input_o\,
	datac => \dff3|ALT_INV_internal_d\(1),
	datad => \dff0|ALT_INV_internal_d\(1),
	dataf => \fiveSM3|ALT_INV_Mux1~0_combout\,
	combout => \fiveSM3|Mux1~1_combout\);

-- Location: MLABCELL_X82_Y8_N42
\fiveSM3|Mux2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM3|Mux2~0_combout\ = ( \dff2|internal_d\(0) & ( \SW[0]~input_o\ & ( (!\SW[7]~input_o\ & ((!\SW[9]~input_o\) # ((!\SW[8]~input_o\ & \dff1|internal_d\(0))))) ) ) ) # ( !\dff2|internal_d\(0) & ( \SW[0]~input_o\ & ( (!\SW[7]~input_o\ & 
-- ((!\SW[9]~input_o\ & (\SW[8]~input_o\)) # (\SW[9]~input_o\ & (!\SW[8]~input_o\ & \dff1|internal_d\(0))))) ) ) ) # ( \dff2|internal_d\(0) & ( !\SW[0]~input_o\ & ( (!\SW[8]~input_o\ & (!\SW[7]~input_o\ & ((!\SW[9]~input_o\) # (\dff1|internal_d\(0))))) ) ) ) 
-- # ( !\dff2|internal_d\(0) & ( !\SW[0]~input_o\ & ( (\SW[9]~input_o\ & (!\SW[8]~input_o\ & (!\SW[7]~input_o\ & \dff1|internal_d\(0)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000001000000100000001100000000100000011000001010000011100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[9]~input_o\,
	datab => \ALT_INV_SW[8]~input_o\,
	datac => \ALT_INV_SW[7]~input_o\,
	datad => \dff1|ALT_INV_internal_d\(0),
	datae => \dff2|ALT_INV_internal_d\(0),
	dataf => \ALT_INV_SW[0]~input_o\,
	combout => \fiveSM3|Mux2~0_combout\);

-- Location: MLABCELL_X82_Y8_N39
\fiveSM3|Mux2~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM3|Mux2~1_combout\ = ( \dff3|internal_d\(0) & ( !\fiveSM3|Mux2~0_combout\ & ( (!\fiveSM0|Mux1~0_combout\) # ((\SW[8]~input_o\ & !\dff0|internal_d\(0))) ) ) ) # ( !\dff3|internal_d\(0) & ( !\fiveSM3|Mux2~0_combout\ & ( (!\fiveSM0|Mux1~0_combout\) # 
-- ((!\SW[8]~input_o\) # (!\dff0|internal_d\(0))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111011111110101110101011101000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fiveSM0|ALT_INV_Mux1~0_combout\,
	datab => \ALT_INV_SW[8]~input_o\,
	datac => \dff0|ALT_INV_internal_d\(0),
	datae => \dff3|ALT_INV_internal_d\(0),
	dataf => \fiveSM3|ALT_INV_Mux2~0_combout\,
	combout => \fiveSM3|Mux2~1_combout\);

-- Location: LABCELL_X83_Y8_N0
\fiveSM3|Mux0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM3|Mux0~0_combout\ = ( \SW[2]~input_o\ & ( !\SW[7]~input_o\ & ( (!\SW[9]~input_o\ & (((\dff2|internal_d\(2))) # (\SW[8]~input_o\))) # (\SW[9]~input_o\ & (!\SW[8]~input_o\ & (\dff1|internal_d\(2)))) ) ) ) # ( !\SW[2]~input_o\ & ( !\SW[7]~input_o\ & ( 
-- (!\SW[8]~input_o\ & ((!\SW[9]~input_o\ & ((\dff2|internal_d\(2)))) # (\SW[9]~input_o\ & (\dff1|internal_d\(2))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010010001100001001101010111000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[9]~input_o\,
	datab => \ALT_INV_SW[8]~input_o\,
	datac => \dff1|ALT_INV_internal_d\(2),
	datad => \dff2|ALT_INV_internal_d\(2),
	datae => \ALT_INV_SW[2]~input_o\,
	dataf => \ALT_INV_SW[7]~input_o\,
	combout => \fiveSM3|Mux0~0_combout\);

-- Location: MLABCELL_X82_Y8_N18
\fiveSM3|Mux0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM3|Mux0~1_combout\ = ( \dff0|internal_d\(2) & ( ((\fiveSM0|Mux1~0_combout\ & ((\dff3|internal_d\(2)) # (\SW[8]~input_o\)))) # (\fiveSM3|Mux0~0_combout\) ) ) # ( !\dff0|internal_d\(2) & ( ((\fiveSM0|Mux1~0_combout\ & (!\SW[8]~input_o\ & 
-- \dff3|internal_d\(2)))) # (\fiveSM3|Mux0~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111101001111000011110100111100011111010111110001111101011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fiveSM0|ALT_INV_Mux1~0_combout\,
	datab => \ALT_INV_SW[8]~input_o\,
	datac => \fiveSM3|ALT_INV_Mux0~0_combout\,
	datad => \dff3|ALT_INV_internal_d\(2),
	dataf => \dff0|ALT_INV_internal_d\(2),
	combout => \fiveSM3|Mux0~1_combout\);

-- Location: MLABCELL_X82_Y8_N12
\segment3|display[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment3|display[0]~0_combout\ = ( \fiveSM3|Mux0~1_combout\ ) # ( !\fiveSM3|Mux0~1_combout\ & ( (!\SW[6]~input_o\ & ((\fiveSM3|Mux2~1_combout\))) # (\SW[6]~input_o\ & (\fiveSM3|Mux1~1_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011010100110101001101010011010111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fiveSM3|ALT_INV_Mux1~1_combout\,
	datab => \fiveSM3|ALT_INV_Mux2~1_combout\,
	datac => \ALT_INV_SW[6]~input_o\,
	dataf => \fiveSM3|ALT_INV_Mux0~1_combout\,
	combout => \segment3|display[0]~0_combout\);

-- Location: MLABCELL_X82_Y8_N51
\segment3|display[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment3|display[1]~1_combout\ = ( \SW[6]~input_o\ ) # ( !\SW[6]~input_o\ & ( (!\fiveSM3|Mux1~1_combout\ $ (!\fiveSM3|Mux2~1_combout\)) # (\fiveSM3|Mux0~1_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0111101101111011011110110111101111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fiveSM3|ALT_INV_Mux1~1_combout\,
	datab => \fiveSM3|ALT_INV_Mux0~1_combout\,
	datac => \fiveSM3|ALT_INV_Mux2~1_combout\,
	dataf => \ALT_INV_SW[6]~input_o\,
	combout => \segment3|display[1]~1_combout\);

-- Location: MLABCELL_X82_Y8_N24
\segment3|display[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment3|display[2]~2_combout\ = ( \SW[6]~input_o\ & ( ((!\fiveSM3|Mux2~1_combout\) # (\fiveSM3|Mux1~1_combout\)) # (\fiveSM3|Mux0~1_combout\) ) ) # ( !\SW[6]~input_o\ & ( (!\fiveSM3|Mux1~1_combout\ $ (!\fiveSM3|Mux2~1_combout\)) # 
-- (\fiveSM3|Mux0~1_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011111111110011001111111111001111111111001111111111111100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \fiveSM3|ALT_INV_Mux0~1_combout\,
	datac => \fiveSM3|ALT_INV_Mux1~1_combout\,
	datad => \fiveSM3|ALT_INV_Mux2~1_combout\,
	dataf => \ALT_INV_SW[6]~input_o\,
	combout => \segment3|display[2]~2_combout\);

-- Location: MLABCELL_X82_Y8_N27
\segment3|display[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment3|display[3]~3_combout\ = ( \SW[6]~input_o\ & ( ((\fiveSM3|Mux1~1_combout\ & !\fiveSM3|Mux2~1_combout\)) # (\fiveSM3|Mux0~1_combout\) ) ) # ( !\SW[6]~input_o\ & ( ((\fiveSM3|Mux1~1_combout\ & \fiveSM3|Mux2~1_combout\)) # (\fiveSM3|Mux0~1_combout\) 
-- ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011011100110111001101110011011101110011011100110111001101110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fiveSM3|ALT_INV_Mux1~1_combout\,
	datab => \fiveSM3|ALT_INV_Mux0~1_combout\,
	datac => \fiveSM3|ALT_INV_Mux2~1_combout\,
	dataf => \ALT_INV_SW[6]~input_o\,
	combout => \segment3|display[3]~3_combout\);

-- Location: MLABCELL_X82_Y8_N48
\segment3|display[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment3|display[4]~4_combout\ = ( \SW[6]~input_o\ & ( (!\fiveSM3|Mux0~1_combout\) # ((\fiveSM3|Mux1~1_combout\ & \fiveSM3|Mux2~1_combout\)) ) ) # ( !\SW[6]~input_o\ & ( !\fiveSM3|Mux0~1_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110011001100110011001100110011001100110011111100110011001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \fiveSM3|ALT_INV_Mux0~1_combout\,
	datac => \fiveSM3|ALT_INV_Mux1~1_combout\,
	datad => \fiveSM3|ALT_INV_Mux2~1_combout\,
	dataf => \ALT_INV_SW[6]~input_o\,
	combout => \segment3|display[4]~4_combout\);

-- Location: MLABCELL_X82_Y8_N15
\segment3|display[6]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment3|display[6]~5_combout\ = ( \SW[6]~input_o\ & ( (!\fiveSM3|Mux1~1_combout\ & ((\fiveSM3|Mux0~1_combout\) # (\fiveSM3|Mux2~1_combout\))) # (\fiveSM3|Mux1~1_combout\ & (!\fiveSM3|Mux2~1_combout\)) ) ) # ( !\SW[6]~input_o\ & ( 
-- (!\fiveSM3|Mux1~1_combout\) # (\fiveSM3|Mux0~1_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010111110101111101011111010111101101110011011100110111001101110",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fiveSM3|ALT_INV_Mux1~1_combout\,
	datab => \fiveSM3|ALT_INV_Mux2~1_combout\,
	datac => \fiveSM3|ALT_INV_Mux0~1_combout\,
	dataf => \ALT_INV_SW[6]~input_o\,
	combout => \segment3|display[6]~5_combout\);

-- Location: LABCELL_X83_Y8_N21
\fiveSM4|Mux2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM4|Mux2~0_combout\ = ( !\SW[9]~input_o\ & ( (\SW[7]~input_o\ & ((!\SW[8]~input_o\ & ((\SW[0]~input_o\))) # (\SW[8]~input_o\ & (\dff1|internal_d\(0))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000100001101000000010000110100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \dff1|ALT_INV_internal_d\(0),
	datab => \ALT_INV_SW[8]~input_o\,
	datac => \ALT_INV_SW[7]~input_o\,
	datad => \ALT_INV_SW[0]~input_o\,
	dataf => \ALT_INV_SW[9]~input_o\,
	combout => \fiveSM4|Mux2~0_combout\);

-- Location: LABCELL_X83_Y8_N30
\fiveSM4|Mux2~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM4|Mux2~1_combout\ = ( !\SW[8]~input_o\ & ( ((!\SW[7]~input_o\ & ((!\SW[9]~input_o\ & ((\dff3|internal_d\(0)))) # (\SW[9]~input_o\ & (\dff2|internal_d\(0)))))) # (\fiveSM4|Mux2~0_combout\) ) ) # ( \SW[8]~input_o\ & ( ((!\SW[7]~input_o\ & 
-- (\dff0|internal_d\(0) & (!\SW[9]~input_o\)))) # (\fiveSM4|Mux2~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0101010101011101010111010101010111011101010111010101110101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fiveSM4|ALT_INV_Mux2~0_combout\,
	datab => \ALT_INV_SW[7]~input_o\,
	datac => \dff0|ALT_INV_internal_d\(0),
	datad => \ALT_INV_SW[9]~input_o\,
	datae => \ALT_INV_SW[8]~input_o\,
	dataf => \dff3|ALT_INV_internal_d\(0),
	datag => \dff2|ALT_INV_internal_d\(0),
	combout => \fiveSM4|Mux2~1_combout\);

-- Location: LABCELL_X83_Y8_N24
\fiveSM4|Mux1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM4|Mux1~0_combout\ = ( \SW[1]~input_o\ & ( (!\SW[9]~input_o\ & (\SW[7]~input_o\ & ((!\SW[8]~input_o\) # (\dff1|internal_d\(1))))) ) ) # ( !\SW[1]~input_o\ & ( (!\SW[9]~input_o\ & (\SW[8]~input_o\ & (\dff1|internal_d\(1) & \SW[7]~input_o\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000010000000000000001000000000100010100000000010001010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[9]~input_o\,
	datab => \ALT_INV_SW[8]~input_o\,
	datac => \dff1|ALT_INV_internal_d\(1),
	datad => \ALT_INV_SW[7]~input_o\,
	dataf => \ALT_INV_SW[1]~input_o\,
	combout => \fiveSM4|Mux1~0_combout\);

-- Location: MLABCELL_X84_Y8_N36
\fiveSM4|Mux1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM4|Mux1~1_combout\ = ( !\SW[8]~input_o\ & ( ((!\SW[7]~input_o\ & ((!\SW[9]~input_o\ & (\dff3|internal_d\(1))) # (\SW[9]~input_o\ & ((\dff2|internal_d\(1))))))) # (\fiveSM4|Mux1~0_combout\) ) ) # ( \SW[8]~input_o\ & ( (((!\SW[7]~input_o\ & 
-- (\dff0|internal_d\(1) & !\SW[9]~input_o\))) # (\fiveSM4|Mux1~0_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0100010011111111000011001111111100001100111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \dff3|ALT_INV_internal_d\(1),
	datab => \ALT_INV_SW[7]~input_o\,
	datac => \dff0|ALT_INV_internal_d\(1),
	datad => \fiveSM4|ALT_INV_Mux1~0_combout\,
	datae => \ALT_INV_SW[8]~input_o\,
	dataf => \ALT_INV_SW[9]~input_o\,
	datag => \dff2|ALT_INV_internal_d\(1),
	combout => \fiveSM4|Mux1~1_combout\);

-- Location: MLABCELL_X84_Y8_N54
\fiveSM4|Mux0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM4|Mux0~0_combout\ = ( !\SW[9]~input_o\ & ( (\SW[7]~input_o\ & ((!\SW[8]~input_o\ & (\SW[2]~input_o\)) # (\SW[8]~input_o\ & ((\dff1|internal_d\(2)))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010000000111000001000000011100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_SW[2]~input_o\,
	datab => \ALT_INV_SW[8]~input_o\,
	datac => \ALT_INV_SW[7]~input_o\,
	datad => \dff1|ALT_INV_internal_d\(2),
	dataf => \ALT_INV_SW[9]~input_o\,
	combout => \fiveSM4|Mux0~0_combout\);

-- Location: MLABCELL_X84_Y8_N30
\fiveSM4|Mux0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \fiveSM4|Mux0~1_combout\ = ( !\SW[8]~input_o\ & ( ((!\SW[7]~input_o\ & ((!\SW[9]~input_o\ & (\dff3|internal_d\(2))) # (\SW[9]~input_o\ & ((\dff2|internal_d\(2))))))) # (\fiveSM4|Mux0~0_combout\) ) ) # ( \SW[8]~input_o\ & ( (((!\SW[7]~input_o\ & 
-- (\dff0|internal_d\(2) & !\SW[9]~input_o\))) # (\fiveSM4|Mux0~0_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "on",
	lut_mask => "0100010011111111000011001111111100001100111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \dff3|ALT_INV_internal_d\(2),
	datab => \ALT_INV_SW[7]~input_o\,
	datac => \dff0|ALT_INV_internal_d\(2),
	datad => \fiveSM4|ALT_INV_Mux0~0_combout\,
	datae => \ALT_INV_SW[8]~input_o\,
	dataf => \ALT_INV_SW[9]~input_o\,
	datag => \dff2|ALT_INV_internal_d\(2),
	combout => \fiveSM4|Mux0~1_combout\);

-- Location: LABCELL_X88_Y12_N12
\segment4|display[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment4|display[0]~0_combout\ = ( \fiveSM4|Mux0~1_combout\ ) # ( !\fiveSM4|Mux0~1_combout\ & ( (!\SW[6]~input_o\ & (!\fiveSM4|Mux2~1_combout\)) # (\SW[6]~input_o\ & ((!\fiveSM4|Mux1~1_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010110010101100101011001010110011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fiveSM4|ALT_INV_Mux2~1_combout\,
	datab => \fiveSM4|ALT_INV_Mux1~1_combout\,
	datac => \ALT_INV_SW[6]~input_o\,
	dataf => \fiveSM4|ALT_INV_Mux0~1_combout\,
	combout => \segment4|display[0]~0_combout\);

-- Location: LABCELL_X88_Y12_N15
\segment4|display[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment4|display[1]~1_combout\ = ( \fiveSM4|Mux0~1_combout\ ) # ( !\fiveSM4|Mux0~1_combout\ & ( (!\fiveSM4|Mux2~1_combout\ $ (!\fiveSM4|Mux1~1_combout\)) # (\SW[6]~input_o\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101101011111111010110101111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fiveSM4|ALT_INV_Mux2~1_combout\,
	datac => \fiveSM4|ALT_INV_Mux1~1_combout\,
	datad => \ALT_INV_SW[6]~input_o\,
	dataf => \fiveSM4|ALT_INV_Mux0~1_combout\,
	combout => \segment4|display[1]~1_combout\);

-- Location: LABCELL_X88_Y12_N18
\segment4|display[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment4|display[2]~2_combout\ = ( \fiveSM4|Mux0~1_combout\ ) # ( !\fiveSM4|Mux0~1_combout\ & ( (!\fiveSM4|Mux1~1_combout\ & ((\SW[6]~input_o\) # (\fiveSM4|Mux2~1_combout\))) # (\fiveSM4|Mux1~1_combout\ & (!\fiveSM4|Mux2~1_combout\ $ (\SW[6]~input_o\))) 
-- ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011110011001111001111001100111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \fiveSM4|ALT_INV_Mux1~1_combout\,
	datac => \fiveSM4|ALT_INV_Mux2~1_combout\,
	datad => \ALT_INV_SW[6]~input_o\,
	dataf => \fiveSM4|ALT_INV_Mux0~1_combout\,
	combout => \segment4|display[2]~2_combout\);

-- Location: LABCELL_X88_Y12_N21
\segment4|display[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment4|display[3]~3_combout\ = ( \fiveSM4|Mux0~1_combout\ ) # ( !\fiveSM4|Mux0~1_combout\ & ( (!\fiveSM4|Mux1~1_combout\ & (!\fiveSM4|Mux2~1_combout\ $ (\SW[6]~input_o\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000100001000100100010000100010011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fiveSM4|ALT_INV_Mux2~1_combout\,
	datab => \fiveSM4|ALT_INV_Mux1~1_combout\,
	datad => \ALT_INV_SW[6]~input_o\,
	dataf => \fiveSM4|ALT_INV_Mux0~1_combout\,
	combout => \segment4|display[3]~3_combout\);

-- Location: LABCELL_X88_Y12_N54
\segment4|display[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment4|display[4]~4_combout\ = ( \fiveSM4|Mux0~1_combout\ & ( (!\fiveSM4|Mux1~1_combout\ & (!\fiveSM4|Mux2~1_combout\ & \SW[6]~input_o\)) ) ) # ( !\fiveSM4|Mux0~1_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000110000000000000011000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \fiveSM4|ALT_INV_Mux1~1_combout\,
	datac => \fiveSM4|ALT_INV_Mux2~1_combout\,
	datad => \ALT_INV_SW[6]~input_o\,
	dataf => \fiveSM4|ALT_INV_Mux0~1_combout\,
	combout => \segment4|display[4]~4_combout\);

-- Location: LABCELL_X88_Y12_N57
\segment4|display[6]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \segment4|display[6]~5_combout\ = ( \fiveSM4|Mux0~1_combout\ & ( ((!\SW[6]~input_o\) # (\fiveSM4|Mux1~1_combout\)) # (\fiveSM4|Mux2~1_combout\) ) ) # ( !\fiveSM4|Mux0~1_combout\ & ( !\fiveSM4|Mux1~1_combout\ $ (((!\fiveSM4|Mux2~1_combout\) # 
-- (!\SW[6]~input_o\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001101100110001100110110011011111111011101111111111101110111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fiveSM4|ALT_INV_Mux2~1_combout\,
	datab => \fiveSM4|ALT_INV_Mux1~1_combout\,
	datad => \ALT_INV_SW[6]~input_o\,
	dataf => \fiveSM4|ALT_INV_Mux0~1_combout\,
	combout => \segment4|display[6]~5_combout\);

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

-- Location: LABCELL_X30_Y73_N0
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


