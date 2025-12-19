LIBRARY ieee;
USE ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity multiplicandRegister is
	generic (WIDTH: INTEGER := 8);
	port(	
		clk: IN std_logic;
		data: IN std_logic_vector(width-1 downto 0);
		loadReg: IN std_logic;
		output1: OUT std_logic_vector(width downto 0);
		outputN1: OUT std_logic_vector(width downto 0);
		output2: OUT std_logic_vector(width downto 0);
		outputN2: OUT std_logic_vector(width downto 0)
	);
END multiplicandRegister;

architecture impl of multiplicandRegister is
	signal temp		: std_logic_vector(WIDTH downto 0);
	begin process(clk, loadReg, data)
	begin
		output1 		<= data(width-1) & data;
		output2		<= data(WIDTH-1 downto 0) & '0';
		temp	 		<= data(width-1) & data;
		outputN1 	<= std_logic_vector(unsigned(not(temp)) + 1);
		outputN2		<= std_logic_vector(unsigned(not(data)) + 1) & '0';
	end process;
end impl;