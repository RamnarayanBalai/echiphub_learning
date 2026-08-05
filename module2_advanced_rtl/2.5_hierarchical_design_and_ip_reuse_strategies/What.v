module
What is an IP (Intellectual Property) block?
Types of IP – soft, firm, hard
IP reuse – why it matters
Reusable design principles
Parameterization for flexibility
Standard bus interfaces (e.g., APB, AXI)
RTL packaging and versioning
IP integration into SoC-level RTL
Verification considerations with reused IP
Summary and Best PracticesOutlineechiphub.in
 What is Hierarchical Design?
Hierarchical design = Breaking large RTL
into smaller submodules
Dynamic Power:
Easier to read, debug, simulate
Enables reuse and scalability
Aligns with team-based development
Each module performs a well-defined taskechiphub.in
Benefits of Hierarchical Design
Modular code                        Easier maintenance
Parallel development possible
Easy integration and testing
Clear boundaries                   Reusable IP
Each module performs a well-defined taskechiphub.in
Module vs Submodule
Module: Each module performs a well-defined task
Submodule: A module instantiated inside another module
Example:
ALU, Register File, FIFO → modules  
SoC_top → integrates them as submodules
Use naming conventions to keep hierarchy cleanechiphub.in
Top-Down vs Bottom-Up Design Flow
Top-Down Bottom-Up
Start from SoC-level
requirements
Define architecture →
decompose into
blocksBuild/test small
reusable modules
first
Integrate into larger
system
In real projects, both approaches are used iterativelyechiphub.in
Verilog Example – Hierarchical Module
module adder(input [3:0] a, b, output [4:0] sum);
  assign sum = a + b;
endmodule
