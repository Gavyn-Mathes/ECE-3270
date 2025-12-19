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
-- Generated on "12/08/2023 22:38:58"
                                                            
-- Vhdl Test Bench template for design  :  Board
-- 
-- Simulation tool : ModelSim (VHDL)
-- 

LIBRARY ieee;                                               
USE ieee.std_logic_1164.all;                                

ENTITY Board_vhd_tst IS
END Board_vhd_tst;
ARCHITECTURE Board_arch OF Board_vhd_tst IS
-- constants                                                 
-- signals                                                   
SIGNAL KEY : STD_LOGIC_VECTOR(4 DOWNTO 0);
SIGNAL LEDR : STD_LOGIC_VECTOR(9 DOWNTO 0);
SIGNAL SW : STD_LOGIC_VECTOR(9 DOWNTO 0);
COMPONENT Board
	PORT (
	KEY : IN STD_LOGIC_VECTOR(4 DOWNTO 0);
	LEDR : OUT STD_LOGIC_VECTOR(9 DOWNTO 0);
	SW : IN STD_LOGIC_VECTOR(9 DOWNTO 0)
	);
END COMPONENT;
BEGIN
	i1 : Board
	PORT MAP (
-- list connections between master ports and signals
	KEY => KEY,
	LEDR => LEDR,
	SW => SW
	);
init : PROCESS                                               
-- variable declarations                                     
BEGIN                                                        
        -- code that executes only once  
			SW(3 downto 0) <= "0010"; SW(7 downto 4) <= "1011"; KEY(0) <= '0'; SW(8) <= '0'; SW(9) <= '0'; wait for 5 ns;
			SW(9) <= '1'; KEY(0) <= '1'; wait for 5 ns;
			KEY(0) <= '0'; wait for 5 ns;
			KEY(0) <= '1'; wait for 5 ns;
			KEY(0) <= '0'; wait for 5 ns;
			KEY(0) <= '1'; wait for 5 ns;
			KEY(0) <= '0'; wait for 5 ns;
			KEY(0) <= '1'; wait for 5 ns;
			KEY(0) <= '0'; wait for 5 ns;
			KEY(0) <= '1'; wait for 5 ns;
			KEY(0) <= '0'; wait for 5 ns;
			KEY(0) <= '1'; wait for 5 ns;
			KEY(0) <= '0'; wait for 5 ns;
			KEY(0) <= '1'; wait for 5 ns;
			KEY(0) <= '0'; wait for 5 ns;
			KEY(0) <= '1'; wait for 5 ns;
			KEY(0) <= '0'; wait for 5 ns;
			KEY(0) <= '1'; wait for 5 ns;
			KEY(0) <= '0'; wait for 5 ns;
			KEY(0) <= '1'; wait for 5 ns;
			KEY(0) <= '0'; wait for 5 ns;
			KEY(0) <= '1'; wait for 5 ns;
			KEY(0) <= '0'; wait for 5 ns;
			KEY(0) <= '1'; wait for 5 ns;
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
END Board_arch;
