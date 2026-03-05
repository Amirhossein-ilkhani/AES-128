library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity MixOneColumn is
    Port ( 
		input  : in  STD_LOGIC_VECTOR(31 downto 0);
		output : out STD_LOGIC_VECTOR(31 downto 0));
end MixOneColumn;

architecture Behavioral of MixOneColumn is
	
	component Mul2 is
    Port ( 
		input  : in  STD_LOGIC_VECTOR(7 downto 0);
		output : out STD_LOGIC_VECTOR(7 downto 0));
	end component;
	
	component Mul3 is
    Port ( 
		input  : in  STD_LOGIC_VECTOR(7 downto 0);
		output : out STD_LOGIC_VECTOR(7 downto 0));
	end component;

	signal S0,   S1,   S2,   S3   : STD_LOGIC_VECTOR(7 downto 0);
	signal S0x2, S1x2, S2x2, S3x2 : STD_LOGIC_VECTOR(7 downto 0);
	signal S0x3, S1x3, S2x3, S3x3 : STD_LOGIC_VECTOR(7 downto 0);
	signal O0,   O1,   O2,   O3   : STD_LOGIC_VECTOR(7 downto 0);
		
begin

	S0 <= input(31 downto 24);
	S1 <= input(23 downto 16);
	S2 <= input(15 downto  8);
	S3 <= input( 7 downto  0);
	
	Mul2Inst0: Mul2 Port map (S0, S0x2);
	Mul2Inst1: Mul2 Port map (S1, S1x2);
	Mul2Inst2: Mul2 Port map (S2, S2x2);
	Mul2Inst3: Mul2 Port map (S3, S3x2);

	Mul3Inst0: Mul3 Port map (S0, S0x3);
	Mul3Inst1: Mul3 Port map (S1, S1x3);
	Mul3Inst2: Mul3 Port map (S2, S2x3);
	Mul3Inst3: Mul3 Port map (S3, S3x3);

	------------------------------
	
	O0 <= S0x2 xor S1x3 xor S2   xor S3;
	O1 <= S0   xor S1x2 xor S2x3 xor S3;
	O2 <= S0   xor S1   xor S2x2 xor S3x3;
	O3 <= S0x3 xor S1   xor S2   xor S3x2;
	
	output <= O0 & O1 & O2 & O3;

end Behavioral;

