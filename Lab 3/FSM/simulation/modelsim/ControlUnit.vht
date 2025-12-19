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
-- Generated on "11/16/2023 16:29:12"
                                                            
-- Vhdl Test Bench template for design  :  ControlUnit
-- 
-- Simulation tool : ModelSim (VHDL)
-- 

LIBRARY ieee;                                               
USE ieee.std_logic_1164.all;                                

ENTITY ControlUnit_vhd_tst IS
END ControlUnit_vhd_tst;
ARCHITECTURE ControlUnit_arch OF ControlUnit_vhd_tst IS
-- constants                                                 
-- signals                                                   
SIGNAL ADDSUBselect : STD_LOGIC;
SIGNAL clk : STD_LOGIC;
SIGNAL done : STD_LOGIC;
SIGNAL enable : STD_LOGIC_VECTOR(9 DOWNTO 0);
SIGNAL IR : STD_LOGIC_VECTOR(7 DOWNTO 0);
SIGNAL multiplexerSelect : STD_LOGIC_VECTOR(9 DOWNTO 0);
SIGNAL rst : STD_LOGIC;
SIGNAL run : STD_LOGIC;
COMPONENT ControlUnit
	PORT (
	ADDSUBselect : BUFFER STD_LOGIC;
	clk : IN STD_LOGIC;
	done : BUFFER STD_LOGIC;
	enable : BUFFER STD_LOGIC_VECTOR(9 DOWNTO 0);
	IR : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
	multiplexerSelect : BUFFER STD_LOGIC_VECTOR(9 DOWNTO 0);
	rst : IN STD_LOGIC;
	run : IN STD_LOGIC
	);
END COMPONENT;
BEGIN
	i1 : ControlUnit
	PORT MAP (
-- list connections between master ports and signals
	ADDSUBselect => ADDSUBselect,
	clk => clk,
	done => done,
	enable => enable,
	IR => IR,
	multiplexerSelect => multiplexerSelect,
	rst => rst,
	run => run
	);
init : PROCESS                                               
-- variable declarations                                     
BEGIN                                                        
        -- code that executes only once
		  rst <= '1'; wait for 5 ns;
		  rst <= '0'; clk <= '0'; run <= '1'; IR <= "00000001";
		  wait for 5 ns;
		  clk <= '1'; wait for 5 ns;
		  clk <= '0'; wait for 5 ns;
		  clk <= '1'; wait for 5 ns;
		  clk <= '0'; wait for 5 ns;
		  clk <= '1'; wait for 5 ns;
		  clk <= '0'; wait for 5 ns; 
		  clk <= '1'; wait for 5 ns;
		  clk <= '0'; wait for 5 ns; 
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
END ControlUnit_arch;
