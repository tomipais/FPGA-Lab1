library IEEE;
use  IEEE.STD_LOGIC_1164.ALL;

entity LAB1top is
	port(A: in std_logic;
		  B: in std_logic;	
		  CIN: in std_logic;
		  COUT: out std_logic;
		  s: out std_logic);
end LAB1top;
architecture fulladder of LAB1top is
		signal eor: std_logic;
		signal and1: std_logic;
		signal and2: std_logic;
		signal and3: std_logic;
	begin
		eor<= B xor CIN;
		and1<= B and CIN;
		and2<= A and B;
		and3<= A and CIN;
		S<= A xor eor;
		COUT<= and1 or and2 or and3;
	end fulladder;
	