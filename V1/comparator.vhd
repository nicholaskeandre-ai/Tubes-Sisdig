library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity comparator is
    generic (N : integer := 8);
    port (
        A : in STD_LOGIC_VECTOR(N-1 downto 0);
        B : in STD_LOGIC_VECTOR(N-1 downto 0);
        AgtB : out std_logic;
        AltB : out std_logic
    );
end comparator;

architecture behavior of comparator is
begin
    AgtB <= '1' when unsigned(A) > unsigned(B) else '0';
    AltB <= '1' when unsigned(A) < unsigned(B) else '0';
end behavior;
