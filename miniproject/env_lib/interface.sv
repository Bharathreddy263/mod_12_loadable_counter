interface count_if(input bit clk);
        logic [3:0] bin;
        logic [3:0] count;
        logic load;
        logic up_down;
        logic rst;

        clocking dr_cb@(posedge clk);
                default input #1 output #1;
                output bin;
                output load;
                output up_down;
                output rst;
        endclocking

        clocking wr_cb@(posedge clk);
                default input #1 output #1;
                input bin;
                input load;
                input up_down;
                input rst;
        endclocking

        clocking rd_cb@(posedge clk);
                default input #0 output #1;
                input count;
        endclocking

        modport DRV(clocking dr_cb);
        modport WR_MON(clocking wr_cb);
        modport RD_MON(clocking rd_cb);
endinterface