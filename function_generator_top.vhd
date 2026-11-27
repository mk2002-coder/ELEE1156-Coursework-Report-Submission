library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity function_generator_top is
    Port (
        CLOCK_50 : in STD_LOGIC;
        SW       : in STD_LOGIC_VECTOR(9 downto 0);
        KEY      : in STD_LOGIC_VECTOR(3 downto 0);
        LEDR     : out STD_LOGIC_VECTOR(9 downto 0);
        DAC_OUT  : out STD_LOGIC_VECTOR(7 downto 0);

        HEX0     : out STD_LOGIC_VECTOR(6 downto 0);
        HEX1     : out STD_LOGIC_VECTOR(6 downto 0);
        HEX2     : out STD_LOGIC_VECTOR(6 downto 0);
        HEX3     : out STD_LOGIC_VECTOR(6 downto 0);
        HEX4     : out STD_LOGIC_VECTOR(6 downto 0);
        HEX5     : out STD_LOGIC_VECTOR(6 downto 0)
    );
end function_generator_top;

architecture Behavioral of function_generator_top is

    signal freq_select : INTEGER range 10 to 10000
                         := 1000;

    signal duty_cycle : INTEGER range 0 to 100
                        := 50;

    signal wave_select : STD_LOGIC;

    signal wave_out : STD_LOGIC_VECTOR(7 downto 0);

    signal key_sync1 : STD_LOGIC_VECTOR(3 downto 0)
                       := "1111";

    signal key_sync2 : STD_LOGIC_VECTOR(3 downto 0)
                       := "1111";

    signal key_prev : STD_LOGIC_VECTOR(3 downto 0)
                      := "1111";

    -- Decimal frequency digits
    signal digit0 : INTEGER range 0 to 9;
    signal digit1 : INTEGER range 0 to 9;
    signal digit2 : INTEGER range 0 to 9;
    signal digit3 : INTEGER range 0 to 9;
    signal digit4 : INTEGER range 0 to 9;

begin

    -- Waveform selection
    wave_select <= SW(0);

    -- Synchronise push buttons
    process(CLOCK_50)
    begin
        if rising_edge(CLOCK_50) then
            key_sync1 <= KEY;
            key_sync2 <= key_sync1;
            key_prev  <= key_sync2;
        end if;
    end process;

    -- Frequency and duty cycle controls
    process(CLOCK_50)
    begin
        if rising_edge(CLOCK_50) then

            -- Increase frequency
            if key_prev(0) = '1' and
               key_sync2(0) = '0' then

                if freq_select <= 9990 then
                    freq_select <= freq_select + 10;
                end if;

            -- Decrease frequency
            elsif key_prev(1) = '1' and
                  key_sync2(1) = '0' then

                if freq_select >= 20 then
                    freq_select <= freq_select - 10;
                end if;

            end if;

            -- Increase duty cycle
            if key_prev(2) = '1' and
               key_sync2(2) = '0' then

                if duty_cycle <= 95 then
                    duty_cycle <= duty_cycle + 5;
                end if;

            -- Decrease duty cycle
            elsif key_prev(3) = '1' and
                  key_sync2(3) = '0' then

                if duty_cycle >= 5 then
                    duty_cycle <= duty_cycle - 5;
                end if;

            end if;

        end if;
    end process;

    -- Connect function generator
    generator_inst: entity work.function_generator
        port map (
            clk         => CLOCK_50,
            freq_select => freq_select,
            duty_cycle  => duty_cycle,
            wave_select => wave_select,
            wave_out    => wave_out
        );

    -- DAC output
    DAC_OUT <= wave_out;

    -- LED indicators
    LEDR(0) <= wave_select;
    LEDR(1) <= '0';
    LEDR(9 downto 2) <= wave_out;

    -- Separate frequency into decimal digits
    digit0 <= freq_select mod 10;

    digit1 <= (freq_select / 10) mod 10;

    digit2 <= (freq_select / 100) mod 10;

    digit3 <= (freq_select / 1000) mod 10;

    digit4 <= (freq_select / 10000) mod 10;

    -- Connect seven-segment decoders
    display0: entity work.seven_segment
        port map (digit => digit0, HEX => HEX0);

    display1: entity work.seven_segment
        port map (digit => digit1, HEX => HEX1);

    display2: entity work.seven_segment
        port map (digit => digit2, HEX => HEX2);

    display3: entity work.seven_segment
        port map (digit => digit3, HEX => HEX3);

    display4: entity work.seven_segment
        port map (digit => digit4, HEX => HEX4);

    -- Display S for sine and P for PWM
    HEX5 <= "0010010" when wave_select = '0'
            else "0001100";

end Behavioral;

