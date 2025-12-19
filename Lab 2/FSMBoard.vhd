LIBRARY ieee;
USE ieee.std_logic_1164.all;

entity FSMBoard is 
	port(
		KEY: IN STD_LOGIC_VECTOR(4 downto 0);
		SW: IN STD_LOGIC_VECTOR(9 downto 0);
		LEDR: OUT STD_LOGIC_VECTOR(9 downto 0)
	);
END FSMBoard;

architecture struct of FSMBoard is
	Component fsmgear
		port( 
				clk: in std_logic;
				rst: in std_logic;
				W: in std_logic_vector(1 downto 0);
				Q: out std_logic_vector(1 downto 0)
			);
		end component;
	Begin
		FSMGear0 : fsmGear
		Port Map (
			clk 	=> KEY(0),
			rst	=> SW(2),
			W		=> SW(1 downto 0),
			Q		=> LEDR(1 downto 0)
		);
end struct;