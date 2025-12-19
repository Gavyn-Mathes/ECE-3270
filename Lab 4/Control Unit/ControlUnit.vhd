LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

entity ControlUnit is
	generic (BITPAIR: 	INTEGER	:= 4
	);
	port (
		start: 		IN 	std_logic;
		clk:			IN		std_logic;
		rst:			IN		std_logic;
		done: 		OUT 	std_logic;
		busy:			OUT 	std_logic;
		loadReg:		OUT	std_logic;
		addReg:		OUT	std_logic;
		shiftReg:	OUT	std_logic
	);
end ControlUnit;

architecture impl of ControlUnit is
	TYPE fsm_state is (A,B,C,E,F);
	signal 	current_state : fsm_state := A;
	signal	resetCount: std_logic := '0';
	signal	count: integer := 0;
	signal	increment: std_logic;
	begin process(clk, rst)
		begin if (rst = '1') then
			current_state <= A;
		elsif (rising_edge(clk)) then
			case current_state is
				when A =>
					if start = '1' then current_state <= B;
					else current_state <= A; end if;
				when B => current_state <= C;
				when C => current_state <= E;
				when E =>
					if count < BITPAIR then current_state <= C;
					else current_state <= F; end if;
				when others => current_state <= A;
			end case;
		end if;
	end process;
	process(current_state)
		begin case current_state is
			when A => busy <= '0'; shiftReg <= '0'; loadReg <= '0'; addReg <= '0'; increment <= '0'; done <= '0'; resetCount <= '0';
			when B => busy <= '1'; shiftReg <= '0'; loadReg <= '1'; addReg <= '0'; increment <= '0'; done <= '0'; resetCount <= '0';
			when C => busy <= '1'; shiftReg <= '0'; loadReg <= '0'; addReg <= '1'; increment <= '0'; done <= '0'; resetCount <= '0';
			when E => busy <= '1'; shiftReg <= '1'; loadReg <= '0'; addReg <= '0'; increment <= '1'; done <= '0'; resetCount <= '0';
			when others => busy <= '0'; shiftReg <= '0'; loadReg <= '0'; addReg <= '0'; increment <= '0'; done <= '1'; resetCount <= '1';
		end case;
	end process;
	process(increment, resetCount)
		begin if (rising_edge(increment)) then count <= count + 1;
		else count <= count; end if;
		if resetCount = '1' then count <= 0; end if;
	end process;
end impl;