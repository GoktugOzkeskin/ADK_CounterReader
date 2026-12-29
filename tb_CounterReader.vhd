library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_CounterReader is end;
architecture test of tb_CounterReader is
    type words_t is array(0 to 47) of std_logic_vector(31 downto 0);
    signal values : words_t;
    signal clk, rstn, av, wv, br, arv, rr : std_logic := '0';
    signal awr, wr, bv, arr, rv : std_logic;
    signal aa, ra : std_logic_vector(11 downto 0);
    signal wd, rd : std_logic_vector(31 downto 0);
    signal st : std_logic_vector(3 downto 0);
    signal b, r : std_logic_vector(1 downto 0);
    signal done : boolean := false;
begin
    clk <= not clk after 5 ns when not done else '0';
    dut: entity work.ADK_CounterReader port map (
        HB_Count_01 => values(0),
        DB_Count_01 => values(1),
        HB_Count_02 => values(2),
        DB_Count_02 => values(3),
        HB_Count_03 => values(4),
        DB_Count_03 => values(5),
        HB_Count_04 => values(6),
        DB_Count_04 => values(7),
        HB_Count_05 => values(8),
        DB_Count_05 => values(9),
        HB_Count_06 => values(10),
        DB_Count_06 => values(11),
        HB_Count_07 => values(12),
        DB_Count_07 => values(13),
        HB_Count_08 => values(14),
        DB_Count_08 => values(15),
        HB_Count_09 => values(16),
        DB_Count_09 => values(17),
        HB_Count_10 => values(18),
        DB_Count_10 => values(19),
        HB_Count_11 => values(20),
        DB_Count_11 => values(21),
        HB_Count_12 => values(22),
        DB_Count_12 => values(23),
        HB_Count_13 => values(24),
        DB_Count_13 => values(25),
        HB_Count_14 => values(26),
        DB_Count_14 => values(27),
        HB_Count_15 => values(28),
        DB_Count_15 => values(29),
        HB_Count_16 => values(30),
        DB_Count_16 => values(31),
        HB_Count_17 => values(32),
        DB_Count_17 => values(33),
        HB_Count_18 => values(34),
        DB_Count_18 => values(35),
        HB_Count_19 => values(36),
        DB_Count_19 => values(37),
        HB_Count_20 => values(38),
        DB_Count_20 => values(39),
        HB_Count_21 => values(40),
        DB_Count_21 => values(41),
        HB_Count_22 => values(42),
        DB_Count_22 => values(43),
        HB_Count_23 => values(44),
        DB_Count_23 => values(45),
        HB_Count_24 => values(46),
        DB_Count_24 => values(47),
        s_axi_aclk=>clk, s_axi_aresetn=>rstn,
        s_axi_awaddr=>aa, s_axi_awprot=>"000", s_axi_awvalid=>av, s_axi_awready=>awr,
        s_axi_wdata=>wd, s_axi_wstrb=>st, s_axi_wvalid=>wv, s_axi_wready=>wr,
        s_axi_bresp=>b, s_axi_bvalid=>bv, s_axi_bready=>br,
        s_axi_araddr=>ra, s_axi_arprot=>"000", s_axi_arvalid=>arv, s_axi_arready=>arr,
        s_axi_rdata=>rd, s_axi_rresp=>r, s_axi_rvalid=>rv, s_axi_rready=>rr);

    process
        procedure tick is begin wait until rising_edge(clk); wait for 1 ns; end;
        procedure load(base:natural) is
        begin
            for i in 0 to 47 loop
                values(i) <= std_logic_vector(to_unsigned(base+i,32));
            end loop;
        end;
        procedure check(a,v:natural; resp:natural:=0) is
        begin
            ra <= std_logic_vector(to_unsigned(a,12)); arv <= '1';
            wait for 1 ns; assert arr='1' severity failure;
            tick; arv <= '0';
            for i in 0 to 1 loop
                assert rv='1' and unsigned(r)=resp and unsigned(rd)=v
                  report "read error at " & integer'image(a) severity failure;
                tick;
            end loop;
            rr <= '1'; tick; rr <= '0'; assert rv='0' severity failure;
        end;
        procedure cmd(a,v,mask,ordering:natural; resp:natural:=0) is
        begin
            aa <= std_logic_vector(to_unsigned(a,12));
            wd <= std_logic_vector(to_unsigned(v,32));
            st <= std_logic_vector(to_unsigned(mask,4));
            if ordering=1 then
                av<='1'; tick; av<='0'; tick; wv<='1';
            elsif ordering=2 then
                wv<='1'; tick; wv<='0'; tick; av<='1';
            else
                av<='1'; wv<='1';
            end if;
            tick; av<='0'; wv<='0'; tick;
            for i in 0 to 1 loop
                assert bv='1' and unsigned(b)=resp severity failure;
                tick;
            end loop;
            br<='1'; tick; br<='0'; assert bv='0' severity failure;
        end;
    begin
        load(100); tick; tick; rstn<='1'; tick;
        check(4,0); check(8,0);
        cmd(0,1,14,0); check(4,0);
        cmd(0,1,15,1); load(200); check(4,1);
        for i in 0 to 47 loop check(8+4*i,100+i); end loop;
        cmd(0,0,15,0); check(8,100);
        cmd(0,1,1,2); load(300);
        for i in 0 to 47 loop check(8+4*i,200+i); end loop;
        cmd(0,1,15,0); check(196,347);
        cmd(8,1,15,0,2); check(200,0,2); check(9,0,2);
        rstn<='0'; tick; rstn<='1'; tick; check(4,0); check(196,0);
        report "PASS - 48 counters, capture, AW/W order, stalls, WSTRB, errors, reset";
        done <= true; wait;
    end process;
end;
