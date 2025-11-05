LIBRARY ieee;
USE ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity contadormod7 is
	port(
		clk : IN std_logic;
		reset_n : IN  STD_LOGIC;
		fin_dir : OUT std_logic);
end contadormod7;	
	
architecture behavior of contadormod7 is 

	SIGNAL count_val : UNSIGNED(2 DOWNTO 0) := (OTHERS => '0');
	CONSTANT C_MAX_COUNT : INTEGER := 6;
	
BEGIN		
    PROCESS (clk, reset_n)
    BEGIN
        
        IF reset_n = '0' THEN
            count_val <= (OTHERS => '0');
            
        ELSIF rising_edge(clk) THEN
            
            IF count_val = TO_UNSIGNED(C_MAX_COUNT, count_val'LENGTH) THEN
                count_val <= (OTHERS => '0');
            ELSE
                count_val <= count_val + 1;
            END IF;
            
        END IF;
    END PROCESS;
    
    fin_dir <= '1' WHEN count_val = TO_UNSIGNED(C_MAX_COUNT, count_val'LENGTH) ELSE '0';

end architecture behavior;	 