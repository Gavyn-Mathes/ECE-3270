LIBRARY ieee;
USE ieee.std_logic_1164.all;
-- Basic Flip Flop with 10 data bits
ENTITY dflipflop IS
GENERIC ( WIDTH : INTEGER := 10 );
	Port ( 	d: IN std_logic_vector(WIDTH-1 downto 0);
				clk: IN std_logic;
				q: OUT std_logic_vector(WIDTH-1 downto 0));
end dflipflop;

-- An behavioral architecture that implements the above entity
architecture behavioral of dflipflop is
	--declare a signal to save the data
	signal internal_d: std_logic_vector(WIDTH-1 downto 0);
	begin
	internal_d <= 	d when rising_edge(clk) else
						internal_d;
	q <= internal_d;	
end behavioral;