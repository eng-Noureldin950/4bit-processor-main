-- rot_left4.vhd
-- Owner: M4   Name: Yousef Abdelatif Ahmed
-- Only ieee.std_logic_1164 is allowed (no numeric_std, no +, -, sll, srl).
library ieee;
use ieee.std_logic_1164.all;

entity rot_left4 is
  port (
    b : in std_logic_vector(3 downto 0);
    y : out std_logic_vector(3 downto 0)
  );
end entity rot_left4;

architecture structural of rot_left4 is
begin
  -- Circular shift left by one: bit 3 wraps around to bit 0.
  -- Output (MSB first) is B2 B1 B0 B3.
  y <= b(2 downto 0) & b(3);
end architecture structural;
