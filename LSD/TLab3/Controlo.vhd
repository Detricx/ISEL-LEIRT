LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY Controlo IS
PORT(
	OP: IN STD_LOGIC_VECTOR(1 DOWNTO 0);
	Start: IN STD_LOGIC;    -- '1' = premido
	clks: IN STD_LOGIC;
	RST: IN STD_LOGIC;      -- '1' = reset
	Cout: IN STD_LOGIC;     -- vem da AU

	SelIn: OUT STD_LOGIC;   -- '0' preco da ROM | '1' resultado da AU
	SD: OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
	WR: OUT STD_LOGIC;
	SX, SY, SO: OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
	OPau: OUT STD_LOGIC;    -- '0' soma | '1' subtrai
	Concluido: OUT STD_LOGIC);
END Controlo;

ARCHITECTURE arch_controlo OF Controlo IS

	component FFD
	port(
		CLK, RESET, SET, D, EN: in std_logic;
		Q: out std_logic);
	end component;
	
	component ROM_Controlo is
	port(	
		address : in std_logic_vector(6 downto 0);
		data    : out std_logic_vector(15 downto 0));
	end component;
	
	signal D3, D2, D1, D0, Q3, Q2, Q1, Q0 : std_logic;
	signal address : std_logic_vector(6 downto 0);
	signal data : std_logic_vector(15 downto 0);

BEGIN

	-- Registo de estado (4 flip-flops para 2^4 = 16, para 10 estados, 0000 a 1001)
	FF_Q3: FFD port map(CLK => clks, RESET => RST, SET => '0', D => D3, EN => '1', Q => Q3);
	FF_Q2: FFD port map(CLK => clks, RESET => RST, SET => '0', D => D2, EN => '1', Q => Q2);
	FF_Q1: FFD port map(CLK => clks, RESET => RST, SET => '0', D => D1, EN => '1', Q => Q1);
	FF_Q0: FFD port map(CLK => clks, RESET => RST, SET => '0', D => D0, EN => '1', Q => Q0);

	-- Endereco da ROM: estado atual + entradas
	address(6) <= Q3;
	address(5) <= Q2;
	address(4) <= Q1;
	address(3) <= Q0;
	address(2) <= Start;
	address(1) <= OP(1);
	address(0) <= OP(0);

	ROM: ROM_Controlo port map(address => address, data => data);

	-- Proximo estado
	D3 <= data(15);
	D2 <= data(14);
	D1 <= data(13);
	D0 <= data(12);

	-- Saidas para o datapath
	SelIn  <= data(11);
	SD     <= data(10 downto 9);
	WR     <= data(8);
	SX     <= data(7 downto 6);
	SY     <= data(5 downto 4);
	SO     <= data(3 downto 2);
	OPau     <= data(1);
	Concluido <= data(0);
END arch_controlo;