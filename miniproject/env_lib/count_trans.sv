class cnt_trans;
        rand logic[3:0] bin;
        rand logic load;
        rand logic up_down;
        rand logic rst;
        logic [3:0]count;

        constraint c1{bin inside{[2:10]};}
        constraint c2{load dist{1:=46,0:=54};}
        constraint c3{up_down dist{0:=50,1:=50};}

        function void display(input string message);
        $display("===========================================");
        $display("%s",message);
        $display("===========================================");
        $display("rst =%0d",rst);
        $display("up_down =%0d",up_down);
        $display("load =%0d",load);
        $display("bin =%0d",bin);
        $display("count =%0d",count);
        $display("===========================================");
        endfunction

        function void post_randomize();
        this.display("RANDOMIZE DATA FOR MOD-12");
        endfunction

endclass