library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity function_generator is
    Port (
        clk         : in STD_LOGIC;
        freq_select : in INTEGER range 10 to 10000;
        duty_cycle  : in INTEGER range 0 to 100;
        wave_select : in STD_LOGIC;
        wave_out    : out STD_LOGIC_VECTOR(7 downto 0)
    );
end function_generator;

architecture Behavioral of function_generator is

    signal sine_out : STD_LOGIC_VECTOR(7 downto 0);
    signal pwm_out  : STD_LOGIC_VECTOR(7 downto 0);

begin

    -- Sine waveform generator
    sine_gen: entity work.waveLUT
        port map (
            clk         => clk,
            freq_select => freq_select,
            wave_out    => sine_out
        );

    -- PWM waveform generator
    pwm_gen: entity work.pwm_generator
        port map (
            clk         => clk,
            freq_select => freq_select,
            duty_cycle  => duty_cycle,
            wave_out    => pwm_out
        );

    -- Waveform selection multiplexer
    wave_out <= sine_out when wave_select = '0'
                else pwm_out;

end Behavioral;
