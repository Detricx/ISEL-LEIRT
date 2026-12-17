LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY CaixaRegistadora IS
PORT(
	Produto: in  std_logic_vector(3 downto 0);
	OP: IN STD_LOGIC_VECTOR(1 DOWNTO 0);
	Start: IN STD_LOGIC;

	CLK: IN STD_LOGIC;
	RST: IN STD_LOGIC;

	CY: out std_logic;
	HEX0, HEX1, HEX2: out std_logic_vector(7 downto 0);

   Concluido : OUT STD_LOGIC);
END CaixaRegistadora;

ARCHITECTURE Arch_CaixaRegistadora OF CaixaRegistadora IS

	signal clks: std_logic;
	-- clks - clock de saída e convertido para o pretendido
	component CLKDIV
	generic(div: natural := 50000000);
		port ( 
		clk_in: in std_logic;
		clk_out: out std_logic);
	end component;

	signal Preco8: std_logic_vector(7 downto 0);
	signal Preco: std_logic_vector(5 downto 0);
	-- Saida - Preco8 (Transforma 6 bits em 8)
	component ROM
		port(
		Produto: in std_logic_vector(3 downto 0);
		Preco: out std_logic_vector(5 downto 0));
	end component;
		
	signal SelIn: std_logic;
	component MUX2
		port(
		A, B: in std_logic_vector(7 downto 0);
      SelIn : in std_logic;
      O: out std_logic_vector(7 downto 0));
	end component;

	signal MUXD, MUXO: std_logic_vector(7 downto 0);	
	component BancoRegistos
		port(
		CLK, RESET: in std_logic;
		MUXD: in std_logic_vector(7 downto 0);
      SD: in std_logic_vector(1 downto 0);
      WR: in std_logic;
      SX, SY, SO: in std_logic_vector(1 downto 0);
      X, Y, MUXO: out std_logic_vector(7 downto 0));
	end component;
	 
	signal Rau : std_logic_vector(7 downto 0);
	signal X, Y: std_logic_vector(7 downto 0);
	signal CoutAU: std_logic; -- Servirá para transmitir ao controlo
	-- Saída - R | Entradas - X e Y
	component AU
		port(
		A, B: in std_logic_vector(7 downto 0);
      CBi, OPau: in std_logic;
      R: out std_logic_vector(7 downto 0);
      Cout: out std_logic);
	end component;
	
	component DecoderHex
		port(
		bin: in std_logic_vector(7 downto 0);
		clear: in std_logic;
		HEX0, HEX1, HEX2: out std_logic_vector(7 downto 0));
		end component;
	
	signal SD, SX, SY, SO : std_logic_vector(1 downto 0);	
	signal WR, OPau : std_logic;
	Component Controlo 
		PORT(
		OP: IN STD_LOGIC_VECTOR(1 DOWNTO 0);
		Start: IN STD_LOGIC;
		clks: IN STD_LOGIC;
		RST: IN STD_LOGIC;
		Cout: in std_logic;
		
		SelIn: OUT STD_LOGIC;
		SD: OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
		WR: OUT STD_LOGIC;
		SX, SY, SO: OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
		OPau: OUT STD_LOGIC;
		Concluido: out std_logic);
	end component;
	
	signal ENcy: std_logic;
	component FFD
	port(
		CLK, RESET, SET, D, EN: in std_logic;
		Q: out std_logic);
	end component;

BEGIN 
		
	clks <= CLK;
--	U0 : CLKDIV PORT MAP( 
--		clk_in => CLK, 
--		clk_out => clks
--	);

	UROM  : ROM port map( 
		Produto => Produto, 
		Preco => Preco);
	Preco8 <= "00" & Preco;
			
	-- MUX_D: SelIn = '0' preco da ROM - Preco8 | SelIn = '1' resultado da AU  - Rau
   UMUXD : MUX2 port map(
		A => Preco8, 
		B => Rau,
		SelIn => SelIn, 
		O => MUXD);
		
	-- Adicionar código copiado UCONTROLO
	UCONTROLO: Controlo port map(
		OP => OP,
		Start => Start,
		clks => clks,
		RST => RST,
		
		Cout => CoutAU,
		
		SelIn => SelIn, --Define se entra o preco da ROM ou resultado da AU
		SD => SD,       --Registo a escrever
		WR => WR,       
		SX => SX,       --Registo para a entrada A da AU
		SY => SY,       --Registo para a entrada B da AU
		SO => SO,       --Registo mostrado no display
		OPau => OPau,   --Soma ou subtrai
		Concluido => Concluido
	);
	
	UBANCO : BancoRegistos port map(
		CLK => clks, 
		RESET => RST, 
		MUXD => MUXD,
		SD => SD, 
		WR => WR, 
		SX => SX, 
		SY => SY, 
		SO => SO,
		X => X, 
		Y => Y, 
		MUXO => MUXO);
	
	-- AU: OPau = '0' soma | '1' subtrai. CBi não é usado.
	UAU: AU port map(
		A => X, -- Vindo do MUX_X
		B => Y, -- Vindo do MUX_Y
		CBi => '0', 
		OPau => OPau,
		R => Rau, 
		Cout => CoutAU); -- Saída caso ultrapasse máx
		
	UHEX: DecoderHex port map(
		bin => MUXO, 
		clear => RST, 
		HEX0 => HEX0, 
		HEX1 => HEX1, 
		HEX2 => HEX2);
	
	-- CY guardado: a AU so soma em dois estados (0010 e 0111), onde OPau = '0'.
	-- Em todos os outros OPau = '1'. Por isso o FFD so atualiza nas somas e mantem o valor
	-- (aceso, se a soma passou de 255) ate a proxima soma ou ate ao RST.
	ENcy <= not OPau;
	UCY: FFD port map(
		CLK => clks, 
		RESET => RST, 
		SET => '0', 
		D => CoutAU, 
		EN => ENcy, 
		Q => CY);
	
END Arch_CaixaRegistadora;