library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity seven_segment is
    Port (
        digit : in INTEGER range 0 to 9;
        HEX   : out STD_LOGIC_VECTOR(6 downto 0)
    );
end seven_segment;

architecture Behavioral of seven_segment is
begin

    process(digit)
    begin
        case digit is

            when 0 => HEX <= "1000000";
            when 1 => HEX <= "1111001";
            when 2 => HEX <= "0100100";
            when 3 => HEX <= "0110000";
            when 4 => HEX <= "0011001";
            when 5 => HEX <= "0010010";
            when 6 => HEX <= "0000010";
            when 7 => HEX <= "1111000";
            when 8 => HEX <= "0000000";
            when 9 => HEX <= "0010000";

            when others => HEX <= "1111111";

        end case;
    end process;

end Behavioral;
