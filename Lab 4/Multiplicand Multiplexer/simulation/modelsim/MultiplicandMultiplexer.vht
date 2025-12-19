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

-- ***************************************************************************
-- This file contains a Vhdl test bench template that is freely editable to   
-- suit user's needs .Comments are provided in each section to help the user  
-- fill out necessary details.                                                
-- ***************************************************************************
-- Generated on "12/08/2023 10:20:36"
                                                            
-- Vhdl Test Bench template for design  :  MultiplicandMultiplexer
-- 
-- Simulation tool : ModelSim (VHDL)
-- 

LIBRARY ieee;                                               
USE ieee.std_logic_1164.all;                                

ENTITY MultiplicandMultiplexer_vhd_tst IS
END MultiplicandMultiplexer_vhd_tst;
ARCHITECTURE MultiplicandMultiplexer_arch OF MultiplicandMultiplexer_vhd_tst IS
-- constants                                                 
-- signals                                                   
SIGNAL input1 : STD_LOGIC_VECTOR(7 DOWNTO 0);
SIGNAL input2 : STD_LOGIC_VECTOR(7 DOWNTO 0);
SIGNAL inputN1 : STD_LOGIC_VECTOR(7 DOWNTO 0);
SIGNAL inputN2 : STD_LOGIC_VECTOR(7 DOWNTO 0);
SIGNAL output : STD_LOGIC_VECTOR(7 DOWNTO 0);
SIGNAL s : STD_LOGIC_VECTOR(2 DOWNTO 0);
COMPONENT MultiplicandMultiplexer
	PORT (
	input1 : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
	input2 : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
	inputN1 : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
	inputN2 : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
	output : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
	s : IN STD_LOGIC_VECTOR(2 DOWNTO 0)
	);
END COMPONENT;
BEGIN
	i1 : MultiplicandMultiplexer
	PORT MAP (
-- list connections between master ports and signals
	input1 => input1,
	input2 => input2,
	inputN1 => inputN1,
	inputN2 => inputN2,
	output => output,
	s => s
	);
init : PROCESS                                               
-- variable declarations                                     
BEGIN                                                        
        -- code that executes only once
			input1 <= "00000001"; input2 <= "00000010"; inputN1 <= "10000001"; inputN2 <= "10000010";
			s <= "111"; wait for 5 ns;
			s <= "001"; wait for 5 ns;
			s <= "011"; wait for 5 ns;
			s <= "100"; wait for 5 ns;
			s <= "101"; wait for 5 ns;
WAIT;                                                       
END PROCESS init;                                           
always : PROCESS                                              
-- optional sensitivity list                                  
-- (        )                                                 
-- variable declarations                                      
BEGIN                                                         
        -- code executes for every event on sensitivity list  
WAIT;                                                        
END PROCESS always;                                          
END MultiplicandMultiplexer_arch;
