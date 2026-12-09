LIBRARY IEEE;
use IEEE.std_logic_1164.all;

-- REQUESITOS EXTRA
-- No MUX_D, temos de adicionar 2 zeros no final porque vem a 6 bits

-- Multiplexer 4:1 de 8 bits
-- Seleciona um dos quatro registos (R0, R1, R2 ou R3)
-- Usado 3 vezes no Banco de Registos: MUX_X (sel SX), MUX_Y (sel SY), MUX_O (sel SO)
--
-- S = "00" -> A (R0)
-- S = "01" -> B (R1)
-- S = "10" -> C (R2)
-- S = "11" -> D (R3)

entity MUX8 is
  port(
	A, B, C, D : in STD_LOGIC_VECTOR(7 downto 0);
	S : in STD_LOGIC_VECTOR(1 downto 0); --SX OU SY OU SO
	O : out STD_LOGIC_VECTOR(7 downto 0));
end MUX8;

architecture ARCH_MUX8 of mux8 is

begin
	with S select
		O <= A when "00",
			B when "01",
			C when "10",
			D when others; -- "11"
end ARCH_MUX8;