library ieee;                                                 --library declaration
use ieee.std_logic_1164.all;

entity carry_generate_propagate is
    Port ( 
	        A, B : in std_logic_vector(3 downto 0);            --input declarations
           P, G : out std_logic_vector(3 downto 0));          --output declarations
	        
end carry_generate_propagate;

architecture dataflow_1 of carry_generate_propagate is        --architecture implementation

begin

    P <= A xor B;                                             --P = A'*B + A*B'
    G <= A and B;                                             --G = A*B

end dataflow_1;