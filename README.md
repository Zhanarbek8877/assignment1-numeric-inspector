\# Numeric Data Inspector (x86-64 NASM)



\## A. Project Overview

This project is an x86-64 assembly program written in NASM (Intel syntax) that demonstrates low-level data representation, memory allocation, register transfers, and integer arithmetic. The purpose of the \*\*Numeric Data Inspector\*\* is to show how different data sizes (`byte`, `word`, `doubleword`, `quadword`) and signed/unsigned values are stored in memory and processed by CPU registers. The program initializes variables in `.data`, copies them into 64-bit registers using `MOV` and `MOVZX`, stores them back into uninitialized `.bss` memory, and executes addition, subtraction, multiplication, unsigned division, and signed addition.



\---



\## B. Environment and Program Structure

\* \*\*Development Environment:\*\* SASM IDE configured with the \*\*NASM\*\* assembler in \*\*x64\*\* (`x86-64`) execution mode using Intel syntax.

\* \*\*Program Sections:\*\*

&#x20; \* `section .data`: Stores initialized global variables and constants with known values at assembly time.

&#x20; \* `section .bss`: Reserves uninitialized memory space (`resq`) at runtime without increasing the size of the executable file on disk.

&#x20; \* `section .text`: Contains the executable machine instructions of the program.

\* \*\*Program Entry Point:\*\* Declared using `global main` so the linker can expose the `main:` label as the starting address where CPU execution begins.

\* \*\*Registers vs. Memory:\*\* CPU registers (`RAX`, `RBX`, `RCX`, `RDX`, `RSI`, `RDI`) are high-speed storage locations built directly inside the processor core for immediate arithmetic and logic operations. System memory (RAM) is external storage accessed via addresses; x86-64 instructions generally cannot perform direct memory-to-memory transfers, so registers act as the required intermediate bridge.



\---



\## C. Data Representation



\### 1. Declared Data Types, Directives, and Sizes

\* `db` (\*\*Define Byte\*\*): Allocates \*\*1 byte (8 bits)\*\* — e.g., `byte\_value db 0x2A`.

\* `dw` (\*\*Define Word\*\*): Allocates \*\*2 bytes (16 bits)\*\* — e.g., `word\_value dw 0x1234`.

\* `dd` (\*\*Define Doubleword\*\*): Allocates \*\*4 bytes (32 bits)\*\* — e.g., `dword\_value dd 0x12345678`.

\* `dq` (\*\*Define Quadword\*\*): Allocates \*\*8 bytes (64 bits)\*\* — e.g., `qword\_value dq 0x1122334455667788`, `first\_number`, `second\_number`, and `signed\_number`.

\* \*\*Variables vs. Constants in NASM:\*\* A variable (`db`, `dw`, `dd`, `dq`) allocates actual bytes in memory at a specific address and its contents can be modified at runtime. A constant defined with `equ` (such as `MULTIPLIER equ 3`) is a compile-time symbolic text substitution; it consumes zero bytes of RAM and cannot be modified during execution.



\### 2. Data Representation Analysis Questions

1\. \*\*Binary, Decimal, and Hexadecimal Systems:\*\* Decimal (base-10) uses digits `0–9` for human readability. Binary (base-2) uses `0` and `1`, matching the two physical voltage states of digital transistors. Hexadecimal (base-16) uses `0–9` and `A–F`; because each hex digit maps cleanly to exactly 4 bits (a nibble), it serves as a compact shorthand for binary values.

2\. \*\*Conversion of 42 (Decimal):\*\*

&#x20;  \* \*\*Binary:\*\* `00101010` ($32 + 8 + 2 = 42$)

&#x20;  \* \*\*Hexadecimal:\*\* `0x2A` ($2 \\times 16 + 10 = 42$)

3\. \*\*Bit Sizes:\*\*

&#x20;  \* \*\*Byte:\*\* 8 bits

&#x20;  \* \*\*Word:\*\* 16 bits

&#x20;  \* \*\*Doubleword:\*\* 32 bits

&#x20;  \* \*\*Quadword:\*\* 64 bits

4\. \*\*Signed vs. Unsigned Integers:\*\* Unsigned integers represent only non-negative values ($0$ to $2^n - 1$), using all $n$ bits for magnitude. Signed integers represent both positive and negative values ($-2^{n-1}$ to $2^{n-1} - 1$), reserving the most significant bit (MSB) as the sign indicator (`0` for positive, `1` for negative).

5\. \*\*Two's Complement Representation:\*\* To represent a negative number in two's complement, take the binary representation of its positive magnitude, invert all bits (one's complement), and add `1`. For `-37` in 64-bit: `+37` is `0x0000000000000025`, inverting all bits gives `0xFFFFFFFFFFFFFFDA`, and adding `1` yields `0xFFFFFFFFFFFFFFDB`.

6\. \*\*Little-Endian Byte Ordering (`qword\_value`):\*\* x86-64 uses little-endian ordering (storing the least significant byte at the lowest memory address) because it allows the CPU to read the lower 8, 16, or 32 bits of a value from the exact same base address without shifting pointers, and simplifies multi-byte addition/carry propagation starting from the least significant byte. For `qword\_value = 0x1122334455667788` stored starting at base address `Base + 0`:

&#x20;  \* `Base + 0`: `0x88` (LSB)

&#x20;  \* `Base + 1`: `0x77`

&#x20;  \* `Base + 2`: `0x66`

&#x20;  \* `Base + 3`: `0x55`

&#x20;  \* `Base + 4`: `0x44`

&#x20;  \* `Base + 5`: `0x33`

&#x20;  \* `Base + 6`: `0x22`

&#x20;  \* `Base + 7`: `0x11` (MSB)

7\. \*\*CPU Register vs. Memory Location:\*\* A CPU register is an ultra-fast, fixed-name storage cell inside the processor accessed in a single clock cycle without an address. A memory location is a byte-addressable cell in external RAM accessed over the memory bus using a 64-bit virtual address, which has much higher latency.

8\. \*\*Behavior of `MOVZX` into a 64-bit Register:\*\* `MOVZX` (Move with Zero-Extend) copies a smaller unsigned source operand (8-bit or 16-bit) into the lower bits of a 64-bit destination register and fills all remaining upper bits (`bits 8..63` or `16..63`) with zeros, preventing garbage data in the upper register bits.

9\. \*\*Difference between `MOV` and `MOVZX`:\*\* `MOV` copies data between operands of identical bit width without altering any bits beyond that width (though writing to a 32-bit register like `ECX` implicitly zero-extends `RCX` in x86-64). `MOVZX` explicitly transfers a smaller source operand into a wider destination register while zero-extending the upper bits.

10\. \*\*Role of Instruction Pointer (`RIP`) and General-Purpose Registers:\*\* The Instruction Pointer (`RIP`) holds the memory address of the next instruction to be fetched and executed by the CPU, automatically advancing after each instruction. General-purpose registers (`RAX`, `RBX`, `RCX`, `RDX`, `RSI`, `RDI`, etc.) hold temporary data, memory addresses, loop counters, and intermediate arithmetic operands during execution.



\---



\## D. Implementation and Results



\### Data Transfer \& Arithmetic Logic

\* \*\*Data Transfers:\*\* `MOVZX` was used to safely widen `byte\_value` (`0x2A`) into `RAX` and `word\_value` (`0x1234`) into `RBX`. `MOV ECX, \[dword\_value]` loaded the 32-bit value while zero-extending `RCX`, and 64-bit `MOV` instructions loaded `qword\_value`, `first\_number`, and `second\_number` before storing all six values into `.bss`.

\* \*\*Arithmetic Operations:\*\* `ADD`, `SUB`, and `IMUL` computed the sum, difference, and product in `RAX`. For unsigned division (`DIV`), `RDX` was cleared with `XOR RDX, RDX` to form the 128-bit dividend `RDX:RAX` (`0:125`), dividing by `RBX` (`8`) to place the quotient (`15`) in `RAX` and remainder (`5`) in `RDX`. Finally, `ADD` added `second\_number` (`8`) to `signed\_number` (`-37`), producing `-29` (`0xFFFFFFFFFFFFFFE3`).



\### Verification Table

| Operation / Variable | Instruction | Expected Result | Actual Result (SASM) | Status |

| :--- | :--- | :--- | :--- | :--- |

| `stored\_byte` | `MOVZX` / `MOV` | `42` (`0x2A`) | `42` (`0x2A`) | Pass |

| `stored\_word` | `MOVZX` / `MOV` | `4660` (`0x1234`) | `4660` (`0x1234`) | Pass |

| `stored\_dword` | `MOV` | `305419896` (`0x12345678`) | `305419896` (`0x12345678`) | Pass |

| `stored\_qword` | `MOV` | `0x1122334455667788` | `0x1122334455667788` | Pass |

| Addition (`sum\_result`) | `ADD` | `133` | `133` | Pass |

| Subtraction (`diff\_result`) | `SUB` | `117` | `117` | Pass |

| Multiplication (`prod\_result`) | `IMUL` | `1000` | `1000` | Pass |

| Division Quotient (`div\_quotient`) | `DIV` | `15` | `15` | Pass |

| Division Remainder (`div\_remainder`) | `DIV` | `5` | `5` | Pass |

| Signed Addition (`signed\_result`) | `ADD` | `-29` (`0xFFFFFFFFFFFFFFE3`) | `-29` (`0xFFFFFFFFFFFFFFE3`) | Pass |



\### SASM Debugger Screenshots

\*\*Register Values:\*\*

!\[SASM Registers](docs/screenshots/registers.png)



\*\*Memory Values:\*\*

!\[SASM Memory](docs/screenshots/memory.png)



\---



\## E. Instructions to Assemble and Run

1\. Open \*\*SASM IDE\*\*.

2\. Go to \*\*Settings -> Build\*\* and verify the configuration:

&#x20;  \* \*\*Mode:\*\* `x64`

&#x20;  \* \*\*Assembler:\*\* `NASM`

3\. Open the source file `src/numeric\_inspector.asm` via \*\*File -> Open\*\*.

4\. Press \*\*F9\*\* (or click \*\*Build and run\*\*) to assemble and execute the program.

5\. To inspect registers and memory values, set a breakpoint on the `ret` instruction (`F8`), press \*\*F5\*\* to start debugging, and open \*\*Debug -> Show registers\*\* and \*\*Debug -> Show memory\*\*.



\---



\## F. Reflection

Working on this assignment gave me a clear understanding of how high-level data types and arithmetic operations map directly to processor hardware. Unlike Java or Python, where variables have automatic types and sizes, x86-64 assembly requires explicitly managing byte widths (`db`, `dw`, `dd`, `dq`), zero-extending smaller values with `MOVZX`, and preparing specific register pairs like `RDX:RAX` before executing unsigned division with `DIV`.



One key challenge during implementation was remembering that x86-64 does not allow direct memory-to-memory data transfers and that `DIV` uses an implicit 128-bit dividend (`RDX:RAX`), meaning forgetting `XOR RDX, RDX` would corrupt the quotient or trigger an overflow exception. Inspecting raw hexadecimal bytes and two's complement negative numbers (`-29` as `0xFFFFFFFFFFFFFFE3`) in the SASM debugger bridged the gap between abstract source code and actual CPU execution.

