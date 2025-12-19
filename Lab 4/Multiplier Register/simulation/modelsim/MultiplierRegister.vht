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
-- Generated on "12/10/2023 22:59:37"
                                                            
-- Vhdl Test Bench template for design  :  MultiplierRegister
-- 
-- Simulation tool : ModelSim (VHDL)
-- 

LIBRARY ieee;                                               
USE ieee.std_logic_1164.all;                                

ENTITY MultiplierRegister_vhd_tst IS
END MultiplierRegister_vhd_tst;
ARCHITECTURE MultiplierRegister_arch OF MultiplierRegister_vhd_tst IS
-- constants                                                 
-- signals                                                   
SIGNAL clk : STD_LOGIC;
SIGNAL data : STD_LOGIC_VECTOR(7 DOWNTO 0);
SIGNAL loadReg : STD_LOGIC;
SIGNAL output : STD_LOGIC_VECTOR(7 DOWNTO 0);
SIGNAL shift : STD_LOGIC;
SIGNAL shiftedIn : STD_LOGIC_VECTOR(1 DOWNTO 0);
SIGNAL shiftedOut : STD_LOGIC_VECTOR(2 DOWNTO 0);
COMPONENT MultiplierRegister
	PORT (
	clk : IN STD_LOGIC;
	data : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
	loadReg : IN STD_LOGIC;
	output : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
	shift : IN STD_LOGIC;
	shiftedIn : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
	shiftedOut : OUT STD_LOGIC_VECTOR(2 DOWNTO 0)
	);
END COMPONENT;
BEGIN
	i1 : MultiplierRegister
	PORT MAP (
-- list connections between master ports and signals
	clk => clk,
	data => data,
	loadReg => loadReg,
	output => output,
	shift => shift,
	shiftedIn => shiftedIn,
	shiftedOut => shiftedOut
	);
init : PROCESS                                               
-- variable declarations                                     
BEGIN                                                        
        -- code that executes only once    
		  data <= "00011101"; loadReg <= '1'; shift <= '0'; clk <= '0';
			wait for 5 ns; clk <= '1';
			wait for 5 ns;	shift <= '1'; loadReg <= '0'; clk <= '0';
			wait for 5 ns; clk <= '1';
			wait for 5 ns;	shift <= '0';	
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
END MultiplierRegister_arch;
