LIBRARY IEEE;
use IEEE.std_logic_1164.all;

-- REQUESITOS EXTRA
-- No MUX_D, temos de adicionar 2 zeros no final porque vem a 6 bits

entity MUX2 is
  port(
	-- ROM / AU
	A, B: in STD_LOGIC_VECTOR(7 downto 0);
	SelIn : in std_logic;
	O : out STD_LOGIC_VECTOR(7 downto 0));
end MUX2;

architecture arq_MUX2 of MUX2 is

begin
	O(0) <= (not SelIn and A(0)) or (SelIn and B(0));
	O(1) <= (not SelIn and A(1)) or (SelIn and B(1));
	O(2) <= (not SelIn and A(2)) or (SelIn and B(2));
	O(3) <= (not SelIn and A(3)) or (SelIn and B(3));
end arq_MUX2;
