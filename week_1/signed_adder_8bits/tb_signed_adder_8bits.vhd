library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use IEEE.MATH_REAL.ALL;

entity tb_signed_adder_8bits is
end tb_signed_adder_8bits;

architecture sim of tb_signed_adder_8bits is

    signal in1, in2 : std_logic_vector(7 downto 0);
    signal output   : std_logic_vector(8 downto 0);

begin

    -- Instantiate DUT
    DUT: entity work.signed_adder_8bits
        port map (
            in1    => in1,
            in2    => in2,
            output => output
        );

    -- Random stimulus and checking
    stimulus: process

        variable seed1, seed2 : positive := 1;
        variable r : real;
        variable rand1, rand2 : integer;
        variable expected : integer;

    begin

        for i in 1 to 100 loop

            -- Generate random signed values (-128 to +127)
            uniform(seed1, seed2, r);
            rand1 := integer(r * 256.0) - 128;

            uniform(seed1, seed2, r);
            rand2 := integer(r * 256.0) - 128;

            -- Apply inputs
            in1 <= std_logic_vector(to_signed(rand1, 8));
            in2 <= std_logic_vector(to_signed(rand2, 8));

            wait for 10 ns;

            -- Calculate expected result
            expected := rand1 + rand2;

            -- Check DUT output
            assert signed(output) = to_signed(expected, 9)
                report "ERROR: Incorrect addition!"
                severity error;

        end loop;

        report "All 100 tests completed!" severity note;

        wait;

    end process;

end sim;
