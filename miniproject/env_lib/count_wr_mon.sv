class cnt_wr_mon;
        virtual count_if.WR_MON wr_mon_if;

        cnt_trans data2rm;
        cnt_trans wr_data;

        mailbox #(cnt_trans) mon2rm;

        function new(virtual count_if.WR_MON wr_mon_if,
                mailbox #(cnt_trans) mon2rm);
                this.wr_mon_if=wr_mon_if;
                this.mon2rm=mon2rm;
                wr_data=new();
        endfunction

        virtual task monitor();
                @(wr_mon_if.wr_cb);
                begin
                        wr_data.rst<=wr_mon_if.wr_cb.rst;
                        wr_data.load<=wr_mon_if.wr_cb.load;
                        wr_data.bin<=wr_mon_if.wr_cb.bin;
                        wr_data.up_down<=wr_mon_if.wr_cb.up_down;
                        wr_data.display("WRITE MONITOR DATA");
                end
        endtask

        virtual task start();
                fork
                begin
                        forever
                        begin
                                monitor();
                                data2rm=new wr_data;
                                mon2rm.put(data2rm);
                        end
                end
                join_none
        endtask
endclass