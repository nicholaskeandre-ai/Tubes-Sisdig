library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity registerB is
    generic (N : integer := 8);
	port (
        B : in STD_LOGIC_VECTOR(N-1 downto 0);
        En : in STD_LOGIC;
        Clk : in STD_LOGIC;
        Data : out STD_LOGIC_VECTOR(N-1 downto 0)
    );
end registerB;

architecture rtl of registerB is
    signal v_data : STD_LOGIC_VECTOR(N-1 downto 0) := (others => '0'); -- so not U
begin
    process(Clk)
    begin
        if rising_edge(Clk) then
            if En = '1' then
                v_data <= B;
            end if;
        end if;
    end process;

    Data <= v_data;
end rtl;