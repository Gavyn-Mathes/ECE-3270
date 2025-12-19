LIBRARY ieee;
USE ieee.std_logic_1164.all;
entity SevenSegmentDisplay is
	port(
		c: IN STD_LOGIC_VECTOR(2 downto 0);
		display: OUT STD_LOGIC_VECTOR(6 downto 0)
	);
END SevenSegmentDisplay;

architecture behavioral of SevenSegmentDisplay is 
	begin
		with c select
			display <=  "0001001" when "000",
							"0000110" when "001",
							"1000111" when "010",
							"1000000" when "011",
							"1111111" when others;
end behavioral;