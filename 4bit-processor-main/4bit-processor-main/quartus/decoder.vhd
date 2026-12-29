-- decoder.vhd
-- Nour Eldin Mohamed Abdelaziz
-- Function: 4-bit instruction opcode decoder. Decodes the 4-bit opcode into eight mutually exclusive one-hot control signals, keeping all selects low for Clear Bus (0111) and unused opcodes.

-- library used:
library ieee;
use ieee.std_logic_1164.all;

-- module declaration:
entity decoder is
  port (
    opcode    : in  std_logic_vector(3 downto 0);  -- 4-bit instruction opcode
    sel_add   : out std_logic;                     -- addition select (0000)
    sel_sub   : out std_logic;                     -- subtraction select (0001)
    sel_inc   : out std_logic;                     -- increment select (0010)
    sel_dec   : out std_logic;                     -- decrement select (0011)
    sel_rotr  : out std_logic;                     -- circular shift right select (0100)
    sel_rotl  : out std_logic;                     -- circular shift left select (0101)
    sel_merge : out std_logic;                     -- bus merging select (0110)
    sel_shl   : out std_logic                      -- concatenated shift left select (1000)
  );
end entity decoder;

-- module behavior
architecture structural of decoder is
begin

    -- combinational opcode decoding process
    process (opcode)
    begin
        -- default all select lines to '0' to prevent inferred latches
        sel_add   <= '0';
        sel_sub   <= '0';
        sel_inc   <= '0';
        sel_dec   <= '0';
        sel_rotr  <= '0';
        sel_rotl  <= '0';
        sel_merge <= '0';
        sel_shl   <= '0';

        -- assert the single control line corresponding to the active opcode
        case opcode is
            when "0000" => sel_add   <= '1';  -- addition
            when "0001" => sel_sub   <= '1';  -- subtraction
            when "0010" => sel_inc   <= '1';  -- increment A
            when "0011" => sel_dec   <= '1';  -- decrement A
            when "0100" => sel_rotr  <= '1';  -- circular shift right B
            when "0101" => sel_rotl  <= '1';  -- circular shift left B
            when "0110" => sel_merge <= '1';  -- bus merging (A & B)
            when "0111" => null;              -- clear bus (all selects remain '0')
            when "1000" => sel_shl   <= '1';  -- concatenated shift left
            when others => null;              -- unused opcodes (1001 to 1111) default to clear
        end case;
    end process;

end architecture structural;
