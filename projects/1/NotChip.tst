// This file is part of www.nand2tetris.org
// and the book "The Elements of Computing Systems"
// by Nisan and Schocken, MIT Press.

load NotChip.hdl,
output-file NotChip.out,
compare-to NotChip.cmp,
output-list in out;

set in 0,
eval,
output;

set in 1,
eval,
output;
