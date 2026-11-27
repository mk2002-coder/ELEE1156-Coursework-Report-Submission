library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity function_generator_top_tb is
end function_generator_top_tb;

architecture Behavioral of function_generator_top_tb is

    signal CLOCK_50 : STD_LOGIC := '0';

    signal SW : STD_LOGIC_VECTOR(9 downto 0)
                := (others => '0');

    signal KEY : STD_LOGIC_VECTOR(3 downto 0)
                 := (others => '1');

    signal LEDR : STD_LOGIC_VECTOR(9 downto 0);

    signal DAC_OUT : STD_LOGIC_VECTOR(7 downto 0);

    signal HEX0 : STD_LOGIC_VECTOR(6 downto 0);
    signal HEX1 : STD_LOGIC_VECTOR(6 downto 0);
    signal HEX2 : STD_LOGIC_VECTOR(6 downto 0);
    signal HEX3 : STD_LOGIC_VECTOR(6 downto 0);
    signal HEX4 : STD_LOGIC_VECTOR(6 downto 0);
    signal HEX5 : STD_LOGIC_VECTOR(6 downto 0);

    signal wave_value : INTEGER range 0 to 255;

begin

    dut: entity work.function_generator_top
        port map (
            CLOCK_50 => CLOCK_50,
            SW       => SW,
            KEY      => KEY,
            LEDR     => LEDR,
            DAC_OUT  => DAC_OUT,
            HEX0     => HEX0,
            HEX1     => HEX1,
            HEX2     => HEX2,
            HEX3     => HEX3,
            HEX4     => HEX4,
            HEX5     => HEX5
        );

    wave_value <= TO_INTEGER(UNSIGNED(DAC_OUT));

    -- Generate 50 MHz clock
    CLOCK_50 <= not CLOCK_50 after 10 ns;

    stimulus_process : process
    begin

        -- Initial frequency: 1000 Hz
        SW(0) <= '0';
        wait for 3 ms;

        -- Increase frequency to 1010 Hz
        KEY(0) <= '0';
        wait for 100 ns;
        KEY(0) <= '1';
        wait for 3 ms;

        -- Increase frequency to 1020 Hz
        KEY(0) <= '0';
        wait for 100 ns;
        KEY(0) <= '1';
        wait for 3 ms;

        -- Decrease frequency to 1010 Hz
        KEY(1) <= '0';
        wait for 100 ns;
        KEY(1) <= '1';
        wait for 3 ms;

        -- Select PWM
        SW(0) <= '1';
        wait for 3 ms;

        -- Increase duty cycle
        KEY(2) <= '0';
        wait for 100 ns;
        KEY(2) <= '1';
        wait for 3 ms;

        -- Return to sine
        SW(0) <= '0';
        wait for 3 ms;

        wait;

    end process;

end Behavioral;

