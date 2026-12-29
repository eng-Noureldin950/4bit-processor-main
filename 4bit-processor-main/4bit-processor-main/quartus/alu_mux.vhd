-- alu_mux.vhd
-- Ahmed Saad Momtaz
-- Function: 8-bit one-hot output multiplexer. Zero-pads 4-bit functional outputs to 8 bits and gates the active source bus onto result using an AND-OR network.

-- library used:
library ieee;
use ieee.std_logic_1164.all;

-- module declaration:
entity alu_mux is
  port (
    sel_arith : in  std_logic;                     -- arithmetic operation select
    sel_rotr  : in  std_logic;                     -- circular shift right select
    sel_rotl  : in  std_logic;                     -- circular shift left select
    sel_merge : in  std_logic;                     -- bus merging select
    sel_shl   : in  std_logic;                     -- concatenated shift left select
    s         : in  std_logic_vector(3 downto 0);  -- 4-bit sum from ripple-carry adder
    rotr      : in  std_logic_vector(3 downto 0);  -- 4-bit circular right-shifted output
    rotl      : in  std_logic_vector(3 downto 0);  -- 4-bit circular left-shifted output
    merge     : in  std_logic_vector(7 downto 0);  -- 8-bit merged bus output
    shl       : in  std_logic_vector(7 downto 0);  -- 8-bit concatenated left-shifted output
    result    : out std_logic_vector(7 downto 0)   -- 8-bit multiplexed ALU output
  );
end entity alu_mux;

-- module behavior
architecture structural of alu_mux is

    -- internal zero-padded 8-bit buses
    signal s_p    : std_logic_vector(7 downto 0);
    signal rotr_p : std_logic_vector(7 downto 0);
    signal rotl_p : std_logic_vector(7 downto 0);

begin

    -- zero-pad 4-bit functional outputs to 8 bits
    s_p    <= "0000" & s;
    rotr_p <= "0000" & rotr;
    rotl_p <= "0000" & rotl;

    -- one-hot AND-OR multiplexer gating the active source onto result (outputs 00000000 when all selects are '0')
    result <= (s_p    and (7 downto 0 => sel_arith)) or
              (rotr_p and (7 downto 0 => sel_rotr))  or
              (rotl_p and (7 downto 0 => sel_rotl))  or
              (merge  and (7 downto 0 => sel_merge)) or
              (shl    and (7 downto 0 => sel_shl));

end architecture structural;
