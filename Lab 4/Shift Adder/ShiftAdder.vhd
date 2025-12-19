LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

entity ShiftAdder is
	generic (WIDTH: INTEGER := 8);
	port(	
		Add1In: IN std_logic_vector(width downto 0);
		Add2In: IN std_logic_vector(width downto 0);
		sum: OUT std_logic_vector(width downto 0)
	);
END ShiftAdder;

architecture impl of ShiftAdder is
	signal var : unsigned(Width downto 0) := (others => '0');
	begin
		process(Add1In, Add2In)
		begin
			var	<= unsigned(Add1In) + unsigned(Add2In);
		end process;
	sum 	<= std_logic_vector(var(WIDTH downto 0));
end impl;