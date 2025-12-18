library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_gcd is
    -- Entity testbench selalu kosong
end tb_gcd;

architecture behavior of tb_gcd is

    -- 1. Constants
    constant N_VAL      : integer := 8;
    constant CLK_PERIOD : time := 10 ns;

    -- 2. Signals untuk menghubungkan ke UUT (Unit Under Test)
    signal Clk      : std_logic := '0';
    signal Reset    : std_logic := '0';
    signal Start    : std_logic := '0';
    signal A_in     : std_logic_vector(N_VAL-1 downto 0) := (others => '0');
    signal B_in     : std_logic_vector(N_VAL-1 downto 0) := (others => '0');
    signal Result   : std_logic_vector(N_VAL-1 downto 0);
    signal Done     : std_logic;

    -- 3. Component Declaration (Harus sesuai dengan gcd_top.vhd)
    component gcd_top is
        generic (N : integer := 8);
        port (
            Clk      : in  std_logic;
            Reset    : in  std_logic;
            Start    : in  std_logic;
            A_in     : in  std_logic_vector(N-1 downto 0);
            B_in     : in  std_logic_vector(N-1 downto 0);
            Result   : out std_logic_vector(N-1 downto 0);
            Done     : out std_logic
        );
    end component;

begin

    -- 4. Instantiate Unit Under Test (UUT)
    UUT: gcd_top
    generic map (N => N_VAL)
    port map (
        Clk    => Clk,
        Reset  => Reset,
        Start  => Start,
        A_in   => A_in,
        B_in   => B_in,
        Result => Result,
        Done   => Done
    );

    -- 5. Clock Process (Pembangkit Sinyal Detak)
    Clk_process : process
    begin
        Clk <= '0';
        wait for CLK_PERIOD/2;
        Clk <= '1';
        wait for CLK_PERIOD/2;
    end process;

    -- 6. Stimulus Process (Skenario Pengujian)
    stim_proc: process
    begin
        -- ==========================================
        -- FASE 1: Inisialisasi & Reset (CRUCIAL!)
        -- ==========================================
        report "Simulation Start. Melakukan Reset...";
        
        A_in  <= (others => '0');
        B_in  <= (others => '0');
        Start <= '0';
        Reset <= '1';  -- Aktifkan Reset
        
        wait for 20 ns; -- Tahan Reset selama 2 siklus clock
        Reset <= '0';  -- Matikan Reset (Sistem masuk state IDLE)
        
        wait for 10 ns; -- Jeda sebentar sebelum input data

        -- ==========================================
        -- TEST CASE 1: A > B (GCD dari 20 dan 15)
        -- Ekspektasi: 5
        -- ==========================================
        report "Test Case 1: Input 20 dan 15";
        
        A_in  <= std_logic_vector(to_unsigned(20, N_VAL));
        B_in  <= std_logic_vector(to_unsigned(15, N_VAL));
        Start <= '1';  -- Sinyal mulai
        
        wait for CLK_PERIOD; -- Pulse Start selama 1 clock
        Start <= '0';

        -- Tunggu sampai sinyal Done naik jadi '1'
        wait until Done = '1';
        
        -- Cek Hasil Otomatis
        assert to_integer(unsigned(Result)) = 5
            report "FAILURE: Test Case 1 Salah! Harusnya 5." severity error;
            
        if to_integer(unsigned(Result)) = 5 then
            report "SUCCESS: Test Case 1 Benar (Hasil = 5).";
        end if;
        
        wait for 20 ns; -- Jeda antar test case

        -- ==========================================
        -- TEST CASE 2: A < B (GCD dari 48 dan 60)
        -- Ekspektasi: 12
        -- ==========================================
        report "Test Case 2: Input 48 dan 60";
        
        A_in  <= std_logic_vector(to_unsigned(48, N_VAL));
        B_in  <= std_logic_vector(to_unsigned(60, N_VAL));
        Start <= '1';
        
        wait for CLK_PERIOD;
        Start <= '0';

        wait until Done = '1';
        
        assert to_integer(unsigned(Result)) = 12
            report "FAILURE: Test Case 2 Salah! Harusnya 12." severity error;
            
        if to_integer(unsigned(Result)) = 12 then
            report "SUCCESS: Test Case 2 Benar (Hasil = 12).";
        end if;

        wait for 20 ns;

        -- ==========================================
        -- TEST CASE 3: A = B (GCD dari 100 dan 100)
        -- Ekspektasi: 100
        -- ==========================================
        report "Test Case 3: Input 100 dan 100";
        
        A_in  <= std_logic_vector(to_unsigned(100, N_VAL));
        B_in  <= std_logic_vector(to_unsigned(100, N_VAL));
        Start <= '1';
        
        wait for CLK_PERIOD;
        Start <= '0';

        wait until Done = '1';

        assert to_integer(unsigned(Result)) = 100
            report "FAILURE: Test Case 3 Salah! Harusnya 100." severity error;
            
        if to_integer(unsigned(Result)) = 100 then
            report "SUCCESS: Test Case 3 Benar (Hasil = 100).";
        end if;

        -- ==========================================
        -- Selesai
        -- ==========================================
        report "Semua simulasi selesai.";
        wait; -- Menghentikan proses looping
        
    end process;

end behavior;
