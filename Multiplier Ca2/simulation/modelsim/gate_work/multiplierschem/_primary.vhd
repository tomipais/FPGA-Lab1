library verilog;
use verilog.vl_types.all;
entity multiplierschem is
    port(
        a1              : in     vl_logic;
        a0              : in     vl_logic;
        b1              : in     vl_logic;
        b0              : in     vl_logic;
        CLK             : in     vl_logic;
        alim            : in     vl_logic;
        r0              : out    vl_logic;
        c0              : out    vl_logic;
        c1              : out    vl_logic;
        c2              : out    vl_logic;
        r3              : out    vl_logic;
        r2              : out    vl_logic;
        r1              : out    vl_logic
    );
end multiplierschem;
