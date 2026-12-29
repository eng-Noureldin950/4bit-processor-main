-- full_adder.vhd
-- Mostafa Abdelmonam Abdelrazek
-- Function: 1-bit full adder. Adds a, b and cin and produces a sum bit and a carry-out.

-- library used:
library ieee;
use ieee.std_logic_1164.all;

-- module declaration:
entity full_adder is
  port (
    a    : in  std_logic;  -- first operand bit
    b    : in  std_logic;  -- second operand bit
    cin  : in  std_logic;  -- carry in from the previous stage
    s    : out std_logic;  -- sum bit
    cout : out std_logic   -- carry out to the next stage
  );
end entity full_adder;

-- module behavior
architecture structural of full_adder is
begin
    s <= a xor b xor cin;                      -- sum of the 3 bits (a,b,cin)

    cout <= (a and b) or (cin and (a xor b));  -- carry out of the 3 bits (a,b,cin)
end architecture structural;
