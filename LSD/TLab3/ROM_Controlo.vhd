library ieee;
use ieee.std_logic_1164.all;
use IEEE.numeric_std.all;

-- ROM do Controlo: 128 enderecos x 16 bits.
--
-- ENDERECO (7 bits) = estado atual (4 bits) & Start (1 bit) & OP (2 bits)
--   address(6 downto 3) = Q3 Q2 Q1 Q0   estado atual
--   address(2)          = Start
--   address(1 downto 0) = OP
--
-- PALAVRA (16 bits)
--   data(15 downto 12) = proximo estado     -> vai para os D dos 4 flip-flops
--   data(11)           = SelIn
--   data(10 downto 9)  = SD
--   data(8)            = WR
--   data(7 downto 6)   = SX
--   data(5 downto 4)   = SY
--   data(3 downto 2)   = SO
--   data(1)            = OPau
--   data(0)            = Concluido
--
-- Cada estado ocupa 8 enderecos (Start x OP). As SAIDAS repetem-se nas 8 linhas, porque
-- dependem so do estado. O PROXIMO ESTADO e que muda com o Start e a OP.
-- Registos: "00" = R0 total | "01" = R1 ultimo produto | "10" = R2 caixa
-- Nos estados que nao calculam, a AU faz R0 - R0 (SX = SY = "00", OPau = 1): o Cout fica a 0,
-- por isso o CY so acende quando a AU esta mesmo a somar/subtrair.

entity ROM_Controlo is
port(	address : in std_logic_vector(6 downto 0);
		data    : out std_logic_vector(15 downto 0)
		);
end ROM_Controlo;

architecture logicFunction of ROM_Controlo is
	subtype word_t is std_logic_vector(15 downto 0);
	type memory_t is array(0 to 80) of word_t;
	
	signal rom : memory_t := (
		-- 0000 Nada a acontecer
		-- saidas: SelIn SD WR SX SY SO OPau Concluido = 000000000010
		"0000000000000010", -- Start=0 OP=00
		"0000000000000010", -- Start=0 OP=01
		"0000000000000010", -- Start=0 OP=10
		"0000000000000010", -- Start=0 OP=11
		"0001000000000010", -- Start=1 OP=00
		"0100000000000010", -- Start=1 OP=01
		"0101000000000010", -- Start=1 OP=10
		"0111000000000010", -- Start=1 OP=11
		
		-- 0001 Guardar o preco em R1
		-- saidas: SelIn SD WR SX SY SO OPau Concluido = 001100000110
		"0010001100000110", -- Start=0 OP=00
		"0010001100000110", -- Start=0 OP=01
		"0010001100000110", -- Start=0 OP=10
		"0010001100000110", -- Start=0 OP=11
		"0010001100000110", -- Start=1 OP=00
		"0010001100000110", -- Start=1 OP=01
		"0010001100000110", -- Start=1 OP=10
		"0010001100000110", -- Start=1 OP=11
		
		-- 0010 Somar ao total
		-- saidas: SelIn SD WR SX SY SO OPau Concluido = 100100010100
		"0011100100010100", -- Start=0 OP=00
		"0011100100010100", -- Start=0 OP=01
		"0011100100010100", -- Start=0 OP=10
		"0011100100010100", -- Start=0 OP=11
		"0011100100010100", -- Start=1 OP=00
		"0011100100010100", -- Start=1 OP=01
		"0011100100010100", -- Start=1 OP=10
		"0011100100010100", -- Start=1 OP=11
		
		-- 0011 Mostrar display do R1
		-- saidas: SelIn SD WR SX SY SO OPau Concluido = 000000000110
		"0000000000000110", -- Start=0 OP=00
		"0000000000000110", -- Start=0 OP=01
		"0000000000000110", -- Start=0 OP=10
		"0000000000000110", -- Start=0 OP=11
		"0000000000000110", -- Start=1 OP=00
		"0000000000000110", -- Start=1 OP=01
		"0000000000000110", -- Start=1 OP=10
		"0000000000000110", -- Start=1 OP=11
		
		-- 0100 Subtrair ao total
		-- saidas: SelIn SD WR SX SY SO OPau Concluido = 100100010110
		"0011100100010110", -- Start=0 OP=00
		"0011100100010110", -- Start=0 OP=01
		"0011100100010110", -- Start=0 OP=10
		"0011100100010110", -- Start=0 OP=11
		"0011100100010110", -- Start=1 OP=00
		"0011100100010110", -- Start=1 OP=01
		"0011100100010110", -- Start=1 OP=10
		"0011100100010110", -- Start=1 OP=11
		
		-- 0101 Mostrar display do R0 
		-- saidas: SelIn SD WR SX SY SO OPau Concluido = 000000000010
		"0110000000000010", -- Start=0 OP=00
		"0110000000000010", -- Start=0 OP=01
		"0110000000000010", -- Start=0 OP=10
		"0110000000000010", -- Start=0 OP=11
		"0110000000000010", -- Start=1 OP=00
		"0110000000000010", -- Start=1 OP=01
		"0110000000000010", -- Start=1 OP=10
		"0110000000000010", -- Start=1 OP=11
		
		-- 0110 Aplicar limpeza (R0 - R0)
		-- saidas: SelIn SD WR SX SY SO OPau Concluido = 100100000010
		"0000100100000010", -- Start=0 OP=00
		"0000100100000010", -- Start=0 OP=01
		"0000100100000010", -- Start=0 OP=10
		"0000100100000010", -- Start=0 OP=11
		"0000100100000010", -- Start=1 OP=00
		"0000100100000010", -- Start=1 OP=01
		"0000100100000010", -- Start=1 OP=10
		"0000100100000010", -- Start=1 OP=11
		
		-- 0111 Passar total para a caixa
		-- saidas: SelIn SD WR SX SY SO OPau Concluido = 110110001000
		"1000110110001000", -- Start=0 OP=00
		"1000110110001000", -- Start=0 OP=01
		"1000110110001000", -- Start=0 OP=10
		"1000110110001000", -- Start=0 OP=11
		"1000110110001000", -- Start=1 OP=00
		"1000110110001000", -- Start=1 OP=01
		"1000110110001000", -- Start=1 OP=10
		"1000110110001000", -- Start=1 OP=11
		
		-- 1000 Fechar a conta (R0 - R0)
		-- saidas: SelIn SD WR SX SY SO OPau Concluido = 100100001010
		"1001100100001010", -- Start=0 OP=00
		"1001100100001010", -- Start=0 OP=01
		"1001100100001010", -- Start=0 OP=10
		"1001100100001010", -- Start=0 OP=11
		"1001100100001010", -- Start=1 OP=00
		"1001100100001010", -- Start=1 OP=01
		"1001100100001010", -- Start=1 OP=10
		"1001100100001010", -- Start=1 OP=11
		
		-- 1001 Mostrar display do R2
		-- saidas: SelIn SD WR SX SY SO OPau Concluido = 000000001011
		"1001000000001011", -- Start=0 OP=00
		"1001000000001011", -- Start=0 OP=01
		"1001000000001011", -- Start=0 OP=10
		"1001000000001011", -- Start=0 OP=11
		"1001000000001011", -- Start=1 OP=00
		"1001000000001011", -- Start=1 OP=01
		"1001000000001011", -- Start=1 OP=10
		"1001000000001011", -- Start=1 OP=11
		
		"0000000000000010");
begin
	data <= rom(to_integer(unsigned(address)));
end logicFunction;