library IEEE;
use  IEEE.STD_LOGIC_1164.ALL;

entity testbench is
end testbench;

architecture test of testbench is 

	component LAB1top 
		
		port(A: in std_logic;
		  B: in std_logic;	
		  CIN: in std_logic;
		  COUT: out std_logic;
		  s: out std_logic);
	end component;

	--inputs
	
		signal A_tb: std_logic :='0';
		signal B_tb: std_logic :='0';
		signal CIN_tb: std_logic :='0';

	--outputs
		
		signal COUT_tb: std_logic;
		signal S_tb: std_logic;

begin		
		
	uut: LAB1top port map(
		A => A_tb,
		B => B_tb,
		CIN => CIN_tb,
		COUT => COUT_tb,
		S => S_tb);
		
	stim_proc: process --generacion del estimulo
		begin	
			A_tb <= '0' ; B_tb <= '0' ; CIN_tb <= '0' ; wait for 10ns;
			A_tb <= '0' ; B_tb <= '0' ; CIN_tb <= '1' ; wait for 10ns;
			A_tb <= '0' ; B_tb <= '1' ; CIN_tb <= '0' ; wait for 10ns;
			A_tb <= '0' ; B_tb <= '1' ; CIN_tb <= '1' ; wait for 10ns;
			A_tb <= '1' ; B_tb <= '0' ; CIN_tb <= '0' ; wait for 10ns;
			A_tb <= '1' ; B_tb <= '0' ; CIN_tb <= '1' ; wait for 10ns;
			A_tb <= '1' ; B_tb <= '1' ; CIN_tb <= '0' ; wait for 10ns;
			A_tb <= '1' ; B_tb <= '1' ; CIN_tb <= '1' ; wait for 10ns;
		
			wait;
		end process;
end;