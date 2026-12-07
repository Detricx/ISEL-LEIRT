LIBRARY IEEE;
use IEEE.std_logic_1164.all;

-- ROM de precos: 16 produtos (endereco de 4 bits) -> preco em euros (6 bits, 1 a 63)
-- Conteudo igual a Tabela 1 do relatorio.
-- NOTA: se o slide da aula usar outro estilo (constant array), adapta so a arquitetura.

entity ROM is
  port(
    Produto : in  std_logic_vector(3 downto 0);
    Preco   : out std_logic_vector(5 downto 0));
end ROM;

architecture ARCH_ROM of ROM is
begin
  with Produto select
    Preco <= "000001" when "0000",  --  1 EUR  Pao
             "000010" when "0001",  --  2 EUR  Leite
             "000011" when "0010",  --  3 EUR  Ovos
             "000100" when "0011",  --  4 EUR  Arroz
             "000101" when "0100",  --  5 EUR  Massa
             "000111" when "0101",  --  7 EUR  Macas
             "001001" when "0110",  --  9 EUR  Bananas
             "001100" when "0111",  -- 12 EUR  Queijo
             "001111" when "1000",  -- 15 EUR  Azeite
             "010100" when "1001",  -- 20 EUR  Cafe
             "011001" when "1010",  -- 25 EUR  Detergente
             "100000" when "1011",  -- 32 EUR  Bacalhau
             "101000" when "1100",  -- 40 EUR  Frango
             "110010" when "1101",  -- 50 EUR  Vinho
             "111010" when "1110",  -- 58 EUR  Carne
             "111111" when "1111",  -- 63 EUR  Presunto
             "000000" when others;  -- so para a simulacao (entradas 'U', 'X', ...)
end ARCH_ROM;