# code for string
  ...
    odule test();
   string str;
        initial
                begin
                        str ="naga kathyayani";
                        str = str.tolower();
                        $display(str.getc(10));
                        str.putc(3,"@");
                        str = {str,".com"};
                        str ={{3{"w"}},"#",str};
                        display($sformatf("https://%s",str));
                end

task display(string s);
        $display("at a time t=%0t,%s",$time,s);
endtask

endmodule
...
