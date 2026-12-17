LIBRARY IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

-- ROM de precos: 16 produtos (endereco de 4 bits) -> preco em euros (6 bits, 1 a 63)
-- Conteudo igual a Tabela 1 do relatorio.

entity ROM is
	port (
	Produto : in  std_logic_vector(3 downto 0);
	Preco   : out std_logic_vector(5 downto 0));
end ROM;
	
architecture ARCH_ROM of ROM is
	subtype word_t is std_logic_vector(5 downto 0);
	type memory_t is array(0 to 15) of word_t;
	
	signal rom : memory_t := (
		"000001",  --  1 EUR  Pao
		"000010",  --  2 EUR  Leite
		"000011",  --  3 EUR  Ovos
		"000100",  --  4 EUR  Arroz
		"000101",  --  5 EUR  Massa
		"000111",  --  7 EUR  Macas
		"001001",  --  9 EUR  Bananas
		"001100",  -- 12 EUR  Queijo
		"001111",  -- 15 EUR  Azeite
		"010100",  -- 20 EUR  Cafe
		"011001",  -- 25 EUR  Detergente
		"100000",  -- 32 EUR  Bacalhau
		"101000",  -- 40 EUR  Frango
		"110010",  -- 50 EUR  Vinho
		"111010",  -- 58 EUR  Carne
		"111111"); -- 63 EUR  Presunto
begin
	Preco <= rom(to_integer(unsigned(Produto)));
end ARCH_ROM;