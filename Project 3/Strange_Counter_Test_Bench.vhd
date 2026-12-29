LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
 
ENTITY Strange_Counter_Test_Bench IS
END Strange_Counter_Test_Bench;
 
ARCHITECTURE behavior OF Strange_Counter_Test_Bench IS 
 
    COMPONENT Strange_Counter
    PORT(
         Clk : IN  std_logic;
         RST : IN  std_logic;
         Control : IN  std_logic_vector(2 downto 0);
         Count : OUT  std_logic_vector(7 downto 0);
         Overflow : OUT  std_logic;
         Underflow : OUT  std_logic;
         Valid : OUT  std_logic
        );
    END COMPONENT;
    

   --Inputs
   signal Clk : std_logic := '0';
   signal RST : std_logic := '0';
   signal Control : std_logic_vector(2 downto 0) := (others => '0');

 	--Outputs
   signal Count : std_logic_vector(7 downto 0);
   signal Overflow : std_logic;
   signal Underflow : std_logic;
   signal Valid : std_logic;

   -- Clock period definitions
   constant Clk_period : time := 10 ns;
 
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: Strange_Counter PORT MAP (
          Clk => Clk,
          RST => RST,
          Control => Control,
          Count => Count,
          Overflow => Overflow,
          Underflow => Underflow,
          Valid => Valid
        );

   -- Clock process definitions
   Clk_process :process
   begin
		Clk <= '0';
		wait for Clk_period/2;
		Clk <= '1';
		wait for Clk_period/2;
   end process;
 

   -- Stimulus process
   stim_proc: process
   begin			
      -- hold reset state for 10 clock circles
		RST<='1';
      wait for Clk_period*10;

		--test underflow(-2) and do some steps to check that the system freezes(7 circles freeze)
      RST<='0';
		Control<="001";
		wait for 10 ns;
		Control<="100";
		wait for 30 ns;
		Control<="111";
		wait for 30 ns;
	
		--hold reset for 10 circles to set the counter to 0
		RST<='1';
		wait for Clk_period*10;
		
		--test overflow(+12) and do some steps to check that the system freezes(7 circles freeze)
		RST<='0';
		Control<="111";
		wait for 220 ns;
		Control<="010";
		wait for 30 ns;
		Control<="011";
		wait for 30 ns;
		
		--hold reset for 10 circles to set the counter to 0
		RST<='1';
		wait for Clk_period*10;
		
		--do all possible steps to check that they function correctly
		RST<='0';
		Control<="010";
		wait for 10 ns;
		Control<="011";
		wait for 10 ns;
		Control<="100";
		wait for 10 ns;
		Control<="101";
		wait for 10 ns;
		Control<="110";
		wait for 10 ns;
		Control<="111";
		wait for 10 ns;
		Control<="000";
		wait for 10 ns;
		Control<="001";
		wait for 10 ns;
		
		--hold reset for 10 circles to set the counter to 0
		RST<='1';
		wait for Clk_period*10; 

      wait;
   end process;

END;
