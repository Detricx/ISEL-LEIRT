LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY CaixaRegistadora_tb IS
END ENTITY;

ARCHITECTURE arc_CaixaRegistadora_tb OF CaixaRegistadora_tb IS

    COMPONENT CaixaRegistadora
        PORT(
            Produto: IN STD_LOGIC_VECTOR(3 DOWNTO 0);
            OP: IN STD_LOGIC_VECTOR(1 DOWNTO 0);
            Start: IN STD_LOGIC;
            CLK: IN STD_LOGIC;
            RST: IN STD_LOGIC;
            CY: OUT STD_LOGIC;
            R: OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
            HEX0, HEX1, HEX2: OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
            Concluido: OUT STD_LOGIC
        );
    END COMPONENT;

    CONSTANT operation_delay: TIME := 10 ns;

    -- UUT
    SIGNAL Produto_TB: STD_LOGIC_VECTOR(3 DOWNTO 0);
    SIGNAL OP_TB: STD_LOGIC_VECTOR(1 DOWNTO 0);
    SIGNAL Start_TB, CLK_TB, RST_TB: STD_LOGIC;
    SIGNAL CY_TB, Concluido_TB: STD_LOGIC;
    SIGNAL R_TB: STD_LOGIC_VECTOR(7 DOWNTO 0);
    SIGNAL HEX0_TB, HEX1_TB, HEX2_TB: STD_LOGIC_VECTOR(7 DOWNTO 0);

BEGIN

    UUT: CaixaRegistadora
    PORT MAP(
        Produto => Produto_TB,
        OP => OP_TB,
        Start => Start_TB,
        CLK => CLK_TB,
        RST => RST_TB,
        CY => CY_TB,
        R => R_TB,
        HEX0 => HEX0_TB,
        HEX1 => HEX1_TB,
        HEX2 => HEX2_TB,
        Concluido => Concluido_TB
    );

    stimulus: PROCESS
    BEGIN

        -- Reset inicial
        RST_TB <= '1';
        Start_TB <= '0';
        Produto_TB <= "0000";
        OP_TB <= "00";
        WAIT FOR 20 ns;
        RST_TB <= '0';
        WAIT FOR 30 ns;

        -- Registar produto: Pao (1 EUR)
        OP_TB <= "00";
        Produto_TB <= "0000";
        Start_TB <= '1';
        WAIT FOR 130 ns;
        Start_TB <= '0';
        WAIT FOR 50 ns;

        -- Registar produto: Leite (2 EUR)
        OP_TB <= "00";
        Produto_TB <= "0001";
        Start_TB <= '1';
        WAIT FOR 130 ns;
        Start_TB <= '0';
        WAIT FOR 50 ns;

        -- Anular ultimo produto
        OP_TB <= "01";
        Start_TB <= '1';
        WAIT FOR 130 ns;
        Start_TB <= '0';
        WAIT FOR 50 ns;

        -- Anular compra
        OP_TB <= "10";
        Start_TB <= '1';
        WAIT FOR 50 ns;
        Start_TB <= '0';
        WAIT FOR 100 ns;

        -- Registar novamente um produto
        OP_TB <= "00";
        Produto_TB <= "0010";
        Start_TB <= '1';
        WAIT FOR 130 ns;
        Start_TB <= '0';
        WAIT FOR 50 ns;

        -- Efetivar pagamento
        OP_TB <= "11";
        Start_TB <= '1';
        WAIT FOR 130 ns;
        Start_TB <= '0';
        WAIT FOR 100 ns;

        WAIT;

    END PROCESS;

END ARCHITECTURE;