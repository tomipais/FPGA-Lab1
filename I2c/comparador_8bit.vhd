-- Libraries necesarias
LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY comparador_8bit IS
    PORT (
        -- Primer Registro (8 entradas)
        reg_A7 : IN STD_LOGIC;
        reg_A6 : IN STD_LOGIC;
        reg_A5 : IN STD_LOGIC;
        reg_A4 : IN STD_LOGIC;
        reg_A3 : IN STD_LOGIC;
        reg_A2 : IN STD_LOGIC;
        reg_A1 : IN STD_LOGIC;
        reg_A0 : IN STD_LOGIC;
        
        -- Segundo Registro (8 entradas)
        reg_B7 : IN STD_LOGIC;
        reg_B6 : IN STD_LOGIC;
        reg_B5 : IN STD_LOGIC;
        reg_B4 : IN STD_LOGIC;
        reg_B3 : IN STD_LOGIC;
        reg_B2 : IN STD_LOGIC;
        reg_B1 : IN STD_LOGIC;
        reg_B0 : IN STD_LOGIC;
        
        soy   : OUT STD_LOGIC                    -- Salida '1' si reg_A = reg_B
    );
END comparador_8bit;

ARCHITECTURE behavior OF comparador_8bit IS 
    
    SIGNAL A_vector : STD_LOGIC_VECTOR(7 DOWNTO 0);
    SIGNAL B_vector : STD_LOGIC_VECTOR(7 DOWNTO 0);
    
BEGIN

    A_vector <= reg_A7 & reg_A6 & reg_A5 & reg_A4 & reg_A3 & reg_A2 & reg_A1 & reg_A0;
    B_vector <= reg_B7 & reg_B6 & reg_B5 & reg_B4 & reg_B3 & reg_B2 & reg_B1 & reg_B0;
  
    soy <= '1' WHEN A_vector = B_vector ELSE '0';

END ARCHITECTURE behavior;