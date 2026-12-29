-- rot_right4.vhd
-- Owner: M4   Name: Yousef Abdelatif Ahmed
-- Only ieee.std_logic_1164 is allowed (no numeric_std, no +, -, sll, srl).
library ieee;
use ieee.std_logic_1164.all;

entity rot_right4 is
  port (
    b : in std_logic_vector(3 downto 0);
    y : out std_logic_vector(3 downto 0)
  );
end entity rot_right4;

architecture structural of rot_right4 is
begin
  -- Circular shift right by one: bit 0 wraps around to bit 3.
  -- Output (MSB first) is B0 B3 B2 B1.
  y <= b(0) & b(3 downto 1);
end architecture structural;
