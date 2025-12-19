LIBRARY ieee;
USE ieee.std_logic_1164.all;

entity FullDie is 
	generic (WIDTH: INTEGER := 16);
	port (
		run: IN std_logic;
		rst: IN std_logic;
		clk: IN std_logic;
		dataIn: IN std_logic_vector(WIDTH-1 downto 0);
		outputBus: BUFFER std_logic_vector(WIDTH-1 downto 0);
		done: OUT std_logic
	);
end FullDie;

architecture struct of FullDie is
	component ControlUnit
		port(
			run: in std_logic;
			rst: in std_logic;
			clk: in std_logic;
			IR: in std_logic_vector(7 downto 0);
			IRin: out std_logic;
			multiplexerSelect: out std_logic_vector(9 downto 0);
			enable: out std_logic_vector(9 downto 0);
			ADDSUBselect: out std_logic;
			done: out std_logic
			);
		end component;
	signal IRControlUnit : std_logic;
	signal multiplexerControlUnit : std_logic_vector(9 downto 0);
	signal enableControlUnit : std_logic_vector(9 downto 0);
	signal ADDSUBselectControlUnit : std_logic;
	signal clockedIR : std_logic_vector(7 downto 0);
	signal reg0Value : std_logic_vector(WIDTH-1 downto 0);
	signal reg1Value : std_logic_vector(WIDTH-1 downto 0);
	signal reg2Value : std_logic_vector(WIDTH-1 downto 0);
	signal reg3Value : std_logic_vector(WIDTH-1 downto 0);
	signal reg4Value : std_logic_vector(WIDTH-1 downto 0);
	signal reg5Value : std_logic_vector(WIDTH-1 downto 0);
	signal reg6Value : std_logic_vector(WIDTH-1 downto 0);
	signal reg7Value : std_logic_vector(WIDTH-1 downto 0);
	signal regAValue : std_logic_vector(WIDTH-1 downto 0);
	signal regGValue : std_logic_vector(WIDTH-1 downto 0);
	signal adderOutput : std_logic_vector(WIDTH-1 downto 0);
	Begin
	-- initialize the ControlUnit
		FSM : ControlUnit
		Port Map (
			run => run,
			rst => rst,
			clk => clk,
			IR => clockedIR,
			IRin => IRControlUnit,
			multiplexerSelect => multiplexerControlUnit,
			enable => enableControlUnit,
			ADDSUBselect => ADDSUBselectControlUnit,
			done => done
		);
	-- IR 
		IRegister : entity work.RegisterLogic
		generic map (
			WIDTH => 8
		)
		port map (
			clk => clk,
			input => IRControlUnit,
			datainp => dataIn(7 downto 0),
			dataout => clockedIR
		);
	-- registers 0-7
		reg0 : entity work.RegisterLogic
		generic map (
			WIDTH => WIDTH
		)
		port map (
			clk => clk,
			input => enableControlUnit(0),
			datainp => outputBus,
			dataout => reg0Value
		);
		reg1 : entity work.RegisterLogic
		generic map (
			WIDTH => WIDTH
		)
		port map (
			clk => clk,
			input => enableControlUnit(1),
			datainp => outputBus,
			dataout => reg1Value
		);
		reg2 : entity work.RegisterLogic
		generic map (
			WIDTH => WIDTH
		)
		port map (
			clk => clk,
			input => enableControlUnit(2),
			datainp => outputBus,
			dataout => reg2Value
		);
		reg3 : entity work.RegisterLogic
		generic map (
			WIDTH => WIDTH
		)
		port map (
			clk => clk,
			input => enableControlUnit(3),
			datainp => outputBus,
			dataout => reg3Value
		);
		reg4 : entity work.RegisterLogic
		generic map (
			WIDTH => WIDTH
		)
		port map (
			clk => clk,
			input => enableControlUnit(4),
			datainp => outputBus,
			dataout => reg4Value
		);
		reg5 : entity work.RegisterLogic
		generic map (
			WIDTH => WIDTH
		)
		port map (
			clk => clk,
			input => enableControlUnit(5),
			datainp => outputBus,
			dataout => reg5Value
		);
		reg6 : entity work.RegisterLogic
		generic map (
			WIDTH => WIDTH
		)
		port map (
			clk => clk,
			input => enableControlUnit(6),
			datainp => outputBus,
			dataout => reg6Value
		);
		reg7 : entity work.RegisterLogic
		generic map (
			WIDTH => WIDTH
		)
		port map (
			clk => clk,
			input => enableControlUnit(7),
			datainp => outputBus,
			dataout => reg7Value
		);
		-- Register A
		regA : entity work.RegisterLogic
		generic map (
			WIDTH => WIDTH
		)
		port map (
			clk => clk,
			input => enableControlUnit(9),
			datainp => outputBus,
			dataout => regAValue
		);
		-- register G
		regG : entity work.RegisterLogic
		generic map (
			WIDTH => WIDTH
		)
		port map (
			clk => clk,
			input => enableControlUnit(8),
			datainp => adderOutput,
			dataout => regGValue
		);
		-- Adder and Subtracter
		adder : entity work.SubAdd
		generic map (
			WIDTH => WIDTH
		)
		port map (
			ADDIn => regAValue,
			ValueIN => outputBus,
			subEnabled => ADDSUBselectControlUnit,
			ValueOut => adderOutput
		);
		-- multiplexer
		multiplexer : entity work.genericMultiplexer
		generic map (
			WIDTH => WIDTH
		)
		port map (
			DIN => 	dataIn,
			R0 =>		reg0Value,
			R1 =>		reg1Value,
			R2 =>		reg2Value,
			R3 =>		reg3Value,
			R4 =>		reg4Value,
			R5 =>		reg5Value,
			R6 =>		reg6Value,
			R7 =>		reg7Value,
			G 	=>		regGValue,
			m 	=>		outputBus,
			s	=>		multiplexerControlUnit
		);
end struct;