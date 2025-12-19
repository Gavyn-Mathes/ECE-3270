LIBRARY ieee;
USE ieee.std_logic_1164.all;

entity TwoInputMultiplexer is
	generic (WIDTH: INTEGER := 8);
	port(	
		input: 	IN std_logic_vector(width-1 downto 0);
		s:			IN std_logic;
		output:	OUT std_logic_vector(width-1 downto 0)
	);
END TwoInputMultiplexer;

architecture impl of TWoInputMultiplexer is
	begin
		with s select
			output <= 	input	when '0',
							(others => '0') when others;
end impl;