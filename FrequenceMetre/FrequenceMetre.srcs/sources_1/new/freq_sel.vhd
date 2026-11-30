
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity freq_sel is
  Port (
    divider_code : in integer;
    half_period_cycles : out integer
  );
end freq_sel;

architecture Behavioral of freq_sel is
begin
    process(divider_code)
    begin
        if divider_code >= 0 and divider_code <= 65535 then
            half_period_cycles <= divider_code + 1;
        else
            half_period_cycles <= 1;
        end if;
    end process;
end Behavioral;
