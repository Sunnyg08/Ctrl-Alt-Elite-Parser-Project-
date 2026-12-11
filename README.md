# CS 4450 – Lightweight Python Parser

## Project Overview

This project was developed for CS 4450 – Principles of Programming Languages at the University of Missouri–Columbia.

Our group created a lightweight Python 3 parser using ANTLR4 and a context-free grammar. The parser recognizes selected Python statements and generates parse trees that represent the structure of the source code.

The grammar was developed across three deliverables. Each deliverable adds new language features while maintaining support for the previous ones.

This project focuses on syntax recognition rather than executing Python programs. It is not intended to support the entire Python language.

## Group Members

- Suneet Ghantaji
- Wesley Harpman
- Trevor Potthoff

## Project Features

### Deliverable 1 – Assignments and Arithmetic

Implemented features:

- Variable assignments
- Integer and decimal values
- Single- and double-quoted strings
- Variable identifiers
- Arithmetic operators: `+`, `-`, `*`, `/`, `%`
- Compound assignments: `+=`, `-=`, `*=`, `/=`, `%=`
- Negative numbers and parentheses
- Arithmetic operator precedence
- Lists, including empty lists
- Boolean values (`True` and `False`)

### Deliverable 2 – Conditional Statements

Implemented features:

- `if`, `elif`, and `else` statements
- Comparison operators: `<`, `<=`, `>`, `>=`, `==`, `!=`
- Logical operators: `and`, `or`, `not`
- Parenthesized conditions
- Logical operator precedence
- Indented code blocks
- `INDENT` and `DEDENT` token handling

### Deliverable 3 – Loops, Nesting, and Comments

Deliverable 3 extends the grammar to support:

- `while` loops
- `for` loops
- Iteration over variables and lists
- `range()` iteration
- Nested loops and conditional statements
- Single-line comments
- Triple-quoted multiline text used as comments in the instructor's sample

The `while` loop implementation has been tested successfully. The remaining Deliverable 3 features must be verified against the completed grammar before final submission.

## Project Files

| File | Description |
|---|---|
| `LightPython.g4` | Main ANTLR4 lexer and parser grammar |
| `project_deliverable_1.py` | Instructor's Deliverable 1 sample |
| `project_deliverable_2.py` | Instructor's Deliverable 2 sample |
| `project_deliverable_3.py` | Instructor's Deliverable 3 sample |
| `d3_while_test.py` | Additional while-loop test |
| `README.md` | Project documentation and running instructions |
| `.gitignore` | Excludes generated files and temporary files |

Additional team task documents may also be included in the repository.

## Software Requirements

The parser is developed and tested using:

- ANTLR4 version 4.13.2
- Java Development Kit (JDK)
- macOS with a terminal
- A code editor such as TextEdit or Visual Studio Code
- Git for repository management

The grammar contains Java lexer code for Python indentation handling. Therefore, the generated Java parser must be used for testing.

The commands below use the Homebrew ANTLR4 installation path on the Mac used during development. Other operating systems may use a different ANTLR JAR location.

## Installation and Setup

### 1. Clone the Repository

```bash
git clone https://github.com/Sunnyg08/Ctrl-Alt-Elite-Parser-Project-.git
cd Ctrl-Alt-Elite-Parser-Project-
```

If the repository is already cloned, run:

```bash
git switch main
git pull --ff-only origin main
```

### 2. Generate the ANTLR Parser

```bash
antlr LightPython.g4
```

ANTLR generates the Java lexer, parser, listener, and supporting files.

### 3. Compile the Generated Java Files

```bash
javac -cp "/opt/homebrew/Cellar/antlr/4.13.2/antlr-4.13.2-complete.jar:." LightPython*.java
```

Successful compilation normally returns to the terminal without displaying errors.

## How to Run the Parser

The following commands use the generated Java parser to test each instructor-provided sample.

### Deliverable 1

```bash
java -cp "/opt/homebrew/Cellar/antlr/4.13.2/antlr-4.13.2-complete.jar:." org.antlr.v4.gui.TestRig LightPython program -tree project_deliverable_1.py
```

This tests variable assignments, arithmetic expressions, lists, and Boolean values.

### Deliverable 2

```bash
java -cp "/opt/homebrew/Cellar/antlr/4.13.2/antlr-4.13.2-complete.jar:." org.antlr.v4.gui.TestRig LightPython program -tree project_deliverable_2.py
```

This tests conditional statements, comparison operators, logical operators, and indentation handling.

### Deliverable 3

```bash
java -cp "/opt/homebrew/Cellar/antlr/4.13.2/antlr-4.13.2-complete.jar:." org.antlr.v4.gui.TestRig LightPython program -tree project_deliverable_3.py
```

This tests the combined grammar, including loops, nested structures, and comment handling.

The final grammar should parse all three sample files without syntax or lexer errors.

## Generating the Graphical Parse Tree

To display the Deliverable 3 parse tree, run:

```bash
java -cp "/opt/homebrew/Cellar/antlr/4.13.2/antlr-4.13.2-complete.jar:." org.antlr.v4.gui.TestRig LightPython program -gui project_deliverable_3.py
```

This opens ANTLR's graphical parse-tree viewer.

The full Deliverable 3 parse tree should be saved or exported as an image for the Canvas assignment.

The tree displays the program's syntax structure, including statements, expressions, loops, conditions, and indented blocks.

## Indentation Handling

Python uses indentation to identify code blocks instead of braces.

Our ANTLR grammar includes Java lexer code to track indentation levels and generate `INDENT` and `DEDENT` tokens.

The lexer uses a stack to track indentation depth and processes changes in leading whitespace. This allows the parser to recognize statements inside conditional blocks and loops.

## Testing and Verification

### Deliverable 1

- ANTLR generation successful
- Generated Java parser compiled successfully
- All 21 instructor sample statements parsed without reported errors
- Additional 9-statement generalization test passed

### Deliverable 2

- ANTLR generation successful
- Generated Java parser compiled successfully
- Full instructor sample parsed without reported errors
- Conditional statements and indentation tokens verified
- Deliverable 1 sample retested successfully

### Deliverable 3

The initial `while` loop implementation was tested using `d3_while_test.py`.

Verified during initial testing:

- ANTLR generation successful
- Java compilation successful
- Basic `while` statements recognized
- `while True` recognized
- Nested `if` statements inside `while` recognized
- Indentation tokens generated correctly for the tested examples

**Final verification pending:** Run the completed Deliverable 3 grammar against all three instructor samples and additional nested-structure tests.

## Demo Video

Our final project demonstration covers:

1. Introduction to the project and group members
2. GitHub repository and ANTLR grammar overview
3. Generating the parser
4. Compiling the generated Java files
5. Running Deliverable 1
6. Running Deliverable 2
7. Running Deliverable 3
8. Displaying the graphical parse tree
9. Summary of supported features

**Demo Video:** [Add the final video link here after recording]

## GitHub Repository

The complete project is hosted at:

https://github.com/Sunnyg08/Ctrl-Alt-Elite-Parser-Project-

## Group Contributions

### Suneet Ghantaji

- Initial ANTLR4 grammar and project setup
- Assignment rules and basic lexer rules
- Conditional statements and logical expressions
- Deliverable 3 `while` loop implementation
- GitHub integration and testing support
- Project documentation

### Wesley Harpman

- Arithmetic expressions and assignment operators
- Expression precedence
- Python indentation handling
- `INDENT` and `DEDENT` lexer implementation
- Deliverable 3 `for` loop implementation assignment

### Trevor Potthoff

- List expressions and Boolean values
- Deliverable 1 and 2 testing contributions
- Deliverable 3 comment handling assignment
- Additional testing and parse-tree preparation assignment

Final contributions should be updated to reflect completed and merged work before submission.

## Final Submission

The Deliverable 3 assignment requires:

- `LightPython.g4`
- An image of the complete Deliverable 3 parse tree

The finalized project submission also requires:

- A ZIP archive containing the project
- A GitHub repository link
- A working parser demonstration video
- Completed GitHub README documentation

Only one group member needs to submit the final project ZIP, according to the project description.

## Project Status

**Deliverable 1:** Completed and tested.

**Deliverable 2:** Grammar completed and instructor sample tested.

**Deliverable 3:** Initial while-loop implementation tested; final integration and testing must be confirmed.

**Documentation:** Prepared; final demo video link and Deliverable 3 results pending.