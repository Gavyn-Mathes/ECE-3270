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
-- Generated on "12/09/2023 00:09:50"
                                                            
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
SIGNAL busy : STD_LOGIC;
SIGNAL clk : STD_LOGIC;
SIGNAL done : STD_LOGIC;
SIGNAL multiplicand : STD_LOGIC_VECTOR(7 DOWNTO 0);
SIGNAL multiplier : STD_LOGIC_VECTOR(7 DOWNTO 0);
SIGNAL product : STD_LOGIC_VECTOR(15 DOWNTO 0);
SIGNAL rst : STD_LOGIC;
SIGNAL s : STD_LOGIC_VECTOR(2 DOWNTO 0);
SIGNAL start : STD_LOGIC;
SIGNAL TEMPO : STD_LOGIC_VECTOR(7 DOWNTO 0);
COMPONENT FullDie
	PORT (
	busy : OUT STD_LOGIC;
	clk : IN STD_LOGIC;
	done : BUFFER STD_LOGIC;
	multiplicand : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
	multiplier : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
	product : OUT STD_LOGIC_VECTOR(15 DOWNTO 0);
	rst : IN STD_LOGIC;
	s : OUT STD_LOGIC_VECTOR(2 DOWNTO 0);
	start : IN STD_LOGIC;
	TEMPO : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
	);
END COMPONENT;
BEGIN
	i1 : FullDie
	PORT MAP (
-- list connections between master ports and signals
	busy => busy,
	clk => clk,
	done => done,
	multiplicand => multiplicand,
	multiplier => multiplier,
	product => product,
	rst => rst,
	s => s,
	start => start,
	TEMPO => TEMPO
	);
init : PROCESS                                               
-- variable declarations                                     
BEGIN                                                        
        -- code that executes only once                     
		 rst <= '0'; clk <= '0'; multiplicand <= "11111100"; multiplier <= "11111110"; start <= '1'; wait for 5 ns; 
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
