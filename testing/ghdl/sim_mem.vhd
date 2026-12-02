library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use std.textio.all;

entity mem is
    generic(DATA_WIDTH : natural := 32;
            ADDR_WIDTH : natural := 10;
            BYTE_WIDTH : natural := 8);
    port(clk  : in std_logic;
         addr : in std_logic_vector((ADDR_WIDTH-1) downto 0);
         data : in std_logic_vector((DATA_WIDTH-1) downto 0);
         be   : in std_logic_vector(3 downto 0);
         we   : in std_logic := '1';
         q    : out std_logic_vector((DATA_WIDTH-1) downto 0));
end mem;

architecture sim of mem is

    subtype word_t is std_logic_vector((DATA_WIDTH-1) downto 0);
    type memory_t is array(2**ADDR_WIDTH-1 downto 0) of word_t;

    constant c_tag : integer := 0;

    function pick_file(p : string) return string is
    begin
        for i in p'low to p'high - 3 loop
            if p(i to i + 3) = "imem" then
                return "imem.hex";
            end if;
        end loop;
        return "dmem.hex";
    end function;

    impure function init_ram(fname : string) return memory_t is
        file f : text;
        variable st : file_open_status;
        variable l : line;
        variable w : std_logic_vector(31 downto 0);
        variable good : boolean;
        variable r : memory_t := (others => (others => '0'));
        variable i : integer := 0;
    begin
        file_open(st, f, fname, read_mode);
        if st /= open_ok then
            return r;
        end if;
        while not endfile(f) and i < 2**ADDR_WIDTH loop
            readline(f, l);
            hread(l, w, good);
            if good then
                r(i) := w;
                i := i + 1;
            end if;
        end loop;
        file_close(f);
        return r;
    end function;

    signal ram : memory_t := init_ram(pick_file(c_tag'path_name));

begin

    process(clk)
    begin
        if rising_edge(clk) then
            if we = '1' then
                if be(0) = '1' then ram(to_integer(unsigned(addr)))(7 downto 0) <= data(7 downto 0); end if;
                if be(1) = '1' then ram(to_integer(unsigned(addr)))(15 downto 8) <= data(15 downto 8); end if;
                if be(2) = '1' then ram(to_integer(unsigned(addr)))(23 downto 16) <= data(23 downto 16); end if;
                if be(3) = '1' then ram(to_integer(unsigned(addr)))(31 downto 24) <= data(31 downto 24); end if;
            end if;
        end if;
    end process;

    q <= ram(to_integer(unsigned(addr)));

end sim;
