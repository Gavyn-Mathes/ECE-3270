LIBRARY ieee;
USE ieee.std_logic_1164.all;
-- Create the board so that we can communicate with it
ENTITY board IS
GENERIC ( WIDTH : INTEGER := 10 );
	port(		
		KEY: IN STD_LOGIC_VECTOR(3 downto 0);
		SW: IN STD_LOGIC_VECTOR(WIDTH-1 downto 0);
		LEDR: OUT STD_LOGIC_VECTOR(WIDTH-1 downto 0)
	);
END board;

-- Link the dflipflop to the board
architecture structural of board IS
	COMPONENT dflipflop
		PORT (
			d : IN STD_LOGIC_VECTOR(WIDTH-1 DOWNTO 0);
			clk : IN STD_LOGIC;
			q : OUT STD_LOGIC_VECTOR(WIDTH-1 DOWNTO 0)
		);
	end component;
BEGIN
	--Create the device and map it to the appropriate pins
	dut : dflipflop
	PORT MAP (
		clk 	=> 	key(0),
		d	 	=> 	sw(WIDTH-1 downto 0),
		q		=> 	ledr(WIDTH-1 downto 0)
	);
end structural;
