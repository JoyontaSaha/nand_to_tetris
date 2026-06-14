// Fill.asm
// Continuously listens to keyboard.
// Key pressed: fills screen black. No key: fills screen white.

(MAINLOOP)
    @SCREEN
    D=A
    @R0
    M=D                // R0 = screen base address

(LOOP)
    // Determine color from keyboard each pixel
    @KBD
    D=M                // D = keyboard value
    @BLACK
    D;JNE              // key pressed → black
    D=0                // no key → white
    @DRAW
    0;JMP
(BLACK)
    D=-1               // all 1s = black

(DRAW)
    @R0
    A=M
    M=D                // paint current pixel

    @R0
    M=M+1              // advance to next pixel

    @R0
    D=M
    @KBD
    D=D-A              // D = current position - KBD address
    @LOOP
    D;JLT              // if not past screen end, continue

    @MAINLOOP          // screen complete, restart
    0;JMP