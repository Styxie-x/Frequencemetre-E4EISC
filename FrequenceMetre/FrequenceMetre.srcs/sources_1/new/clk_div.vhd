library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.numeric_std.ALL;

entity clk_div is
    port(
        clock : in std_logic;
        reset : in std_logic;
        N : in integer;
        O : out std_logic;
        rising_tick : out std_logic
    );
end clk_div;

architecture Behavioral of clk_div is
    signal counter : integer range 0 to 49999999 := 0;
    signal divided_clock : std_logic := '0';
begin
O <= divided_clock;
rising_tick <= '1' when reset = '0' and N >= 1 and counter = N - 1 and divided_clock = '0' else '0';

process(clock, reset)
begin
    if reset = '1' then
        counter <= 0;
        divided_clock <= '0';
    elsif rising_edge(clock) then
        if N <= 1 or counter >= N - 1 then
            counter <= 0;
            divided_clock <= not divided_clock;
        else
            counter <= counter + 1;
        end if;
    end if;
end process;
end Behavioral;
