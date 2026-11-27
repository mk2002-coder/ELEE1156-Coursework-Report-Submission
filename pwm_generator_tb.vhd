library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity pwm_generator_tb is
end pwm_generator_tb;

architecture Behavioral of pwm_generator_tb is

    signal clk : STD_LOGIC := '0';

    signal freq_select : INTEGER range 10 to 10000
                         := 10;

    signal duty_cycle : INTEGER range 0 to 100
                        := 50;

    signal wave_out : STD_LOGIC_VECTOR(7 downto 0);

    signal wave_value : INTEGER range 0 to 255;

begin

    -- Connect PWM generator
    dut: entity work.pwm_generator
        port map (
            clk         => clk,
            freq_select => freq_select,
            duty_cycle  => duty_cycle,
            wave_out    => wave_out
        );

    -- Convert output to integer
    wave_value <= TO_INTEGER(UNSIGNED(wave_out));

    -- Generate 50 MHz clock
    clk_process : process
    begin
        clk <= '0';
        wait for 10 ns;

        clk <= '1';
        wait for 10 ns;
    end process;

    -- Test adjustable frequency
    stimulus_process : process
    begin

        duty_cycle <= 50;

        -- Test 10 Hz
        freq_select <= 10;
        wait for 300 ms;

        -- Test 100 Hz
        freq_select <= 100;
        wait for 30 ms;

        -- Test 1 kHz
        freq_select <= 1000;
        wait for 3 ms;

        -- Test 5 kHz
        freq_select <= 5000;
        wait for 600 us;

        -- Test 10 kHz
        freq_select <= 10000;
        wait for 300 us;

        wait;

    end process;

end Behavioral;

