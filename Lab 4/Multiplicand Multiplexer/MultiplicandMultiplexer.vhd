LIBRARY ieee;
USE ieee.std_logic_1164.all;

entity MultiplicandMultiplexer is
	generic (WIDTH: INTEGER := 8);
	port(	
		input1: 	IN std_logic_vector(width-1 downto 0);
		inputN1: IN std_logic_vector(width-1 downto 0);
		input2: 	IN std_logic_vector(width-1 downto 0);
		inputN2: IN std_logic_vector(width-1 downto 0);
		s:			IN std_logic_vector(2 downto 0);
		output:	OUT std_logic_vector(width-1 downto 0)
	);
END MultiplicandMultiplexer;

architecture impl of MultiplicandMultiplexer is
	begin
		with s select
			output <= 	input1 	when "001" | "010",
							input2 	when "011",
							inputN2 	when "100",
							inputN1 	when "101" | "110",
							(others => '0') when others;
end impl;