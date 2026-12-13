LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY Controlo IS
PORT(
    CLK : IN STD_LOGIC;
    RST : IN STD_LOGIC;
    OP : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
    Start : IN STD_LOGIC;

    SelIn : OUT STD_LOGIC;

    SD : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
    WR : OUT STD_LOGIC;

    SX, SY, SO : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
    OPau : OUT STD_LOGIC;

    Concluido : OUT STD_LOGIC
);
END Controlo;

ARCHITECTURE logicFunction OF Controlo IS

	component CLKDIV
	
	generic(div: natural := 50000000);
		port ( 
		clk_in: in std_logic;
		clk_out: out std_logic);
	end component;

	SIGNAL clks, rst_i, start_i : STD_LOGIC;
		 
	component ROM
	
		port(
		Produto: in std_logic_vector(3 downto 0);
		Preco: out std_logic_vector(5 downto 0));
	end component;
	
	-- Criado para transformar o preço em 8 bits
	signal Preco8: std_logic_vector(7 downto 0);
	signal MUXD, X, Y, Rau, Odisp : std_logic_vector(7 downto 0);
	
	component MUX2
	
		port(
		A, B: in std_logic_vector(7 downto 0);
      SelIn : in std_logic;
      O: out std_logic_vector(7 downto 0));
	end component;
	
	component BancoRegistos
		port(
		CLK, RESET: in std_logic;
		MUXD: in std_logic_vector(7 downto 0);
      SD: in std_logic_vector(1 downto 0);
      WR: in std_logic;
      SX, SY, SO: in std_logic_vector(1 downto 0);
      X, Y, O: out std_logic_vector(7 downto 0));
	end component;
	 
	
	component AU
		port(
		A, B: in std_logic_vector(7 downto 0);
      CBi, OPau: in std_logic;
      R: out std_logic_vector(7 downto 0);
      Cout: out std_logic);
	end component;
	
	
	component DecoderHex
		port(
		A: in std_logic_vector(7 downto 0);
      clear: in std_logic;
      HEX0, HEX1, HEX2: out std_logic_vector(7 downto 0);
      LEDs: out std_logic_vector(7 downto 0));
    end component;
	 
BEGIN
	-- Os botoes KEY dao '0' quando premidos (por defeito estao a '1').
	-- Invertemos aqui para o resto do circuito ver '1' = premido.
	rst_i   <= not RST;
	start_i <= not Start;
	 
	U0 : CLKDIV PORT MAP( clk_in => CLK, clk_out => clks);
	 
	UROM  : ROM port map( Produto => Produto, Preco => Preco);
	Preco8 <= "00" & Preco;

	-- MUX_D: SelIn = '0' preco da ROM | SelIn = '1' resultado da AU
   UMUXD : MUX2 port map(
		A => Preco8, 
		B => Rau, --Resultado da AU
		SelIn => SelIn, 
		O => MUXD)
	;
	 
	UBANCO : BancoRegistos port map(
		CLK => clks, 
		RESET => rst_i, 
		MUXD => MUXD,
		SD => SD, 
		WR => WR, 
		SX => SX, 
		SY => SY, 
		SO => SO,
		X => X, 
		Y => Y, 
		O => Odisp);
												
    -- AU: OPau = '0' soma | '1' subtrai. CBi não é usado.
	UAU: AU port map(
		A => X, 
		B => Y, 
		CBi => '0', 
		OPau => OPau, 
		R => Rau, 
		Cout => Cout_au);

	UHEX: DecoderHex port map(
		A => Odisp, 
		clear => '0', 
		HEX0 => HEX0, 
		HEX1 => HEX1, 
		HEX2 => HEX2, 
		LEDs => Odisp); --Colocado apenas para correr

END logicFunction;