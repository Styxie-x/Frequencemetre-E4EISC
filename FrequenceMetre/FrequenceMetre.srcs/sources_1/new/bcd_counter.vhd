library ieee;
use ieee.std_logic_1164.all;

entity bcd_counter is
    port(
        clock : in std_logic;
        tick : in std_logic;
        bcd_unit, bcd_ten, bcd_hundred, bcd_thousand, bcd_ten_thousand, bcd_hundred_thousand, bcd_million, bcd_ten_million : out std_logic_vector(3 downto 0);
        meas_window : in std_logic; --1 second
        reset : in std_logic
        );
end bcd_counter;

architecture Behavioral of bcd_counter is
    signal carry_unit, carry_ten, carry_hundred, carry_thousand, carry_ten_thousand, carry_hundred_thousand, carry_million, carry_ten_million : std_logic;    
    signal count_enable : std_logic;
    component bcd0to9_counter
        port(
            clk    : in  std_logic;
            reset  : in  std_logic;
            enable : in  std_logic;
            carry  : out std_logic;
            bcd4   : out std_logic_vector(3 downto 0)
        );
    end component;
    begin
        count_enable <= tick and meas_window;

        bcd_count_unit             : bcd0to9_counter port map (clk => clock, reset => reset, enable => count_enable, carry => carry_unit, bcd4 => bcd_unit);
        bcd_count_ten              : bcd0to9_counter port map (clk => clock, reset => reset, enable => carry_unit, carry => carry_ten, bcd4 => bcd_ten);
        bcd_count_hundred          : bcd0to9_counter port map (clk => clock, reset => reset, enable => carry_ten, carry => carry_hundred, bcd4 => bcd_hundred);
        bcd_count_thousand         : bcd0to9_counter port map (clk => clock, reset => reset, enable => carry_hundred, carry => carry_thousand, bcd4 => bcd_thousand);
        bcd_count_ten_thousand     : bcd0to9_counter port map (clk => clock, reset => reset, enable => carry_thousand, carry => carry_ten_thousand, bcd4 => bcd_ten_thousand);
        bcd_count_hundred_thousand : bcd0to9_counter port map (clk => clock, reset => reset, enable => carry_ten_thousand, carry => carry_hundred_thousand, bcd4 => bcd_hundred_thousand);
        bcd_count_million          : bcd0to9_counter port map (clk => clock, reset => reset, enable => carry_hundred_thousand, carry => carry_million, bcd4 => bcd_million);
        bcd_count_ten_million      : bcd0to9_counter port map (clk => clock, reset => reset, enable => carry_million, carry => carry_ten_million, bcd4 => bcd_ten_million);
end Behavioral;
