LIBRARY IEEE;
use IEEE.std_logic_1164.all;

entity BancoRegisto is
	port(
		--Resultado obtido a partir do MUX_D
		MUXD: in std_logic_vector(7 downto 0);
		
		--Obtido a partir do Controlo
		SD, WR: in std_logic;
		SX,SY,SO: in std_logic;
		
		--Saída para o AU
		X,Y: out std_logic_vector(7 downto 0);
		
		--Saída para o Decoder HEX
		O: out std_logic_vector(7 downto 0);
end BancoRegisto;

architecture ARCH_BancoRegisto of BancoRegisto is

begin
	U0 : EN port map( W => MUX_D, Enable => , O => );
	U1 : EN port map( W => MUX_D, Enable => , O => );
	U2 : EN port map( W => MUX_D, Enable => , O => );
	-- Este não é preciso, mas deixo aqui para seguir a sintaxe
	-- U3 : EN port map( W => , Enable => , O => );

	-- Descodificadores
	U3 : DEC2 port map( SD => , WR => );
	U4 : DEC3 port map( SX => ,SY => ,SO => );
	
	-- Multiplexers de X, Y e O
	U5 : MUX8 port map( S => , A => , B => , C => , D => , O => );
	U6 : MUX8 port map( S => , A => , B => , C => , D => , O => );
	U7 : MUX8 port map( S => , A => , B => , C => , D => , O => );	
	
	-- Controlo (SelIn) decide entre preço da ROM / resultado da AU
	U8 : MUX8 port map( S => SelIn, A => , B => , C => , D => , O => );	
end ARCH_BancoRegisto;