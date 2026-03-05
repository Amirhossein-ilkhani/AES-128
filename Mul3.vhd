library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Mul3 is
    Port ( 
		input  : in  STD_LOGIC_VECTOR(7 downto 0);
		output : out STD_LOGIC_VECTOR(7 downto 0));
end Mul3;

architecture Behavioral of Mul3 is
	
	signal shifted      : STD_LOGIC_VECTOR(7 downto 0);
	signal shiftedXORed : STD_LOGIC_VECTOR(7 downto 0);

begin

	shifted      <= (input(6 downto 0) & '0') xor input;
	shiftedXORed <= shifted xor x"1b";
	
	output <= shiftedXORed when (input(7) = '1') else shifted;

end Behavioral;

