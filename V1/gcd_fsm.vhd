library ieee;
use ieee.std_logic_1164.all;

entity gcd_fsm is 
    port (
        AgtB   : in std_logic;
        AltB   : in std_logic;
        clock  : in std_logic;
        reset : in STD_LOGIC;
        en_RegA : out std_logic;
        en_RegB : out std_logic;
        sel     : out std_logic
    );
end gcd_fsm;

architecture behavior of gcd_fsm is
    type state_type is (load, start, gt, lt, finish);
    signal current_state, next_state : state_type;
begin

    -- State register
    process(clock, reset)
    begin
        if reset = '1' then
            current_state <= load;
        elsif rising_edge(clock) then
            current_state <= next_state;
        end if;
    end process;

    -- Next state logic
    process(current_state, AgtB, AltB)
    begin
        next_state <= load;

        case current_state is
            when load =>
                next_state <= start;

            when start | gt | lt =>
                if AgtB = '1' then
                    next_state <= gt;
                elsif AltB = '1' then
                    next_state <= lt;
                else
                    next_state <= finish;
                end if;

            when finish =>
                next_state <= finish;

            when others =>
                next_state <= load;
        end case;
    end process;

    -- Output logic
    process(current_state)
    begin
        en_RegA <= '0';
        en_RegB <= '0';
        sel <= '0';  -- default = load inputs

        case current_state is
            when load =>
                sel <= '0';
                en_RegA <= '1';
                en_RegB <= '1';

            when start =>
                sel <= '0';   -- select original A,B

            when gt =>
                en_RegA <= '1';
                sel <= '1';   -- update A = A - B

            when lt =>
                en_RegB <= '1';
                sel <= '1';   -- update B = B - A

            when finish => 
                sel <= '0';
                en_RegA <= '0';
                en_RegB <= '0';

            when others =>
                null;
        end case;
    end process;

end behavior;
