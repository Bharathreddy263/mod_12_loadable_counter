
import cnt_pkg::*;
class cnt_trans1 extends cnt_trans;
        constraint c1{rst dist{0:=80,1:=20};}
endclass

class cnt_test;

        env env_h;

    virtual count_if.DRV drv_if;
    virtual count_if.WR_MON wr_mon_if;
    virtual count_if.RD_MON rd_mon_if;


    function new(virtual count_if.DRV drv_if,
                 virtual count_if.WR_MON wr_mon_if,
                 virtual count_if.RD_MON rd_mon_if);

        this.drv_if = drv_if;
        this.wr_mon_if = wr_mon_if;
        this.rd_mon_if = rd_mon_if;

        env_h = new(drv_if, wr_mon_if, rd_mon_if);

    endfunction

    virtual task build_and_run();
        number_of_transactions=100;
        env_h.build();
        env_h.run();
        $finish;
    endtask

endclass