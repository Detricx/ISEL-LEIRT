LIBRARY IEEE;
use IEEE.std_logic_1164.all;

-- Registo de 8 bits com Enable
entity EN is
    port(
        CLK : in std_logic;
        RESET : in std_logic;
        W : in std_logic_vector(7 downto 0);
        Enable : in std_logic;
        O : out std_logic_vector(7 downto 0)
    );
end EN;

architecture ARCH_EN of EN is

    component FFD
        port(
            CLK : in std_logic;
            RESET : in std_logic;
            SET : in std_logic;
            D : in std_logic;
            EN : in std_logic;
            Q : out std_logic
        );
    end component;

begin

    U0: FFD port map(
		CLK => CLK, 
		RESET => RESET, 
		SET => '0',
		D => W(0), 
		EN => Enable, 
		Q => O(0)
	);

	U1: FFD port map(
		CLK => CLK, 
		RESET => RESET, 
		SET => '0',
		D => W(1), 
		EN => Enable, 
		Q => O(1)
	);

	U2: FFD port map(
		CLK => CLK, 
		RESET => RESET, 
		SET => '0',
		D => W(2), 
		EN => Enable, 
		Q => O(2)
	);

	U3: FFD port map(
		CLK => CLK, 
		RESET => RESET, 
		SET => '0',
		D => W(3), 
		EN => Enable, 
		Q => O(3)
	);

	U4: FFD port map(
		CLK => CLK, 
		RESET => RESET, 
		SET => '0',
		D => W(4), 
		EN => Enable, 
		Q => O(4)
	);

	U5: FFD port map(
		CLK => CLK, 
		RESET => RESET, 
		SET => '0',
		D => W(5), 
		EN => Enable, 
		Q => O(5)
	);

	U6: FFD port map(
		CLK => CLK, 
		RESET => RESET, 
		SET => '0',
		D => W(6), 
		EN => Enable, 
		Q => O(6)
	);

	U7: FFD port map(
		CLK => CLK, 
		RESET => RESET, 
		SET => '0',
		D => W(7), 
		EN => Enable, 
		Q => O(7)
	);
end ARCH_EN;