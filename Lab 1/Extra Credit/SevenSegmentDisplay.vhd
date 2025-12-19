LIBRARY ieee;
USE ieee.std_logic_1164.all;
entity SevenSegmentDisplay is
	port(
		c: IN STD_LOGIC_VECTOR(2 downto 0);
		x: IN STD_LOGIC;
		display: OUT STD_LOGIC_VECTOR(6 downto 0)
	);
END SevenSegmentDisplay;

architecture structural of SevenSegmentDisplay is 
	begin
		display 	<= "0001001" when (x = '0' AND c = "000") else 	-- H
						"0000110" when (x = '0' AND c = "001") else 	-- E
						"1000111" when (x = '0' AND c = "010") else 	-- L
						"1000000" when (x = '0' AND c = "011") else 	-- O
						"0000111" when (x = '1' AND c = "000") else 	-- T
						"1001111" when (x = '1' AND c = "001") else 	-- I
						"1000010" when (x = '1' AND c = "010") else 	-- G
						"0000110" when (x = '1' AND c = "011") else 	-- E
						"0101111" when (x = '1' AND c = "100") else 	-- R
						"1111111"; 												-- OTHERS
end structural;