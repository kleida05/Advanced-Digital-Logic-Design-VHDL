LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
 
ENTITY FSM_Testbench IS
END FSM_Testbench;
 
ARCHITECTURE behavior OF FSM_Testbench IS 
 
    COMPONENT FSM
    PORT(
         Clk : IN  std_logic;
         RST : IN  std_logic;
         A : IN  std_logic;
         B : IN  std_logic;
         Control : OUT  std_logic_vector(2 downto 0)
        );
    END COMPONENT;
    

   --Inputs
   signal Clk : std_logic := '0';
   signal RST : std_logic := '0';
   signal A : std_logic := '0';
   signal B : std_logic := '0';

 	--Outputs
   signal Control : std_logic_vector(2 downto 0);

   -- Clock period definitions
   constant Clk_period : time := 10 ns;
 
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: FSM PORT MAP (
          Clk => Clk,
          RST => RST,
          A => A,
          B => B,
          Control => Control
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

      --hold reset state for 100 ns
		RST <='1';
      wait for 100 ns;

      --check FSM clockwise
		RST<='0';
		A<='0';
		B<='1';
		wait for 50 ns;

      --check FSM anticlockwise
		A<='1';
		B<='0';
		wait for 50 ns;

      --check hold state
		A<='0';
		B<='0';
		wait for 10 ns;
		A<='1';
		B<='1';
		wait for 10 ns;
		A<='1';
		B<='0';
		wait for 10 ns;
		A<='0';
		B<='0';
		wait for 10 ns;
		A<='1';
		B<='1';
		wait for 10 ns;
		A<='1';
		B<='0';
		wait for 10 ns;
		A<='0';
		B<='0';
		wait for 10 ns;
		A<='1';
		B<='1';
		wait for 10 ns;

      --reset FSM and go to random states
		RST<='1';
      wait for 20 ns;	
		RST<='0';
		A<='0';
		B<='1';
		wait for 10 ns;
		A<='0';
		B<='0';
		wait for 10 ns;
		A<='1';
		B<='1';
		wait for 10 ns;
		A<='0';
		B<='1';
		wait for 10 ns;
		A<='0';
		B<='0';
		wait for 10 ns;
		A<='1';
		B<='1';
		wait for 10 ns;
			
      wait;
   end process;

END;