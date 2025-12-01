library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity Contador is 
  port(
    clk : in std_logic;
    Q   : out std_logic_vector(2 downto 0);
    S   : out std_logic_vector(6 downto 0)
  );
end Contador;

architecture Behavioral of Contador is
  signal count: unsigned(27 downto 0) := (others => '0');
  signal clkint: std_logic := '0';
  signal D: std_logic_vector(2 downto 0);
  signal estado: std_logic_vector(2 downto 0) := (others => '0');
begin

  -- Ecuaciones usando la señal interna
  D(0) <= (not estado(1) and not estado(0)) or (not estado(2) and not estado(0));
  D(1) <= (not estado(2) and not estado(1) and estado(0)) or (not estado(2) and not estado(0) and estado(1));
  D(2) <= (not estado(1) and not estado(0) and estado(2)) or (not estado(2) and estado(0) and estado(1));
  
  -- Divisor de reloj
  process(clk)
  begin
    if rising_edge(clk) then
      if count = to_unsigned(25000000, 28) then
        count <= (others => '0');
        clkint <= not clkint;
      else
        count <= count + 1;
      end if;
    end if;
  end process;

  -- Registro secuencial usando el reloj dividido
  process(clkint)
  begin
    if rising_edge(clkint) then
      estado <= D;
    end if;
  end process;

  Q <= estado;

  -- Tabla de verdad para display de 7 segmentos
  process(estado)
  begin
    case estado is
      when "000" => S <= "1111110";
      when "001" => S <= "0110000";
      when "010" => S <= "1101101";
      when "011" => S <= "1111001";
      when "100" => S <= "0110011";
      when "101" => S <= "1011011";
      when others => S <= "0000000";
    end case;
  end process;
  
end Behavioral;