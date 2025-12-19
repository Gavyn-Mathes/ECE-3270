LIBRARY ieee;
USE ieee.std_logic_1164.all;

entity ShiftRegister is
	generic (WIDTH: INTEGER := 8);
	port(	
		data: IN std_logic_vector(width downto 0);
		loadReg: IN std_logic_vector(1 downto 0);
		clk:		IN std_logic; 
		shift: IN std_logic;
		output: OUT std_logic_vector(width downto 0);
		shiftedOut: OUT std_logic_vector(1 downto 0);
		upperOutputOfProduct: OUT std_logic_vector(WIDTH-1 downto 0)
	);
END ShiftRegister;

architecture impl of ShiftRegister is
	signal internal_d		: std_logic_vector(WIDTH downto 0) := (others => '0');
	begin process(clk, shift, loadReg)
		begin if rising_edge(clk) then
			if loadReg(1) = '1' or loadReg(0) = '1' then internal_d <= data;
			elsif shift = '1' then internal_d <= internal_d(WIDTH) & internal_d(WIDTH) & internal_d(WIDTH downto 2);
			else internal_d <= internal_d; end if;
		end if;
	end process;
	upperOutputOfProduct <= internal_d(WIDTH-1 downto 0);
	output <= internal_d;
	shiftedOut <= internal_d(1 downto 0);
end impl;