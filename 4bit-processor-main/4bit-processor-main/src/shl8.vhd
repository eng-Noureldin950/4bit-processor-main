-- shl8.vhd
-- Owner: M5   Name: ________
-- Only ieee.std_logic_1164 is allowed (no numeric_std, no +, -, sll, srl).
library ieee;
use ieee.std_logic_1164.all;

entity shl8 is
  port (
    a : in std_logic_vector(3 downto 0);
    b : in std_logic_vector(3 downto 0);
    y : out std_logic_vector(7 downto 0)
  );
end entity shl8;

architecture structural of shl8 is
begin
-- Concatenate A and B, then shift left once
    y <= a(2 downto 0) & b & '0';
end architecture structural;
