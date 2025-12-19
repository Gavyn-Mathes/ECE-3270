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
-- Generated on "12/10/2023 19:06:57"
                                                            
-- Vhdl Test Bench template for design  :  multiplicandRegister
-- 
-- Simulation tool : ModelSim (VHDL)
-- 

LIBRARY ieee;                                               
USE ieee.std_logic_1164.all;                                

ENTITY multiplicandRegister_vhd_tst IS
END multiplicandRegister_vhd_tst;
ARCHITECTURE multiplicandRegister_arch OF multiplicandRegister_vhd_tst IS
-- constants                                                 
-- signals                                                   
SIGNAL clk : STD_LOGIC;
SIGNAL data : STD_LOGIC_VECTOR(7 DOWNTO 0);
SIGNAL loadReg : STD_LOGIC;
SIGNAL output1 : STD_LOGIC_VECTOR(8 DOWNTO 0);
SIGNAL output2 : STD_LOGIC_VECTOR(8 DOWNTO 0);
SIGNAL outputN1 : STD_LOGIC_VECTOR(8 DOWNTO 0);
SIGNAL outputN2 : STD_LOGIC_VECTOR(8 DOWNTO 0);
COMPONENT multiplicandRegister
	PORT (
	clk : IN STD_LOGIC;
	data : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
	loadReg : IN STD_LOGIC;
	output1 : OUT STD_LOGIC_VECTOR(8 DOWNTO 0);
	output2 : OUT STD_LOGIC_VECTOR(8 DOWNTO 0);
	outputN1 : OUT STD_LOGIC_VECTOR(8 DOWNTO 0);
	outputN2 : OUT STD_LOGIC_VECTOR(8 DOWNTO 0)
	);
END COMPONENT;
BEGIN
	i1 : multiplicandRegister
	PORT MAP (
-- list connections between master ports and signals
	clk => clk,
	data => data,
	loadReg => loadReg,
	output1 => output1,
	output2 => output2,
	outputN1 => outputN1,
	outputN2 => outputN2
	);
init : PROCESS                                               
-- variable declarations                                     
BEGIN                                                        
        -- code that executes only once                      
		  data <= "00000010"; wait for 5 ns; clk <= '1';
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
END multiplicandRegister_arch;
