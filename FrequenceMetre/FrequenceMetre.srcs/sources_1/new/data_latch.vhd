library IEEE;
use IEEE.std_logic_1164.all;


entity data_latch is
    port(
    clock : in std_logic;
    data_in : in std_logic_vector(3 downto 0);
    data_out : out std_logic_vector(3 downto 0);
    enable : in std_logic
    );
end data_latch;

architecture Behavioral of data_latch is
begin
    process (clock)
        begin
        if rising_edge(clock) and enable = '1' then
            data_out <= data_in;
        end if;
    end process;
end Behavioral;