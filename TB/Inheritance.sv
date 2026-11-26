# code for INheritance class
...
  // parameterized class with static properties

class packet #(size=32);
        static bit[size-1:0]a;
                bit[size-1:0]b;

                function new();
                        a++;
                        b++;
                endfunction:new
endclass:packet

packet#(8)pkt_h1,pkt_h3;
packet pkt_h2;

module test;
        initial
                begin
                        pkt_h1=new();
                        pkt_h2=new();
                        pkt_h3=new();
                        $display("pkt_h1.a=%0d,pkt_h1.b=%0d",pkt_h1.a,pkt_h1.b);
                        $display("pkt_h2.a=%0d,pkt_h2.b=%0d",pkt_h2.a,pkt_h2.b);
                        $display("pkt_h2.a=%0d,pkt_h2.b=%0d",pkt_h3.a,pkt_h3.b);

                end
endmodule:test
...
