--------------------------------------------------------------------------------
-- Company: 
-- Engineer:
--
-- Create Date:   01:01:07 10/31/2025
-- Design Name:   
-- Module Name:   /home/ise/contador_WMG/contador_WMG_TESTE.vhd
-- Project Name:  contador_WMG
-- Target Device:  
-- Tool versions:  
-- Description:   
-- 
-- VHDL Test Bench Created by ISE for module: contador_WMG
-- 
-- Dependencies:
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
--
-- Notes: 
-- This testbench has been automatically generated using types std_logic and
-- std_logic_vector for the ports of the unit under test.  Xilinx recommends
-- that these types always be used for the top-level I/O of a design in order
-- to guarantee that the testbench will bind correctly to the post-implementation 
-- simulation model.
--------------------------------------------------------------------------------
LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;

ENTITY tb_contador_WMG IS
END tb_contador_WMG;

ARCHITECTURE sim OF tb_contador_WMG IS

  -- Declaração do componente
  COMPONENT contador_WMG
    PORT (
      ck  : IN BIT;
      ld  : IN BIT;
      rst : IN BIT;
      d   : IN INTEGER RANGE 15 DOWNTO 0;
      q   : OUT INTEGER RANGE 15 DOWNTO 0
    );
  END COMPONENT;

  -- Sinais de teste
  SIGNAL ck  : BIT := '0';
  SIGNAL ld  : BIT := '0';
  SIGNAL rst : BIT := '0';
  SIGNAL d   : INTEGER RANGE 15 DOWNTO 0 := 5;
  SIGNAL q   : INTEGER RANGE 15 DOWNTO 0;

BEGIN

  -- Instancia o componente sob teste (UUT)
  uut: contador_WMG
    PORT MAP (
      ck  => ck,
      ld  => ld,
      rst => rst,
      d   => d,
      q   => q
    );

  -- Geração do clock (período = 20 ns)
  clk_process : PROCESS
  BEGIN
    WAIT FOR 10 ns;
    ck <= NOT ck;
  END PROCESS;

  -- Processo de estímulos
  stim_proc: PROCESS
  BEGIN
    -- Reset inicial
    rst <= '1';
    WAIT FOR 30 ns;
    rst <= '0';
    WAIT FOR 20 ns;

    -- Carga síncrona (ld = 1)
    ld <= '1';
    WAIT FOR 20 ns;
    ld <= '0';

    -- Contagem normal
    WAIT FOR 200 ns;

    -- Novo reset
    rst <= '1';
    WAIT FOR 20 ns;
    rst <= '0';

    -- Fim da simulação
    WAIT FOR 100 ns;
    ASSERT FALSE REPORT "Fim da simulação" SEVERITY NOTE;
    WAIT;
  END PROCESS;

END sim;
