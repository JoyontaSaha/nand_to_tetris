// This file is part of www.nand2tetris.org
// and the book "The Elements of Computing Systems"
// by Nisan and Schocken, MIT Press.

// Multiplies R0 and R1 and stores the result in R2.
// (R0, R1, R2 refer to RAM[0], RAM[1], and RAM[2], respectively.)
// The algorithm is based on repetitive addition.

// Mult.asm
// Computes R2 = R0 * R1 (R0 >= 0, R1 >= 0)
// Strategy: Repeated addition (R1 added R0 times)

// Initialize result to 0
@R2
M=0

(LOOP)
    // If R0 (counter) == 0, we're done
    @R0
    D=M
    @END
    D;JEQ        // if D==0 jump to END
    
    // R2 = R2 + R1
    @R1
    D=M          // D = R1
    @R2
    M=D+M        // R2 = R2 + R1
    
    // Decrement counter
    @R0
    M=M-1        // R0 = R0 - 1
    
    // Repeat
    @LOOP
    0;JMP

(END)
    @END
    0;JMP        // Infinite loop (halt simulation)
