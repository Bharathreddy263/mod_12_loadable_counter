class cnt_rd_mon;
        virtual count_if.RD_MON rd_mon_if;

        cnt_trans data2sb;
        cnt_trans rd_data;

        mailbox #(cnt_trans) mon2sb;

        function new(virtual count_if.RD_MON rd_mon_if,
                mailbox #(cnt_trans) mon2sb);
                this.rd_mon_if=rd_mon_if;
                this.mon2sb=mon2sb;
                rd_data=new();
        endfunction

        virtual task monitor();
                @(rd_mon_if.rd_cb);
                begin
                        rd_data.count<=rd_mon_if.rd_cb.count;
                        rd_data.display("READ MONITOR DATA");
                end
        endtask

        virtual task start();
                fork
                begin
                        forever
                        begin
                                monitor();
                        data2sb=new rd_data;
                                mon2sb.put(data2sb);
                        end
                end
                join_none
        endtask
endclass