-- rot_left4.vhd
-- Yousef Abdelatif Ahmed
-- Function: 4-bit circular left shifter. Rotates operand b left by one bit position with wrap-around from MSB to LSB.

-- library used:
library ieee;
use ieee.std_logic_1164.all;

-- module declaration:
entity rot_left4 is
  port (
    b : in  std_logic_vector(3 downto 0);  -- 4-bit input operand
    y : out std_logic_vector(3 downto 0)   -- 4-bit circularly left-shifted output
  );
end entity rot_left4;

-- module behavior
architecture structural of rot_left4 is
begin

    -- circular shift left by one bit (output MSB to LSB is B2 B1 B0 B3)
    y <= b(2 downto 0) & b(3);  -- bit 3 wraps around to bit 0

end architecture structural;
