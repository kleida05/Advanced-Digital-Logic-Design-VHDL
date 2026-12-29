library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity FSM is                                   
    Port ( Clk, RST, A, B : in  STD_LOGIC;                     --input declarations
           Control : out  STD_LOGIC_VECTOR (2 downto 0));      --output declarations
end FSM;

architecture Behavioral of FSM is

type state is (state0, state1, state2, state3, state4);        --list of states declaration
signal FSM_state: state;                                       --signal declaration

begin

process

begin

WAIT UNTIL Clk'EVENT AND Clk = '1' ;                    --wait for clock's positive edge

if RST='1' then                                         --reset on: go to initial state (state0)

  FSM_state <= state0;
  Control <= "000";

else
   
	case FSM_state is                   					  --check every possible state and every possible input
	
	     when state0 =>             							  --from state0
		  
		      if (A='1') and (B='0')  then                --for input "10" go to state1
				 FSM_state <= state1;
			  elsif (A='0') and (B='1') then               --for input "01" go to state4
				 FSM_state <= state4;
			  else                                         --for inputs "00" or "11" go to state0
				 FSM_state <= state0;
			  end if;
	
	     when state1 =>            
		  
		      if (A='1') and (B='0') then             
				 FSM_state <= state2;
			  elsif (A='0') and (B='1') then
				 FSM_state <= state0;
			  else
				 FSM_state <= state1;
			  end if;
	
	     when state2 =>           
		  
		      if (A='1') and (B='0') then             
				 FSM_state <= state3;
			  elsif (A='0') and (B='1') then
				 FSM_state <= state1;
			  else
				 FSM_state <= state2;
			  end if;
		 	  
		 when state3 =>            
		  
		      if (A='1') and (B='0') then             
				 FSM_state <= state4;
			  elsif (A='0') and (B='1') then
				 FSM_state <= state2;
			  else
				 FSM_state <= state3;
			  end if;

		 when state4 =>            
		  
		      if (A='1') and (B='0') then             
				 FSM_state <= state0;
			  elsif (A='0') and (B='1') then
				 FSM_state <= state3;
			  else
				 FSM_state <= state4;
			  end if;		
		
		 when others =>                                  --if you accidentally go to states: 101, 110 or 111
       
      	  FSM_state <= state0;                        --return to initial state (state0)
		
	end case;	
	
end if;
	
if (FSM_state=state4 and (A='1' and B='0')) or (FSM_state=state0 and (A='0' and B='0')) or (FSM_state=state0 and (A='1' and B='1')) or (FSM_state=state1 and (A='0' and B='1')) then	
	Control <= "000";
elsif (FSM_state=state0 and (A='1' and B='0')) or (FSM_state=state1 and (A='0' and B='0')) or (FSM_state=state1 and (A='1' and B='1')) or (FSM_state=state2 and (A='0' and B='1')) then
   Control <= "001";
elsif (FSM_state=state1 and (A='1' and B='0')) or (FSM_state=state2 and (A='0' and B='0')) or (FSM_state=state2 and (A='1' and B='1')) or (FSM_state=state3 and (A='0' and B='1')) then
   Control <= "010";
elsif (FSM_state=state2 and (A='1' and B='0')) or (FSM_state=state3 and (A='0' and B='0')) or (FSM_state=state3 and (A='1' and B='1')) or (FSM_state=state4 and (A='0' and B='1')) then
   Control <= "011";
else
   Control <= "100";
end if;	
	
end process;

end Behavioral;