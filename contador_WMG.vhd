----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    00:53:24 10/31/2025 
-- Design Name: 
-- Module Name:    contador_WMG - Behavioral 
-- Project Name: 
-- Target Devices: 
-- Tool versions: 
-- Description: 
--
-- Dependencies: 
--
-- Revision: 
-- Revision 0.01 - File Created
-- Additional Comments: 
--
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity contador_WMG is


PORT (ck  : IN BIT;                   -- relogio
      ld  : IN BIT;                   -- carrega dados síncrono
      rst : IN BIT;                   -- rst=1 leva q=0000 assíncrono
      d   : IN INTEGER RANGE 15 DOWNTO 0;
      q   : OUT INTEGER RANGE 15 DOWNTO 0);
end contador_WMG;

architecture Behavioral of contador_WMG is
BEGIN
  abx: PROCESS (ck, rst)
  VARIABLE qv : INTEGER RANGE 15 DOWNTO 0;
  BEGIN
    IF (rst = '1') THEN               -- q=0000 independente de ck
      qv := 0;
    ELSIF (ck'EVENT AND ck = '1') THEN -- condição do sinal relogio
      IF (ld = '1') THEN qv := d;      -- carrega dados
      ELSE
        IF qv >= 9 THEN qv := 0;       -- retorna a zero
        ELSE
          qv := qv + 1;                -- incrementa
        END IF;
      END IF;
    END IF;
    q <= qv;
  END PROCESS abx;
end Behavioral;

