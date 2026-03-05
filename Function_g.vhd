library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Function_g is
    Port ( 
		input  : in  STD_LOGIC_VECTOR(31 downto 0);
		RC     : in  STD_LOGIC_VECTOR( 7 downto 0);
		output : out STD_LOGIC_VECTOR(31 downto 0));
end Function_g;

architecture Behavioral of Function_g is
	
	component SBox is
    Port ( 
		input  : in  STD_LOGIC_VECTOR(7 downto 0);
		output : out STD_LOGIC_VECTOR(7 downto 0));
	end component;

	signal V0, V1, V2, V3 : STD_LOGIC_VECTOR(7 downto 0);
	signal X0, X1, X2, X3 : STD_LOGIC_VECTOR(7 downto 0);
	signal O0,   O1,   O2,   O3   : STD_LOGIC_VECTOR(7 downto 0);

begin

	V0 <= input(31 downto 24);
	V1 <= input(23 downto 16);
	V2 <= input(15 downto  8);
	V3 <= input( 7 downto  0);
		
	SBInst0: SBox
	Port map (V0, X0);

	SBInst1: SBox
	Port map (V1, X1);

	SBInst2: SBox
	Port map (V2, X2);

	SBInst3: SBox
	Port map (V3, X3);

	-------------------------------
	
	O0 <= X1 xor RC;
	O1 <= X2;
	O2 <= X3;
	O3 <= X0;
	
	output <= O0 & O1 & O2 & O3;

end Behavioral;

