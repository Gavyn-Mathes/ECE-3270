LIBRARY ieee;
USE ieee.std_logic_1164.all;

entity FSMGear is
	generic ( WIDTH: INTEGER := 2 );
	port( clk: in std_logic;
			rst: in std_logic;
			W: in std_logic_vector(WIDTH-1 downto 0);
			Q: out std_logic_vector(WIDTH-1 downto 0));
end FSMGear;

architecture impl of FSMGear is
	TYPE fsm_state is (A,B,C,D,E,F,G);
	signal current_state: fsm_state := A;
	begin
	process(clk, rst) begin
		if (rst = '1') then
			current_state <= A;
		elsif (rising_edge(clk)) then
			CASE current_state is
				when A => 
					if W = "10" then current_state <= B;
					elsif W = "01" then current_state <= C;
					else current_state <= A; end if;
				when B =>
					if W = "11" then current_state <= A;
					elsif W = "01" then current_state <= D;
					else current_state <= B; end if;
				when C =>
					if W = "11" then current_state <= A;
					elsif W = "10" then current_state <= F;
					else current_state <= C; end if;
				when D =>
					if W = "10" then current_state <= B;
					elsif W = "01" then current_state <= E;
					else current_state <= A; end if;
				when E =>
					if W = "10" then current_state <= B;
					elsif W = "01" then current_state <= E;
					else current_state <= A; end if;
				when F =>
					if W = "01" then current_state <= C;
					elsif W = "10" then current_state <= G;
					else current_state <= A; end if;
				when G =>
					if W = "01" then current_state <= C;
					elsif W = "10" then current_state <= G;
					else current_state <= A; end if;
				when others => current_state <= A;
			end CASE;
		end if;
	end process;
	
	-- set output
	Q <= "10" when (current_state = D) else
		  "01" when (current_state = F) else
		  "00";
end impl;