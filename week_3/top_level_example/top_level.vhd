library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Entity declaration
entity top_level is
    Port (
        A1, B1, A2, B2 : in std_logic_vector(7 downto 0); 
        P : out std_logic_vector(15 downto 0)           
    );
end top_level;

-- Architecture
architecture Behavioral of top_level is

    -- Internal signals
    signal Sum1, Sum2 : std_logic_vector(7 downto 0);  -- Outputs of the adders
    signal Product : std_logic_vector(15 downto 0);    -- Output of the multiplier
    
-- Declare components here

begin

    -- Instantiate Adder1


    -- Instantiate Adder2


    -- Instantiate Multiplier


    -- Assign output
    P <= Product;

end Behavioral;
