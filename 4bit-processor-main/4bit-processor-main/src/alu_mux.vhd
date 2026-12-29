-- alu_mux.vhd
-- Owner: M7   Name: You already know
-- Only ieee.std_logic_1164 is allowed (no numeric_std, no +, -, sll, srl).
library ieee;
use ieee.std_logic_1164.all;

entity alu_mux is
  port (
    sel_arith : in std_logic;
    sel_rotr : in std_logic;
    sel_rotl : in std_logic;
    sel_merge : in std_logic;
    sel_shl : in std_logic;
    s : in std_logic_vector(3 downto 0);
    rotr : in std_logic_vector(3 downto 0);
    rotl : in std_logic_vector(3 downto 0);
    merge : in std_logic_vector(7 downto 0);
    shl : in std_logic_vector(7 downto 0);
    result : out std_logic_vector(7 downto 0)
  );
end entity alu_mux;

architecture structural of alu_mux is
  --Declaring of the padded sources
  signal s_p    : std_logic_vector(7 downto 0);
  signal rotr_p : std_logic_vector(7 downto 0);
  signal rotl_p : std_logic_vector(7 downto 0);

begin

  --Padding the 4-bits sources
  s_p    <= "0000" & s;
  rotr_p <= "0000" & rotr;
  rotl_p <= "0000" & rotl;
  
  --Selection lines are written in this way to have the same width of input
  result <= (s_p and (7 downto 0 => sel_arith)) or
				(rotr_p and (7 downto 0 => sel_rotr)) or
				(rotl_p and (7 downto 0 => sel_rotl)) or
				(merge and (7 downto 0 => sel_merge)) or
				(shl and (7 downto 0 => sel_shl));
				  
end architecture structural;