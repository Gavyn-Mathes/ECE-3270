LIBRARY ieee;
USE ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ControlUnit is 
	port (
		run: IN std_logic;
		rst: IN std_logic;
		clk: IN std_logic;
		IR: IN std_logic_vector(7 downto 0);
		IRin: OUT std_logic;
		multiplexerSelect: OUT std_logic_vector(9 downto 0);
		enable: OUT std_logic_vector(9 downto 0);
		ADDSUBselect: OUT std_logic;
		done: OUT std_logic
	);
end ControlUnit;

-- enable AIN, GIN, R7IN-R0IN
-- multiplexerSelect DINOUT, GOUT, R7OUT-R0OUT

architecture impl of ControlUnit is
	TYPE fsm_state is (A,B,C,D,E,F,G,H);
	signal current_state : fsm_state;
	begin
	process(clk, rst)
	begin
		if (rst = '1') then
			current_state <= A;
		elsif (rising_edge(clk)) then
			CASE current_state is
				when A => 
					if run = '1' then current_state <= B;
					else current_state <= A; end if;
				when B => 
					if IR(7 downto 6) = "00" then current_state <= C;
					elsif IR(7 downto 6) = "01" then current_state <= D;
					else current_state <= E; end if;
				when C =>
					current_state <= A;
				when D =>
					current_state <= A;
				when E =>
					if IR(7 downto 6) = "10" then current_state <= F;
					else current_state <= G; end if;
				when F =>
					current_state <= H;
				when G =>
					current_state <= H;
				when H =>
					current_state <= A;
				when others =>
					current_state <= A;
			end CASE;
		end if;
	end process;
	
	process(current_state, run, IR)
	variable RegX : std_logic_vector(2 downto 0);
	variable RegY : std_logic_vector(2 downto 0);
	variable baseShift : std_logic_vector(9 downto 0) := (9 downto 1 => '0', 0 => '1');
	begin
		case current_state is
			when A => 	done <= '0'; IRin <= '1'; multiplexerSelect <= ('1', others => '0'); enable <= (others => '0');
			when B => 	done <= '0';
							RegX := IR(5 downto 3);
							RegY := IR(2 downto 0);
							IRin <= '0';
			when C =>	multiplexerSelect <= std_logic_vector(shift_left(unsigned(baseShift), to_integer(unsigned(RegY))));
							enable <= std_logic_vector(shift_left(unsigned(baseShift), to_integer(unsigned(RegX))));
							done <= '1';
			when D =>	multiplexerSelect <= ('1', others => '0');
							enable <= std_logic_vector(shift_left(unsigned(baseShift), to_integer(unsigned(RegX))));
							done <= '1';
			when E =>	multiplexerSelect <= std_logic_vector(shift_left(unsigned(baseShift), to_integer(unsigned(RegX))));
							enable <= ('1', others => '0');
							done <= '0';
			when F => 	ADDSUBselect <= '0';
							multiplexerSelect <= std_logic_vector(shift_left(unsigned(baseShift), to_integer(unsigned(RegY))));
							enable <= ('0', '1', others => '0');
							done <= '0';
			when G =>	ADDSUBselect <= '1';
							multiplexerSelect <= std_logic_vector(shift_left(unsigned(baseShift), to_integer(unsigned(RegY))));
							enable <= ('0', '1', others => '0');
							done <= '0';
			when H =>	multiplexerSelect <= ('0', '1', others => '0');
							enable <= std_logic_vector(shift_left(unsigned(baseShift), to_integer(unsigned(RegX))));
							done <= '1';
		end case;
	end process;
end impl;