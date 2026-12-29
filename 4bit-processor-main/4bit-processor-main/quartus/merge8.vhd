-- merge8.vhd
-- Yusuf Abozhw
-- Function: 8-bit bus merger. Concatenates two 4-bit input operands a and b into a single 8-bit output vector.

-- library used:
library ieee;
use ieee.std_logic_1164.all;

-- module declaration:
entity merge8 is
  port (
    a : in  std_logic_vector(3 downto 0);  -- first 4-bit input operand (upper nibble)
    b : in  std_logic_vector(3 downto 0);  -- second 4-bit input operand (lower nibble)
    y : out std_logic_vector(7 downto 0)   -- 8-bit concatenated output bus
  );
end entity merge8;

-- module behavior
architecture structural of merge8 is
begin

    -- concatenate operand a (bits 7..4) and operand b (bits 3..0) into an 8-bit output
    y <= a & b;  -- a forms the upper nibble and b forms the lower nibble

end architecture structural;
