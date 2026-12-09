library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity alu_tb is
end alu_tb;

architecture test of alu_tb is

    signal A      : STD_LOGIC_VECTOR(3 downto 0);
    signal B      : STD_LOGIC_VECTOR(3 downto 0);
    signal SEL    : STD_LOGIC_VECTOR(2 downto 0);
    signal RESULT : STD_LOGIC_VECTOR(3 downto 0);

begin

    -- Instantiate ALU
    UUT: entity work.alu
        port map (
            A      => A,
            B      => B,
            SEL    => SEL,
            RESULT => RESULT
        );

    -- Test process
    stimulus: process
    begin

        A <= "0101";
        B <= "0011";

        -- Addition: 5 + 3 = 8
        SEL <= "000";
        wait for 10 ns;
        assert RESULT = "1000"
        report "Addition FAILED"
        severity error;

        -- Subtraction: 5 - 3 = 2
        SEL <= "001";
        wait for 10 ns;
        assert RESULT = "0010"
        report "Subtraction FAILED"
        severity error;

        -- AND: 0101 AND 0011 = 0001
        SEL <= "010";
        wait for 10 ns;
        assert RESULT = "0001"
        report "AND FAILED"
        severity error;

        -- OR: 0101 OR 0011 = 0111
        SEL <= "011";
        wait for 10 ns;
        assert RESULT = "0111"
        report "OR FAILED"
        severity error;

        -- XOR: 0101 XOR 0011 = 0110
        SEL <= "100";
        wait for 10 ns;
        assert RESULT = "0110"
        report "XOR FAILED"
        severity error;

        -- NOT: NOT 0101 = 1010
        SEL <= "101";
        wait for 10 ns;
        assert RESULT = "1010"
        report "NOT FAILED"
        severity error;

        -- Increment: 5 + 1 = 6
        SEL <= "110";
        wait for 10 ns;
        assert RESULT = "0110"
        report "Increment FAILED"
        severity error;

        -- Decrement: 5 - 1 = 4
        SEL <= "111";
        wait for 10 ns;
        assert RESULT = "0100"
        report "Decrement FAILED"
        severity error;

        report "ALL ALU TESTS PASSED!"
        severity note;

        wait;

    end process;

end test;