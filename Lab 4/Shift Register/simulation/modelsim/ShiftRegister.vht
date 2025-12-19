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
-- Generated on "12/10/2023 22:40:46"
                                                            
-- Vhdl Test Bench template for design  :  ShiftRegister
-- 
-- Simulation tool : ModelSim (VHDL)
-- 

LIBRARY ieee;                                               
USE ieee.std_logic_1164.all;                                

ENTITY ShiftRegister_vhd_tst IS
END ShiftRegister_vhd_tst;
ARCHITECTURE ShiftRegister_arch OF ShiftRegister_vhd_tst IS
-- constants                                                 
-- signals                                                   
SIGNAL clk : STD_LOGIC;
SIGNAL data : STD_LOGIC_VECTOR(8 DOWNTO 0);
SIGNAL loadReg : STD_LOGIC_VECTOR(1 DOWNTO 0);
SIGNAL output : STD_LOGIC_VECTOR(8 DOWNTO 0);
SIGNAL shift : STD_LOGIC;
SIGNAL shiftedOut : STD_LOGIC_VECTOR(1 DOWNTO 0);
SIGNAL upperOutputOfProduct : STD_LOGIC_VECTOR(7 DOWNTO 0);
COMPONENT ShiftRegister
	PORT (
	clk : IN STD_LOGIC;
	data : IN STD_LOGIC_VECTOR(8 DOWNTO 0);
	loadReg : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
	output : OUT STD_LOGIC_VECTOR(8 DOWNTO 0);
	shift : IN STD_LOGIC;
	shiftedOut : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
	upperOutputOfProduct : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
	);
END COMPONENT;
BEGIN
	i1 : ShiftRegister
	PORT MAP (
-- list connections between master ports and signals
	clk => clk,
	data => data,
	loadReg => loadReg,
	output => output,
	shift => shift,
	shiftedOut => shiftedOut,
	upperOutputOfProduct => upperOutputOfProduct
	);
init : PROCESS                                               
-- variable declarations                                     
BEGIN                                                        
        -- code that executes only once       
data <= "000011101"; loadReg <= "01"; shift <= '0'; clk <= '0';
			wait for 5 ns; clk <= '1';
			wait for 5 ns; data <= "000000001"; clk <= '0';
			wait for 5 ns; clk <= '1';
			wait for 5 ns; loadReg <= "10"; clk <= '0';
			wait for 5 ns;	shift <= '1'; loadReg <= "00";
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
END ShiftRegister_arch;
