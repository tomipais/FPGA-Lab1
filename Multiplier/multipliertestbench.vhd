	library IEEE;

use ieee.std_logic_1164.ALL;

entity multipliertestbench is
end multipliertestbench;

architecture behavior of multipliertestbench is

	component multiplier -- declaracion de componente
		port(
				a0: std_logic;
				a1: std_logic;
				b0: std_logic;
				b1: std_logic;
				r0: std_logic;
				r1: std_logic;
				r2: std_logic;
				r3: std_logic
				);
	end component;
	
	--señales a las entradas
	signal a0t: std_logic :='0';
	signal a1t: std_logic :='0';
	signal b0t: std_logic :='0';
	signal b1t: std_logic :='0';
	-- señales de las salidas
	signal r0t: std_logic;
	signal r1t: std_logic;
	signal r2t: std_logic;
	signal r3t: std_logic;
	
begin  --declaracion de unidad bajo testeo

uut: multiplier port map(
		a0 => a0t,
		a1 => a1t,
		b0 => b0t,
		b1 => b1t,
		r0 => r0t,
		r1 => r1t,
		r2 => r2t,
		r3 => r3t
		);
		
stim_proc: process    --generacion del estimulo
		begin
			a0t <= '0'; a1t <= '0'; b0t <= '0'; b1t <= '0'; wait for 10ns;
			a0t <= '0'; a1t <= '0'; b0t <= '0'; b1t <= '1'; wait for 10ns;
			a0t <= '0'; a1t <= '0'; b0t <= '1'; b1t <= '0'; wait for 10ns;
			a0t <= '0'; a1t <= '0'; b0t <= '1'; b1t <= '1'; wait for 10ns;
			a0t <= '0'; a1t <= '1'; b0t <= '0'; b1t <= '0'; wait for 10ns;
			a0t <= '0'; a1t <= '1'; b0t <= '0'; b1t <= '1'; wait for 10ns;
			a0t <= '0'; a1t <= '1'; b0t <= '1'; b1t <= '0'; wait for 10ns;
			a0t <= '0'; a1t <= '1'; b0t <= '1'; b1t <= '1'; wait for 10ns;
			a0t <= '1'; a1t <= '0'; b0t <= '0'; b1t <= '0'; wait for 10ns;
			a0t <= '1'; a1t <= '0'; b0t <= '0'; b1t <= '1'; wait for 10ns;
			a0t <= '1'; a1t <= '0'; b0t <= '1'; b1t <= '0'; wait for 10ns;
			a0t <= '1'; a1t <= '0'; b0t <= '1'; b1t <= '1'; wait for 10ns;
			a0t <= '1'; a1t <= '1'; b0t <= '0'; b1t <= '0'; wait for 10ns;
			a0t <= '1'; a1t <= '1'; b0t <= '0'; b1t <= '1'; wait for 10ns;
			a0t <= '1'; a1t <= '1'; b0t <= '1'; b1t <= '0'; wait for 10ns;
			a0t <= '1'; a1t <= '1'; b0t <= '1'; b1t <= '1'; wait for 10ns;
			
			wait;
		end process;
end;
			
	