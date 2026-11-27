library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity waveLUT_tb is
end waveLUT_tb;

architecture Behavioral of waveLUT_tb is

    signal clk : STD_LOGIC := '0';

    signal freq_select : INTEGER range 10 to 10000
                         := 10;

    signal wave_out : STD_LOGIC_VECTOR(7 downto 0);

    signal wave_value : INTEGER range 0 to 255;

begin

    -- Connect sine waveform generator
    dut: entity work.waveLUT
        port map (
            clk         => clk,
            freq_select => freq_select,
            wave_out    => wave_out
        );

    -- Convert output to integer
    wave_value <= TO_INTEGER(UNSIGNED(wave_out));

    -- Generate 50 MHz clock
    clk <= not clk after 10 ns;

    stimulus_process : process
    begin

        -- Minimum frequency: 10 Hz
        freq_select <= 10;
        wait for 300 ms;

        -- Middle frequency: 1 kHz
        freq_select <= 1000;
        wait for 3 ms;

        -- Maximum frequency: 10 kHz
        freq_select <= 10000;
        wait for 300 us;

        wait;

    end process;

end Behavioral;

