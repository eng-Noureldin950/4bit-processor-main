-- alu.vhd
-- Ziad Khairy
-- Function: 4-bit Arithmetic and Logic Unit (ALU)
-- library used:
library ieee;
use ieee.std_logic_1164.all;

-- module declaration:
entity alu is
  port (
    a      : in  std_logic_vector(3 downto 0);  -- first 4-bit input operand
    b      : in  std_logic_vector(3 downto 0);  -- second 4-bit input operand
    opcode : in  std_logic_vector(3 downto 0);  -- 4-bit instruction opcode
    result : out std_logic_vector(7 downto 0)   -- 8-bit ALU output result
  );
end entity alu;

-- module behavior
architecture structural of alu is

    -- internal decoder select signals
    signal sel_add   : std_logic;
    signal sel_sub   : std_logic;
    signal sel_inc   : std_logic;
    signal sel_dec   : std_logic;
    signal sel_rotr  : std_logic;
    signal sel_rotl  : std_logic;
    signal sel_merge : std_logic;
    signal sel_shl   : std_logic;
    signal sel_arith : std_logic;

    -- internal arithmetic path signals
    signal y_cond   : std_logic_vector(3 downto 0);
    signal cin_sig  : std_logic;
    signal sum_out  : std_logic_vector(3 downto 0);
    signal cout_sig : std_logic;

    -- internal logic and shift output buses
    signal rotr_out  : std_logic_vector(3 downto 0);
    signal rotl_out  : std_logic_vector(3 downto 0);
    signal merge_out : std_logic_vector(7 downto 0);
    signal shl_out   : std_logic_vector(7 downto 0);

begin

    -- assert arithmetic select when any arithmetic operation is active
    sel_arith <= sel_add or sel_sub or sel_inc or sel_dec;

    -- instruction opcode decoder
    u_decoder : entity work.decoder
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

    -- operand conditioning unit
    u_operand_cond : entity work.operand_cond
        port map (
            b       => b,
            sel_add => sel_add,
            sel_sub => sel_sub,
            sel_inc => sel_inc,
            sel_dec => sel_dec,
            y       => y_cond,
            cin     => cin_sig
        );

    -- 4-bit ripple-carry adder
    u_rca4 : entity work.rca4
        port map (
            a    => a,
            b    => y_cond,
            cin  => cin_sig,
            s    => sum_out,
            cout => cout_sig
        );

    -- 4-bit circular right shifter
    u_rotr : entity work.rot_right4
        port map (
            b => b,
            y => rotr_out
        );

    -- 4-bit circular left shifter
    u_rotl : entity work.rot_left4
        port map (
            b => b,
            y => rotl_out
        );

    -- 8-bit bus merger
    u_merge : entity work.merge8
        port map (
            a => a,
            b => b,
            y => merge_out
        );

    -- 8-bit concatenated left shifter
    u_shl : entity work.shl8
        port map (
            a => a,
            b => b,
            y => shl_out
        );

    -- one-hot output multiplexer
    u_mux : entity work.alu_mux
        port map (
            sel_arith => sel_arith,
            sel_rotr  => sel_rotr,
            sel_rotl  => sel_rotl,
            sel_merge => sel_merge,
            sel_shl   => sel_shl,
            s         => sum_out,
            rotr      => rotr_out,
            rotl      => rotl_out,
            merge     => merge_out,
            shl       => shl_out,
            result    => result
        );

end architecture structural;
