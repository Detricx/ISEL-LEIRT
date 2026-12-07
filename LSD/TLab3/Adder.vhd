LIBRARY IEEE;
use IEEE.std_logic_1164.all;

entity ADDER is
	port ( 
		A, B: in std_logic_vector(7 downto 0);
		C0 : in std_logic;
		S: out std_logic_vector(3 downto 0);
		C8: out std_logic);
end ADDER;