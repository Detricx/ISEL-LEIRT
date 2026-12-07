LIBRARY IEEE;
use IEEE.std_logic_1164.all;

entity Controlo is
	port(
		OP: in std_logic_vector(1 downto 0);
		Start: in std_logic;
		CLK, RST: in std_logic;
		
		SelIn: out std_logic
		
		SD, WR: out std_logic;
		
		SX,SY,SO: out std_logic);
end Controlo;

architecture ARCH_Controlo of Controlo is

begin
	
end ARCH_Controlo;