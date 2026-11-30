library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity clk_div_tb is
end clk_div_tb;

architecture bench of clk_div_tb is

  component clk_div
    port(
      clock : in std_logic;
      reset : in std_logic;
      N : in integer;
      O : out std_logic;
      rising_tick : out std_logic
    );
  end component;

  signal clock : std_logic := '0';
  signal reset : std_logic := '1';
  signal N : integer := 4;
  signal O : std_logic;
  signal rising_tick : std_logic;

begin

  uut : clk_div port map(clock => clock, reset => reset, N => N, O => O, rising_tick => rising_tick);
  clock <= not clock after 5 ns;

  stimulus : process
  begin
    wait for 2 ns;
    reset <= '0';

    wait for 32 ns;

    assert rising_tick = '1' and O = '0'
      report "Rising-edge enable was not asserted at the divider terminal count" severity error;

    wait for 4 ns;

    assert O = '1' and rising_tick = '0'
      report "Clock divider did not generate the rising half-cycle" severity error;

    wait for 40 ns;

    assert O = '0'
      report "Clock divider did not generate the falling half-cycle" severity error;

    wait;
  end process;

end bench;
