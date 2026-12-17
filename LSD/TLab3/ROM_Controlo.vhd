library ieee;
use ieee.std_logic_1164.all;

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

begin
data <=
		-- 0000 Nada a acontecer
		--       saidas: SelIn SD WR SX SY SO OPau Concluido = 000000000010
		"0000000000000010" when address = "0000000" else   -- Start=0 OP=00
		"0000000000000010" when address = "0000001" else   -- Start=0 OP=01
		"0000000000000010" when address = "0000010" else   -- Start=0 OP=10
		"0000000000000010" when address = "0000011" else   -- Start=0 OP=11
		"0001000000000010" when address = "0000100" else   -- Start=1 OP=00
		"0100000000000010" when address = "0000101" else   -- Start=1 OP=01
		"0101000000000010" when address = "0000110" else   -- Start=1 OP=10
		"0111000000000010" when address = "0000111" else   -- Start=1 OP=11
		-- 0001 Guardar o preco em R1
		--       saidas: SelIn SD WR SX SY SO OPau Concluido = 001100000110
		"0010001100000110" when address = "0001000" else   -- Start=0 OP=00
		"0010001100000110" when address = "0001001" else   -- Start=0 OP=01
		"0010001100000110" when address = "0001010" else   -- Start=0 OP=10
		"0010001100000110" when address = "0001011" else   -- Start=0 OP=11
		"0010001100000110" when address = "0001100" else   -- Start=1 OP=00
		"0010001100000110" when address = "0001101" else   -- Start=1 OP=01
		"0010001100000110" when address = "0001110" else   -- Start=1 OP=10
		"0010001100000110" when address = "0001111" else   -- Start=1 OP=11
		-- 0010 Somar ao total
		--       saidas: SelIn SD WR SX SY SO OPau Concluido = 100100010100
		"0011100100010100" when address = "0010000" else   -- Start=0 OP=00
		"0011100100010100" when address = "0010001" else   -- Start=0 OP=01
		"0011100100010100" when address = "0010010" else   -- Start=0 OP=10
		"0011100100010100" when address = "0010011" else   -- Start=0 OP=11
		"0011100100010100" when address = "0010100" else   -- Start=1 OP=00
		"0011100100010100" when address = "0010101" else   -- Start=1 OP=01
		"0011100100010100" when address = "0010110" else   -- Start=1 OP=10
		"0011100100010100" when address = "0010111" else   -- Start=1 OP=11
		-- 0011 Mostrar display do R1
		--       saidas: SelIn SD WR SX SY SO OPau Concluido = 000000000110
		"0000000000000110" when address = "0011000" else   -- Start=0 OP=00
		"0000000000000110" when address = "0011001" else   -- Start=0 OP=01
		"0000000000000110" when address = "0011010" else   -- Start=0 OP=10
		"0000000000000110" when address = "0011011" else   -- Start=0 OP=11
		"0011000000000110" when address = "0011100" else   -- Start=1 OP=00
		"0011000000000110" when address = "0011101" else   -- Start=1 OP=01
		"0011000000000110" when address = "0011110" else   -- Start=1 OP=10
		"0011000000000110" when address = "0011111" else   -- Start=1 OP=11
		-- 0100 Subtrair ao total
		--       saidas: SelIn SD WR SX SY SO OPau Concluido = 100100010110
		"0011100100010110" when address = "0100000" else   -- Start=0 OP=00
		"0011100100010110" when address = "0100001" else   -- Start=0 OP=01
		"0011100100010110" when address = "0100010" else   -- Start=0 OP=10
		"0011100100010110" when address = "0100011" else   -- Start=0 OP=11
		"0011100100010110" when address = "0100100" else   -- Start=1 OP=00
		"0011100100010110" when address = "0100101" else   -- Start=1 OP=01
		"0011100100010110" when address = "0100110" else   -- Start=1 OP=10
		"0011100100010110" when address = "0100111" else   -- Start=1 OP=11
		-- 0101 Mostrar display do R0
		--       saidas: SelIn SD WR SX SY SO OPau Concluido = 000000000010
		"0110000000000010" when address = "0101000" else   -- Start=0 OP=00
		"0110000000000010" when address = "0101001" else   -- Start=0 OP=01
		"0110000000000010" when address = "0101010" else   -- Start=0 OP=10
		"0110000000000010" when address = "0101011" else   -- Start=0 OP=11
		"0101000000000010" when address = "0101100" else   -- Start=1 OP=00
		"0101000000000010" when address = "0101101" else   -- Start=1 OP=01
		"0101000000000010" when address = "0101110" else   -- Start=1 OP=10
		"0101000000000010" when address = "0101111" else   -- Start=1 OP=11
		-- 0110 Aplicar limpeza (R0 - R0)
		--       saidas: SelIn SD WR SX SY SO OPau Concluido = 100100000010
		"0000100100000010" when address = "0110000" else   -- Start=0 OP=00
		"0000100100000010" when address = "0110001" else   -- Start=0 OP=01
		"0000100100000010" when address = "0110010" else   -- Start=0 OP=10
		"0000100100000010" when address = "0110011" else   -- Start=0 OP=11
		"0000100100000010" when address = "0110100" else   -- Start=1 OP=00
		"0000100100000010" when address = "0110101" else   -- Start=1 OP=01
		"0000100100000010" when address = "0110110" else   -- Start=1 OP=10
		"0000100100000010" when address = "0110111" else   -- Start=1 OP=11
		-- 0111 Passar total para a caixa
		--       saidas: SelIn SD WR SX SY SO OPau Concluido = 110110001000
		"1000110110001000" when address = "0111000" else   -- Start=0 OP=00
		"1000110110001000" when address = "0111001" else   -- Start=0 OP=01
		"1000110110001000" when address = "0111010" else   -- Start=0 OP=10
		"1000110110001000" when address = "0111011" else   -- Start=0 OP=11
		"1000110110001000" when address = "0111100" else   -- Start=1 OP=00
		"1000110110001000" when address = "0111101" else   -- Start=1 OP=01
		"1000110110001000" when address = "0111110" else   -- Start=1 OP=10
		"1000110110001000" when address = "0111111" else   -- Start=1 OP=11
		-- 1000 Fechar a conta (R0 - R0)
		--       saidas: SelIn SD WR SX SY SO OPau Concluido = 100100001010
		"1001100100001010" when address = "1000000" else   -- Start=0 OP=00
		"1001100100001010" when address = "1000001" else   -- Start=0 OP=01
		"1001100100001010" when address = "1000010" else   -- Start=0 OP=10
		"1001100100001010" when address = "1000011" else   -- Start=0 OP=11
		"1001100100001010" when address = "1000100" else   -- Start=1 OP=00
		"1001100100001010" when address = "1000101" else   -- Start=1 OP=01
		"1001100100001010" when address = "1000110" else   -- Start=1 OP=10
		"1001100100001010" when address = "1000111" else   -- Start=1 OP=11
		-- 1001 Mostrar display do R2
		--       saidas: SelIn SD WR SX SY SO OPau Concluido = 000000001011
		"0110000000001011" when address = "1001000" else   -- Start=0 OP=00
		"0110000000001011" when address = "1001001" else   -- Start=0 OP=01
		"0110000000001011" when address = "1001010" else   -- Start=0 OP=10
		"0110000000001011" when address = "1001011" else   -- Start=0 OP=11
		"1001000000001011" when address = "1001100" else   -- Start=1 OP=00
		"1001000000001011" when address = "1001101" else   -- Start=1 OP=01
		"1001000000001011" when address = "1001110" else   -- Start=1 OP=10
		"1001000000001011" when address = "1001111" else   -- Start=1 OP=11
		-- 1010 a 1111 (nao usados): voltam ao repouso
		"0000000000000010";

end logicFunction;