library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity MixColumns is
    Port ( 
		input  : in  STD_LOGIC_VECTOR(127 downto 0);
		output : out STD_LOGIC_VECTOR(127 downto 0));
end MixColumns;

architecture Behavioral of MixColumns is
	
	component MixOneColumn is
    Port ( 
		input  : in  STD_LOGIC_VECTOR(31 downto 0);
		output : out STD_LOGIC_VECTOR(31 downto 0));
	end component;	
		
begin

	Gen: for i in 0 to 3 generate
		MC_Inst: MixOneColumn
		Port map(
			input  => input (32*i+31 downto 32*i),
			output => output(32*i+31 downto 32*i));
	end generate;

end Behavioral;

