library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity button_debounce_tb is
end button_debounce_tb;

architecture Behavioral of button_debounce_tb is

    signal clk : STD_LOGIC := '0';

    signal button_in : STD_LOGIC := '1';

    signal clean_out : STD_LOGIC;

begin

    dut: entity work.button_debounce
        generic map (
            DEBOUNCE_COUNT => 500000
        )
        port map (
            clk       => clk,
            button_in => button_in,
            clean_out => clean_out
        );

    -- Generate 50 MHz clock
    clk <= not clk after 10 ns;

    stimulus_process : process
    begin

        wait for 2 ms;

        -- Simulate button contact bounce
        button_in <= '0';
        wait for 100 us;

        button_in <= '1';
        wait for 100 us;

        button_in <= '0';
        wait for 100 us;

        button_in <= '1';
        wait for 100 us;

        -- Stable button press
        button_in <= '0';
        wait for 20 ms;

        -- Simulate release bounce
        button_in <= '1';
        wait for 100 us;

        button_in <= '0';
        wait for 100 us;

        -- Stable button release
        button_in <= '1';
        wait for 20 ms;

        wait;

    end process;

end Behavioral;
