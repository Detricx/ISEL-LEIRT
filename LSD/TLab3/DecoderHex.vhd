LIBRARY IEEE;
use IEEE.std_logic_1164.all;

entity DecoderHex is
PORT (	
		A: in std_logic_vector(3 downto 0);		
		clear : in std_logic;
		HEX0, HEX1, HEX2 : out std_logic_vector(7 downto 0);

		LEDs: out std_logic_vector(7 downto 0));
END DecoderHex;

Architecture logicFuntion of DecoderHex is

component int7seg
PORT(
	d	:IN STD_LOGIC_vector(3 downto 0);
	dOut	: out std_logic_vector(7 downto 0));
END component;

signal Valor : integer range 0 to 255;

signal Unidades : std_logic_vector(3 downto 0);
signal Dezenas : std_logic_vector(3 downto 0);
signal Centenas : std_logic_vector(3 downto 0);

signal HEX0t, HEX1t, HEX2t: std_logic_vector(7 downto 0);

BEGIN

	-- Conversao de binario para decimal
	
	--CRIADO POR IA E COMPREENDER CONCEITO!
    Valor <= to_integer(unsigned(A));
    Unidades <= std_logic_vector(to_unsigned(Valor mod 10, 4));
    Dezenas <= std_logic_vector(to_unsigned((Valor / 10) mod 10, 4));
    Centenas <= std_logic_vector(to_unsigned(Valor / 100, 4));

	-- Descodificacao dos tres displays
    U0 : int7seg port map(Unidades, HEX0t);
    U1 : int7seg port map(Dezenas, HEX1t);
    U2 : int7seg port map(Centenas, HEX2t);

	-- Limpeza dos displays
    HEX0 <= HEX0t when clear = '0' else "11111111";
    HEX1 <= HEX1t when clear = '0' else "11111111";
    HEX2 <= HEX2t when clear = '0' else "11111111";
	
	-- Representacao binaria nos LEDs
    LEDs <= A;
	
END logicFuntion;	