LIBRARY IEEE;
use IEEE.std_logic_1164.all;

entity BancoRegistos is
	port(
		CLK, RESET : in std_logic;
		
		MUXD: in std_logic_vector(7 downto 0);
		
		--Obtido a partir do Controlo
		SD: in std_logic_vector(1 downto 0); 
		WR: in std_logic;
		SX, SY, SO: in std_logic_vector(1 downto 0);
		
		--Saída para o AU
		X,Y: out std_logic_vector(7 downto 0);
		
		--Saída para o Decoder HEX
		MUXO: out std_logic_vector(7 downto 0));
end BancoRegistos;

architecture ARCH_BancoRegistos of BancoRegistos is

	component EN
        port(
            CLK, RESET : in std_logic;
            W : in std_logic_vector(7 downto 0);
            Enable : in std_logic;
            MUXO : out std_logic_vector(7 downto 0));
    end component;

    component DEC
        port(
            SD : in std_logic_vector(1 downto 0);
            WR : in std_logic;
            Y : out std_logic_vector(3 downto 0)
        );
    end component;

	component MUX8
		port(
			A, B, C, D : in std_logic_vector(7 downto 0);
			S : in std_logic_vector(1 downto 0);
			O : out std_logic_vector(7 downto 0));
	end component;

	signal R0, R1, R2, R3 : std_logic_vector(7 downto 0);
	signal EnableReg : std_logic_vector(3 downto 0);
	
begin
	U0 : EN port map( 
		CLK => CLK, 
		RESET => RESET, 
		W => MUXD, 
		Enable => EnableReg(0), 
		MUXO => R0);
	
	U1 : EN port map( 
		CLK => CLK, 
		RESET => RESET, 
		W => MUXD, 
		Enable => EnableReg(1), 
		MUXO => R1);
		
	U2 : EN port map( 
		CLK => CLK, 
		RESET => RESET, 
		W => MUXD, 
		Enable => EnableReg(2), 
		MUXO => R2);
	
	-- Este não é preciso, mas deixo aqui para seguir a sintaxe
	U3 : EN port map( 
		CLK => CLK, 
		RESET => RESET, 
		W => MUXD, 
		Enable => EnableReg(3), 
		MUXO => R3);

    -- Descodificador de escrita
	U4 : DEC port map( 
		SD => SD, 
		WR => WR, 
		Y => EnableReg);
	
    -- MUX_X: Seleciona a entrada A da AU
	U5 : MUX8 port map( 
		A => R0, 
		B => R1, 
		C => R2, 
		D => R3, 
		S => SX, 
		O => X);
	
	-- MUX_Y: Seleciona a entrada B da AU
	U6 : MUX8 port map( 
		A => R0, 
		B => R1, 
		C => R2, 
		D => R3, 
		S => SY, 
		O => Y);
	
	-- MUX_O: Seleciona o registo enviado ao Decoder HEX
	U7 : MUX8 port map( 
		A => R0, 
		B => R1, 
		C => R2, 
		D => R3, 
		S => SO, 
		O => MUXO);

end ARCH_BancoRegistos;