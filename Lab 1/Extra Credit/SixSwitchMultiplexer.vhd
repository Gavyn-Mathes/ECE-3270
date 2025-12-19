LIBRARY ieee;
USE ieee.std_logic_1164.all;
-- Basic multiplexer with 8 data bits and 2 options
ENTITY SixSwitchMultiplexer IS
GENERIC ( WIDTH : INTEGER := 3 );
	Port ( 	s: IN std_logic_vector(2 downto 0);
				u: IN std_logic_vector(WIDTH-1 downto 0);
				v: IN std_logic_vector(WIDTH-1 downto 0);
				w: IN std_logic_vector(WIDTH-1 downto 0);
				x: IN std_logic_vector(WIDTH-1 downto 0);
				y: IN std_logic_vector(WIDTH-1 downto 0);
				z: IN std_logic_vector(WIDTH-1 downto 0);
				m: OUT std_logic_vector(WIDTH-1 downto 0)
			);
end SixSwitchMultiplexer;

-- An architecture that implements the above entity
architecture mixed of SixSwitchMultiplexer is
	begin
		with s select
			m <= 	u when "000",
					v when "001",
					w when "010",
					x when "011",
					y when "100",
					z when "101",
					"000" when others;
end mixed;