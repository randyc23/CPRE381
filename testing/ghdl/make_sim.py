import re
import sys

top_src, top_dst, tb_src, tb_dst = sys.argv[1:5]

DBG_PORTS = """       oALUOut         : out std_logic_vector(N-1 downto 0);
       dbg_RegWr       : out std_logic;
       dbg_RegWrAddr   : out std_logic_vector(4 downto 0);
       dbg_RegWrData   : out std_logic_vector(N-1 downto 0);
       dbg_DMemWr      : out std_logic;
       dbg_DMemAddr    : out std_logic_vector(N-1 downto 0);
       dbg_DMemData    : out std_logic_vector(N-1 downto 0);
       dbg_DMemBE      : out std_logic_vector(3 downto 0);
       dbg_Halt        : out std_logic;
       dbg_Ovfl        : out std_logic;
       dbg_FwdA        : out std_logic_vector(1 downto 0);
       dbg_FwdB        : out std_logic_vector(1 downto 0);
       dbg_FwdM        : out std_logic;
       dbg_LoadUse     : out std_logic;
       dbg_Ctrl        : out std_logic;
       dbg_AndlinkMEM  : out std_logic)"""


def load(path):
    with open(path, encoding='utf8') as fh:
        return fh.read().replace('\r\n', '\n')


s = load(top_src)
a = "       oALUOut         : out std_logic_vector(N-1 downto 0));\nend  RISCV_Processor;"
assert s.count(a) == 1, "top-level port list not found"
s = s.replace(a, DBG_PORTS + ";\nend  RISCV_Processor;")
b = "begin\n  s_Ovfl <= '0';\n"
assert s.count(b) == 1, "architecture begin not found"
s = s.replace(b, b + """  dbg_RegWr <= s_RegWr; dbg_RegWrAddr <= s_RegWrAddr; dbg_RegWrData <= s_RegWrData;
  dbg_DMemWr <= s_DMemWr; dbg_DMemAddr <= s_DMemAddr; dbg_DMemData <= s_DMemData; dbg_DMemBE <= s_DMemBE;
  dbg_Halt <= s_Halt; dbg_Ovfl <= s_Ovfl;
  dbg_FwdA <= s_ForwardA; dbg_FwdB <= s_ForwardB; dbg_FwdM <= s_ForwardM;
  dbg_LoadUse <= s_load_use; dbg_Ctrl <= s_ctrl_taken; dbg_AndlinkMEM <= s_andlink_MEM;
""")
with open(top_dst, 'w', encoding='utf8') as fh:
    fh.write(s)

t = load(tb_src)
c = "       oALUOut         : out std_logic_vector(N-1 downto 0));\nend component;"
assert t.count(c) == 1, "tb component not found"
t = t.replace(c, DBG_PORTS + """;
end component;
signal memWr, regWr, halt, ovfl : std_logic;
signal memAddr, memData, regWrData : std_logic_vector(N-1 downto 0);
signal memBE : std_logic_vector(3 downto 0);
signal regWrAddr : std_logic_vector(4 downto 0);
signal fwdA, fwdB : std_logic_vector(1 downto 0);
signal fwdM, loadUse, ctrlTaken, andlinkMEM : std_logic;""")
d = "            oALUOut   => alu_out);"
assert t.count(d) == 1, "tb port map not found"
t = t.replace(d, """            oALUOut   => alu_out,
            dbg_RegWr => regWr, dbg_RegWrAddr => regWrAddr, dbg_RegWrData => regWrData,
            dbg_DMemWr => memWr, dbg_DMemAddr => memAddr, dbg_DMemData => memData, dbg_DMemBE => memBE,
            dbg_Halt => halt, dbg_Ovfl => ovfl,
            dbg_FwdA => fwdA, dbg_FwdB => fwdB, dbg_FwdM => fwdM,
            dbg_LoadUse => loadUse, dbg_Ctrl => ctrlTaken, dbg_AndlinkMEM => andlinkMEM);""")
t = re.sub(r"\n\s*alias \w+ is <<signal[^\n]*", "", t)

e = "    variable cycle_cnt : integer := 0;\n"
assert t.count(e) == 1, "cycle_cnt variable not found"
t = t.replace(e, e + """    file cov_file : TEXT open WRITE_MODE is "coverage.txt";
    variable cov_line : LINE;
    variable n_fa_mem, n_fa_wb, n_fb_mem, n_fb_wb, n_fm, n_lu, n_ctrl, n_link : integer := 0;
""")
f = "      if (rising_edge(CLK) and (reset_done = '1')) then\n"
assert t.count(f) == 1, "rising edge block not found"
t = t.replace(f, f + """        if fwdA = "10" then n_fa_mem := n_fa_mem + 1; end if;
        if fwdA = "01" then n_fa_wb := n_fa_wb + 1; end if;
        if fwdB = "10" then n_fb_mem := n_fb_mem + 1; end if;
        if fwdB = "01" then n_fb_wb := n_fb_wb + 1; end if;
        if fwdM = '1' then n_fm := n_fm + 1; end if;
        if loadUse = '1' then n_lu := n_lu + 1; end if;
        if ctrlTaken = '1' then n_ctrl := n_ctrl + 1; end if;
        if andlinkMEM = '1' and (fwdA = "10" or fwdB = "10") then n_link := n_link + 1; end if;
""")
g = "        if (halt = '1') then\n"
assert t.count(g) == 1, "halt block not found"
t = t.replace(g, g + """            write(cov_line, string'("FA_EXMEM=")); write(cov_line, n_fa_mem);
            write(cov_line, string'(" FA_MEMWB=")); write(cov_line, n_fa_wb);
            write(cov_line, string'(" FB_EXMEM=")); write(cov_line, n_fb_mem);
            write(cov_line, string'(" FB_MEMWB=")); write(cov_line, n_fb_wb);
            write(cov_line, string'(" FM=")); write(cov_line, n_fm);
            write(cov_line, string'(" LOADUSE=")); write(cov_line, n_lu);
            write(cov_line, string'(" CTRL=")); write(cov_line, n_ctrl);
            write(cov_line, string'(" LINKFWD=")); write(cov_line, n_link);
            writeline(cov_file, cov_line);
            file_close(cov_file);
""")
with open(tb_dst, 'w', encoding='utf8') as fh:
    fh.write(t)
print("ok")
