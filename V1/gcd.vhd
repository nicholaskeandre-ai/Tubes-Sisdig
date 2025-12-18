library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity gcd is
    generic (N : integer := 8);
    port (
        A   : in  std_logic_vector(N-1 downto 0);
        B   : in  std_logic_vector(N-1 downto 0);
        Clk : in  std_logic;
        Res : in STD_LOGIC;
        X   : out std_logic_vector(N-1 downto 0)
    );
end gcd;

architecture rtl of gcd is

    signal enA, enB : std_logic;
    signal AgtB, AltB : std_logic;
    signal sel : std_logic;

    -- Correct signals
    signal A_in, B_in : std_logic_vector(N-1 downto 0);  -- mux outputs → register inputs
    signal A_reg, B_reg : std_logic_vector(N-1 downto 0); -- register outputs

    signal AminusB, BminusA : std_logic_vector(N-1 downto 0);

begin

    fsm: entity work.gcd_fsm port map(
        AgtB => AgtB,
        AltB => AltB,
        clock => Clk,
        reset => Res,
        en_RegA => enA,
        en_RegB => enB,
        sel => sel
    );

    muxA: entity work.mux port map(
        choice0 => A,
        choice1 => AminusB,
        sel => sel,
        data => A_in
    );

    muxB: entity work.mux port map(
        choice0 => B,
        choice1 => BminusA,
        sel => sel,
        data => B_in
    );

    regA: entity work.registerA port map(
        A => A_in,
        En => enA,
        Clk => Clk,
        Data => A_reg
    );

    regB: entity work.registerB port map(
        B => B_in,
        En => enB,
        Clk => Clk,
        Data => B_reg
    );

    AsubsB: entity work.substractor port map(
        A => A_reg,
        B => B_reg,
        S => AminusB
    );

    BsubsA: entity work.substractor port map(
        A => B_reg,
        B => A_reg,
        S => BminusA
    );

    comp: entity work.comparator port map(
        A => A_reg,
        B => B_reg,
        AgtB => AgtB,
        AltB => AltB
    );

    X <= A_reg;

end rtl;
