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
-- Generated on "12/10/2023 23:24:44"
                                                            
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
SIGNAL addReg : STD_LOGIC;
SIGNAL busy : STD_LOGIC;
SIGNAL clk : STD_LOGIC;
SIGNAL done : STD_LOGIC;
SIGNAL loadReg : STD_LOGIC;
SIGNAL rst : STD_LOGIC;
SIGNAL shiftReg : STD_LOGIC;
SIGNAL start : STD_LOGIC;
COMPONENT ControlUnit
	PORT (
	addReg : OUT STD_LOGIC;
	busy : OUT STD_LOGIC;
	clk : IN STD_LOGIC;
	done : OUT STD_LOGIC;
	loadReg : OUT STD_LOGIC;
	rst : IN STD_LOGIC;
	shiftReg : OUT STD_LOGIC;
	start : IN STD_LOGIC
	);
END COMPONENT;
BEGIN
	i1 : ControlUnit
	PORT MAP (
-- list connections between master ports and signals
	addReg => addReg,
	busy => busy,
	clk => clk,
	done => done,
	loadReg => loadReg,
	rst => rst,
	shiftReg => shiftReg,
	start => start
	);
init : PROCESS                                               
-- variable declarations                                     
BEGIN                                                        
        -- code that executes only once      
clk <= '0'; start <= '1'; wait for 5 ns;
clk <= '1'; wait for 5 ns;		
clk <= '0'; wait for 5 ns;
clk <= '1'; wait for 5 ns;		
clk <= '0'; wait for 5 ns;
clk <= '1'; wait for 5 ns;		
clk <= '0'; wait for 5 ns;
clk <= '1'; wait for 5 ns;		
clk <= '0'; wait for 5 ns;
clk <= '1'; wait for 5 ns;		
clk <= '0'; wait for 5 ns;
clk <= '1'; wait for 5 ns;		
clk <= '0'; wait for 5 ns;
clk <= '1'; wait for 5 ns;		 
clk <= '1'; wait for 5 ns;		
clk <= '0'; wait for 5 ns;
clk <= '1'; wait for 5 ns;		
clk <= '0'; wait for 5 ns;
clk <= '1'; wait for 5 ns;		
clk <= '0'; wait for 5 ns;
clk <= '1'; wait for 5 ns;		
clk <= '0'; wait for 5 ns;
clk <= '1'; wait for 5 ns;		
clk <= '0'; wait for 5 ns;
clk <= '1'; wait for 5 ns;		
clk <= '0'; wait for 5 ns;
clk <= '1'; wait for 5 ns;		  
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
