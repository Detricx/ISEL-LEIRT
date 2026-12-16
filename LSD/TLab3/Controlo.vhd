LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

-- CONTROLO = ROM de controlo.
-- Uma ROM so com OP e Start nao chega: as operacoes de registar e pagar precisam de 2 passos
-- (um por cada flanco de clks). Por isso o endereco da ROM inclui tambem o PASSO em que estamos
-- ("Estado", guardado em 4 FFD).
--
-- Estados (Estado):                       Operacao (OP):
--   0000 repouso                            00 registar produto
--   0001 registar 1 : R1 = preco da ROM     01 anular ultimo produto
--   0010 registar 2 : R0 = R0 + R1          10 anular compra
--   0011 registar   : espera (Start = 1)    11 efetivar e pagar
--   0100 anular ult.: R0 = R0 - R1
--   0101 anular ult.: espera
--   0110 anular comp: espera (mostra o total, so zera quando largar o Start)
--   0111 anular comp: R0 = R0 - R0 = 0
--   1000 pagar 1    : R2 = R2 + R0
--   1001 pagar 2    : R0 = R0 - R0 = 0
--   1010 pagar      : espera (mostra a caixa, acende Concluido)
-- Registos: "00" = R0 total da compra | "01" = R1 ultimo produto | "10" = R2 caixa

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

	signal Estado, Prox: std_logic_vector(3 downto 0);
	signal ProxSolto, ProxPremido: std_logic_vector(3 downto 0);
	signal Inicio: std_logic_vector(3 downto 0);

BEGIN

	-- 1) ESTADO ATUAL (4 FFD, todos com o mesmo clks).
	E0: FFD port map(CLK => clks, RESET => RST, SET => '0', D => Prox(0), EN => '1', Q => Estado(0));
	E1: FFD port map(CLK => clks, RESET => RST, SET => '0', D => Prox(1), EN => '1', Q => Estado(1));
	E2: FFD port map(CLK => clks, RESET => RST, SET => '0', D => Prox(2), EN => '1', Q => Estado(2));
	E3: FFD port map(CLK => clks, RESET => RST, SET => '0', D => Prox(3), EN => '1', Q => Estado(3));

	-- 2) PROXIMO ESTADO
	-- Primeiro estado de cada operacao. A OP so e lida no repouso: depois de premir o Start,
	-- o estado "lembra-se" da operacao e mexer nos interruptores deixa de ter efeito.
	with OP select
		Inicio <= "0001" when "00",   -- registar       -> registar 1
					 "0100" when "01",   -- anular ultimo  -> anular ult.
					 "0110" when "10",   -- anular compra  -> espera
					 "1000" when others; -- "11" pagar     -> pagar 1

	-- Para onde vai cada estado com Start = 0 (botao largado)
	with Estado select
		ProxSolto <= "0000" when "0000",   -- repouso
						 "0010" when "0001",   -- registar 1 -> registar 2
						 "0011" when "0010",   -- registar 2 -> espera
						 "0000" when "0011",   -- espera: largou -> repouso
						 "0101" when "0100",   -- anular ult. -> espera
						 "0000" when "0101",   -- espera: largou -> repouso
						 "0111" when "0110",   -- anular compra: largou -> zerar R0
						 "0000" when "0111",   -- zerado -> repouso
						 "1001" when "1000",   -- pagar 1 -> pagar 2
						 "1010" when "1001",   -- pagar 2 -> espera
						 "0000" when others;   -- "1010" largou -> repouso (e estados nao usados)

	-- Para onde vai cada estado com Start = 1 (botao premido)
	with Estado select
		ProxPremido <= Inicio when "0000",   -- repouso: arranca a operacao escolhida em OP
							"0010" when "0001",
							"0011" when "0010",
							"0011" when "0011",   -- fica em espera enquanto Start = 1
							"0101" when "0100",
							"0101" when "0101",   -- fica em espera
							"0110" when "0110",   -- fica em espera
							"0000" when "0111",
							"1001" when "1000",
							"1010" when "1001",
							"1010" when "1010",   -- fica em espera
							"0000" when others;

	Prox <= ProxPremido when Start = '1' else ProxSolto;

	-- 3) SAIDAS (ROM de controlo): cada sinal depende so do Estado.
	-- MUX_D: '1' = resultado da AU nos passos que calculam (somar / subtrair / zerar)
	with Estado select
		SelIn <= '1' when "0010" | "0100" | "0111" | "1000" | "1001",
					'0' when others;

	-- Registo a escrever: R1 ao registar o preco, R2 ao pagar, R0 nos restantes
	with Estado select
		SD <= "01" when "0001",
				"10" when "1000",
				"00" when others;

	-- Passos em que se escreve num registo
	with Estado select
		WR <= '1' when "0001" | "0010" | "0100" | "0111" | "1000" | "1001",
				'0' when others;

	-- Entrada A da AU (MUX_X): R2 so em "pagar 1"; nos restantes R0
	with Estado select
		SX <= "10" when "1000",
				"00" when others;

	-- Entrada B da AU (MUX_Y): R1 em "registar 2" e "anular ult."; nos restantes R0
	with Estado select
		SY <= "01" when "0010" | "0100",
				"00" when others;

	-- Operacao da AU: subtrai ao anular o ultimo, ao zerar R0 (R0 - R0) e em "pagar 2"
	with Estado select
		OPau <= '1' when "0100" | "0111" | "1001",
				  '0' when others;

	-- Registo mostrado no display: R1 ao registar/anular ultimo, R2 ao pagar, R0 nos restantes
	with Estado select
		SO <= "01" when "0001" | "0010" | "0011" | "0100" | "0101",
				"10" when "1000" | "1001" | "1010",
				"00" when others;

	with Estado select
		Concluido <= '1' when "1010",
						 '0' when others;
END arch_controlo;