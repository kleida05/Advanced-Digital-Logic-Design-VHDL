LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
 
ENTITY Test_bench IS
END Test_bench;
 
ARCHITECTURE behavior OF Test_bench IS 
 
    COMPONENT CLA_adder_4bit
    PORT(
         A : IN  std_logic_vector(3 downto 0);
         B : IN  std_logic_vector(3 downto 0);
         Cin : IN  std_logic;
         C3 : OUT  std_logic;
         S : OUT  std_logic_vector(3 downto 0)
        );
    END COMPONENT;
    
   signal A : std_logic_vector(3 downto 0) := (others => '0');
   signal B : std_logic_vector(3 downto 0) := (others => '0');
   signal Cin : std_logic := '0';

   signal C3 : std_logic;
   signal S : std_logic_vector(3 downto 0);
 
BEGIN
 
   uut: CLA_adder_4bit PORT MAP (
          A => A,
          B => B,
          Cin => Cin,
          C3 => C3,
          S => S
        );
 
   stim_proc: process
   begin	
	
		A<="0000";             --All 0
      B<="0000";
		Cin<='0';
      wait for 100 ns;
      
		A<="0000";             --All 0 except for Cin=1
      B<="0000";
      Cin<='1';
      wait for 100 ns;
      
		A<="1111";             --A=1, B=0, Cin=0
      B<="0000";
		Cin<='0';
      wait for 100 ns;
      
		A<="1111";             --A=1, B=0, Cin=1
      B<="0000";
		Cin<='1';
      wait for 100 ns;	
		
		A<="1111";             --All 1 except for Cin=0
      B<="1111";
      Cin<='0';
      wait for 100 ns;
      
		A<="1111";             --All 1
      B<="1111";
      Cin<='1';
      
      wait;
   end process;

END;