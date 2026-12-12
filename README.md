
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

Implemented features:

- `while` loops
- `for` loops
- Iteration over variables and lists
- `range()` iteration
- Nested loops and conditional statements
- Single-line comments
- Triple-quoted multiline text used as comments in the instructor's sample

The completed grammar combines the functionality from all three deliverables and was tested against all three instructor-provided sample programs.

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

Additional team task documents and earlier development files are also included in the repository.

## Software Requirements

The parser was developed and tested using:

- ANTLR4 version 4.13.2
- Java Development Kit (JDK)
- macOS with a terminal
- A code editor such as TextEdit or Visual Studio Code
- Git for repository management

The grammar contains Java lexer code for Python indentation handling. Therefore, the generated Java parser must be used for testing.

The commands below use the Homebrew ANTLR4 installation path on the Mac used during development. Other operating systems or ANTLR installations may use a different JAR location. Adjust the `ANTLR_JAR` variable accordingly.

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

### 2. Configure the ANTLR Environment

Set the ANTLR JAR location:

```bash
export ANTLR_JAR=/opt/homebrew/Cellar/antlr/4.13.2/antlr-4.13.2-complete.jar
```

Verify that the required software is available:

```bash
java -version
javac -version
ls -l "$ANTLR_JAR"
```

### 3. Generate the ANTLR Parser

```bash
antlr LightPython.g4
```

ANTLR generates the Java lexer, parser, listener, and supporting files.

If the `antlr` command is not configured, the JAR can be used directly:

```bash
java -jar "$ANTLR_JAR" LightPython.g4
```

### 4. Compile the Generated Java Files

```bash
javac -cp "$ANTLR_JAR:." LightPython*.java
```

Successful compilation normally returns to the terminal without displaying errors.

## How to Run the Parser

The following commands use the generated Java parser to test each instructor-provided sample.

### Deliverable 1

```bash
java -cp "$ANTLR_JAR:." org.antlr.v4.gui.TestRig LightPython program -tree project_deliverable_1.py
```

This tests variable assignments, arithmetic expressions, compound assignment operators, lists, and Boolean values.

### Deliverable 2

```bash
java -cp "$ANTLR_JAR:." org.antlr.v4.gui.TestRig LightPython program -tree project_deliverable_2.py
```

This tests conditional statements, comparison operators, logical operators, and indentation handling.

### Deliverable 3

```bash
java -cp "$ANTLR_JAR:." org.antlr.v4.gui.TestRig LightPython program -tree project_deliverable_3.py
```

This tests the combined grammar, including loops, nested structures, and comment handling.

The final grammar successfully generated parse trees for all three instructor-provided sample files during final testing, with no reported lexer or parser errors.

## Generating the Graphical Parse Tree

To display the Deliverable 3 parse tree, run:

```bash
java -cp "$ANTLR_JAR:." org.antlr.v4.gui.TestRig LightPython program -gui project_deliverable_3.py
```

This opens ANTLR's graphical parse-tree viewer.

The tree displays the program's syntax structure, including statements, expressions, loops, conditions, and indented blocks.

An image of the complete Deliverable 3 parse tree was prepared for the Deliverable 3 submission. The graphical parse tree is also part of the final project demonstration.

## Indentation Handling

Python uses indentation to identify code blocks instead of braces.

Our ANTLR grammar includes Java lexer code to track indentation levels and generate `INDENT` and `DEDENT` tokens.

The lexer uses a stack to track indentation depth and processes changes in leading whitespace. This allows the parser to recognize statements inside conditional blocks and loops.

Indentation handling is particularly important for nested conditional statements and loops because it determines which statements belong to each code block.

## Testing and Verification

### Deliverable 1

- ANTLR generation successful
- Generated Java parser compiled successfully
- All 21 instructor sample statements parsed without reported errors
- Additional 9-statement generalization test passed
- Instructor sample retested using the final merged grammar

### Deliverable 2

- ANTLR generation successful
- Generated Java parser compiled successfully
- Full instructor sample parsed without reported errors
- Conditional statements and indentation tokens verified
- Deliverable 1 sample retested successfully
- Instructor sample retested using the final merged grammar

### Deliverable 3

The initial `while` loop implementation was tested using `d3_while_test.py`. Following the integration of the remaining grammar features, the completed grammar was tested using the full Deliverable 3 instructor sample.

Final testing included:

- ANTLR generation
- Java compilation
- While-loop syntax
- For-loop syntax
- Nested conditional statements and loops
- Comment handling
- Indented code blocks
- Complete textual parse-tree generation
- Graphical parse-tree generation

### Final Testing Results

| Test | Result |
|---|---|
| ANTLR parser generation | Passed |
| Java compilation | Passed |
| Deliverable 1 instructor sample | Passed |
| Deliverable 2 instructor sample | Passed |
| Deliverable 3 instructor sample | Passed |
| Deliverable 1 regression test | Passed |
| Deliverable 2 regression test | Passed |
| Deliverable 3 graphical parse tree | Generated successfully |

All three instructor-provided sample programs generated parse trees without reported lexer or parser errors during final testing.

The testing verifies syntax recognition for the supported Python subset. It does not represent execution of Python programs or full compatibility with every Python language feature.

## Demo Video

Our final project demonstration covers:

1. Introduction to the project and group members
2. GitHub repository and ANTLR grammar overview
3. Parser setup and compilation
4. Running Deliverable 1
5. Running Deliverable 2
6. Running Deliverable 3
7. Displaying the graphical parse tree
8. Summary of supported features and project results

### Final Project Demonstration

[Watch the CS 4450 Lightweight Python Parser Demonstration on YouTube](https://youtu.be/1W3XuhYTzPA)

The demonstration presents the completed parser and its functionality across all three deliverables.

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
- Final parser verification and demonstration coordination

### Wesley Harpman

- Arithmetic expressions and assignment operators
- Expression precedence
- Python indentation handling
- `INDENT` and `DEDENT` lexer implementation
- Deliverable 3 `for` loop implementation assignment
- Final project demonstration

### Trevor Potthoff

- List expressions and Boolean values
- Deliverable 1 and 2 testing contributions
- Deliverable 3 comment handling assignment
- Additional testing and parse-tree preparation
- Final project demonstration

The group collaborated throughout the three deliverables using GitHub to manage source code, merge changes, and test the combined grammar.

All group members participated in the final project demonstration.

## Final Submission

The Deliverable 3 assignment includes:

- `LightPython.g4`
- An image of the complete Deliverable 3 parse tree

The finalized project submission includes:

- A ZIP archive containing the project
- The GitHub repository link
- A working parser demonstration video
- Completed GitHub README documentation

Only one group member needs to submit the final project ZIP, according to the project description.

## Project Status

**Deliverable 1:** Completed and tested.

**Deliverable 2:** Completed and tested.

**Deliverable 3:** Completed, integrated, and tested against the instructor-provided sample.

**Final Grammar:** Successfully generated and compiled.

**Parse Trees:** Textual parse trees generated for all three deliverables and a graphical parse tree generated for Deliverable 3.

**Demo Video:** Recorded and uploaded to YouTube.

**Documentation:** Completed.

## Conclusion

This project demonstrates the development of a lightweight Python parser using ANTLR4 and context-free grammar rules.

Throughout the three deliverables, our group progressively implemented assignments, arithmetic expressions, conditional statements, logical operators, indentation handling, loops, nested structures, and comments.

The final grammar successfully recognized the three instructor-provided sample programs and generated parse trees representing their syntactic structure.

The project provided practical experience with lexical analysis, parsing, grammar development, operator precedence, indentation-sensitive languages, software testing, and collaborative development using GitHub.
