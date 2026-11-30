module counter (input clk,
                input [3:0] bin,
                input load, up_down, rst,
                output reg[3:0] count);
        always @ (posedge clk)
                begin
                        if(rst)
                                count <= 4'd0;
                        else if (load)
                                count <= bin;
                        else if (up_down == 1'b0)
                                begin
                                        if (count ==4'd11)
                                                count <= 4'd0;
                                        else
                                                count <= count +1'b1;
                                end
                        else
                                begin
                                        if (count ==4'd0)
                                                count <= 4'd11;
                                        else
                                                count <= count - 1'b1;
                                end
                end


        property rst_prty;
                @(posedge clk) (rst)&& (!bin)&&(!load)&&(!up_down)|->rst;
        endproperty

        property load_prty;
                @(posedge clk) (!rst) &&(load)|->(load);
        endproperty

        property bin_prty;
                @(posedge clk) (!rst) &&(load) &&(bin)|=>(bin);
        endproperty

        property up_down_prty;
  		@(posedge clk) (!rst)&&(!load) |=>(up_down);
        endproperty

        property up_count_prty;
                @(posedge clk) (!rst) && (!load)&&(bin)&&(up_down)|->($past(count,1)+3'd1);
        endproperty

        property down_count_prty;
                @(posedge clk) (!rst) && (!load)&&(bin)&&(!up_down)|->($past(count,1)-3'd1);
        endproperty

        assert property(rst_prty)
                $display(rst);
        else
                $display("failed");

        assert property(load_prty);
        assert property(bin_prty);
        assert property(up_down_prty);
        assert property(up_count_prty)
                $display(count);
        else
                $display("failed");

        assert property(down_count_prty)
                $display(count);
        else
                $display("failed");



endmodule