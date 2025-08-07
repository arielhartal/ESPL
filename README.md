# Extended Systems Programming Labs (ESPL)

This repository contains a collection of programming assignments covering fundamental concepts in systems programming, low-level programming, and computer systems.

## Course Overview

Extended Systems Programming focuses on understanding how computer systems work at a low level, including memory management, process control, assembly language programming, and system calls.

## Lab Structure

### Lab 1 - Function Pointers & Menu Systems
- **Task 3**: Menu-driven program using function pointers and character mapping
- Concepts: Function pointers, dynamic memory allocation, character manipulation

### Lab 2 - Process Communication
- **mypipe.c**: Inter-process communication using pipes
- **myshell.c**: Basic shell implementation
- Concepts: Pipes, process creation, parent-child communication

### Lab 3 - Assembly Language Programming
- **Task 1**: Basic assembly program with system calls
- **Task 2**: Assembly with C integration
- Concepts: x86 assembly, system calls, low-level I/O

### Lab 4 - Memory Management & Hexdump
- Interactive hexdump utility with debugging features
- Concepts: Memory buffers, state management, file I/O

### Lab 5 - Advanced System Programming
- Continuation of system-level programming concepts
- **task2.c**: System programming tasks

### Lab A - Encoder/Decoder
- Command-line argument processing and data encoding
- Concepts: CLI parsing, debug modes, data transformation

### Lab B - Antivirus Scanner
- Virus signature detection system
- Concepts: File scanning, pattern matching, binary data processing

### Lab C - Pipeline Implementation
- Advanced process communication and pipeline creation
- **mypipeline.c**: Multi-process pipeline implementation
- **myshell.c**: Enhanced shell with pipeline support

### Lab D - Multi-threading & Assembly
- **multi.s**: Advanced assembly programming with data structures
- Concepts: Complex assembly operations, data formatting

### Lab E - ELF File Analysis
- **myElf.c**: ELF (Executable and Linkable Format) file parser and analyzer
- Concepts: Binary file formats, executable analysis, system internals

## Building and Running

Most labs include a `makefile` for compilation. To build a specific lab:

```bash
cd Lab\ [X]/
make
```

## Key Learning Outcomes

- Understanding of system-level programming in C
- Assembly language programming (x86)
- Process management and inter-process communication
- Memory management and pointer manipulation
- File I/O and binary data processing
- Unix/Linux system calls and utilities
- Executable file formats and system internals

## Prerequisites

- C programming knowledge
- Basic understanding of computer architecture
- Linux/Unix environment familiarity
- GCC compiler and make utility

---

*This repository represents practical work in systems programming, covering the gap between high-level application programming and computer hardware.*
