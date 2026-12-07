LIBRARY IEEE;
use IEEE.std_logic_1164.all;

-- Registo
entity EN is
	port(
		-- Recebe a partir do MUX_D
		W: in std_logic_vector(7 downto 0);
		
		Enable: in std_logic;
		O: out std_logic_vector(7 downto 0));
end DEC2;

architecture ARCH_EN of EN is

begin
	
end ARCH_EN;