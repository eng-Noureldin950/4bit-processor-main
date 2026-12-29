-- rca4.vhd
-- Owner: M2   Name: Ziad Gamal
-- Only ieee.std_logic_1164 is allowed.

library ieee;
use ieee.std_logic_1164.all;

entity rca4 is
    port (
        a : in std_logic_vector(3 downto 0);
        b : in std_logic_vector(3 downto 0);
        cin : in std_logic;
        s : out std_logic_vector(3 downto 0);
        cout : out std_logic
    );
end entity rca4;

architecture structural of rca4 is

    -- Internal carry signals
    signal c : std_logic_vector(4 downto 0);

begin

    c(0) <= cin;

    -- First full adder
    FA0 : entity work.full_adder
        port map (
            a => a(0),
            b => b(0),
            cin => c(0),
            s => s(0),
            cout => c(1)
        );

    -- Second full adder
    FA1 : entity work.full_adder
        port map (
            a => a(1),
            b => b(1),
            cin => c(1),
            s => s(1),
            cout => c(2)
        );

    -- Third full adder
    FA2 : entity work.full_adder
        port map (
            a => a(2),
            b => b(2),
            cin => c(2),
            s => s(2),
            cout => c(3)
        );

    -- Fourth full adder
    FA3 : entity work.full_adder
        port map (
            a => a(3),
            b => b(3),
            cin => c(3),
            s => s(3),
            cout => c(4)
        );

    cout <= c(4);

end architecture structural;