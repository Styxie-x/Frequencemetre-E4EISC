library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity data_latch_tb is
end data_latch_tb;

architecture bench of data_latch_tb is
  signal clock : std_logic := '0';
  signal data_in : std_logic_vector(3 downto 0) := "0000";
  signal data_out : std_logic_vector(3 downto 0);
  signal enable : std_logic := '0';
begin
  uut : entity work.data_latch
    port map(clock => clock, data_in => data_in, data_out => data_out, enable => enable);

  clock <= not clock after 5 ns;

  stimulus : process
  begin
    data_in <= "0011";
    enable <= '1';
    wait until rising_edge(clock);
    wait for 1 ns;
    assert data_out = "0011"
      report "Latch did not capture input on the clock edge" severity error;

    enable <= '0';
    data_in <= "1001";
    wait until rising_edge(clock);
    wait for 1 ns;
    assert data_out = "0011"
      report "Latch changed while its enable was low" severity error;

    enable <= '1';
    wait until rising_edge(clock);
    wait for 1 ns;
    assert data_out = "1001"
      report "Latch did not capture the next enabled value" severity error;
    wait;
  end process;
end bench;
