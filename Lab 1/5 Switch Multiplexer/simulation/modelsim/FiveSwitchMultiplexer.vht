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
-- Generated on "09/28/2023 18:26:50"
                                                            
-- Vhdl Test Bench template for design  :  FiveSwitchMultiplexer
-- 
-- Simulation tool : ModelSim (VHDL)
-- 

LIBRARY ieee;                                               
USE ieee.std_logic_1164.all;                                

ENTITY FiveSwitchMultiplexer_vhd_tst IS
END FiveSwitchMultiplexer_vhd_tst;
ARCHITECTURE FiveSwitchMultiplexer_arch OF FiveSwitchMultiplexer_vhd_tst IS
-- constants                                                 
-- signals                                                   
SIGNAL m : STD_LOGIC_VECTOR(7 DOWNTO 0);
SIGNAL s : STD_LOGIC_VECTOR(2 DOWNTO 0);
SIGNAL u : STD_LOGIC_VECTOR(7 DOWNTO 0);
SIGNAL v : STD_LOGIC_VECTOR(7 DOWNTO 0);
SIGNAL w : STD_LOGIC_VECTOR(7 DOWNTO 0);
SIGNAL x : STD_LOGIC_VECTOR(7 DOWNTO 0);
SIGNAL y : STD_LOGIC_VECTOR(7 DOWNTO 0);
COMPONENT FiveSwitchMultiplexer
	PORT (
	m : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
	s : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
	u : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
	v : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
	w : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
	x : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
	y : IN STD_LOGIC_VECTOR(7 DOWNTO 0)
	);
END COMPONENT;
BEGIN
	i1 : FiveSwitchMultiplexer
	PORT MAP (
-- list connections between master ports and signals
	m => m,
	s => s,
	u => u,
	v => v,
	w => w,
	x => x,
	y => y
	);
init : PROCESS                                               
-- variable declarations                                     
BEGIN                                                        
        -- code that executes only once                      
WAIT;                                                       
END PROCESS init;                                           
always : PROCESS                                              
-- optional sensitivity list                                  
-- (        )                                                 
-- variable declarations
BEGIN                                                        
        -- code executes for every event on sensitivity list 
		u <= "00001111";
		s <= "000"; wait for 50 ns;
		s <= "111"; wait for 15 ns; 
WAIT;                                                        
END PROCESS always;                                          
END FiveSwitchMultiplexer_arch;
