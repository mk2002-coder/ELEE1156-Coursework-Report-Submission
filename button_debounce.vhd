library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity button_debounce is
    Generic (
        DEBOUNCE_COUNT : positive := 500000
    );
    Port (
        clk       : in STD_LOGIC;
        button_in : in STD_LOGIC;
        clean_out : out STD_LOGIC
    );
end button_debounce;

architecture Behavioral of button_debounce is

    signal sync1 : STD_LOGIC := '1';
    signal sync2 : STD_LOGIC := '1';

    signal stable_button : STD_LOGIC := '1';

    signal counter : INTEGER range
        0 to DEBOUNCE_COUNT - 1 := 0;

begin

    process(clk)
    begin
        if rising_edge(clk) then

            -- Synchronise button input
            sync1 <= button_in;
            sync2 <= sync1;

            -- Check whether input is stable
            if sync2 = stable_button then

                counter <= 0;

            elsif counter = DEBOUNCE_COUNT - 1 then

                stable_button <= sync2;
                counter <= 0;

            else

                counter <= counter + 1;

            end if;

        end if;
    end process;

    clean_out <= stable_button;

end Behavioral;
