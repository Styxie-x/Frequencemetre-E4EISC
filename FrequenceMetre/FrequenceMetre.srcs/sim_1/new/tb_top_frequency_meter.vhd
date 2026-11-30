library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity top_frequency_meter_tb is
end top_frequency_meter_tb;

architecture bench of top_frequency_meter_tb is

  component top_frequency_meter
    generic(
      window_cycles : integer := 100000000;
      scan_cycles : integer := 9999
    );
    port(
      clk100mhz : in std_logic;
      reset : in std_logic;
      SW : in std_logic_vector(15 downto 0);
      SEG : out std_logic_vector(7 downto 0);
      AN : out std_logic_vector(7 downto 0)
    );
  end component;

  signal clk100mhz : std_logic := '0';
  signal reset : std_logic := '1';
  signal SW : std_logic_vector(15 downto 0) := (others => '0');
  signal SEG : std_logic_vector(7 downto 0);
  signal AN : std_logic_vector(7 downto 0);

begin

  uut : top_frequency_meter
    generic map(window_cycles => 20, scan_cycles => 2)
    port map(
      clk100mhz => clk100mhz,
      reset => reset,
      SW => SW,
      SEG => SEG,
      AN => AN
    );

  clk100mhz <= not clk100mhz after 5 ns;

  stimulus : process
    variable saw_zero_unit : boolean := false;
    variable saw_one_ten : boolean := false;
  begin
    wait for 12 ns;
    reset <= '0';

    for i in 1 to 200 loop
      wait until rising_edge(clk100mhz);
      if AN = "11111110" and SEG = "10000001" then
        saw_zero_unit := true;
      end if;
      if AN = "11111101" and SEG = "11001111" then
        saw_one_ten := true;
      end if;
    end loop;

    assert saw_zero_unit and saw_one_ten
      report "A 20-cycle window at SW=0 must display the exact count 10" severity error;

    wait;
  end process;

end bench;
