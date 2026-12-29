-- full_adder.vhd
-- Owner: M1   Name: Mostafa Abdelmonam Abdelrazek
-- Only ieee.std_logic_1164 is allowed (no numeric_std, no +, -, sll, srl).
library ieee;
use ieee.std_logic_1164.all;

entity full_adder is
  port (
    a : in std_logic;
    b : in std_logic;
    cin : in std_logic;
    s : out std_logic;
    cout : out std_logic
  );
end entity full_adder;

architecture structural of full_adder is
begin
    s <= a xor b xor cin;

    cout <= (a and b) or (cin and (a xor b));
end architecture structural;
