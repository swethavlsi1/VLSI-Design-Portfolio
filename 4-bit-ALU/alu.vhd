library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity alu is
    port (
        A      : in  STD_LOGIC_VECTOR(3 downto 0);
        B      : in  STD_LOGIC_VECTOR(3 downto 0);
        SEL    : in  STD_LOGIC_VECTOR(2 downto 0);
        RESULT : out STD_LOGIC_VECTOR(3 downto 0)
    );
end alu;

architecture behavioral of alu is
begin

    process(A, B, SEL)
    begin

        case SEL is

            -- Addition
            when "000" =>
                RESULT <= STD_LOGIC_VECTOR(
                    UNSIGNED(A) + UNSIGNED(B));

            -- Subtraction
            when "001" =>
                RESULT <= STD_LOGIC_VECTOR(
                    UNSIGNED(A) - UNSIGNED(B));

            -- AND operation
            when "010" =>
                RESULT <= A AND B;

            -- OR operation
            when "011" =>
                RESULT <= A OR B;

            -- XOR operation
            when "100" =>
                RESULT <= A XOR B;

            -- NOT operation
            when "101" =>
                RESULT <= NOT A;

            -- Increment A
            when "110" =>
                RESULT <= STD_LOGIC_VECTOR(
                    UNSIGNED(A) + 1);

            -- Decrement A
            when "111" =>
                RESULT <= STD_LOGIC_VECTOR(
                    UNSIGNED(A) - 1);

            when others =>
                RESULT <= "0000";

        end case;

    end process;

end behavioral;