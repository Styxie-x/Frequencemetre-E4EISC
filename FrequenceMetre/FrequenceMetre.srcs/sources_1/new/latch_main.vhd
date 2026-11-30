library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity latch_main is
  port(
    clock : in std_logic;
    latch : in std_logic;

    bcd_unit, bcd_ten, bcd_hundred, bcd_thousand : in std_logic_vector(3 downto 0);
    bcd_ten_thousand, bcd_hundred_thousand : in std_logic_vector(3 downto 0);
    bcd_million, bcd_ten_million : in std_logic_vector(3 downto 0);

    lat_unit, lat_ten, lat_hundred, lat_thousand : out std_logic_vector(3 downto 0);
    lat_ten_thousand, lat_hundred_thousand : out std_logic_vector(3 downto 0);
    lat_million, lat_ten_million : out std_logic_vector(3 downto 0)
  );
end latch_main;

architecture Behavioral of latch_main is

  component data_latch
    port(
      clock    : in std_logic;
      data_in  : in std_logic_vector(3 downto 0);
      data_out : out std_logic_vector(3 downto 0);
      enable   : in std_logic
    );
  end component;

begin

  latch_unit : data_latch port map(clock => clock, data_in => bcd_unit, data_out => lat_unit, enable => latch);
  latch_ten : data_latch port map(clock => clock, data_in => bcd_ten, data_out => lat_ten, enable => latch);
  latch_hundred : data_latch port map(clock => clock, data_in => bcd_hundred, data_out => lat_hundred, enable => latch);
  latch_thousand : data_latch port map(clock => clock, data_in => bcd_thousand, data_out => lat_thousand, enable => latch);
  latch_ten_thousand : data_latch port map(clock => clock, data_in => bcd_ten_thousand, data_out => lat_ten_thousand, enable => latch);
  latch_hundred_thousand : data_latch port map(clock => clock, data_in => bcd_hundred_thousand, data_out => lat_hundred_thousand, enable => latch);
  latch_million : data_latch port map(clock => clock, data_in => bcd_million, data_out => lat_million, enable => latch);
  latch_ten_million : data_latch port map(clock => clock, data_in => bcd_ten_million, data_out => lat_ten_million, enable => latch);

end Behavioral;
