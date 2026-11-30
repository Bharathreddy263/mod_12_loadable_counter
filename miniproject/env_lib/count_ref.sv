class cnt_ref;
        cnt_trans mon_data;

        static logic[3:0]ref_count=0;

        mailbox #(cnt_trans) mon2rm;
        mailbox #(cnt_trans) rm2sb;

        function new(mailbox #(cnt_trans) mon2rm,
                mailbox #(cnt_trans) rm2sb);
                this.mon2rm=mon2rm;
                this.rm2sb=rm2sb;

        endfunction

/*virtual task count_mod(cnt_trans model_counter);
    begin
        if(model_counter.load)
            ref_count <= model_counter.bin;

        wait(model_counter.load == 0)
        begin
            if(model_counter.up_down == 0)
            begin
                if(ref_count > 12)
                    ref_count <= 4'd0;
                else
                    ref_count <= ref_count + 1'b1;
            end
            else if(model_counter.up_down == 1)
            begin
                if((ref_count > 10) || (ref_count < 2))
                    ref_count <= 4'd10;
                else
                    ref_count <= ref_count - 1'b1;
            end
        end
    end
endtask */
virtual task count_mod(cnt_trans model_counter);
 if(model_counter.rst == 1)
    begin
        ref_count = 4'd0;
    end

    else if(model_counter.load == 1)
    begin
        ref_count = model_counter.bin;
    end

    else if(model_counter.up_down == 1'b0)
    begin
        if(ref_count == 4'd11)
            ref_count = 4'd0;
        else
            ref_count = ref_count + 1'b1;
    end

    else
    begin
        if(ref_count == 4'd0)
            ref_count = 4'd11;
        else
            ref_count = ref_count - 1'b1;
    end

endtask

virtual task start();
        fork
                forever
                begin
                        mon2rm.get(mon_data);
                        count_mod(mon_data);
                        mon_data.count=ref_count;
                        rm2sb.put(mon_data);
                end
        join_none
endtask

endclass
