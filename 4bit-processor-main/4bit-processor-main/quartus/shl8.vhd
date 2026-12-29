-- shl8.vhd
-- Yusuf Abozhw
-- Function: 8-bit concatenated left shifter. Concatenates operands a and b into an 8-bit bus and shifts left by one bit with zero-fill at the LSB.

-- library used:
library ieee;
use ieee.std_logic_1164.all;

-- module declaration:
entity shl8 is
  port (
    a : in  std_logic_vector(3 downto 0);  -- first 4-bit input operand (upper nibble before shift)
    b : in  std_logic_vector(3 downto 0);  -- second 4-bit input operand (lower nibble before shift)
    y : out std_logic_vector(7 downto 0)   -- 8-bit concatenated and left-shifted output bus
  );
end entity shl8;

-- module behavior
architecture structural of shl8 is
begin

    -- concatenate a and b and shift left by one bit (output MSB to LSB is A2 A1 A0 B3 B2 B1 B0 0)
    y <= a(2 downto 0) & b & '0';  -- discards a(3) and fills the vacated LSB with '0'

end architecture structural;
