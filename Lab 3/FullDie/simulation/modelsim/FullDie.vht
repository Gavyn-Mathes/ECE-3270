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
-- Generated on "11/17/2023 19:16:02"
                                                            
-- Vhdl Test Bench template for design  :  FullDie
-- 
-- Simulation tool : ModelSim (VHDL)
-- 

LIBRARY ieee;                                               
USE ieee.std_logic_1164.all;                                

ENTITY FullDie_vhd_tst IS
END FullDie_vhd_tst;
ARCHITECTURE FullDie_arch OF FullDie_vhd_tst IS
-- constants                                                 
-- signals                                                   
SIGNAL clk : STD_LOGIC;
SIGNAL dataIn : STD_LOGIC_VECTOR(15 DOWNTO 0);
SIGNAL done : STD_LOGIC;
SIGNAL outputBus : STD_LOGIC_VECTOR(15 DOWNTO 0);
SIGNAL rst : STD_LOGIC;
SIGNAL run : STD_LOGIC;
COMPONENT FullDie
	PORT (
	clk : IN STD_LOGIC;
	dataIn : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
	done : OUT STD_LOGIC;
	outputBus : BUFFER STD_LOGIC_VECTOR(15 DOWNTO 0);
	rst : IN STD_LOGIC;
	run : IN STD_LOGIC
	);
END COMPONENT;
BEGIN
	i1 : FullDie
	PORT MAP (
-- list connections between master ports and signals
	clk => clk,
	dataIn => dataIn,
	done => done,
	outputBus => outputBus,
	rst => rst,
	run => run
	);
init : PROCESS                                               
-- variable declarations                                     
BEGIN                                                    
        -- code that executes only once                  
			rst <= '1'; run <= '0'; clk <= '0'; wait for 5 ns;
			rst <= '0'; dataIn <= "0000000001000000"; wait for 5 ns;
			run <= '1'; clk <= '1'; wait for 5 ns;
			dataIn <= "0000000000000111";
			clk <= '0'; wait for 5 ns;
			clk <= '1'; wait for 5 ns;
			clk <= '0'; wait for 5 ns;
			rst <= '0'; dataIn <= "0000000001001000"; wait for 5 ns;
			clk <= '1'; wait for 5 ns;
			dataIn <= "0000000000000111";
			clk <= '0'; wait for 5 ns;
			clk <= '1'; wait for 5 ns;
			clk <= '0'; wait for 5 ns;
			clk <= '1'; wait for 5 ns;
			dataIn <= "0000000010001000"; wait for 5 ns;
			clk <= '0'; wait for 5 ns;
			clk <= '1'; wait for 5 ns;
			clk <= '0'; wait for 5 ns;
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
END FullDie_arch;
