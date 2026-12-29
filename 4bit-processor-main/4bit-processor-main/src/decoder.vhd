-- decoder.vhd
-- Owner: M6   Name: Nour Eldin Mohamed AbdelAZIZ
-- Only ieee.std_logic_1164 is allowed (no numeric_std, no +, -, sll, srl).
library ieee;
use ieee.std_logic_1164.all;

entity decoder is
  port (
  
    opcode : in std_logic_vector(3 downto 0);
    sel_add : out std_logic;
    sel_sub : out std_logic;
    sel_inc : out std_logic;
    sel_dec : out std_logic;
    sel_rotr : out std_logic;
    sel_rotl : out std_logic;
    sel_merge : out std_logic;
    sel_shl : out std_logic
  );
end entity decoder;

architecture structural of decoder is
begin
  -- No changes in port names 

process (opcode)
begin 
		sel_add   <= '0';
      
		sel_sub   <= '0';
		   
		sel_inc   <= '0';
        
		sel_dec   <= '0';
        
		sel_rotr  <= '0';
        
		sel_rotl  <= '0';
        
		sel_merge <= '0';
        
		sel_shl   <= '0';
  
case opcode is
  
	WHEN "0000" => sel_add <= '1' ;
	
	WHEN "0001" => sel_sub <= '1' ;
	
	WHEN "0010" => sel_inc <= '1' ;
	
	WHEN "0011" => sel_dec <= '1' ;
	
	WHEN "0100" => sel_rotr <= '1' ;
	
	WHEN "0101" => sel_rotl <= '1' ;
	
	WHEN "0110" => sel_merge <= '1' ;
	
	WHEN "1000" => sel_shl <= '1' ;
	
	WHEN "0111" => null  ;
	
	when others => null ; 
	
end case ; 
	

end process ;	
  end architecture structural;
