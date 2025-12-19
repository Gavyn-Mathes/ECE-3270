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
-- Generated on "12/10/2023 15:37:47"
                                                            
-- Vhdl Test Bench template for design  :  ShiftAdder
-- 
-- Simulation tool : ModelSim (VHDL)
-- 

LIBRARY ieee;                                               
USE ieee.std_logic_1164.all;                                

ENTITY ShiftAdder_vhd_tst IS
END ShiftAdder_vhd_tst;
ARCHITECTURE ShiftAdder_arch OF ShiftAdder_vhd_tst IS
-- constants                                                 
-- signals                                                   
SIGNAL Add1In : STD_LOGIC_VECTOR(8 DOWNTO 0);
SIGNAL Add2In : STD_LOGIC_VECTOR(8 DOWNTO 0);
SIGNAL sum : STD_LOGIC_VECTOR(8 DOWNTO 0);
COMPONENT ShiftAdder
	PORT (
	Add1In : IN STD_LOGIC_VECTOR(8 DOWNTO 0);
	Add2In : IN STD_LOGIC_VECTOR(8 DOWNTO 0);
	sum : OUT STD_LOGIC_VECTOR(8 DOWNTO 0)
	);
END COMPONENT;
BEGIN
	i1 : ShiftAdder
	PORT MAP (
-- list connections between master ports and signals
	Add1In => Add1In,
	Add2In => Add2In,
	sum => sum
	);
init : PROCESS                                               
-- variable declarations                                     
BEGIN                                                        
        -- code that executes only once                      
		  Add1In <= "111111110"; Add2In <= "111111100"; 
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
END ShiftAdder_arch;
