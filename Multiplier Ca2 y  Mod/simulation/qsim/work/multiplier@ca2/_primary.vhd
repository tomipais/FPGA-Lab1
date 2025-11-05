library verilog;
use verilog.vl_types.all;
entity multiplierCa2 is
    port(
        a0              : in     vl_logic;
        a1              : in     vl_logic;
        b0              : in     vl_logic;
        b1              : in     vl_logic;
        s               : in     vl_logic;
        CLK             : in     vl_logic;
        r0s             : out    vl_logic;
        r1s             : out    vl_logic;
        r2s             : out    vl_logic;
        r3s             : out    vl_logic;
        r0u             : out    vl_logic;
        r1u             : out    vl_logic;
        r2u             : out    vl_logic;
        r3u             : out    vl_logic
    );
end multiplierCa2;
