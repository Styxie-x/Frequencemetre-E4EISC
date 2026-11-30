library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity bcd_counter_tb is
end bcd_counter_tb;

architecture bench of bcd_counter_tb is
  signal clock : std_logic := '0';
  signal tick : std_logic := '1';
  signal meas_window : std_logic := '0';
  signal reset : std_logic := '1';
  signal bcd_unit, bcd_ten, bcd_hundred, bcd_thousand : std_logic_vector(3 downto 0);
  signal bcd_ten_thousand, bcd_hundred_thousand : std_logic_vector(3 downto 0);
  signal bcd_million, bcd_ten_million : std_logic_vector(3 downto 0);
begin
  uut : entity work.bcd_counter
    port map(
      clock => clock,
      tick => tick,
      bcd_unit => bcd_unit,
      bcd_ten => bcd_ten,
      bcd_hundred => bcd_hundred,
      bcd_thousand => bcd_thousand,
      bcd_ten_thousand => bcd_ten_thousand,
      bcd_hundred_thousand => bcd_hundred_thousand,
      bcd_million => bcd_million,
      bcd_ten_million => bcd_ten_million,
      meas_window => meas_window,
      reset => reset
    );

  clock <= not clock after 5 ns;

  stimulus : process
  begin
    wait for 12 ns;
    reset <= '0';
    meas_window <= '1';

    for i in 1 to 10 loop
      wait until rising_edge(clock);
    end loop;
    wait for 1 ns;
    assert bcd_unit = "0000" and bcd_ten = "0001"
      report "Ten enabled rising edges must count exactly 10" severity error;

    meas_window <= '0';
    for i in 1 to 4 loop
      wait until rising_edge(clock);
    end loop;
    wait for 1 ns;
    assert bcd_unit = "0000" and bcd_ten = "0001"
      report "BCD counter changed while the measurement gate was closed" severity error;

    meas_window <= '1';
    for i in 1 to 990 loop
      wait until rising_edge(clock);
    end loop;
    wait for 1 ns;
    assert bcd_unit = "0000" and bcd_ten = "0000"
      and bcd_hundred = "0000" and bcd_thousand = "0001"
      report "One thousand enabled rising edges must count exactly 1000" severity error;
    wait;
  end process;
end bench;
