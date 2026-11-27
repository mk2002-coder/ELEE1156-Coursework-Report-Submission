library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use IEEE.MATH_REAL.ALL;

entity waveLUT is
    Port (
        clk         : in STD_LOGIC;
        freq_select : in INTEGER range 10 to 10000;
        wave_out    : out STD_LOGIC_VECTOR(7 downto 0)
                      := "10000000"
    );
end waveLUT;

architecture Behavioral of waveLUT is

    constant CLOCK_FREQ : INTEGER := 50000000;
    constant SAMPLES    : INTEGER := 256;

    -- 8-bit sine lookup table
    type wave_array is array (0 to 255)
        of INTEGER range 0 to 255;

    -- Generate sine lookup table
    function create_sine_table return wave_array is
        variable table : wave_array;
    begin
        for i in 0 to 255 loop

            table(i) := INTEGER(
                127.5 + 127.5 *
                sin(2.0 * MATH_PI * REAL(i) / 256.0)
            );

        end loop;

        return table;
    end function;

    constant wave : wave_array := create_sine_table;

    -- Phase accumulator
    signal phase : INTEGER range 0 to CLOCK_FREQ-1 := 0;

    signal index : INTEGER range 0 to 255 := 0;

begin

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

    -- Convert phase into lookup table address
     index <= (phase / (CLOCK_FREQ / SAMPLES)) mod SAMPLES;

    -- Convert lookup table value into 8-bit output
    wave_out <= STD_LOGIC_VECTOR(
        TO_UNSIGNED(wave(index), 8)
    );

end Behavioral;

