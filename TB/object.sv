# code for object
  ...
  class transaction;
        int data;
endclass :transaction

transaction trans_h1;
transaction trans_h2;

module test;
        initial
                begin
                        trans_h1=new();
                        trans_h1.data=10;
                        trans_h2=new();
                        trans_h2.data=20;
                        trans_h2=trans_h1;
                        $display("%d",trans_h1.data,trans_h2.data);
                        trans_h2.data=100;
                        $display("%d",trans_h1.data);
                end
endmodule
...
