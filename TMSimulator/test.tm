* C-Minus Compilation to TM Code
* File: filename here
* Standard prelude:
  0:     LD  6,0(0) 	load gp with maxaddress
  1:    LDA  5,0(6) 	copy gp to fp
  2:     ST  0,0(0) 	clear location 0
* Jump around i/o routines here
* code for input routine
  4:     ST  0,-1(5) 	store return
  5:     IN  0,0,0 	input
  6:     LD  7,-1(5) 	return to caller
* code for output routine
  7:     ST  0,-1(5) 	store return
  8:     LD  0,-2(5) 	load output value
  9:    OUT  0,0,0 	output
 10:     LD  7,-1(5) 	return to caller
  3:    LDA  7,7(7) 	patch jump
* End of standard prelude.
* processing function: main
* return formain
 11:    LDA  7,0(7) 	patch jump
* -> compound statement
* processing variable x
* -> assign
* looking up id: x
 12:    LDA  0,-1(5) 	load id address
* <- id
 13:     ST  0,1(5) 	push left
* -> constant
* -> constant
 14:    LDC  0,1(0) 	load const
* <- constant
 15:     LD  1,1(5) 	load lhs address
 16:     ST  0,0(1) 	assign: store value
* <- assign
 17:     ST  5,0(5) 	push ofp
 18:    LDA  5,0(5) 	push frame
 19:    LDA  0,1(7) 	load ac with return ptr
 20:    LDA  7,-9(7) 	jump to main loc
 21:     LD  5,0(5) 	pop frame
 22:   HALT  0,0,0 	halt
* End of program
