# code for randomization
  ...
  class trans;
        randc bit [1:0]data,addr;
endclass

trans t;

module test;

        initial
                begin
                        repeat(4) begin

                        t=new;
                        t.randomize();
                        $display("random value==%p",t);
                        end
                 end
endmodule
...


# code 2
...
class packet;
        rand bit[7:0] addr;
        constraint addr_val{addr inside{[100:200]};}
endclass

class pkt extends packet;
        constraint addr_val{{addr>200};}
endclass
packet p1;
pkt p2;

module test;
        initial
                begin
                        p1=new;
                        p1.randomize();
                        p2=new;
                        p2.randomize();
                        $display("random value==%p",p1);
                        $display("random value==%p",p2);
                end
endmodule:test
...

  
