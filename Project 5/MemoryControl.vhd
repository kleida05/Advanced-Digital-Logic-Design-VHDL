library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity MemoryControl is                                    --top level entity
    Port ( CLK, RST, PUSH, POP : in  STD_LOGIC;
			  NumberIN : in std_logic_vector (3 downto 0);
			  NumberOUT : out std_logic_vector (3 downto 0);
			  Empty, Full, AlmostEmpty, AlmostFull : out  STD_LOGIC);
			  
end MemoryControl;


architecture Behavioral of MemoryControl is

Component FSM IS                                          
Port ( CLK, RST, PUSH, POP : in  STD_LOGIC;
           Address : out  STD_LOGIC_VECTOR (3 downto 0);
			  WE : out  STD_LOGIC_VECTOR (0 downto 0);
           Empty, Full, AlmostEmpty, AlmostFull : out  STD_LOGIC);
end Component;

Component Memory is
Port (
			  clka : IN STD_LOGIC;
			  wea : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
			  addra, dina : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
			  douta : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
      );
end Component;                                        --FSM and memory components declaration

signal tempWea: std_logic_vector(0 downto 0);         --in between signals
signal tempAddra: std_logic_vector(3 downto 0);

begin

control:
	FSM port map(CLK=> CLK, RST=>RST, PUSH=>PUSH, POP=>POP,
					Empty=>Empty, Full=>Full, AlmostEmpty=>AlmostEmpty,
					AlmostFull=>AlmostFull, WE=>tempWea, Address=>tempAddra);   

myMemory:
	Memory port map(clka=>CLK, wea=>tempWea, addra=>tempAddra, dina=>NumberIN,
							douta=>NumberOUT);                                          --mapping of inputs and outputs of each component

end Behavioral;

