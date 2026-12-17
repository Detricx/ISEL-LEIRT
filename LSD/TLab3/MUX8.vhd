
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

-- Multiplexer 4:1 de 8 bits
-- Seleciona um dos quatro registos (
	-- R0 => S(0) = 0 | S(1) = 0 | 
	-- R1 => S(0) = 0 | S(1) = 1 |
	-- R2 => S(0) = 1 | S(1) = 0 |
	-- R3 => S(0) = 1 | S(1) = 1 |

ENTITY MUX8 IS
PORT(
    A, B, C, D: IN STD_LOGIC_VECTOR(7 DOWNTO 0);
    S: IN STD_LOGIC_VECTOR(1 DOWNTO 0);
    O: OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
);
END MUX8;

ARCHITECTURE structural OF MUX8 IS

BEGIN
    O(0) <= ((NOT S(1)) AND (NOT S(0)) AND A(0)) OR
            ((NOT S(1)) AND S(0) AND B(0)) OR
            (S(1) AND (NOT S(0)) AND C(0)) OR
            (S(1) AND S(0) AND D(0));

    O(1) <= ((NOT S(1)) AND (NOT S(0)) AND A(1)) OR
            ((NOT S(1)) AND S(0) AND B(1)) OR
            (S(1) AND (NOT S(0)) AND C(1)) OR
            (S(1) AND S(0) AND D(1));

    O(2) <= ((NOT S(1)) AND (NOT S(0)) AND A(2)) OR
            ((NOT S(1)) AND S(0) AND B(2)) OR
            (S(1) AND (NOT S(0)) AND C(2)) OR
            (S(1) AND S(0) AND D(2));

    O(3) <= ((NOT S(1)) AND (NOT S(0)) AND A(3)) OR
            ((NOT S(1)) AND S(0) AND B(3)) OR
            (S(1) AND (NOT S(0)) AND C(3)) OR
            (S(1) AND S(0) AND D(3));

    O(4) <= ((NOT S(1)) AND (NOT S(0)) AND A(4)) OR
            ((NOT S(1)) AND S(0) AND B(4)) OR
            (S(1) AND (NOT S(0)) AND C(4)) OR
            (S(1) AND S(0) AND D(4));

    O(5) <= ((NOT S(1)) AND (NOT S(0)) AND A(5)) OR
            ((NOT S(1)) AND S(0) AND B(5)) OR
            (S(1) AND (NOT S(0)) AND C(5)) OR
            (S(1) AND S(0) AND D(5));

    O(6) <= ((NOT S(1)) AND (NOT S(0)) AND A(6)) OR
            ((NOT S(1)) AND S(0) AND B(6)) OR
            (S(1) AND (NOT S(0)) AND C(6)) OR
            (S(1) AND S(0) AND D(6));

    O(7) <= ((NOT S(1)) AND (NOT S(0)) AND A(7)) OR
            ((NOT S(1)) AND S(0) AND B(7)) OR
            (S(1) AND (NOT S(0)) AND C(7)) OR
            (S(1) AND S(0) AND D(7));

END structural;
