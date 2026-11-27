library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity pwm_generator is
    Port (
        clk         : in STD_LOGIC;
        freq_select : in INTEGER range 10 to 10000;
        duty_cycle  : in INTEGER range 0 to 100;
        wave_out    : out STD_LOGIC_VECTOR(7 downto 0)
    );
end pwm_generator;

architecture Behavioral of pwm_generator is

    constant CLOCK_FREQ : INTEGER := 50000000;

    signal phase : INTEGER range 0 to CLOCK_FREQ-1 := 0;

    signal threshold : INTEGER range 0 to CLOCK_FREQ;

begin

    -- Calculate duty cycle threshold
    threshold <= (CLOCK_FREQ / 100) * duty_cycle;

    -- Phase accumulator for frequency control
    process(clk)
        variable next_phase : INTEGER;
    begin

        if rising_edge(clk) then

            next_phase := phase + freq_select;

            if next_phase >= CLOCK_FREQ then
                phase <= next_phase - CLOCK_FREQ;
            else
                phase <= next_phase;
            end if;

        end if;

    end process;

    -- Generate PWM output
    wave_out <= "11111111" when phase < threshold
                else "00000000";

end Behavioral;
