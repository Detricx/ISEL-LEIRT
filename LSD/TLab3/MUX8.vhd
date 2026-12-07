LIBRARY IEEE;
use IEEE.std_logic_1164.all;

-- REQUESITOS EXTRA
-- No MUX_D, temos de adicionar 2 zeros no final porque vem a 6 bits

entity MUX8 is
  port(
	A, B, C, D : in STD_LOGIC_VECTOR(7 downto 0);
	S : in std_logic; --SX OU SY OU SO
	O : out STD_LOGIC_VECTOR(7 downto 0));
end MUX4;

architecture arq_mux8 of mux8 is

begin
-- 2 PARA 1
-- O(0) <= (not S and A(0)) or (S and B(0));

-- 4 PARA 1

end arq_mux8;
