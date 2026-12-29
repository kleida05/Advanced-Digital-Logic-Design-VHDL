library ieee;                                               --library declaration
use ieee.std_logic_1164.all;

entity CLA_adder_4bit is
port (
          A, B : in  std_logic_vector(3 downto 0);		      --input declarations
		    Cin : in std_logic;
          C3 : out  std_logic;                              --output declarations
		    S : out std_logic_vector(3 downto 0));                     
			  
end CLA_adder_4bit;

architecture dataflow_3 of CLA_adder_4bit is                --architecture implementation

component carry_generate_propagate                          --component carry_generate_propagate declaration

port (  A, B : in std_logic_vector(3 downto 0);
        P, G : out std_logic_vector(3 downto 0) );
		  
end component;

component carry_look_ahead                                   --component carry_look_ahead declaration

port (  P, G : in std_logic_vector(3 downto 0);                       
		Cin : in std_logic;
		C : out std_logic_vector(2 downto 0);
	    C3 : out std_logic);
		  
end component;

component sum																 --component sum declaration 

port (  A, B : in std_logic_vector(3 downto 0);                               
        Cin : in std_logic;
		C : in std_logic_vector(2 downto 0);  
		S : out std_logic_vector(3 downto 0));
		  
end component;

signal P_temp, G_temp: std_logic_vector(3 downto 0);         --temporary in-between signals
signal C_temp: std_logic_vector(2 downto 0); 

begin

CGP: carry_generate_propagate                                --named association conectivity of carry_generate_propagate
       port map ( A => A,                                    --A = A
                  B => B,                                    --B = B
                  P => P_temp,                               --P = the propagated carry
                  G => G_temp);                              --G = the generated carry

CLA: carry_look_ahead                                        --named association conectivity of carry_look_ahead
       port map ( P => P_temp,                               --P = the propagated carry
                  G => G_temp,                               --G = the generated carry
                  Cin => Cin,                                --Cin = carry input
                  C => C_temp,                               --C = carry look-ahead (3 bits)
				      C3 => C3);                                 --Cout = carry output
            
SU: sum                                                      --named association conectivity of sum
		port map ( A => A,                                     --A = A
                 B => B,                                     --B = B
                 Cin => Cin,                                 --Cin = carry input
                 C => C_temp,                                --C = carry look-ahead (3 bits)
				     S => S);                                    --S = sum

end dataflow_3;
