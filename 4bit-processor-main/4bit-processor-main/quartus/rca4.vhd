-- rca4.vhd
-- Ziad Gamal
-- Function: 4-bit ripple-carry adder. Adds a, b and cin using four chained full adders and produces a 4-bit sum and a carry-out.

-- library used:
library ieee;
use ieee.std_logic_1164.all;

-- module declaration:
entity rca4 is
  port (
    a    : in  std_logic_vector(3 downto 0);  -- first 4-bit operand
    b    : in  std_logic_vector(3 downto 0);  -- second 4-bit operand
    cin  : in  std_logic;                     -- carry in to the first stage
    s    : out std_logic_vector(3 downto 0);  -- 4-bit sum
    cout : out std_logic                      -- carry out of the last stage
  );
end entity rca4;

-- module behavior
architecture structural of rca4 is

    -- internal carry signals
    signal c : std_logic_vector(4 downto 0);

begin

    c(0) <= cin;  -- carry in feeds the first stage

    -- first full adder
    FA0 : entity work.full_adder
        port map (
            a    => a(0),
            b    => b(0),
            cin  => c(0),
            s    => s(0),
            cout => c(1)
        );

    -- second full adder
    FA1 : entity work.full_adder
        port map (
            a    => a(1),
            b    => b(1),
            cin  => c(1),
            s    => s(1),
            cout => c(2)
        );

    -- third full adder
    FA2 : entity work.full_adder
        port map (
            a    => a(2),
            b    => b(2),
            cin  => c(2),
            s    => s(2),
            cout => c(3)
        );

    -- fourth full adder
    FA3 : entity work.full_adder
        port map (
            a    => a(3),
            b    => b(3),
            cin  => c(3),
            s    => s(3),
            cout => c(4)
        );

    cout <= c(4);  -- carry out comes from the last stage

end architecture structural;
