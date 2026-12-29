-- merge8.vhd
-- Owner: M5   Name: ________
-- Only ieee.std_logic_1164 is allowed (no numeric_std, no +, -, sll, srl).
library ieee;
use ieee.std_logic_1164.all;

entity merge8 is
  port (
    a : in std_logic_vector(3 downto 0);
    b : in std_logic_vector(3 downto 0);
    y : out std_logic_vector(7 downto 0)
  );
end entity merge8;

architecture structural of merge8 is
begin
-- Concatenate A and B into an 8-bit output
   y <= a & b;

end architecture structural;
