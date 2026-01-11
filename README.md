# Mini-C Syntax & Semantic Analyzer

## Project Overview
This repository contains the source code for a Compiler Construction project. It implements the **Lexical Analysis** and **Syntax Analysis** phases of a compiler using **Flex** and **Bison**.

The system accepts input source code, tokenizes it (Lexer), and validates the grammatical structure (Parser) against defined rules.

## Tools Used
* **Flex (Fast Lexical Analyzer Generator):** Used for tokenizing the input.
* **Bison (GNU Parser Generator):** Used for generating the parser and handling grammar rules.
* **C Language:** The core logic is implemented in C.
* **WSL/Linux:** Development environment.

## Files Included
* `scanner.l` (or `test.l`): The Lexer file containing regex rules for token generation.
* `parser.y`: The Bison file containing the grammar rules and the main parsing logic.

## How to Run
To compile and run this project on a Linux/WSL terminal, use the following commands:

### 1. Install Dependencies (if not installed)
```bash
sudo apt install flex bison build-essential
