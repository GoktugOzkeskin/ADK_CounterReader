-- 24 HB/DB pairs. All inputs MUST be synchronous to s_axi_aclk.
-- AXI4-Lite, 32-bit data, 4 KiB address window, aligned accesses only.
-- Write 1 to 0x00 to capture. Read 0x04 bit 0 for snapshot valid.
-- Block n (1..24): HB = 8*n, DB = 8*n+4. Byte offsets.
-- A read accepted on the capture edge observes the previous snapshot.
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ADK_CounterReader is
    port (
        HB_Count_01 : in std_logic_vector(31 downto 0);
        DB_Count_01 : in std_logic_vector(31 downto 0);
        HB_Count_02 : in std_logic_vector(31 downto 0);
        DB_Count_02 : in std_logic_vector(31 downto 0);
        HB_Count_03 : in std_logic_vector(31 downto 0);
        DB_Count_03 : in std_logic_vector(31 downto 0);
        HB_Count_04 : in std_logic_vector(31 downto 0);
        DB_Count_04 : in std_logic_vector(31 downto 0);
        HB_Count_05 : in std_logic_vector(31 downto 0);
        DB_Count_05 : in std_logic_vector(31 downto 0);
        HB_Count_06 : in std_logic_vector(31 downto 0);
        DB_Count_06 : in std_logic_vector(31 downto 0);
        HB_Count_07 : in std_logic_vector(31 downto 0);
        DB_Count_07 : in std_logic_vector(31 downto 0);
        HB_Count_08 : in std_logic_vector(31 downto 0);
        DB_Count_08 : in std_logic_vector(31 downto 0);
        HB_Count_09 : in std_logic_vector(31 downto 0);
        DB_Count_09 : in std_logic_vector(31 downto 0);
        HB_Count_10 : in std_logic_vector(31 downto 0);
        DB_Count_10 : in std_logic_vector(31 downto 0);
        HB_Count_11 : in std_logic_vector(31 downto 0);
        DB_Count_11 : in std_logic_vector(31 downto 0);
        HB_Count_12 : in std_logic_vector(31 downto 0);
        DB_Count_12 : in std_logic_vector(31 downto 0);
        HB_Count_13 : in std_logic_vector(31 downto 0);
        DB_Count_13 : in std_logic_vector(31 downto 0);
        HB_Count_14 : in std_logic_vector(31 downto 0);
        DB_Count_14 : in std_logic_vector(31 downto 0);
        HB_Count_15 : in std_logic_vector(31 downto 0);
        DB_Count_15 : in std_logic_vector(31 downto 0);
        HB_Count_16 : in std_logic_vector(31 downto 0);
        DB_Count_16 : in std_logic_vector(31 downto 0);
        HB_Count_17 : in std_logic_vector(31 downto 0);
        DB_Count_17 : in std_logic_vector(31 downto 0);
        HB_Count_18 : in std_logic_vector(31 downto 0);
        DB_Count_18 : in std_logic_vector(31 downto 0);
        HB_Count_19 : in std_logic_vector(31 downto 0);
        DB_Count_19 : in std_logic_vector(31 downto 0);
        HB_Count_20 : in std_logic_vector(31 downto 0);
        DB_Count_20 : in std_logic_vector(31 downto 0);
        HB_Count_21 : in std_logic_vector(31 downto 0);
        DB_Count_21 : in std_logic_vector(31 downto 0);
        HB_Count_22 : in std_logic_vector(31 downto 0);
        DB_Count_22 : in std_logic_vector(31 downto 0);
        HB_Count_23 : in std_logic_vector(31 downto 0);
        DB_Count_23 : in std_logic_vector(31 downto 0);
        HB_Count_24 : in std_logic_vector(31 downto 0);
        DB_Count_24 : in std_logic_vector(31 downto 0);
        s_axi_aclk : in std_logic;
        s_axi_aresetn : in std_logic;
        s_axi_awaddr : in std_logic_vector(11 downto 0);
        s_axi_awprot : in std_logic_vector(2 downto 0);
        s_axi_awvalid : in std_logic;
        s_axi_awready : out std_logic;
        s_axi_wdata : in std_logic_vector(31 downto 0);
        s_axi_wstrb : in std_logic_vector(3 downto 0);
        s_axi_wvalid : in std_logic;
        s_axi_wready : out std_logic;
        s_axi_bresp : out std_logic_vector(1 downto 0);
        s_axi_bvalid : out std_logic;
        s_axi_bready : in std_logic;
        s_axi_araddr : in std_logic_vector(11 downto 0);
        s_axi_arprot : in std_logic_vector(2 downto 0);
        s_axi_arvalid : in std_logic;
        s_axi_arready : out std_logic;
        s_axi_rdata : out std_logic_vector(31 downto 0);
        s_axi_rresp : out std_logic_vector(1 downto 0);
        s_axi_rvalid : out std_logic;
        s_axi_rready : in std_logic
    );
    attribute X_INTERFACE_INFO : string;
    attribute X_INTERFACE_PARAMETER : string;
    attribute X_INTERFACE_INFO of s_axi_aclk : signal is "xilinx.com:signal:clock:1.0 s_axi_aclk CLK";
    attribute X_INTERFACE_PARAMETER of s_axi_aclk : signal is "ASSOCIATED_BUSIF S_AXI, ASSOCIATED_RESET s_axi_aresetn";
    attribute X_INTERFACE_INFO of s_axi_aresetn : signal is "xilinx.com:signal:reset:1.0 s_axi_aresetn RST";
    attribute X_INTERFACE_PARAMETER of s_axi_aresetn : signal is "POLARITY ACTIVE_LOW";
    attribute X_INTERFACE_INFO of s_axi_awaddr : signal is "xilinx.com:interface:aximm:1.0 S_AXI AWADDR";
    attribute X_INTERFACE_INFO of s_axi_awprot : signal is "xilinx.com:interface:aximm:1.0 S_AXI AWPROT";
    attribute X_INTERFACE_INFO of s_axi_awvalid : signal is "xilinx.com:interface:aximm:1.0 S_AXI AWVALID";
    attribute X_INTERFACE_INFO of s_axi_awready : signal is "xilinx.com:interface:aximm:1.0 S_AXI AWREADY";
    attribute X_INTERFACE_INFO of s_axi_wdata : signal is "xilinx.com:interface:aximm:1.0 S_AXI WDATA";
    attribute X_INTERFACE_INFO of s_axi_wstrb : signal is "xilinx.com:interface:aximm:1.0 S_AXI WSTRB";
    attribute X_INTERFACE_INFO of s_axi_wvalid : signal is "xilinx.com:interface:aximm:1.0 S_AXI WVALID";
    attribute X_INTERFACE_INFO of s_axi_wready : signal is "xilinx.com:interface:aximm:1.0 S_AXI WREADY";
    attribute X_INTERFACE_INFO of s_axi_bresp : signal is "xilinx.com:interface:aximm:1.0 S_AXI BRESP";
    attribute X_INTERFACE_INFO of s_axi_bvalid : signal is "xilinx.com:interface:aximm:1.0 S_AXI BVALID";
    attribute X_INTERFACE_INFO of s_axi_bready : signal is "xilinx.com:interface:aximm:1.0 S_AXI BREADY";
    attribute X_INTERFACE_INFO of s_axi_araddr : signal is "xilinx.com:interface:aximm:1.0 S_AXI ARADDR";
    attribute X_INTERFACE_INFO of s_axi_arprot : signal is "xilinx.com:interface:aximm:1.0 S_AXI ARPROT";
    attribute X_INTERFACE_INFO of s_axi_arvalid : signal is "xilinx.com:interface:aximm:1.0 S_AXI ARVALID";
    attribute X_INTERFACE_INFO of s_axi_arready : signal is "xilinx.com:interface:aximm:1.0 S_AXI ARREADY";
    attribute X_INTERFACE_INFO of s_axi_rdata : signal is "xilinx.com:interface:aximm:1.0 S_AXI RDATA";
    attribute X_INTERFACE_INFO of s_axi_rresp : signal is "xilinx.com:interface:aximm:1.0 S_AXI RRESP";
    attribute X_INTERFACE_INFO of s_axi_rvalid : signal is "xilinx.com:interface:aximm:1.0 S_AXI RVALID";
    attribute X_INTERFACE_INFO of s_axi_rready : signal is "xilinx.com:interface:aximm:1.0 S_AXI RREADY";
    attribute X_INTERFACE_PARAMETER of s_axi_awaddr : signal is "XIL_INTERFACENAME S_AXI, PROTOCOL AXI4LITE, DATA_WIDTH 32, ADDR_WIDTH 12";
end entity;

architecture rtl of ADK_CounterReader is
    type words_t is array (0 to 47) of std_logic_vector(31 downto 0);
    signal live, snapshot : words_t;
    signal captured, aw_full, w_full, bv, rv : std_logic;
    signal addr : std_logic_vector(11 downto 0);
    signal trigger : std_logic;
    signal aw_ok, w_ok, ar_ok : std_logic;
begin
    live( 0) <= HB_Count_01;
    live( 1) <= DB_Count_01;
    live( 2) <= HB_Count_02;
    live( 3) <= DB_Count_02;
    live( 4) <= HB_Count_03;
    live( 5) <= DB_Count_03;
    live( 6) <= HB_Count_04;
    live( 7) <= DB_Count_04;
    live( 8) <= HB_Count_05;
    live( 9) <= DB_Count_05;
    live(10) <= HB_Count_06;
    live(11) <= DB_Count_06;
    live(12) <= HB_Count_07;
    live(13) <= DB_Count_07;
    live(14) <= HB_Count_08;
    live(15) <= DB_Count_08;
    live(16) <= HB_Count_09;
    live(17) <= DB_Count_09;
    live(18) <= HB_Count_10;
    live(19) <= DB_Count_10;
    live(20) <= HB_Count_11;
    live(21) <= DB_Count_11;
    live(22) <= HB_Count_12;
    live(23) <= DB_Count_12;
    live(24) <= HB_Count_13;
    live(25) <= DB_Count_13;
    live(26) <= HB_Count_14;
    live(27) <= DB_Count_14;
    live(28) <= HB_Count_15;
    live(29) <= DB_Count_15;
    live(30) <= HB_Count_16;
    live(31) <= DB_Count_16;
    live(32) <= HB_Count_17;
    live(33) <= DB_Count_17;
    live(34) <= HB_Count_18;
    live(35) <= DB_Count_18;
    live(36) <= HB_Count_19;
    live(37) <= DB_Count_19;
    live(38) <= HB_Count_20;
    live(39) <= DB_Count_20;
    live(40) <= HB_Count_21;
    live(41) <= DB_Count_21;
    live(42) <= HB_Count_22;
    live(43) <= DB_Count_22;
    live(44) <= HB_Count_23;
    live(45) <= DB_Count_23;
    live(46) <= HB_Count_24;
    live(47) <= DB_Count_24;

    -- Accept AW and W independently, with one pending write at a time.
    aw_ok <= s_axi_aresetn and not aw_full and not bv;
    w_ok  <= s_axi_aresetn and not w_full and not bv;
    ar_ok <= s_axi_aresetn and not rv;
    s_axi_awready <= aw_ok;
    s_axi_wready  <= w_ok;
    s_axi_arready <= ar_ok;
    s_axi_bvalid  <= bv;
    s_axi_rvalid  <= rv;

    process(s_axi_aclk)
    begin
        if rising_edge(s_axi_aclk) then
            if s_axi_aresetn = '0' then
                captured <= '0';
                aw_full <= '0';
                w_full <= '0';
                bv <= '0';
                s_axi_bresp <= "00";
            else
                if aw_ok = '1' and s_axi_awvalid = '1' then
                    addr <= s_axi_awaddr;
                    aw_full <= '1';
                end if;
                if w_ok = '1' and s_axi_wvalid = '1' then
                    trigger <= s_axi_wstrb(0) and s_axi_wdata(0);
                    w_full <= '1';
                end if;
                if bv = '1' and s_axi_bready = '1' then
                    bv <= '0';
                end if;
                if aw_full = '1' and w_full = '1' then
                    aw_full <= '0';
                    w_full <= '0';
                    bv <= '1';
                    s_axi_bresp <= "10"; -- SLVERR for non-command writes
                    if addr = x"000" then
                        s_axi_bresp <= "00";
                        if trigger = '1' then
                            snapshot <= live;
                            captured <= '1';
                        end if;
                    end if;
                end if;
            end if;
        end if;
    end process;

    -- Mask the snapshot until the first command. No reset fanout to 1536 bits.
    process(s_axi_aclk)
        variable offset : natural range 0 to 4095;
    begin
        if rising_edge(s_axi_aclk) then
            if s_axi_aresetn = '0' then
                rv <= '0';
                s_axi_rdata <= (others => '0');
                s_axi_rresp <= "00";
            elsif ar_ok = '1' and s_axi_arvalid = '1' then
                offset := to_integer(unsigned(s_axi_araddr));
                rv <= '1';
                s_axi_rdata <= (others => '0');
                s_axi_rresp <= "00";
                if offset = 4 then
                    s_axi_rdata(0) <= captured;
                elsif offset >= 8 and offset <= 196 and offset mod 4 = 0 then
                    if captured = '1' then
                        s_axi_rdata <= snapshot(offset / 4 - 2);
                    end if;
                elsif offset /= 0 then
                    s_axi_rresp <= "10";
                end if;
            elsif rv = '1' and s_axi_rready = '1' then
                rv <= '0';
            end if;
        end if;
    end process;
end architecture;
