//calculator in assembly
//does addition, subtraction, multiplication, and division

//snapdragon X Plus ARM64
//3/18/25

.global _start

//db stands for define bytes if I were on x86_64 but I am not
.section .data
    greeting:
        .asciz "Welcome to my assembly calculator! This takes in two numbers and performs one of the following operations: addition, subtraction, multiplication, or division.(Only functional with natural numbers and 0) \n"
    getNumOne: 
        .asciz "Please enter the first number"
    getOperand: 
        .asciz "Please enter the operand you would like: addition(+), subtraction(-), multiplication(*), or division(/)\n"
    getNumTwo: 
        .asciz "Please enter the second number"
    invalidChar: 
        .asciz "What you entered is invalid, please try again or 'q' to quit."

//initializing variables for storing the user input
//resb = reserve bytes = skip because I forgot to make sure it was arm64
.section .bss
    num1: .skip 6 //both ints reserve 4 bytes
    num2: .skip 6
    operand: .skip 8 //gave the operand 8 because I really don't know
    returnedNumber: .skip 36

.section .text
_start:
    bl print_greeting
    bl print_get_first_number
    bl get_first_number
//call _getTheOperand
//call _getSecondNumber
//perform it?






//Subroutine 1: printGreeting
print_greeting
    mov x0, 1 //std_out
    ldr x1, =greeting //load the addy of the message
    mov x2, 193 //get the length of the message (includes \n apparently)

    mov x8, 64 //write
    svc 0 //execute
    ret //return to the _start caller

//subroutine 2: printGetFirstNumber
print_get_first_number
    mov x0, 1
    ldr x1, =getNumOne
    mov x2, 29 //allocate 29 bytes for the text

    mov x8, 64
    svc 0
    ret

//!!!Subroutine 3: take in the first number the user gives
get_first_number
    mov x0, 0
    ldr x1, =num1
    mov x2, 6
    mov x8, 63 //63 is syscall for read
    svc 0
    ret



//!!! Subroutine ___: printGetOperand
print_get_the_operand
    mov x0, 1
    ldr x1, getOperand
    mov x2, 14

    mov x8, 64
    svc 0
    ret

//!!!Subroutine 5: getTheOperand
//take in the operand in a register


//!!! Subroutine 3: getSecondNumber
//take in the second number in a register

//Subroutine 4? perform??
//case - operand is addition
//addl the two numbers
//movl the result to a register
//print the number

//case - operand is subtraction
//subl the two numbers
//movl the result to ta register
//print the number

//case - operand is multipliction
//multl the two numbers
//movl the result to a new register
//print the number 