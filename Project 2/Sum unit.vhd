library ieee;                                                --library declaration
use ieee.std_logic_1164.all;

entity sum is
    Port ( 
	        A, B : in std_logic_vector(3 downto 0);           --input declarations
           Cin : in std_logic;
			  C : in std_logic_vector(2 downto 0);  
			  S : out std_logic_vector(3 downto 0));            --output declarations
	        
end sum;

architecture dataflow_3 of sum is                            --architecture implementation

begin

   S(0) <= A(0) xor B(0) xor Cin;                            --S(0) = (A(0)')*B(0)*(Cin') + A(0)*(B(0)')*(Cin') + A(0)*B(0)*Cin + (A(0)')*(B(0)')*Cin
	S(1) <= A(1) xor B(1) xor C(0);                           --S(i) = (A(i)')*B(i)*(C(i-1)') + A(i)*(B(i)')*(C(i-1)') + A(i)*B(i)*C(i-1) + (A(i)')*(B(i)')*C(i-1)
	S(2) <= A(2) xor B(2) xor C(1);                           --for 1<=i<=3
	S(3) <= A(3) xor B(3) xor C(2);

end dataflow_3;