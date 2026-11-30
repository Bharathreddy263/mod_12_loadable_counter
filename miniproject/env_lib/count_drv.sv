class cnt_drv;
        virtual count_if.DRV  drv_if;

        cnt_trans data2duv;

        mailbox #(cnt_trans) gen2drv;

        function new(virtual count_if.DRV drv_if,
                        mailbox #(cnt_trans) gen2drv);
                this.drv_if=drv_if;
                this.gen2drv=gen2drv;
        endfunction

        virtual task drive();
                begin

                @(drv_if.dr_cb);
                drv_if.dr_cb.rst<=data2duv.rst;
                drv_if.dr_cb.load<=data2duv.load;
                drv_if.dr_cb.bin<=data2duv.bin;
                drv_if.dr_cb.up_down<=data2duv.up_down;

                end
        endtask

        virtual task start();
                fork
                        begin
                        forever
                        begin
                                gen2drv.get(data2duv);
                                drive();
                                #10;
                        end
                        end
                join_none
        endtask
endclass