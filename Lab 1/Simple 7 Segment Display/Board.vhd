LIBRARY ieee;
USE ieee.std_logic_1164.all;
ENTITY board IS
	port(		
		SW: IN STD_LOGIC_VECTOR(9 downto 0);
		HEX0: OUT STD_LOGIC_VECTOR(6 downto 0)
	);
END board;

architecture structural of board IS
	COMPONENT SevenSegmentDisplay
		PORT (
			c: IN STD_LOGIC_VECTOR(2 downto 0);
			display: OUT STD_LOGIC_VECTOR(6 downto 0)
		);
	end component;
BEGIN
	--Create the device and map it to the appropriate pins
	dut : SevenSegmentDisplay
	PORT MAP (
		c	 			=> 	sw(2 downto 0),
		display		=> 	hex0(6 downto 0)
	);
end structural;
