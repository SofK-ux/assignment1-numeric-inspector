# Assignment 1: Assembly Basics, Data Representation, and NASM Syntax
## Project Overview
This assignment introduces the basics of low-level x86-64 assembly programming using NASM syntax inside SASM IDE editor.
The program inspects how integer values of various data sizes and signs are stored in memory and manipulated at the hardware level.
The implemented code declares initialized variables (db, dw) and a constant (equ), successfully performs integer arithmetic operations (addition, subtraction) and transfers copied values between CPU registers (rax, rdx) and memory.

## Environment and Program Structure
### Description of the development environment.
The program is written, assembled and debugged in **SASM** (SimpleASM) for the x86-64 CPU architecture with the **NASM** (Netwide Assembler).
### A NASM program contains 3 sections:
1. **section .data**, that stores initialized variables with known values and constants.
2. **section .bss**, for reserving empty space in memory to hold copied values and results.
3. **section .text** - executable instructions of a code.
### Program entry point.
   Execution begins at the program's entry point - *global main* and *main:* . *Main* ends with  *xor rax, rax* (returns value 0) and *ret* (returns control to the OS).
### CPU registers and memory RAM are used for holding the running program and its data.
1. **Registers** (rax, rbx, ecx, rdx, rsi, rdi) are fast storage slots of the processor. They are accessed by name, and are where the CPU performs operations.
2. **Memory** is a system storage addressed by byte addresses (so, to access a value, a variable needs to be put in square brackets: *[byte_value]*). It holds larger amounts of data, but accessing it is slower than accessing registers.

## Data Representation
### Directives, such as *db, dw, dd* and *dq*, are used to define a variable's size - how many bits it takes:
* **db** = byte = 8 bits; used for *byte_value* (0x2A).
* **dw** = word = 16 bits; used for *word_value* (0x1234).
* **dd** = double word = 32 bits; used for *dword_value* (0x12345678).
* **dq** = quadword = 64 bits; used for *qword_value* (0x1122334455667788), *first_number* (125), *second_number* (8) and *signed_number* (-37).
* **equ** defines a constant *MULTIPLIER* (3) that allocates no memory, so 0 bits. Cannot be changed.
### Binary, Decimal and Hexadecimal Representation
* **Binary** (Base 2) uses only 2 digits - 0 and 1. Each position of a digit represents a power of 2. The native language of hardware.
* **Decimal** (Base 10) uses 10 digits (0-9), each position is a power of 10; the standard human counting system.
* **Hexadecimal** (Base 16) - 10 digits (0-9) and 6 letters (A-F, where A=10 and F=15). Each position is a power of 16. Used in assembly.

Here are some of the examples of the same values in different number systems:
| Variable | Decimal | Binary | Hexadecimal |
| :--- | :---: | :---: | :---: |
| byte_value | 42 | 0010 1010 | 0x2A |
| word_value | 4660 | 0001 0010 0011 0100 | 0x1234 |
| first_number | 125 | 0111 1101 | 0x7D |
| second_number | 8 | 0000 1000 | 0x8 |
| signed_number | -37 | 1101 1011 | 0xDB |
### Signed Integer Representation
Signed numbers can represent both negative and positive values using **two's complement**, where 0 is for non-negative, 1 is for negative (while unsigned integers are only for positive values).
1. Convert positive decimal 37 in binary: *0010 0101*.
2. Flip all bits: *1101 1010*.
3. Add 1: *1101 1011* (unsigned 219; signed -37).
### Little-Endian Representation
x86-64 processors use **little-endian byte ordering**, which means that the lowest (least significant) byte is stored first, at the lowest address. For *qword_value* (0x1122334455667788), the lowest byte is *0x88*, so it would come first. Then *0x77* as byte 1, *0x66* as byte 2, and so on. *0x11* would be byte 7, the most significant byte at the highest address.
## Implementation and Results
### Data Transfer Instructions.
* **movzx** (zero extension), used to load *byte_value* (**movzx rax, byte [byte_value]**) and *word_value* (**movzx rbx, word [word_value]**) into 64-bit registers while filling the rest upper bits with 0.
* **mov**, used to transfer 64-bit values (*qword_value, first_number, second_number*) into registers (*rdx, rsi, rdi*), load *dword_value* into the 32-bit sub-register *ecx* (clears the upper half of register *rcx*; **mov ecx, [dword_value]**), and store results into memory.
### Arithmetic Instructions.
1. **add**: signed/unsigned addition (*add rsi, rdi* and *add rax, rdi*).
2. **sub**: subtraction (*sub rbx, rdi*).
3. **imul**: signed multiplication (*imul rcx, rdi*).
4. **div**: unsigned division rdx:rax by operand (*div rdi*; requires rdx = 0: *xor rdx, rdx*); quotient is stored in *rax*, remainder - in *rdx*.
### Result Table:
| Operation | Expression | Expected | Actual result | Name in memory |
| :--- | :---: | :---: | :---: | :---: |
| Addition | 125 + 8 | 133 | 133 | sum |
| Subtraction | 125 - 8 | 117 | 117 | subs |
| Multiplication | 125 * 8 | 1000 | 1000 | mult |
| Unsigned division | 125 / 8 | Quotent: 15, Remainder: 5 | Quotent: 15, Remainder: 5 | quot & rem |
| Signed addition | -37 + 8 | -29 | -29 | signed_op |
### Debugger Verification Screenshots.
#### Register & '.bss' Memory Verification (Part B)
![Part B Registers and Memory](docs/screenshots/partB_memory.png)

#### Arithmetic Operations Verification (Part C)
![Part C Arithmetic Results](docs/screenshots/partC_arithmetic.png)

## Instructions to Assemble and Run
1. Open *SASM*.
2. Verify environment configuration (*Settings > Build > Mode: x64, Assembler: NASM*).
3. Open the source file (*File > Open > src/numeric_inspector.asm*).
4. Assemble and run (*Build > Build and run*).
5. For debugging: put breakpoints on lines and click *Debug > Debug* (*Stop* for finishing, *Show registers/memory* to inspect).

## Reflection
Working with a low-level language for the first time was an interesting experience. The most noticeable difference between the high-level languages I have used before (Python and C++) and assembly is the syntax and structure. While HLLs let you declare and initialize variables directly inside your code, assembly separates them into dedicated sections based on their purpose (*.data* and *.bss*). Similarly, where Python and C++ use familiar mathematical and logical symbols (*+, -, &&*), assembly uses explicit instruction mnemonics (*add, sub, and*) and requires manually moving data from RAM into CPU registers before performing operations.

Debugging the program in SASM also highlighted how strictly hardware enforces data sizes compared to Python or C++. For example, reserving a 1-byte buffer (*resb 1*) while writing a full 64-bit register (*rax*) into it accidentally overwrote adjacent *.bss* variables in memory, which was fixed by replacing *resb* with *resq* to match the register. The same way, loading a 32-bit *double word* value directly into *rcx* read 4 extra bytes from *qword_value* stored next to *dword_value* in RAM (0x**55667788**12345678), demonstrating why writing to the 32-bit sub-register *ecx* is needed to properly zero-extend into the full *rcx*. Overall, stepping through instructions one-by-one showed me how high-level code actually runs on the CPU using registers and memory.