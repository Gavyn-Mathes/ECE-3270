LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

entity SubAdd
	generic (WIDTH: INTEGER := 16);
	port(	
		AddIn: IN std_logic_vector(width-1 downto 0);
		ValueIn: IN std_logic_vector(width-1 downto 0);
		subEnabled: In std_logic;
		ValueOut: OUT std_logic_vector(width-1 downto 0)
	);
END SubAdd;

architecture impl of SubAdd is
		signal var : signed(Width-1 downto 0) := (others => '0');
		begin
		with subEnabled select
			var		<= signed(AddIn) + signed(ValueIn) when '0',
							signed(AddIn) - signed(ValueIn) when others;
		ValueOut 	<= std_logic_vector(var);
end impl;