# Assignment2-register-analyzer

1. Project overview
The program demonstrates the organization of x86-64 registers(general purpose and special purpose), different addressing modes(register, immediate, direct, indirect, based-indexed, displacement), how arithmetic instructions affect processor flags(ZF, CF, SF,OF).

2. Register Organization
x86-64 has 16 general-purpose 64-bit registers: RAX, RBX, RCX, RDX, RSI,
RDI, RBP, RSP and R8–R15. Each 64-bit register has smaller aliases that
refer to the same physical register:

| 64-bit | 32-bit | 16-bit | 8-bit high | 8-bit low |
|--------|--------|--------|------------|-----------|
| RAX    | EAX    | AX     | AH         | AL        |
| RBX    | EBX    | BX     | BH         | BL        |
| RCX    | ECX    | CX     | CH         | CL        |
| RDX    | EDX    | DX     | DH         | DL        |

Initial: `RAX = 0x123456789ABCDEF0`
After mov al, 0x55: RAX = 0x123456789ABCDE55 - only the low byte changed
After mov ax, 0x1122: RAX = 0x123456789ABC1122 — the low 16 bits changed
After mov eax, 0xAABBCCDD: RAX = 0x00000000AABBCCDD — the upper 32 bits were cleared

 Special-purpose registers:
 RIP(instruction pointer)-address of the next instruction. Updated automatically after each instruction 
RFLAGS(processor flags): ZF, CF, SF, OF, PF, AF and control bits (IF, DF, TF).
RSP(stack pointer)-top of the stack. Grows downward
RBP(Base Pointer)-base of the current stack frame

Addressing Modes
Register :mov rax, rbx
Immediate: mov rcx, 100
Direct: mov rax, [numbers]
Register indirect :mov rax, [rbx]
Based-indexed: mov rax, [rbx + rcx*8]
Displacement: mov rax, [rbx + 8]

Scale is 8 because each element of [numbers] is dq(8 bytes). Element i
is at [numbers + i*8]. Accessing [numbers[1]] uses displacement 8,
[numbers[2]] uses 16, [numbers[4]] uses 32.

lea rbx, [numbers] loads the address of the array, not its value.


Results verified in memory:
r_direct = 10
r_indirect = 10
r_based = 30
r_2=20
r_3=30
r_5=50

Processor Flags:
ZF(6) result is zero
CF(0) unsigned carry or borrow
SF(7) most significant bit of the result is 1
OF(11) signed arithmetic overflow

Actual results

| Operation | Result | ZF | CF | SF | OF |
|-----------|--------|----|----|----|----|
| 25 − 25 (64bit) | 0x0 | 1 | 0 | 0 | 0 |
| 3 − 5 (16bit) | 0xFFFE | 0 | 1 | 1 | 0 |
| 127 + 1 (8bit) | 0x80 | 0 | 0 | 1 | 1 |

Signed overflow vs unsigned carry:
CF detects unsigned overflow/borrow.
OF detects signed overflow.
They are independent: 127+1 sets OF but not CF; 3−5 sets CF but not OF.

Bitwise operations:
AND 0x0C
OR 0X3F
XOR 0X33
NOT 0XC3

Instructions to Compile and Run:
1. Open SASM.
2. Open src/register_analyzer.asm.
3. Assembler: NASM, Architecture: x86-64.
4. F9 to build, F5 to run, Ctrl+F5 to debug.
5. Set breakpoints with F8 to inspect registers, memory and flags.

