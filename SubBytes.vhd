library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity SubBytes is
    Port ( 
		input  : in  STD_LOGIC_VECTOR(127 downto 0);
		output : out STD_LOGIC_VECTOR(127 downto 0));
end SubBytes;

architecture Behavioral of SubBytes is

	component SBox is
    Port ( 
		input  : in  STD_LOGIC_VECTOR(7 downto 0);
		output : out STD_LOGIC_VECTOR(7 downto 0));
	end component;

begin

	Gen: for i in 0 to 15 generate
		SboxInst: SBox
		Port Map (
			input  => input(i*8+7 downto i*8),
			output => output(i*8+7 downto i*8));
	end generate;		

end Behavioral;

