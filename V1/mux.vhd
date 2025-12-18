library ieee;
use ieee.std_logic_1164.all;

entity mux is
    generic (N : integer := 8);
    port(
        choice0 : in std_logic_vector(N-1 downto 0);
        choice1 : in std_logic_vector(N-1 downto 0);
        sel     : in std_logic;
        data    : out std_logic_vector(N-1 downto 0)
    );
end entity;

architecture rtl of mux is
begin
    data <= choice0 when sel = '0' else choice1;
end rtl;
