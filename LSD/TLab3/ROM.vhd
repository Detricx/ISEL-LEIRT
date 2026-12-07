LIBRARY IEEE;
use IEEE.std_logic_1164.all;

-- Agarrar na cena do slide que tem 4 bits e passa para 6

entity ROM is
	port(
		Produto: in std_logic_vector(3 downto 0);
		Preco: out std_logic_vector(5 downto 0));
end ROM;

architecture ARCH_ROM of ROM is
begin

end ARCH_ROM;