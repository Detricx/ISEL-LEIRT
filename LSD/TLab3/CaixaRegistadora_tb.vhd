LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

-- TESTBENCH DA CAIXA REGISTADORA (Questa)
-- Como correr:  vsim work.CaixaRegistadora_tb  ->  add wave -r /*  ->  run -all
-- Mensagens "OK" / "FALHOU" aparecem no Transcript; no fim ha o resumo.
--
-- Nomes dos estados (os do fluxograma) usados nos comentarios:
--   Registar produto     : Guardar o preco em R1 -> Somar ao total -> Mostrar Display do R1
--   Anular ultimo        : Subtrair ao total -> Mostrar Display do R1
--   Anular compra        : Mostrar Display do R0 -> (ao largar o Start) Aplicar limpeza
--   Pagar                : Passar total para a caixa -> Fechar a conta -> Mostrar Display do R2
--   Em repouso           : Nada a acontecer (o display mostra o total, R0)
-- Em cada operacao: 1) carrega-se no Start, 2) verifica-se o display "durante" a operacao,
-- 3) larga-se o Start, 4) verifica-se que voltou ao repouso e mostra o total.

ENTITY CaixaRegistadora_tb IS
END CaixaRegistadora_tb;

ARCHITECTURE sim OF CaixaRegistadora_tb IS

	component CaixaRegistadora
		PORT(
		Produto: in  std_logic_vector(3 downto 0);
		OP: IN STD_LOGIC_VECTOR(1 DOWNTO 0);
		Start: IN STD_LOGIC;
		CLK: IN STD_LOGIC;
		RST: IN STD_LOGIC;
		CY: out std_logic;
		HEX0, HEX1, HEX2: out std_logic_vector(7 downto 0);
		Concluido : OUT STD_LOGIC);
	end component;

	-- Usado so para calcular como deve ficar cada digito no display
	component int7seg
		PORT(
		d : IN STD_LOGIC_VECTOR(3 downto 0);
		dOut : out std_logic_vector(7 downto 0));
	end component;

	constant PERIODO : time := 20 ns;   -- clock da placa: 50 MHz

	signal CLK, Start : std_logic := '0';
	signal RST : std_logic := '1';
	signal OP : std_logic_vector(1 downto 0) := "00";
	signal Produto : std_logic_vector(3 downto 0) := "0000";
	signal CY, Concluido : std_logic;
	signal HEX0, HEX1, HEX2 : std_logic_vector(7 downto 0);
	signal fim : boolean := false;

	-- Display esperado: HEX0 = unidades, HEX1 = dezenas, HEX2 = centenas
	signal dig_u, dig_d, dig_c : std_logic_vector(3 downto 0) := "0000";
	signal esp_HEX0, esp_HEX1, esp_HEX2 : std_logic_vector(7 downto 0);
	signal valor_esperado : integer := 0;   -- so para se ver nas formas de onda

	-- Operacoes (switches OP)
	constant OP_REGISTAR      : std_logic_vector(1 downto 0) := "00";
	constant OP_ANULAR_ULTIMO : std_logic_vector(1 downto 0) := "01";
	constant OP_ANULAR_COMPRA : std_logic_vector(1 downto 0) := "10";
	constant OP_PAGAR         : std_logic_vector(1 downto 0) := "11";

	-- Produtos (Tabela 1: codigo -> preco)
	constant PAO        : std_logic_vector(3 downto 0) := "0000";  --  1
	constant LEITE      : std_logic_vector(3 downto 0) := "0001";  --  2
	constant OVOS       : std_logic_vector(3 downto 0) := "0010";  --  3
	constant ARROZ      : std_logic_vector(3 downto 0) := "0011";  --  4
	constant MASSA      : std_logic_vector(3 downto 0) := "0100";  --  5
	constant MACAS      : std_logic_vector(3 downto 0) := "0101";  --  7
	constant BANANAS    : std_logic_vector(3 downto 0) := "0110";  --  9
	constant QUEIJO     : std_logic_vector(3 downto 0) := "0111";  -- 12
	constant AZEITE     : std_logic_vector(3 downto 0) := "1000";  -- 15
	constant CAFE       : std_logic_vector(3 downto 0) := "1001";  -- 20
	constant DETERGENTE : std_logic_vector(3 downto 0) := "1010";  -- 25
	constant BACALHAU   : std_logic_vector(3 downto 0) := "1011";  -- 32
	constant FRANGO     : std_logic_vector(3 downto 0) := "1100";  -- 40
	constant VINHO      : std_logic_vector(3 downto 0) := "1101";  -- 50
	constant CARNE      : std_logic_vector(3 downto 0) := "1110";  -- 58
	constant PRESUNTO   : std_logic_vector(3 downto 0) := "1111";  -- 63

	-- Numero (0 a 9) -> 4 bits
	function Digito(n : integer) return std_logic_vector is
	begin
		case n is
			when 0 => return "0000";
			when 1 => return "0001";
			when 2 => return "0010";
			when 3 => return "0011";
			when 4 => return "0100";
			when 5 => return "0101";
			when 6 => return "0110";
			when 7 => return "0111";
			when 8 => return "1000";
			when 9 => return "1001";
			when others => return "1111";
		end case;
	end Digito;

BEGIN

	-- Clock de 50 MHz (pára quando a simulacao termina)
	relogio: process
	begin
		while not fim loop
			CLK <= '0'; wait for PERIODO/2;
			CLK <= '1'; wait for PERIODO/2;
		end loop;
		wait;
	end process;

	UUT: CaixaRegistadora port map(
		Produto => Produto, OP => OP, Start => Start, CLK => CLK, RST => RST,
		CY => CY, HEX0 => HEX0, HEX1 => HEX1, HEX2 => HEX2, Concluido => Concluido);

	SEG0: int7seg port map(d => dig_u, dOut => esp_HEX0);
	SEG1: int7seg port map(d => dig_d, dOut => esp_HEX1);
	SEG2: int7seg port map(d => dig_c, dOut => esp_HEX2);

	estimulos: process
		variable erros, verificacoes : integer := 0;

		-- Espera n ciclos de clock (sincroniza sempre no flanco descendente)
		procedure Ciclos(n : integer) is
		begin
			for i in 1 to n loop
				wait until falling_edge(CLK);
			end loop;
		end Ciclos;

		-- Compara display, CY e Concluido com o que se espera
		procedure Verifica(nome : string; valor : integer; cy_esp, conc_esp : std_logic) is
		begin
			valor_esperado <= valor;
			dig_c <= Digito(valor / 100);
			dig_d <= Digito((valor / 10) mod 10);
			dig_u <= Digito(valor mod 10);
			wait for 1 ns;   -- deixa o int7seg atualizar
			verificacoes := verificacoes + 1;
			if HEX0 /= esp_HEX0 or HEX1 /= esp_HEX1 or HEX2 /= esp_HEX2 or CY /= cy_esp or Concluido /= conc_esp then
				erros := erros + 1;
				report "FALHOU: " & nome & " | esperado " & integer'image(valor) &
				       ", CY=" & std_logic'image(cy_esp) & ", Concluido=" & std_logic'image(conc_esp)
				       & " | obtido CY=" & std_logic'image(CY) & ", Concluido=" & std_logic'image(Concluido)
				       severity error;
			else
				report "OK: " & nome & " -> " & integer'image(valor) severity note;
			end if;
		end Verifica;

		-- Poe produto e operacao nos switches e carrega no Start (fica premido n_ciclos ciclos)
		procedure Premir_Start(cod : std_logic_vector(3 downto 0); operacao : std_logic_vector(1 downto 0);
		                       n_ciclos : integer := 6) is
		begin
			Produto <= cod;
			OP <= operacao;
			Ciclos(1);          -- switches estaveis antes do Start
			Start <= '1';
			Ciclos(n_ciclos);   -- a operacao executa-se e fica no estado "Mostrar Display"
		end Premir_Start;

		-- Larga o Start: volta ao repouso (Nada a acontecer)
		procedure Largar_Start is
		begin
			Start <= '0';
			Ciclos(4);          -- anular compra e pagar passam ainda por "Aplicar limpeza"
		end Largar_Start;

		-- Guardar o preco em R1 -> Somar ao total -> Mostrar Display do R1
		procedure Registar_Produto(nome : string; cod : std_logic_vector(3 downto 0);
		                           preco, total : integer; cy_esp : std_logic) is
		begin
			Premir_Start(cod, OP_REGISTAR);
			Verifica("Registar " & nome & ": Mostrar Display do R1 (preco)", preco, cy_esp, '0');
			Largar_Start;
			Verifica("Registar " & nome & ": Nada a acontecer (total)", total, cy_esp, '0');
		end Registar_Produto;

		-- Subtrair ao total (R0 - R1) -> Mostrar Display do R1
		procedure Anular_Ultimo(preco, total : integer; cy_esp : std_logic) is
		begin
			Premir_Start(PAO, OP_ANULAR_ULTIMO);
			Verifica("Anular ultimo: Mostrar Display do R1 (preco anulado)", preco, cy_esp, '0');
			Largar_Start;
			Verifica("Anular ultimo: Nada a acontecer (novo total)", total, cy_esp, '0');
		end Anular_Ultimo;

		-- Mostrar Display do R0 (total) -> ao largar: Aplicar limpeza (R0 = 0)
		procedure Anular_Compra(total_antes : integer; cy_esp : std_logic) is
		begin
			Premir_Start(PAO, OP_ANULAR_COMPRA);
			Verifica("Anular compra: Mostrar Display do R0 (total)", total_antes, cy_esp, '0');
			Largar_Start;
			Verifica("Anular compra: Nada a acontecer (total = 0)", 0, cy_esp, '0');
		end Anular_Compra;

		-- Passar total para a caixa -> Fechar a conta -> Mostrar Display do R2 (Concluido = 1)
		procedure Pagar(caixa : integer; cy_esp : std_logic) is
		begin
			Premir_Start(PAO, OP_PAGAR);
			Verifica("Pagar: Mostrar Display do R2 (caixa) com Concluido", caixa, cy_esp, '1');
			Largar_Start;
			Verifica("Pagar: Nada a acontecer (total = 0, sem Concluido)", 0, cy_esp, '0');
		end Pagar;

		-- RST: apaga o display e poe total, caixa, CY e estado a zero
		procedure Reset_Sistema is
		begin
			Start <= '0';
			RST <= '1';
			Ciclos(3);
			verificacoes := verificacoes + 1;
			if HEX0 /= "11111111" or HEX1 /= "11111111" or HEX2 /= "11111111" or CY /= '0' or Concluido /= '0' then
				erros := erros + 1;
				report "FALHOU: Reset - display devia estar apagado, com CY e Concluido a 0" severity error;
			else
				report "OK: Reset - display apagado, CY e Concluido a 0" severity note;
			end if;
			RST <= '0';
			Ciclos(2);
			Verifica("Reset: Nada a acontecer (total = 0)", 0, '0', '0');
		end Reset_Sistema;

	begin

		-- === 1. RESET: display apagado, tudo a zero ===
		Reset_Sistema;

		-- === 2. COMPRA NORMAL: registar, anular ultimo, anular compra e pagar ===
		Registar_Produto("Pao", PAO, 1, 1, '0');
		Registar_Produto("Queijo", QUEIJO, 12, 13, '0');
		Registar_Produto("Presunto", PRESUNTO, 63, 76, '0');

		-- Anular o ultimo produto (Presunto, 63): Subtrair ao total  -> 76 - 63 = 13
		Anular_Ultimo(63, 13, '0');

		-- Anular a compra: mostra o total (13) e so zera ao largar o Start; a caixa nao e tocada
		Anular_Compra(13, '0');
		Registar_Produto("Vinho", VINHO, 50, 50, '0');
		Registar_Produto("Carne", CARNE, 58, 108, '0');

		-- Pagar: Passar total para a Caixa + Fechar a conta -> caixa = 108, Concluido = 1
		Pagar(108, '0');

		-- === 3. A CAIXA ACUMULA (e anular compra nao lhe mexe) ===
		Registar_Produto("Cafe", CAFE, 20, 20, '0');
		Registar_Produto("Bacalhau", BACALHAU, 32, 52, '0');
		Pagar(160, '0');
		Registar_Produto("Azeite", AZEITE, 15, 15, '0');
		Anular_Compra(15, '0');
		Registar_Produto("Ovos", OVOS, 3, 3, '0');

		-- Caixa = 160 + 3 = 163 (os 15 anulados nao entraram)
		Pagar(163, '0');

		-- === 4. LIMITE DOS 255: CY acende quando a soma passa de 255 e fica aceso ===
		Registar_Produto("Presunto", PRESUNTO, 63, 63, '0');
		Registar_Produto("Presunto", PRESUNTO, 63, 126, '0');
		Registar_Produto("Presunto", PRESUNTO, 63, 189, '0');
		Registar_Produto("Presunto", PRESUNTO, 63, 252, '0');

		-- 5.o Presunto: 252 + 63 = 315 -> mostra 59 (315 - 256) e CY = 1
		Registar_Produto("Presunto", PRESUNTO, 63, 59, '1');

		-- Anular a compra nao mexe no CY: continua aceso
		Anular_Compra(59, '1');

		-- Uma soma que nao ultrapassa 255 apaga o CY
		Registar_Produto("Pao", PAO, 1, 1, '0');
		Anular_Compra(1, '0');

		-- === 5. PAGAR COM A CAIXA A PASSAR DE 255: caixa 163 + total 126 = 289 -> mostra 33, CY = 1 ===
		Registar_Produto("Presunto", PRESUNTO, 63, 63, '0');
		Registar_Produto("Presunto", PRESUNTO, 63, 126, '0');
		Pagar(33, '1');

		-- === 6. ROBUSTEZ ===

		-- Start premido muito tempo (30 ciclos): so soma uma vez (e a soma sem overflow apaga o CY)
		Premir_Start(CAFE, OP_REGISTAR, 30);
		Verifica("Start longo: Mostrar Display do R1 (preco)", 20, '0', '0');
		Largar_Start;
		Verifica("Start longo: so somou uma vez (total)", 20, '0', '0');

		-- Interruptores (OP e Produto) alterados com o Start premido sao ignorados
		Produto <= PAO; OP <= OP_REGISTAR; Ciclos(1);
		Start <= '1'; Ciclos(4);
		OP <= OP_PAGAR; Produto <= PRESUNTO;   -- mexe nos interruptores com o Start premido
		Ciclos(3);
		Verifica("Interruptores ignorados: continua a Registar o Pao (preco)", 1, '0', '0');
		Largar_Start;
		Verifica("Interruptores ignorados: total = 20 + 1", 21, '0', '0');

		-- === 7. RESET LIMPA TUDO (total, caixa e CY) ===
		Reset_Sistema;
		Registar_Produto("Ovos", OVOS, 3, 3, '0');

		-- Se a caixa tivesse ficado com os 33 de antes, mostraria 36
		Pagar(3, '0');

		report "RESULTADO FINAL: " & integer'image(verificacoes) & " verificacoes, " &
		       integer'image(erros) & " erros" severity note;
		if erros = 0 then
			report "TUDO OK - a Caixa Registadora funciona como esperado" severity note;
		else
			report "HA ERROS - ver mensagens FALHOU acima" severity error;
		end if;
		fim <= true;
		wait;
	end process;

END sim;