-- operand_cond.vhd
-- Owner: M3   Name: Saad Mohammed
-- Only ieee.std_logic_1164 is allowed (no numeric_std, no +, -, sll, srl).
library ieee;
use ieee.std_logic_1164.all;

entity operand_cond is
  port (
    b : in std_logic_vector(3 downto 0);
    sel_add : in std_logic;
    sel_sub : in std_logic;
    sel_inc : in std_logic;
    sel_dec : in std_logic;
    y : out std_logic_vector(3 downto 0);
    cin : out std_logic
  );
end entity operand_cond;

architecture structural of operand_cond is
begin
      -- Condition each bit of operand B for Add, Sub, Inc, or Dec
    y(0) <= (b(0) and sel_add) or ((not b(0)) and sel_sub) or sel_dec;
    y(1) <= (b(1) and sel_add) or ((not b(1)) and sel_sub) or sel_dec;
    y(2) <= (b(2) and sel_add) or ((not b(2)) and sel_sub) or sel_dec;
    y(3) <= (b(3) and sel_add) or ((not b(3)) and sel_sub) or sel_dec;

    -- Carry-in is '1' for Subtraction (+1 in 2's complement) and Increment (+1)
    cin  <= sel_sub or sel_inc;
end architecture structural;
