LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY flip_flop_jk IS
    PORT (
        clk     : IN  STD_LOGIC; 
        reset_n : IN  STD_LOGIC;  
        J       : IN  STD_LOGIC;  
        K       : IN  STD_LOGIC;  
        
        Q       : OUT STD_LOGIC);
		  
END flip_flop_jk;

ARCHITECTURE behavior OF flip_flop_jk IS
    
    SIGNAL Q_int : STD_LOGIC := '0';
    
BEGIN

    PROCESS (clk, reset_n)
    BEGIN
        
        IF reset_n = '0' THEN
            Q_internal <= '0';
            
        ELSIF rising_edge(clk) THEN
            
            IF J = '0' AND K = '0' THEN
				
                Q_int <= Q_int;
                
            ELSIF J = '0' AND K = '1' THEN
				
                Q_int <= '0';
                
            ELSIF J = '1' AND K = '0' THEN
				
                Q_int <= '1';
                
            ELSIF J = '1' AND K = '1' THEN

                Q_int <= NOT Q_internal;
            END IF;
            
        END IF;
    END PROCESS;
    
    Q <= Q_int;
    
END ARCHITECTURE behavior;