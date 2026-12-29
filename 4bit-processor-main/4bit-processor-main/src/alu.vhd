-- alu.vhd
-- Owner: M8 name: Ziad Khairy & Sulieman 
-- Purely combinational, purely structural: instantiates the blocks and routes
-- them with internal signals. Only ieee.std_logic_1164 is used.
library ieee;
use ieee.std_logic_1164.all;

entity alu is
  port (
    a      : in  std_logic_vector(3 downto 0);
    b      : in  std_logic_vector(3 downto 0);
    opcode : in  std_logic_vector(3 downto 0);
    result : out std_logic_vector(7 downto 0)
  );
end entity alu;

architecture structural of alu is

  -- Component declarations (must match each block's entity exactly)
  component decoder is
    port (
      opcode    : in  std_logic_vector(3 downto 0);
      sel_add   : out std_logic;
      sel_sub   : out std_logic;
      sel_inc   : out std_logic;
      sel_dec   : out std_logic;
      sel_rotr  : out std_logic;
      sel_rotl  : out std_logic;
      sel_merge : out std_logic;
      sel_shl   : out std_logic
    );
  end component;

  component operand_cond is
    port (
      b       : in  std_logic_vector(3 downto 0);
      sel_add : in  std_logic;
      sel_sub : in  std_logic;
      sel_inc : in  std_logic;
      sel_dec : in  std_logic;
      y       : out std_logic_vector(3 downto 0);
      cin     : out std_logic
    );
  end component;

  component rca4 is
    port (
      a    : in  std_logic_vector(3 downto 0);
      b    : in  std_logic_vector(3 downto 0);
      cin  : in  std_logic;
      s    : out std_logic_vector(3 downto 0);
      cout : out std_logic
    );
  end component;

  component rot_right4 is
    port (
      b : in  std_logic_vector(3 downto 0);
      y : out std_logic_vector(3 downto 0)
    );
  end component;

  component rot_left4 is
    port (
      b : in  std_logic_vector(3 downto 0);
      y : out std_logic_vector(3 downto 0)
    );
  end component;

  component merge8 is
    port (
      a : in  std_logic_vector(3 downto 0);
      b : in  std_logic_vector(3 downto 0);
      y : out std_logic_vector(7 downto 0)
    );
  end component;

  component shl8 is
    port (
      a : in  std_logic_vector(3 downto 0);
      b : in  std_logic_vector(3 downto 0);
      y : out std_logic_vector(7 downto 0)
    );
  end component;

  component alu_mux is
    port (
      sel_arith : in  std_logic;
      sel_rotr  : in  std_logic;
      sel_rotl  : in  std_logic;
      sel_merge : in  std_logic;
      sel_shl   : in  std_logic;
      s         : in  std_logic_vector(3 downto 0);
      rotr      : in  std_logic_vector(3 downto 0);
      rotl      : in  std_logic_vector(3 downto 0);
      merge     : in  std_logic_vector(7 downto 0);
      shl       : in  std_logic_vector(7 downto 0);
      result    : out std_logic_vector(7 downto 0)
    );
  end component;

  -- Internal intermediate signals (routing)
  signal sel_add, sel_sub, sel_inc, sel_dec : std_logic;
  signal sel_rotr, sel_rotl, sel_merge, sel_shl : std_logic;
  signal sel_arith : std_logic;                       -- OR of the 4 arithmetic selects
  signal y_cond    : std_logic_vector(3 downto 0);    -- conditioned 2nd operand
  signal cin_cond  : std_logic;                       -- conditioned carry-in
  signal sum_s     : std_logic_vector(3 downto 0);    -- adder result
  signal rotr_s    : std_logic_vector(3 downto 0);
  signal rotl_s    : std_logic_vector(3 downto 0);
  signal merge_s   : std_logic_vector(7 downto 0);
  signal shl_s     : std_logic_vector(7 downto 0);

begin

  u_decoder : decoder
    port map (
      opcode    => opcode,
      sel_add   => sel_add,
      sel_sub   => sel_sub,
      sel_inc   => sel_inc,
      sel_dec   => sel_dec,
      sel_rotr  => sel_rotr,
      sel_rotl  => sel_rotl,
      sel_merge => sel_merge,
      sel_shl   => sel_shl
    );

  u_operand_cond : operand_cond
    port map (
      b       => b,
      sel_add => sel_add,
      sel_sub => sel_sub,
      sel_inc => sel_inc,
      sel_dec => sel_dec,
      y       => y_cond,
      cin     => cin_cond
    );

  -- Shared adder: A + y_cond + cin_cond. Final carry-out is discarded.
  u_rca4 : rca4
    port map (
      a    => a,
      b    => y_cond,
      cin  => cin_cond,
      s    => sum_s,
      cout => open
    );

  u_rot_right4 : rot_right4
    port map (
      b => b,
      y => rotr_s
    );

  u_rot_left4 : rot_left4
    port map (
      b => b,
      y => rotl_s
    );

  u_merge8 : merge8
    port map (
      a => a,
      b => b,
      y => merge_s
    );

  u_shl8 : shl8
    port map (
      a => a,
      b => b,
      y => shl_s
    );

  -- One select for "take the adder result"
  sel_arith <= sel_add or sel_sub or sel_inc or sel_dec;

  u_alu_mux : alu_mux
    port map (
      sel_arith => sel_arith,
      sel_rotr  => sel_rotr,
      sel_rotl  => sel_rotl,
      sel_merge => sel_merge,
      sel_shl   => sel_shl,
      s         => sum_s,
      rotr      => rotr_s,
      rotl      => rotl_s,
      merge     => merge_s,
      shl       => shl_s,
      result    => result
    );

end architecture structural;
