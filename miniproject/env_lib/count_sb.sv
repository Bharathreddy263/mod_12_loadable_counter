class cnt_sb;
        event DONE;
    cnt_trans rm_data;
    cnt_trans sb_data;
    cnt_trans cov_data;
    static int ref_data, rd_data, data_verified;

    mailbox #(cnt_trans) ref2sb;
    mailbox #(cnt_trans) rdm2sb;



covergroup count_cg;

    RST: coverpoint cov_data.rst {
        bins reset_active   = {1'b1};
        bins reset_inactive = {1'b0};
    }

    LOAD: coverpoint cov_data.load {
        bins load_active   = {1'b1};
        bins load_inactive = {1'b0};
    }


    UP_DOWN: coverpoint cov_data.up_down {
        bins count_up   = {1'b0};
        bins count_down = {1'b1};
    }
    BIN: coverpoint cov_data.bin{
        ignore_bins zero    ={0,1};
        bins mid            ={[2:10]};
        ignore_bins high    ={[11:15]};
    }
    RSTxLOADxUP_DOWNxBIN: cross RST, LOAD, UP_DOWN, BIN;


endgroup

    function new(mailbox #(cnt_trans) ref2sb,
                 mailbox #(cnt_trans) rdm2sb);

        this.ref2sb = ref2sb;
        this.rdm2sb = rdm2sb;
                cov_data=new();
                count_cg=new();
    endfunction


virtual task start();
    fork
        forever
        begin
            ref2sb.get(rm_data);
            ref_data++;

            rdm2sb.get(sb_data);
            rd_data++;

            check(sb_data);
                //$display("sb_data =%0d",sb_data);
                $display("Expected count = %0d", rm_data.count);
                $display("Actual count   = %0d", sb_data.count);

        end
    join_none
endtask

virtual task check(cnt_trans rdata);
    begin
        cov_data.rst     = rm_data.rst;
        cov_data.load    = rm_data.load;
        cov_data.up_down = rm_data.up_down;
        cov_data.bin     = rm_data.bin;
        cov_data.count   = rdata.count;
        count_cg.sample();

        begin
                if(rm_data.count == rdata.count)
                        begin
                    $display("Count Matches");
                    $display("rst=%0d,load=%0d,up_down=%0d,bin=%0d,count=%0d",cov_data.rst,cov_data.load,cov_data.up_down,cov_data.bin,cov_data.count);
                    $display("coverage :%0.2f",count_cg.get_coverage());
                        end
                else
                    $display("Count not matching");
        end
        data_verified++;

        if(data_verified >= number_of_transactions )
        begin
            ->DONE;
        end
    end
endtask

virtual function void report();

    $display("............SCOREBOARD REPORT................");

    $display(" Data generated = %d", rd_data);

    $display(" Data verified = %d", data_verified);

    $display("..............................................");

endfunction


endclass
                                    