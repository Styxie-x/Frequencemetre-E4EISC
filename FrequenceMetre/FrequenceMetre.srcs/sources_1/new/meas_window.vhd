library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity meas_window is
  generic(
    window_cycles : positive := 100000000
  );
  port(
    clock_100mhz : in std_logic;
    reset        : in std_logic;
    meas_window  : out std_logic;
    latch        : out std_logic;
    clear        : out std_logic;
    clock_1hz    : out std_logic
  );
end meas_window;

architecture Behavioral of meas_window is
  type state_type is (counting, capture_result, restart_count);
  signal state : state_type := counting;
  signal count : integer range 0 to window_cycles - 1 := 0;
  signal gate_reg, latch_reg, clear_reg, clock_1hz_reg : std_logic := '0';
begin
  meas_window <= gate_reg;
  latch <= latch_reg;
  clear <= clear_reg;
  clock_1hz <= clock_1hz_reg;

  process(clock_100mhz, reset)
  begin
    if reset = '1' then
      count <= 0;
      state <= counting;
      gate_reg <= '1';
      latch_reg <= '0';
      clear_reg <= '0';
      clock_1hz_reg <= '0';
    elsif rising_edge(clock_100mhz) then
      latch_reg <= '0';
      clear_reg <= '0';

      case state is
        when counting =>
          gate_reg <= '1';
          if count < window_cycles / 2 then
            clock_1hz_reg <= '1';
          else
            clock_1hz_reg <= '0';
          end if;

          if count = window_cycles - 1 then
            count <= 0;
            gate_reg <= '0';
            state <= capture_result;
          else
            count <= count + 1;
          end if;

        when capture_result =>
          latch_reg <= '1';
          clear_reg <= '1';
          gate_reg <= '0';
          state <= restart_count;

        when restart_count =>
          count <= 0;
          gate_reg <= '1';
          state <= counting;
      end case;
    end if;
  end process;
end Behavioral;
