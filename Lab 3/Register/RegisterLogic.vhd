LIBRARY ieee;
USE ieee.std_logic_1164.all;

entity RegisterLogic is 
	generic (WIDTH: INTEGER := 3);
	port (
		clk: IN std_logic;
		input: IN std_logic;
		datainp: IN std_logic_vector(WIDTH-1 downto 0);
		dataout: OUT std_logic_vector(WIDTH-1 downto 0)
	);
end RegisterLogic;

architecture impl of RegisterLogic is
	signal internal_d: std_logic_vector(WIDTH-1 downto 0);
	begin
	internal_d <= 	datainp when (rising_edge(clk) and input = '1') else
						internal_d;
	dataout <= internal_d;	
end impl;