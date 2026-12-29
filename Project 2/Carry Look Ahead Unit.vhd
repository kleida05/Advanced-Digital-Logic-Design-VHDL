library ieee;                                                --library declaration
use ieee.std_logic_1164.all;

entity carry_look_ahead is
    Port (                               
           P, G : in std_logic_vector(3 downto 0);           --input declarations 
		   Cin : in std_logic;
		   C : out std_logic_vector(2 downto 0);
		   C3 : out std_logic);                                --output declarations
	        
end carry_look_ahead;

architecture dataflow_2 of carry_look_ahead is               --architecture implementation

begin

   C(0) <= G(0) or (P(0) and Cin);																																					  -- C(0) = G(0)+P(0)*Cin
	C(1) <= G(1) or (P(1) and G(0)) or (P(1) and P(0) and Cin);																											     -- C(1) = G(1)+P(1)*G(0)+P(1)*P(0)*Cin
	C(2) <= G(2) or (P(2) and G(1)) or (P(2) and P(1) and G(1)) or (P(2) and P(1) and P(0) and Cin);															  -- C(2) = G(2)+P(2)*G(1)+P(2)*P(1)*G(0)+P(2)*P(1)*P(0)*Cin
	C3 <= G(3) or (P(3) and G(2)) or (P(3) and P(2) and G(1)) or (P(3) and P(2) and P(1) and G(0)) or (P(3) and P(2) and P(1) and P(0) and Cin);   -- C(3) = G(3)+P(3)*G(2)+P(3)*P(2)*G(1)+P(3)*P(2)*P(1)*G(0)+P(3)*P(2)*P(1)*P(0)*Cin

end dataflow_2;