-- operand_cond.vhd
-- Saad Mohamed Saad
-- Function: 4-bit operand conditioning unit. Gates operand b and generates cin based on arithmetic select signals (add, sub, inc, dec) to reuse a single ripple-carry adder.

-- library used:
library ieee;
use ieee.std_logic_1164.all;

-- module declaration:
entity operand_cond is
  port (
    b       : in  std_logic_vector(3 downto 0);  -- 4-bit input operand
    sel_add : in  std_logic;                     -- addition select (passes b)
    sel_sub : in  std_logic;                     -- subtraction select (inverts b)
    sel_inc : in  std_logic;                     -- increment select (outputs 0000)
    sel_dec : in  std_logic;                     -- decrement select (outputs 1111)
    y       : out std_logic_vector(3 downto 0);  -- conditioned 4-bit output operand
    cin     : out std_logic                      -- carry in to the ripple-carry adder
  );
end entity operand_cond;

-- module behavior
architecture gate_level of operand_cond is
begin

    -- first bit conditioning
    y(0) <= (b(0) and sel_add) or ((not b(0)) and sel_sub) or sel_dec;

    -- second bit conditioning
    y(1) <= (b(1) and sel_add) or ((not b(1)) and sel_sub) or sel_dec;

    -- third bit conditioning
    y(2) <= (b(2) and sel_add) or ((not b(2)) and sel_sub) or sel_dec;

    -- fourth bit conditioning
    y(3) <= (b(3) and sel_add) or ((not b(3)) and sel_sub) or sel_dec;

    cin <= sel_sub or sel_inc;  -- carry-in is asserted for subtraction (+1 in 2's complement) and increment (+1)

end architecture gate_level;
