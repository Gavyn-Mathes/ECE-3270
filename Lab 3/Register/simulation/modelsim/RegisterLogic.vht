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
-- Generated on "11/03/2023 13:49:16"
                                                            
-- Vhdl Test Bench template for design  :  RegisterLogic
-- 
-- Simulation tool : ModelSim (VHDL)
-- 

LIBRARY ieee;                                               
USE ieee.std_logic_1164.all;                                

ENTITY RegisterLogic_vhd_tst IS
END RegisterLogic_vhd_tst;
ARCHITECTURE RegisterLogic_arch OF RegisterLogic_vhd_tst IS
-- constants                                                 
-- signals                                                   
SIGNAL clk : STD_LOGIC;
SIGNAL datainp : STD_LOGIC_VECTOR(2 DOWNTO 0);
SIGNAL dataout : STD_LOGIC_VECTOR(2 DOWNTO 0);
SIGNAL input : STD_LOGIC;
COMPONENT RegisterLogic
	PORT (
	clk : IN STD_LOGIC;
	datainp : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
	dataout : OUT STD_LOGIC_VECTOR(2 DOWNTO 0);
	input : IN STD_LOGIC
	);
END COMPONENT;
BEGIN
	i1 : RegisterLogic
	PORT MAP (
-- list connections between master ports and signals
	clk => clk,
	datainp => datainp,
	dataout => dataout,
	input => input
	);
init : PROCESS                                               
-- variable declarations                                     
BEGIN                                                        
        -- code that executes only once
		  clk <= '0'; datainp <= "000"; input <= '0';
		  wait for 5 ns;
		  datainp <= "100";
		  wait for 5 ns;
		  clk <= '1';
		  wait for 5 ns;
		  clk <= '0';
		  wait for 5 ns;
		  input <= '1';
		  wait for 5 ns;
		  clk <= '1';
		  wait for 5 ns;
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
END RegisterLogic_arch;
