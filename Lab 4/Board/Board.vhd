LIBRARY ieee;
USE ieee.std_logic_1164.all;

entity Board is
	port(
		KEY: IN STD_LOGIC_VECTOR(4 downto 0);
		SW: IN STD_LOGIC_VECTOR(9 downto 0);
		LEDR: OUT STD_LOGIC_VECTOR(9 downto 0)
	);
end Board;

architecture struct of Board is
	Begin
		Die : entity work.FullDie
		generic map (
			BITPAIR => 2,
			WIDTH => 4
		)
		Port Map (
			start =>	SW(9),
			clk => KEY(0),
			rst => SW(8),
			multiplier => SW(3 downto 0),
			multiplicand => SW(7 downto 4),
			busy => LEDR(8),
			done => LEDR(9),
			product => LEDR(7 downto 0)
		);
end struct;