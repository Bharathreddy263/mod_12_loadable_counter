module cnt_top;
        import cnt_pkg::*;

        reg clk;

        count_if DUV_IF(clk);

        cnt_test test_h;

        counter DUV(.clk(clk),
                        .bin(DUV_IF.bin),
                        .load(DUV_IF.load),
                        .up_down(DUV_IF.up_down),
                        .rst(DUV_IF.rst),
                        .count(DUV_IF.count));

        initial
                begin
                clk=1'b0;
                forever
                #10
                clk=~clk;
        end
        initial
                begin
                if($test$plusargs("TEST1"))
                        begin
                        test_h=new(DUV_IF,DUV_IF,DUV_IF);
                        test_h.build_and_run;
                //      $finish;
                end
                if($test$plusargs("TEST2"))
                        begin
                        test_h=new(DUV_IF,DUV_IF,DUV_IF);
                        test_h.build_and_run;
                //      $finish;
                end
        end
endmodule