LIBRARY IEEE;
use IEEE.std_logic_1164.all;

-- Descodificador de escrita 2 para 4, com habilitacao (WR)
-- Ativa UMA so saida: a do registo escolhido por SD, e apenas se WR = '1'.
-- Y(i) liga a entrada Enable do registo Ri.
--   WR = '0'              -> Y = "0000" (nenhum registo e alterado)
--   WR = '1', SD = "00"   -> Y = "0001" (R0)     SD = "01" -> Y = "0010" (R1)
--   WR = '1', SD = "10"   -> Y = "0100" (R2)     SD = "11" -> Y = "1000" (R3)

entity DEC is
	port(
	SD : in  std_logic_vector(1 downto 0);  -- vem do Controlo
	WR : in  std_logic;                     -- vem do Controlo
	Y  : out std_logic_vector(3 downto 0));
end DEC;

architecture ARCH_DEC of DEC is
begin
	Y(0) <= WR and (not SD(1)) and (not SD(0));
	Y(1) <= WR and (not SD(1)) and (    SD(0));
	Y(2) <= WR and (    SD(1)) and (not SD(0));
	Y(3) <= WR and (    SD(1)) and (    SD(0));
end ARCH_DEC;