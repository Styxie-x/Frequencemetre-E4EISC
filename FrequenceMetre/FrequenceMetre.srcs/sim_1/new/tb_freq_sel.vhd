library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity freq_sel_tb is
end freq_sel_tb;

architecture bench of freq_sel_tb is
  signal divider_code : integer := 0;
  signal half_period_cycles : integer;
begin
  uut : entity work.freq_sel
    port map(
      divider_code => divider_code,
      half_period_cycles => half_period_cycles
    );

  stimulus : process
  begin
    wait for 1 ns;
    assert half_period_cycles = 1
      report "SW=0 must select a one-cycle half-period" severity error;

    divider_code <= 1;
    wait for 1 ns;
    assert half_period_cycles = 2
      report "SW=1 must select a two-cycle half-period" severity error;

    divider_code <= 32767;
    wait for 1 ns;
    assert half_period_cycles = 32768
      report "SW=32767 must select a 32768-cycle half-period" severity error;

    divider_code <= 65535;
    wait for 1 ns;
    assert half_period_cycles = 65536
      report "SW=65535 must select a 65536-cycle half-period" severity error;

    divider_code <= -1;
    wait for 1 ns;
    assert half_period_cycles = 1
      report "Invalid divider codes must use the safe minimum" severity error;
    wait;
  end process;
end bench;
