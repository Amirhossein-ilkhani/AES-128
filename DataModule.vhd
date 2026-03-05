library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity DataModule is
    Port ( 
		clk        : in  STD_LOGIC;
		rst        : in  STD_LOGIC;
		Enable     : in  STD_LOGIC;
		Plaintext  : in  STD_LOGIC_VECTOR(127 downto 0);
		SubKey     : in  STD_LOGIC_VECTOR(127 downto 0);
		LastRound  : in  STD_LOGIC;
		Ciphertext : out STD_LOGIC_VECTOR(127 downto 0));
end DataModule;

architecture Behavioral of DataModule is
	
	component SubBytes is
    Port ( 
		input  : in  STD_LOGIC_VECTOR(127 downto 0);
		output : out STD_LOGIC_VECTOR(127 downto 0));
	end component;

	component ShiftRows is
    Port ( 
		input  : in  STD_LOGIC_VECTOR(127 downto 0);
		output : out STD_LOGIC_VECTOR(127 downto 0));
	end component;

	component MixColumns is
    Port ( 
		input  : in  STD_LOGIC_VECTOR(127 downto 0);
		output : out STD_LOGIC_VECTOR(127 downto 0));
	end component;

	component RegEN is
    Generic (n : positive);
	 Port ( 
		clk : in  STD_LOGIC;
		D	: in  STD_LOGIC_VECTOR(n-1 downto 0);
		EN  : in  STD_LOGIC;
		Q	: out STD_LOGIC_VECTOR(n-1 downto 0));
	end component;

	signal RegIn    : STD_LOGIC_VECTOR(127 downto 0);
	signal RegOut   : STD_LOGIC_VECTOR(127 downto 0);
	signal SBIn     : STD_LOGIC_VECTOR(127 downto 0);
	signal SBOut    : STD_LOGIC_VECTOR(127 downto 0);
	signal SROut    : STD_LOGIC_VECTOR(127 downto 0);
	signal MCOut    : STD_LOGIC_VECTOR(127 downto 0);
	signal Feedback : STD_LOGIC_VECTOR(127 downto 0);

begin

	RegInst: RegEN
	Generic map (n => 128)
	Port map (
		clk	=> clk,
		EN		=> Enable,
		D		=> RegIn,
		Q		=> RegOut);
		
	SBIn <= RegOut xor SubKey;
	
	SBInst: SubBytes
	Port map (
		input  => SBIn,
		output => SBOut);
		
	SRInst: ShiftRows
	Port map (
		input  => SBOut,
		output => SROut);
		
	MCInst: MixColumns
	Port map (
		input  => SROut,
		output => MCOut);
		
	Feedback <= SROut when (LastRound = '1') else MCOut;
	
	RegIn <= Plaintext when (rst = '1') else Feedback;
	
	Ciphertext <= SBIn;

end Behavioral;

