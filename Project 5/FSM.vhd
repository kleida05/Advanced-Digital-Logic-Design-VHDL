library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;


entity FSM is

 Port (    CLK, RST, PUSH, POP : in  STD_LOGIC;                      --input declaration
           Address : out  STD_LOGIC_VECTOR (3 downto 0);
			  WE : out  STD_LOGIC_VECTOR (0 downto 0);
           Empty, Full, AlmostEmpty, AlmostFull : out  STD_LOGIC);   --output declaration

end FSM;

architecture Behavioral of FSM is

type state_type is (s0,s1,s2,s3,s4,s5,s6,s7,s8,s9,s10);     --list of states declaration
signal FSM_state : state_type;                              --signal declaration
signal tempAddress : std_logic_vector(3 downto 0);          --in between signal

begin

process
begin 
	wait until CLK'EVENT AND CLK='1';                  --wait for clock's positive edge
	IF RST='1' then                                    --reset state (state0)
		WE<="0";
		AlmostEmpty<='0';
		AlmostFull<='0';
		Empty<='1';
		Full<='0';
		tempAddress<="0000";
		FSM_state<=s0;
	else
		case FSM_state is                               --check every possible state and every possible input
			when s0 =>                                   --from state0
				if (PUSH='1' and POP='0') then            --if push=1 and pop=0, push a number in the stack
					WE<="1";                               --able to write to the stack
					tempAddress<=tempAddress+1;            --move the pointer to the next position
					AlmostEmpty<='1';                      --stack is almost empty (1 number)
					AlmostFull<='0';
					Empty<='0';
					Full<='0';				
					FSM_state<=s1;                         --go to state1
				else                                      --for any other input, remain to state0
					WE<="0";
					tempAddress<=tempAddress;
					AlmostEmpty<='0';
					AlmostFull<='0';
					Empty<='1';
					Full<='0';
					FSM_state<=s0;
				end if;
				
				when s1 =>
				if (PUSH='1' and POP='0') then
					WE<="1";
					tempAddress<=tempAddress+1;
					AlmostEmpty<='1';
					AlmostFull<='0';
					Empty<='0';
					Full<='0';				
					FSM_state<=s2;
				elsif (PUSH='0' and POP='1') then       --if pop=1 and push=0, pop a number from the stack
					WE<="0";                             --unable to write to the stack
					tempAddress<=tempAddress-1;          --move the pointer to the previous position
					AlmostEmpty<='0';
					AlmostFull<='0';
					Empty<='1';
					Full<='0';
					FSM_state<=s0;
				else
				   WE<="0";
					tempAddress<=tempAddress;
					AlmostEmpty<='1';
					AlmostFull<='0';
					Empty<='0';
					Full<='0';
					FSM_state<=s1;
				end if;
				
				when s2 =>
				if (PUSH='1' and POP='0') then
					WE<="1";
					tempAddress<=tempAddress+1;
					AlmostEmpty<='1';
					AlmostFull<='0';
					Empty<='0';
					Full<='0';				
					FSM_state<=s3;
				elsif (PUSH='0' and POP='1') then
					WE<="0";
					tempAddress<=tempAddress-1;
					AlmostEmpty<='1';
					AlmostFull<='0';
					Empty<='0';
					Full<='0';
					FSM_state<=s1;
				else
				   WE<="0";
					tempAddress<=tempAddress;
					AlmostEmpty<='1';
					AlmostFull<='0';
					Empty<='0';
					Full<='0';
					FSM_state<=s2;
				end if;
				
				when s3 =>
				if (PUSH='1' and POP='0') then
					WE<="1";
					tempAddress<=tempAddress+1;
					AlmostEmpty<='0';
					AlmostFull<='0';
					Empty<='0';
					Full<='0';				
					FSM_state<=s4;
				elsif (PUSH='0' and POP='1') then
					WE<="0";
					tempAddress<=tempAddress-1;
					AlmostEmpty<='1';
					AlmostFull<='0';
					Empty<='0';
					Full<='0';
					FSM_state<=s2;
				else
				   WE<="0";
					tempAddress<=tempAddress;
					AlmostEmpty<='1';
					AlmostFull<='0';
					Empty<='0';
					Full<='0';
					FSM_state<=s3;
				end if;
				
				when s4 =>
				if (PUSH='1' and POP='0') then
					WE<="1";
					tempAddress<=tempAddress+1;
					AlmostEmpty<='0';
					AlmostFull<='0';
					Empty<='0';
					Full<='0';				
					FSM_state<=s5;
				elsif (PUSH='0' and POP='1') then
					WE<="0";
					tempAddress<=tempAddress-1;
					AlmostEmpty<='1';
					AlmostFull<='0';
					Empty<='0';
					Full<='0';
					FSM_state<=s3;
				else
				   WE<="0";
					tempAddress<=tempAddress;
					AlmostEmpty<='0';
					AlmostFull<='0';
					Empty<='0';
					Full<='0';
					FSM_state<=s4;
				end if;
				
				when s5 =>
				if (PUSH='1' and POP='0') then
					WE<="1";
					tempAddress<=tempAddress+1;
					AlmostEmpty<='0';
					AlmostFull<='0';
					Empty<='0';
					Full<='0';				
					FSM_state<=s6;
				elsif (PUSH='0' and POP='1') then
					WE<="0";
					tempAddress<=tempAddress-1;
					AlmostEmpty<='0';
					AlmostFull<='0';
					Empty<='0';
					Full<='0';
					FSM_state<=s4;
				else
				   WE<="0";
					tempAddress<=tempAddress;
					AlmostEmpty<='0';
					AlmostFull<='0';
					Empty<='0';
					Full<='0';
					FSM_state<=s5;
				end if;
				
				when s6 =>
				if (PUSH='1' and POP='0') then
					WE<="1";
					tempAddress<=tempAddress+1;
					AlmostEmpty<='0';
					AlmostFull<='1';
					Empty<='0';
					Full<='0';				
					FSM_state<=s7;
				elsif (PUSH='0' and POP='1') then
					WE<="0";
					tempAddress<=tempAddress-1;
					AlmostEmpty<='0';
					AlmostFull<='0';
					Empty<='0';
					Full<='0';
					FSM_state<=s5;
				else
				   WE<="0";
					tempAddress<=tempAddress;
					AlmostEmpty<='0';
					AlmostFull<='0';
					Empty<='0';
					Full<='0';
					FSM_state<=s6;
				end if;
				
				when s7 =>
				if (PUSH='1' and POP='0') then
					WE<="1";
					tempAddress<=tempAddress+1;
					AlmostEmpty<='0';
					AlmostFull<='1';
					Empty<='0';
					Full<='0';				
					FSM_state<=s8;
				elsif (PUSH='0' and POP='1') then
					WE<="0";
					tempAddress<=tempAddress-1;
					AlmostEmpty<='0';
					AlmostFull<='0';
					Empty<='0';
					Full<='0';
					FSM_state<=s6;
				else
				   WE<="0";
					tempAddress<=tempAddress;
					AlmostEmpty<='0';
					AlmostFull<='1';
					Empty<='0';
					Full<='0';
					FSM_state<=s7;
				end if;
				
				when s8 =>
				if (PUSH='1' and POP='0') then
					WE<="1";
					tempAddress<=tempAddress+1;
					AlmostEmpty<='0';
					AlmostFull<='1';
					Empty<='0';
					Full<='0';				
					FSM_state<=s9;
				elsif (PUSH='0' and POP='1') then
					WE<="0";
					tempAddress<=tempAddress-1;
					AlmostEmpty<='0';
					AlmostFull<='1';
					Empty<='0';
					Full<='0';
					FSM_state<=s7;
				else
				   WE<="0";
					tempAddress<=tempAddress;
					AlmostEmpty<='0';
					AlmostFull<='1';
					Empty<='0';
					Full<='0';
					FSM_state<=s8;
				end if;
				
				when s9 =>
				if (PUSH='1' and POP='0') then
					WE<="1";
					tempAddress<=tempAddress+1;
					AlmostEmpty<='0';
					AlmostFull<='0';
					Empty<='0';
					Full<='1';				
					FSM_state<=s10;
				elsif (PUSH='0' and POP='1') then
					WE<="0";
					tempAddress<=tempAddress-1;
					AlmostEmpty<='0';
					AlmostFull<='1';
					Empty<='0';
					Full<='0';
					FSM_state<=s8;
				else
				   WE<="0";
					tempAddress<=tempAddress;
					AlmostEmpty<='0';
					AlmostFull<='1';
					Empty<='0';
					Full<='0';
					FSM_state<=s9;
				end if;
				
				when s10 =>
				if (PUSH='0' and POP='1') then
					WE<="0";
					tempAddress<=tempAddress-1;
					AlmostEmpty<='0';
					AlmostFull<='1';
					Empty<='0';
					Full<='0';				
					FSM_state<=s9;
				else
				   WE<="0";
					tempAddress<=tempAddress;
					AlmostEmpty<='0';
					AlmostFull<='0';
					Empty<='0';
					Full<='1';
					FSM_state<=s10;
				end if;
						
		end case;	
	end if;		
end process;

Address<=tempAddress;         --save the pointer

end Behavioral;