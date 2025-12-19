LIBRARY ieee;
USE ieee.std_logic_1164.all;
ENTITY ExtraCredit IS
	port(		
		KEY: IN STD_LOGIC_VECTOR(4 downto 0);
		SW: IN STD_LOGIC_VECTOR(9 downto 0);
		HEX0: OUT STD_LOGIC_VECTOR(6 downto 0);
		HEX1: OUT STD_LOGIC_VECTOR(6 downto 0);
		HEX2: OUT STD_LOGIC_VECTOR(6 downto 0);
		HEX3: OUT STD_LOGIC_VECTOR(6 downto 0);
		HEX4: OUT STD_LOGIC_VECTOR(6 downto 0)
	);
END ExtraCredit;

architecture structural of ExtraCredit IS
	COMPONENT dflipflop
		PORT (
				d : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
				clk : IN STD_LOGIC;
				q : OUT STD_LOGIC_VECTOR(2 DOWNTO 0)
		);
	end component;
	COMPONENT FiveSwitchMultiplexer
		PORT (
				s: IN std_logic_vector(2 downto 0);
				u: IN std_logic_vector(2 downto 0);
				v: IN std_logic_vector(2 downto 0);
				w: IN std_logic_vector(2 downto 0);
				x: IN std_logic_vector(2 downto 0);
				y: IN std_logic_vector(2 downto 0);
				m: OUT std_logic_vector(2 downto 0)
		);
	end component;
	COMPONENT SevenSegmentDisplay 
		Port (
				c: IN STD_LOGIC_VECTOR(2 downto 0);
				x: IN STD_LOGIC;
				display: OUT STD_LOGIC_VECTOR(6 downto 0)
			);
	end component;
	signal dffdata0 : std_logic_vector(2 downto 0);
	signal dffdata1 : std_logic_vector(2 downto 0);
	signal dffdata2 : std_logic_vector(2 downto 0);
	signal dffdata3 : std_logic_vector(2 downto 0);
	signal dffdata4 : std_logic_vector(2 downto 0);
	signal fmultdata0 :	std_logic_vector(2 downto 0);
	signal fmultdata1 :	std_logic_vector(2 downto 0);
	signal fmultdata2 :	std_logic_vector(2 downto 0);
	signal fmultdata3 :	std_logic_vector(2 downto 0);
	signal fmultdata4 :	std_logic_vector(2 downto 0);
BEGIN
	--	Create all the dflipflops needed
	-- Could've used a generate statement
	-- I just don't feel comfortable with it yet
	dff0 : dflipflop
	PORT MAP (
		clk 	=> 	key(0),
		d		=> 	sw(2 downto 0),
		q		=>		dffdata0(2 downto 0)
	);
	dff1 : dflipflop
	PORT MAP (
		clk 	=> 	key(1),
		d		=> 	sw(2 downto 0),
		q		=>		dffdata1(2 downto 0)
	);
	dff2 : dflipflop
	PORT MAP (
		clk 	=> 	key(2),
		d		=> 	sw(2 downto 0),
		q		=>		dffdata2(2 downto 0)
	);
	dff3 : dflipflop
	PORT MAP (
		clk 	=> 	key(3),
		d		=> 	sw(2 downto 0),
		q		=>		dffdata3(2 downto 0)
	);
	-- Set up 5 5 Switch Multiplexer For HELLO
	-- Now honestly I have no idea how I would
	-- use a generate statement to make these
	fiveSM4 : FiveSwitchMultiplexer
	PORT MAP (
		s => sw(9 downto 7),
		u => dffdata3,
		v => sw(2 downto 0),
		w => dffdata0,
		x => dffdata1,
		y => dffdata2,
		m => fmultdata4
	);
	fiveSM3 : FiveSwitchMultiplexer
	PORT MAP (
		s => sw(9 downto 7),
		u => dffdata2,
		v => dffdata3,
		w => sw(2 downto 0),
		x => dffdata0,
		y => dffdata1,
		m => fmultdata3
	);
	fiveSM2 : FiveSwitchMultiplexer
	PORT MAP (
		s => sw(9 downto 7),
		u => dffdata1,
		v => dffdata2,
		w => dffdata3,
		x => sw(2 downto 0),
		y => dffdata0,
		m => fmultdata2
	);
	fiveSM1 : FiveSwitchMultiplexer
	PORT MAP (
		s => sw(9 downto 7),
		u => dffdata0,
		v => dffdata1,
		w => dffdata2,
		x => dffdata3,
		y => sw(2 downto 0),
		m => fmultdata1
	);
	fiveSM0 : FiveSwitchMultiplexer
	PORT MAP (
		s => sw(9 downto 7),
		u => sw(2 downto 0),
		v => dffdata0,
		w => dffdata1,
		x => dffdata2,
		y => dffdata3,
		m => fmultdata0
	);
	-- Now Seven Segment displays
	-- Again a generate statement
	-- is optimal
	segment4 : SevenSegmentDisplay
	PORT MAP (
		c 			=> 	fmultdata4,
		x			=>		sw(6),
		display 	=>		HEX4
	);
	segment3 : SevenSegmentDisplay
	PORT MAP (
		c 			=> 	fmultdata3,
		x			=>		sw(6),
		display 	=>		HEX3
	);
	segment2 : SevenSegmentDisplay
	PORT MAP (
		c 			=> 	fmultdata2,
		x			=>		sw(6),
		display 	=>		HEX2
	);
	segment1 : SevenSegmentDisplay
	PORT MAP (
		c 			=> 	fmultdata1,
		x			=>		sw(6),
		display 	=>		HEX1
	);
	segment0 : SevenSegmentDisplay
	PORT MAP (
		c 			=> 	fmultdata0,
		x			=>		sw(6),
		display 	=>		HEX0
	);
end structural;