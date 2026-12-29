LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
 
ENTITY TestBench IS
END TestBench;
 
ARCHITECTURE behavior OF TestBench IS 
 
    COMPONENT MemoryControl
    PORT(
         CLK : IN  std_logic;
         RST : IN  std_logic;
         PUSH : IN  std_logic;
         POP : IN  std_logic;
         NumberIN : IN  std_logic_vector(3 downto 0);
         NumberOUT : OUT  std_logic_vector(3 downto 0);
         Empty : OUT  std_logic;
         Full : OUT  std_logic;
         AlmostEmpty : OUT  std_logic;
         AlmostFull : OUT  std_logic
        );
    END COMPONENT;
    
   --Inputs
   signal CLK : std_logic := '0';
   signal RST : std_logic := '0';
   signal PUSH : std_logic := '0';
   signal POP : std_logic := '0';
   signal NumberIN : std_logic_vector(3 downto 0) := (others => '0');

 	--Outputs
   signal NumberOUT : std_logic_vector(3 downto 0);
   signal Empty : std_logic;
   signal Full : std_logic;
   signal AlmostEmpty : std_logic;
   signal AlmostFull : std_logic;

   -- Clock period definitions
   constant CLK_period : time := 10 ns;
 
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: MemoryControl PORT MAP (
          CLK => CLK,
          RST => RST,
          PUSH => PUSH,
          POP => POP,
          NumberIN => NumberIN,
          NumberOUT => NumberOUT,
          Empty => Empty,
          Full => Full,
          AlmostEmpty => AlmostEmpty,
          AlmostFull => AlmostFull
        );

   -- Clock process definitions
   CLK_process :process
   begin
		CLK <= '0';
		wait for CLK_period/2;
		CLK <= '1';
		wait for CLK_period/2;
   end process;
 

   -- Stimulus process
   stim_proc: process
   begin		
      
	--Hold reset state for 10 clock circles
		RST<='1';
      wait for 100 ns;	

   --12 times push in the stack, so that 10 numbers are stored and then remain as it is (full)
	--10 circles after every push with PUSH '0' and POP '0' (nothing happens)
		RST<='0';
		
		PUSH<='1';
		NumberIN<="0100";
		wait for CLK_period*1;		 
		PUSH<='0';
		wait for CLK_period*10;	
		
		PUSH<='1';
		NumberIN<="0011";
		wait for CLK_period*1;		     
		PUSH<='0';
		wait for CLK_period*10;	
		
		PUSH<='1';
		NumberIN<="1001";
		wait for CLK_period*1;		   
		PUSH<='0';
		wait for CLK_period*10;	
		
		PUSH<='1';
		NumberIN<="1100";
		wait for CLK_period*1;		     
		PUSH<='0';
		wait for CLK_period*10;	
		
		PUSH<='1';
		NumberIN<="0010";
		wait for CLK_period*1;		   
		PUSH<='0';
		wait for CLK_period*10;	
		
		PUSH<='1';
		NumberIN<="0001";
		wait for CLK_period*1;		  
		PUSH<='0';
		wait for CLK_period*10;	
		
		PUSH<='1';
		NumberIN<="1111";
		wait for CLK_period*1;		  
		PUSH<='0';
		wait for CLK_period*10;	
		
		PUSH<='1';
		NumberIN<="1011";
		wait for CLK_period*1;		 
		PUSH<='0';
		wait for CLK_period*10;
		
		PUSH<='1';
		NumberIN<="1101";
		wait for CLK_period*1;		  
		PUSH<='0';
		wait for CLK_period*10;	
		
		PUSH<='1';
		NumberIN<="0111";
		wait for CLK_period*1;		 
		PUSH<='0';
		wait for CLK_period*10;	
		
		PUSH<='1';
		NumberIN<="1010";
		wait for CLK_period*1;		    
		PUSH<='0';
		wait for CLK_period*10;	
		
		PUSH<='1';
		NumberIN<="1100";
		wait for CLK_period*1;		   
		PUSH<='0';
		wait for CLK_period*10;
		
   --12 times pop in the stack, so that the 10 numbers are stored and then remain as it is (empty)
	--10 circles after every pop with PUSH '1' and POP '1' (nothing happens)
		PUSH<='0';
		POP<='1';
		NumberIN<="0100";
		wait for CLK_period*1;		  
		PUSH<='1';
		wait for CLK_period*10;	
		
		PUSH<='0';
		POP<='1';
		NumberIN<="0011";
		wait for CLK_period*1;		   
		PUSH<='1';
		wait for CLK_period*10;	
		
		PUSH<='0';
		POP<='1';
		NumberIN<="1001";
		wait for CLK_period*1;		  
		PUSH<='1';
		wait for CLK_period*10;	
		
		PUSH<='0';
		POP<='1';
		NumberIN<="1100";
		wait for CLK_period*1;		   
		PUSH<='1';
		wait for CLK_period*10;	

		PUSH<='0';
		POP<='1';
		NumberIN<="0010";
		wait for CLK_period*1;		
		PUSH<='1';
		wait for CLK_period*10;	

		PUSH<='0';
		POP<='1';
		NumberIN<="0001";
		wait for CLK_period*1;		
		PUSH<='1';
		wait for CLK_period*10;	

		PUSH<='0';
		POP<='1';
		NumberIN<="1111";
		wait for CLK_period*1;		
		PUSH<='1';
		wait for CLK_period*10;	

		PUSH<='0';
		POP<='1';
		NumberIN<="1011";
		wait for CLK_period*1;		
		PUSH<='1';
		wait for CLK_period*10;

		PUSH<='0';
		POP<='1';
		NumberIN<="1101";
		wait for CLK_period*1;		 
		PUSH<='1';
		wait for CLK_period*10;	
	
		PUSH<='0';
		POP<='1';
		NumberIN<="0111";
		wait for CLK_period*1;		 
		PUSH<='1';
		wait for CLK_period*10;	
	
		PUSH<='0';
		POP<='1';
		NumberIN<="1010";
		wait for CLK_period*1;		 
		PUSH<='1';
		wait for CLK_period*10;	
	
		PUSH<='0';
		POP<='1';
		NumberIN<="1100";
		wait for CLK_period*1;		
		PUSH<='1';
		wait for CLK_period*10;
		
wait;	
end process;
END;
