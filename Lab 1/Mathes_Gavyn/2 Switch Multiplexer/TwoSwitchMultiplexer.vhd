LIBRARY ieee;
USE ieee.std_logic_1164.all;
-- Basic multiplexer with 8 data bits and 2 options
ENTITY TwoSwitchMultiplexer IS
GENERIC ( WIDTH : INTEGER := 8 );
	Port ( 	s: IN std_logic;
				x: IN std_logic_vector(WIDTH-1 downto 0);
				y: IN std_logic_vector(WIDTH-1 downto 0);
				m: OUT std_logic_vector(WIDTH-1 downto 0)
			);
end TwoSwitchMultiplexer;

-- An architecture that implements the above entity
architecture behavioral of TwoSwitchMultiplexer is
	begin
		with s select
			m <= 	x when '0',
					y when others;
end behavioral;