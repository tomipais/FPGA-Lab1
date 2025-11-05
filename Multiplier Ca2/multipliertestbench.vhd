library IEEE;
use ieee.std_logic_1164.ALL;


entity multipliertestbench is
end multipliertestbench;

architecture behavior of multipliertestbench is

	COMPONENT multiplierschem
	PORT
	(
		a1		:	 IN STD_LOGIC;
		a0		:	 IN STD_LOGIC;
		b1		:	 IN STD_LOGIC;
		b0		:	 IN STD_LOGIC;
		CLK		:	 IN STD_LOGIC;
		alim		:	 IN STD_LOGIC;
		r0		:	 OUT STD_LOGIC;
		c0		:	 OUT STD_LOGIC;
		c1		:	 OUT STD_LOGIC;
		c2		:	 OUT STD_LOGIC;
		r3		:	 OUT STD_LOGIC;
		r2		:	 OUT STD_LOGIC;
		r1		:	 OUT STD_LOGIC
	);
END COMPONENT;
	
	--señales a las entradas
	signal a0t: std_logic :='0';
	signal a1t: std_logic :='0';
	signal b0t: std_logic :='0';
	signal b1t: std_logic :='0';
	signal clk: std_logic :='0';
	-- señales de las salidas
	signal r0t: std_logic;
	signal r1t: std_logic;
	signal r2t: std_logic;
	signal r3t: std_logic;
	signal alim: std_logic;

--clock	
constant clock_period : time:= 20 ns;
	
begin  --declaracion de unidad bajo testeo

uut: multiplierschem port map(
		a0 => a0t,
		a1 => a1t,
		b0 => b0t,
		b1 => b1t,
		CLK=>clk,
		alim=>alim,
		r0 => r0t,
		r1 => r1t,
		r2 => r2t,
		r3 => r3t
		);
		

	
clock_process: process
			begin
					clk <= '0';
					wait for 10ns;
					clk <= '1';
					wait for 10ns;
			end process;

stim_proc: process    --generacion del estimulo
		begin
			alim<= '0'; wait for 20ns;
			alim<= '1';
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
			
	