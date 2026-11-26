# code for instance constant
...
  class transaction;
   const int a;

function new(int a);
        this.a=a;
endfunction : new
endclass : transaction

transaction trans_h;

module test();
        initial
                begin
                        trans_h=new(20);
                        trans_h.a=30;
                end
endmodule : test
...


# code for instance -2
  ...
  class transaction;
        int i;
endclass :transaction

class ex extends transaction;
        int j;
endclass :ex

transaction trans_h;
ex ext_h;

module test();
        initial
                begin
                        trans_h = new();
                        trans_h.i =5;
                        ext_h =new();
                        ext_h.j=10;
                        $display("%p",trans_h);
                        $display("%p",ext_h);
                end
endmodule :test
...
