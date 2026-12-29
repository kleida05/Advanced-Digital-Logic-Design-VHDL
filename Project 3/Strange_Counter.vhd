library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;use IEEE.STD_LOGIC_UNSIGNED.ALL;


entity Strange_Counter is                                   --input declarations
    Port ( Clk, RST : in  STD_LOGIC;
           Control : in  STD_LOGIC_VECTOR (2 downto 0);
           Count : out  STD_LOGIC_VECTOR (7 downto 0);      --output declarations
           Overflow, Underflow, Valid : out  STD_LOGIC);
end Strange_Counter;

architecture Behavioral of Strange_Counter is

signal CountTemp:STD_LOGIC_VECTOR (7 downto 0);             --in between temporary signals
signal OverflowTemp,UnderflowTemp,ValidTemp:STD_LOGIC;

begin
process
begin

WAIT UNTIL Clk'EVENT AND Clk = '1' ;        --wait for clock's positive edge

if RST='1' then                             --reset on: set everything to 0 except from valid

   CountTemp<="00000000";
	OverflowTemp<='0';
	UnderflowTemp<='0';
	ValidTemp<='1';

else
   
	if Validtemp='1' then                    --check if valid is 1
	
	     if Control="000" then               --step -5
		  
		      if CountTemp<5 then             --check for underflow
				  UnderflowTemp<='1';
				  ValidTemp<='0';
			   else
				  CountTemp<=CountTemp-5;
			   end if;
	
	     elsif Control="001" then            --step -2
		  
		      if CountTemp<2 then             --check for underflow
				  UnderflowTemp<='1';
				  ValidTemp<='0';
			   else
				  CountTemp<=CountTemp-2;
			   end if;
	
	     elsif Control="010" then            --step 0
		  
		      CountTemp<=CountTemp;
	
	     elsif	Control="011" then           --step +1
		  
		      if CountTemp>254 then           --check for overflow
				  OverflowTemp<='1';
				  ValidTemp<='0';
			   else	
				  CountTemp<=CountTemp+1;
			   end if;
	
	     elsif Control="100"	then          --step +2
		  
		      if CountTemp>253 then           --check for overflow
				  OverflowTemp<='1';
				  ValidTemp<='0';
			   else	
				  CountTemp<=CountTemp+2;
			   end if;
	
	     elsif Control="101"	then          --step +5
		  		  
		      if CountTemp>250 then           --check for overflow
				  OverflowTemp<='1';
				  ValidTemp<='0';
			   else	
				  CountTemp<=CountTemp+5;
			   end if;
	
	     elsif Control="110"	then          --step +6
		  		  
		      if CountTemp>249 then           --check for overflow
				  OverflowTemp<='1';
				  ValidTemp<='0';
			   else	
				  CountTemp<=CountTemp+6;
			   end if;
	
	     else                                --step +12
		  		  
		      if CountTemp>243 then           --check for overflow
				  OverflowTemp<='1';
				  ValidTemp<='0';
			   else	
				  CountTemp<=CountTemp+12;
			   end if;
		
		  end if;
		
   else
	
	  CountTemp<=CountTemp;                  --freeze system if valid is 0
		
	end if;
	

end if;
	
end process;

Count<=CountTemp;                           --set variables at each clock circle         
Valid<=ValidTemp;	
Underflow<=UnderflowTemp;
Overflow<=OverflowTemp;

end Behavioral;

