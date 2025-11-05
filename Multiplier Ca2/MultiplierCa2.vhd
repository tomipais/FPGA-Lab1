library IEEE;
use  IEEE.STD_LOGIC_1164.ALL;
use  IEEE.NUMERIC_STD.ALL;

entity multiplierCa2 is
	PORT
	(
		a0 :  IN  STD_LOGIC;
		a1 :  IN  STD_LOGIC;
		b0 :  IN  STD_LOGIC;
		b1 :  IN  STD_LOGIC;
		r0s :  OUT  STD_LOGIC;
		r1s :  OUT  STD_LOGIC;
		r2s :  OUT  STD_LOGIC;
		r3s :  OUT  STD_LOGIC;
		r0u :  OUT  STD_LOGIC;
		r1u :  OUT  STD_LOGIC;
		r2u :  OUT  STD_LOGIC;
		r3u :  OUT  STD_LOGIC
	);
end multiplierCa2;
architecture multCa2 of multiplierCa2 is
	 
	 signal R_vecu : std_logic_vector(3 downto 0);
	 signal R_vecs : std_logic_vector(3 downto 0);
	 signal ab : std_logic_vector(3 downto 0);
	 
	 
begin
ab<=a1 & a0 & b1 & b0;
    with (ab) select
		R_vecu <= 
					"0000" when "0000",
					"0000" when "0001",
					"0000" when "0010",
					"0000" when "0011",
					
					"0000" when "0100",
					"0001" when "0101",
					"0010" when "0110",
					"0011" when "0111",
					
					"0000" when "1000",
					"0010" when "1001",
					"0100" when "1010",
					"0110" when "1011",
					
					"0000" when "1100",
					"0011" when "1101",
					"0110" when "1110",
					"1001" when "1111",
					"XXXX" when others;
		
		r3u <= R_vecu(3 );
		r2u <= R_vecu(2 );
		r1u <= R_vecu(1);
		r0u <= R_vecu(0 );
		
		with (ab) select
		
		R_vecs <= 
					"0000" when "0000",
					"0000" when "0001",
					"0000" when "0010",
					"0000" when "0011",
					
					"0000" when "0100",
					"0001" when "0101",
					"1110" when "0110",
					"1111" when "0111",
					
					"0000" when "1000",
					"1110" when "1001",
					"0100" when "1010",
					"0010" when "1011",
					
					"0000" when "1100",
					"1111" when "1101",
					"0010" when "1110",
					"0001" when "1111",
					"XXXX" when others;
		
		r3s <= R_vecs(3 );
		r2s <= R_vecs(2 );
		r1s <= R_vecs(1 );
		r0s <= R_vecs(0 );
		
		 
	end multCa2;
	
	
	
	
	
	
	
	
	
	