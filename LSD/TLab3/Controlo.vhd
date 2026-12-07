LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY Controlo IS
PORT(
    CLK : IN STD_LOGIC;
    RST : IN STD_LOGIC;
    OP : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
    Start : IN STD_LOGIC;

    SelIn : OUT STD_LOGIC;

    SD : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
    WR : OUT STD_LOGIC;

    SX, SY, SO : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
    OPau : OUT STD_LOGIC;

    Concluido : OUT STD_LOGIC
);
END Controlo;

ARCHITECTURE logicFunction OF Controlo IS

	component CLKDIV
		generic(div: natural := 50000000);
		port ( 
			clk_in: in std_logic;
			clk_out: out std_logic
		);
	end component;

    SIGNAL clks : STD_LOGIC;

BEGIN
    U0 : CLKDIV
    PORT MAP( 
        clk_in => CLK,
        clk_out => clks
    );

    -- A lógica de controlo utiliza clks como relógio.
	-- Quero que o Controlo utilize o relógio dividido (clks) para todas as operações, substituindo completamente o CLK original

END logicFunction;