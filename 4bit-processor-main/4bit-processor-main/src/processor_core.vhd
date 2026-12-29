-- processor_core.vhd
-- Owner: M8 name : Ziad Khairy & Suleiman
-- Top level: the combinational ALU followed by the single output register.
-- The output changes only on the rising edge of clk.
library ieee;
use ieee.std_logic_1164.all;

entity processor_core is
  port (
    clk        : in  std_logic;
    a          : in  std_logic_vector(3 downto 0);
    b          : in  std_logic_vector(3 downto 0);
    opcode     : in  std_logic_vector(3 downto 0);
    output_bus : out std_logic_vector(7 downto 0)
  );
end entity processor_core;

architecture structural of processor_core is

  component alu is
    port (
      a      : in  std_logic_vector(3 downto 0);
      b      : in  std_logic_vector(3 downto 0);
      opcode : in  std_logic_vector(3 downto 0);
      result : out std_logic_vector(7 downto 0)
    );
  end component;

  signal alu_result : std_logic_vector(7 downto 0);

begin

  u_alu : alu
    port map (
      a      => a,
      b      => b,
      opcode => opcode,
      result => alu_result
    );

  -- Synchronous output register (the only sequential element)
  process (clk)
  begin
    if rising_edge(clk) then
      output_bus <= alu_result;
    end if;
  end process;

end architecture structural;
