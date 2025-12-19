LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

entity FullDie is
	generic (BITPAIR: 	INTEGER	:= 4;
				WIDTH:		INTEGER 	:= 8
	);
	port (
		start: 			IN		std_logic;
		clk:				IN		std_logic;
		rst:				IN		std_logic;
		multiplier:		IN		std_logic_vector(WIDTH-1 downto 0);
		multiplicand:	IN		std_logic_vector(WIDTH-1 downto 0);
		TEMPO			:	OUT	std_logic_vector(WIDTH-1 downto 0);
		s				: 	OUT	std_logic_vector(2 downto 0);
		busy:				OUT	std_logic;
		done:				BUFFER	std_logic;
		product:			OUT	std_logic_vector(WIDTH*2-1 downto 0)
	);
end FullDie;

architecture struct of FullDie is
	-- signals to build circuit
	signal cUShiftIn 	: std_logic_vector(1 downto 0) := "00";
	signal loadRegs	: std_logic;
	signal addRegs		: std_logic;
	signal shiftRegs	: std_logic;
	signal adderSign 	: std_logic;
	signal multiplicandSelect	: std_logic_vector(2 downto 0);
	signal enableAdder	: std_logic;
	signal regAOutput1	: std_logic_vector(WIDTH downto 0);
	signal regAOutputN1	: std_logic_vector(WIDTH downto 0);
	signal regAOutput2	: std_logic_vector(WIDTH downto 0);
	signal regAOutputN2	: std_logic_vector(WIDTH downto 0);
	signal multAOutput	: std_logic_vector(WIDTH downto 0);
	signal adderOutput	: std_logic_vector(WIDTH downto 0);
	signal multAdderOutput	: std_logic_vector(WIDTH downto 0);
	signal regCFeedback	: std_logic_vector(WIDTH downto 0);
	signal regBShiftIn 	: std_logic_vector(1 downto 0);
	signal temp				: std_logic_vector(1 downto 0);
	begin
	-- FSM 
	FSM: entity work.ControlUnit
	generic map (	BITPAIR => BITPAIR
	)
	Port Map (
			start => start,
			clk => clk,
			rst => rst,
			--shiftIn => cUShiftIn,
			done => done,
			busy => busy,
			addReg => addRegs,
			loadReg => loadRegs,
			--enableAdd => enableAdder,
			shiftReg => shiftRegs
			--s => multiplicandSelect
	);
	-- Reg A
	RegA: entity work.MultiplicandRegister
	generic map ( WIDTH => WIDTH )
	Port Map (
		data => multiplicand,
		clk => clk,
		loadReg => loadRegs,
		output1 => regAOutput1,
		outputN1 => regAOutputN1,
		output2 => regAOutput2,
		outputN2 => regAOutputN2
	);
	-- Multiplexer for A
	MultA: entity work.MultiplicandMultiplexer
	generic map ( WIDTH => WIDTH+1 )
	Port Map (
		input1 => regAOutput1,
		inputN1 => regAOutputN1,
		input2 => regAOutput2,
		inputN2 => regAOutputN2,
		s => multiplicandSelect,
		output => multAOutput
	);
	-- Adder
	Adder: entity work.ShiftAdder
	generic map (WIDTH => WIDTH)
	Port Map (
		Add1In => regCFeedback,
		Add2In => multAOutput,
		sum => adderOutput
	);
	-- Two select Multiplexer
	MultAdder: entity work.TwoInputMultiplexer
	generic map (WIDTH => WIDTH+1)
	port map (
		input => adderOutput,
		s => loadRegs,
		output => multAdderOutput
	);
	-- RegC
	RegC: entity work.ShiftRegister
	generic map (WIDTH => WIDTH)
	port map (
		data => multAdderOutput,
		loadReg => temp,
		shift => shiftRegs,
		output => regCFeedback,
		shiftedOut => regBShiftIn,
		clk => clk,
		upperOutputOfProduct => product(WIDTH*2-1 downto WIDTH)
	);
	-- RegB
	RegB: entity work.MultiplierRegister
	generic map (WIDTH => WIDTH)
	port map (
		data => multiplier,
		loadReg => loadRegs,
		shift => shiftRegs,
		shiftedIn => regBShiftIn,
		output => product(WIDTH-1 downto 0),
		clk => clk,
		shiftedOut => multiplicandSelect
		);
	temp <= loadRegs & addRegs;
	TEMPO <= regCFeedback(width-1 downto 0);
	s <= multiplicandSelect;
end struct;