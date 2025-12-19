LIBRARY ieee;
USE ieee.std_logic_1164.all;

entity MultiplierRegister is
	generic (WIDTH: INTEGER := 8);
	port(	
		data: IN std_logic_vector(width-1 downto 0);
		loadReg: IN std_logic;
		shift: IN std_logic;
		shiftedIn: IN std_logic_vector(1 downto 0);
		output: OUT std_logic_vector(width-1 downto 0);
		clk:   IN std_logic;
		shiftedOut: OUT std_logic_vector(2 downto 0)
	);
END MultiplierRegister;

architecture impl of MultiplierRegister is
	signal internal_d: std_logic_vector(WIDTH downto 0) := (others => '0');
	begin process(clk, shift, loadReg)
		begin if rising_edge(clk) then
			if (loadReg = '1') then internal_d <= data & '0';
			elsif shift = '1' then internal_d <= shiftedIn & internal_d(WIDTH downto 2);
			else internal_d <= internal_d; end if;
		end if;
	end process;
	output <= internal_d(WIDTH downto 1);
	shiftedOut <= internal_d(2 downto 0);
end impl;