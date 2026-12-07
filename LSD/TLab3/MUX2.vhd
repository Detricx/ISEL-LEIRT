LIBRARY IEEE;
use IEEE.std_logic_1164.all;

-- MUX 2:1 de 8 bits (usado como MUX_D)
--   SelIn = '0' -> O = A  (preco da ROM, ja estendido para 8 bits)
--   SelIn = '1' -> O = B  (resultado R da AU)
-- NOTA: o Controlo tem de respeitar esta convencao.
-- NOTA: a extensao de 6 para 8 bits ("00" & Preco) faz-se FORA deste modulo, "Preco8 <= "00" & Preco;"
--       na entidade de topo, ao ligar a ROM a entrada A.

entity MUX2 is
  port(
    A, B  : in  std_logic_vector(7 downto 0);
    SelIn : in  std_logic;
    O     : out std_logic_vector(7 downto 0));
end MUX2;

architecture arq_MUX2 of MUX2 is
begin
  O(0) <= (not SelIn and A(0)) or (SelIn and B(0));
  O(1) <= (not SelIn and A(1)) or (SelIn and B(1));
  O(2) <= (not SelIn and A(2)) or (SelIn and B(2));
  O(3) <= (not SelIn and A(3)) or (SelIn and B(3));
  O(4) <= (not SelIn and A(4)) or (SelIn and B(4));
  O(5) <= (not SelIn and A(5)) or (SelIn and B(5));
  O(6) <= (not SelIn and A(6)) or (SelIn and B(6));
  O(7) <= (not SelIn and A(7)) or (SelIn and B(7));
end arq_MUX2;