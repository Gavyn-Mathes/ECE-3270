LIBRARY ieee;
USE ieee.std_logic_1164.all;

entity FullBoard is 
	port(
		KEY: IN STD_LOGIC_VECTOR(4 downto 0);
		SW: IN STD_LOGIC_VECTOR(9 downto 0);
		LEDR: OUT STD_LOGIC_VECTOR(9 downto 0)
	);
END FullBoard;

architecture struct of FullBoard is
	Begin
		Die : entity work.FullDie
		generic map (
			Width => 8
		)
		Port Map (
			run 			=> SW(9),
			clk 			=> KEY(0),
			rst			=> SW(8),
			dataIn 		=> SW(7 downto 0),
			outputBus	=> LEDR(7 downto 0),
			done			=> LEDR(8)
		);
end struct;