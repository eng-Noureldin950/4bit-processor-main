-- processor_core.vhd
-- Mohamed Suleiman
-- Function: Top-level 4-bit processor core. Connects the combinational ALU to an 8-bit rising-edge output register to produce synchronous, glitch-free outputs.

-- library used:
library ieee;
use ieee.std_logic_1164.all;

-- module declaration:
entity processor_core is
  port (
    clk        : in  std_logic;                     -- system clock input
    a          : in  std_logic_vector(3 downto 0);  -- first 4-bit input operand
    b          : in  std_logic_vector(3 downto 0);  -- second 4-bit input operand
    opcode     : in  std_logic_vector(3 downto 0);  -- 4-bit instruction opcode
    output_bus : out std_logic_vector(7 downto 0)   -- 8-bit registered processor output bus
  );
end entity processor_core;

-- module behavior
architecture structural of processor_core is

    -- internal combinational ALU result bus
    signal alu_res : std_logic_vector(7 downto 0);

begin

    -- combinational arithmetic and logic unit
    u_alu : entity work.alu
        port map (
            a      => a,
            b      => b,
            opcode => opcode,
            result => alu_res
        );

    -- single rising-edge output register
    process (clk)
    begin
        if rising_edge(clk) then
            output_bus <= alu_res;  -- capture ALU result on rising clock edge
        end if;
    end process;

end architecture structural;
