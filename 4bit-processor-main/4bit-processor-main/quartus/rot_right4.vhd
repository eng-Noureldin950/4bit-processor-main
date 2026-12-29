-- rot_right4.vhd
-- Yousef Abdelatif Ahmed
-- Function: 4-bit circular right shifter. Rotates operand b right by one bit position with wrap-around from LSB to MSB.

-- library used:
library ieee;
use ieee.std_logic_1164.all;

-- module declaration:
entity rot_right4 is
  port (
    b : in  std_logic_vector(3 downto 0);  -- 4-bit input operand
    y : out std_logic_vector(3 downto 0)   -- 4-bit circularly right-shifted output
  );
end entity rot_right4;

-- module behavior
architecture structural of rot_right4 is
begin

    -- circular shift right by one bit (output MSB to LSB is B0 B3 B2 B1)
    y <= b(0) & b(3 downto 1);  -- bit 0 wraps around to bit 3

end architecture structural;
