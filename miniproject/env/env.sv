class env;
        virtual count_if.DRV drv_if;
        virtual count_if.WR_MON wr_mon_if;
        virtual count_if.RD_MON rd_mon_if;

        mailbox #(cnt_trans) gen2drv=new();
        mailbox #(cnt_trans) mon2rm=new();
        mailbox #(cnt_trans) mon2sb=new();
        mailbox #(cnt_trans) rm2sb=new();

        cnt_gen      gen_h;
        cnt_drv      drv_h;
        cnt_wr_mon   wr_mon_h;
        cnt_rd_mon   rd_mon_h;
        cnt_ref      ref_h;
        cnt_sb  sb_h;

        function new(virtual count_if.DRV drv_if,
                        virtual count_if.WR_MON wr_mon_if,
                        virtual count_if.RD_MON rd_mon_if);
                this.drv_if=drv_if;
                this.wr_mon_if=wr_mon_if;
                this.rd_mon_if=rd_mon_if;
        endfunction

        virtual task build();
                gen_h =new(gen2drv);
                drv_h=new(drv_if,gen2drv);
                wr_mon_h=new(wr_mon_if,mon2rm);
                rd_mon_h=new(rd_mon_if,mon2sb);
                ref_h=new(mon2rm,rm2sb);
                sb_h=new(rm2sb,mon2sb);
        endtask

        virtual task reset_duv();
                @(drv_if.dr_cb);
                drv_if.dr_cb.rst<=1'b1;
                repeat(2)
          begin
                        @(drv_if.dr_cb);
                        drv_if.dr_cb.rst<=1'b0;
                        @(drv_if.dr_cb);
                        end
        endtask

        virtual task start();
                gen_h.start;
                drv_h.start;
                wr_mon_h.start;
                rd_mon_h.start;
                ref_h.start;
                sb_h.start;
        endtask

        virtual task stop();
                wait(sb_h.DONE.triggered);
        endtask

        virtual task run();
                start();
                reset_duv();
                stop();
                sb_h.report();
        endtask
endclass