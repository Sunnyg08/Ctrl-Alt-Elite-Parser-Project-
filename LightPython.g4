grammar LightPython;

tokens { INDENT, DEDENT }

// ---------------------------------------
// Indentation Handling (INDENT / DEDENT)
// Implemented: Wesley
// ---------------------------------------
// Python uses indentation instead of braces.
// The lexer tracks indentation levels and
// generates INDENT and DEDENT tokens.
//
// The NEWLINE rule handles blank lines,
// comments, and leading whitespace.
// Tabs are counted using multiples of 8.
//
// Java lexer code is used for indentation,
// so the generated Java parser must be used
// for testing.

@lexer::members {
    private java.util.LinkedList<Token> pending = new java.util.LinkedList<>();
    private java.util.ArrayDeque<Integer> indents = new java.util.ArrayDeque<>();
    private Token lastToken = null;

    @Override
    public Token nextToken() {
        if (indents.isEmpty()) {
            indents.push(0);
        }
        if (!pending.isEmpty()) {
            return emitPending();
        }

        Token t = super.nextToken();

        if (t.getType() == NEWLINE) {
            handleNewline(t);
            return emitPending();
        }

        if (t.getType() == EOF) {
            boolean needsNewline = lastToken != null
                && lastToken.getType() != NEWLINE
                && lastToken.getType() != LightPythonParser.DEDENT
                && lastToken.getType() != EOF;

            if (needsNewline) {
                pending.add(makeToken(NEWLINE, "\n", t));
            }

            while (indents.peek() > 0) {
                indents.pop();
                pending.add(makeToken(
                    LightPythonParser.DEDENT,
                    "<DEDENT>", t
                ));
            }

            pending.add(t);
            return emitPending();
        }

        lastToken = t;
        return t;
    }

    private Token emitPending() {
        Token t = pending.poll();
        lastToken = t;
        return t;
    }

    private void handleNewline(Token t) {
        pending.add(makeToken(NEWLINE, "\n", t));

        // EOF indentation is handled separately
        if (_input.LA(1) == EOF) {
            return;
        }

        String text = t.getText();
        int start = Math.max(
            text.lastIndexOf('\n'),
            text.lastIndexOf('\r')
        ) + 1;

        int width = 0;

        for (int i = start; i < text.length(); i++) {
            if (text.charAt(i) == '\t') {
                width += 8 - (width % 8);
            } else {
                width++;
            }
        }

        if (width > indents.peek()) {
            indents.push(width);
            pending.add(makeToken(
                LightPythonParser.INDENT,
                "<INDENT>", t
            ));
        } else {
            while (width < indents.peek()) {
                indents.pop();
                pending.add(makeToken(
                    LightPythonParser.DEDENT,
                    "<DEDENT>", t
                ));
            }
        }
    }

    private Token makeToken(int type, String text, Token from) {
        CommonToken token = new CommonToken(type, text);
        token.setLine(from.getLine());
        token.setCharPositionInLine(
            from.getCharPositionInLine()
        );
        token.setStartIndex(from.getStartIndex());
        token.setStopIndex(from.getStartIndex() - 1);
        return token;
    }
}


// CS 4450 - Principles of Programming Languages
// Project Deliverable 3 - Lightweight Python Parser
//
// Group Members:
// 1. Suneet Ghantaji
// 2. Wesley Harpman
// 3. Trevor Potthoff
//
// Purpose:
// Build an ANTLR4 grammar for a simplified
// version of Python.
//
// Deliverable 1:
// - Variable assignments and arithmetic
// - Compound assignment operators
// - Numbers, strings, and lists
// - Boolean values
//
// Deliverable 2:
// - if, elif, and else statements
// - Comparison and logical operators
// - Indentation handling
//
// Deliverable 3:
// - while loops (Suneet)
// - for loops and range() (Wesley)
// - Multiline comments (Trevor - TODO)
// - Nested structures and final testing


// ---------------------------------------
// Part 1: Program Structure
// Implemented: Suneet
// Updated for Deliverable 2 and 3
// ---------------------------------------

program
    : (NEWLINE | statement)* simpleStatement? EOF
    ;


// ---------------------------------------
// Part 2: Assignment Statements
// Implemented: Suneet
// Compound assignments: Wesley
// ---------------------------------------

// Statements can be assignments,
// conditionals, while loops, or for loops.
statement
    : simpleStatement NEWLINE
    | ifStatement
    | whileStatement
    | forStatement
    ;

simpleStatement
    : IDENTIFIER assignOp expression
    ;

// Plain and compound assignment operators
assignOp
    : '='
    | '+='
    | '-='
    | '*='
    | '/='
    | '%='
    ;


// ---------------------------------------
// Part 2B: Conditional Statements
// Implemented: Suneet
// ---------------------------------------

// Supports if, elif, and else blocks.
ifStatement
    : IF condition ':' suite
      (ELIF condition ':' suite)*
      (ELSE ':' suite)?
    ;


// ---------------------------------------
// Part 2C: While Loops
// Implemented: Suneet
// Deliverable 3
// ---------------------------------------

// Supports while loops with conditions.
// Reuses the existing condition and suite
// rules for expressions and indented blocks.

whileStatement
    : WHILE condition ':' suite
    ;


// ---------------------------------------
// Part 2D: For Loops
// Implemented: Wesley
// Deliverable 3
// ---------------------------------------

// Loops over any expression: a list, a
// variable, or a function call such as
// range(0, 5). The body reuses suite, so it
// can contain nested if, while, and for
// statements.

forStatement
    : FOR IDENTIFIER IN expression ':' suite
    ;


// ---------------------------------------
// Part 2E: Indented Code Blocks
// Implemented: Wesley
// ---------------------------------------

// Blocks contain one or more statements.
// INDENT and DEDENT are generated by
// the lexer code at the top of this file.

suite
    : NEWLINE INDENT
      (NEWLINE | statement)+
      DEDENT
    ;


// ---------------------------------------
// Part 3: Arithmetic Expressions
// Starter Implementation: Suneet
// Arithmetic: Wesley
// ---------------------------------------

// Operator precedence:
// 1. Parentheses
// 2. Unary minus
// 3. Multiplication, division, modulo
// 4. Addition and subtraction
//
// Binary operators are left-associative.

expression
    : '(' expression ')'                          # parenExpr
    | '-' expression                              # negateExpr
    | expression op=('*' | '/' | '%') expression   # mulDivModExpr
    | expression op=('+' | '-') expression         # addSubExpr
    | atom                                        # atomExpr
    ;

// Values, identifiers, function calls,
// lists, and Booleans
atom
    : NUMBER
    | STRING
    | functionCall
    | IDENTIFIER
    | lists
    | TRUE
    | FALSE
    ;

// Function calls such as range(5),
// range(0, 5), or range(0, 10, 2).
// Written generally, so range is handled
// as a normal function name instead of a
// special keyword. Implemented: Wesley
functionCall
    : IDENTIFIER '(' (expression (',' expression)*)? ')'
    ;


// ---------------------------------------
// Part 3B: Conditions
// Implemented: Suneet
// ---------------------------------------

// Logical OR has lowest precedence.
condition
    : orCondition
    ;

orCondition
    : andCondition (OR andCondition)*
    ;

// Logical AND
andCondition
    : notCondition (AND notCondition)*
    ;

// Logical NOT and grouped conditions
notCondition
    : NOT notCondition
    | '(' condition ')'
    | comparison
    ;

// Comparison expressions
comparison
    : expression (comparisonOp expression)*
    ;

// Comparison operators
comparisonOp
    : '>'
    | '<'
    | '>='
    | '<='
    | '=='
    | '!='
    ;


// ---------------------------------------
// Part 4: Lists and Boolean Values
// Implemented: Trevor
// ---------------------------------------

// Lists can contain expressions or be empty.
lists
    : '[' (expression (',' expression)*)? ']'
    ;

// Boolean values
TRUE
    : 'True'
    ;

FALSE
    : 'False'
    ;


// ---------------------------------------
// Part 5: Lexer Rules
// Basic Implementation: Suneet
// ---------------------------------------

// Integer and decimal values
// Negative numbers use the expression rule.
NUMBER
    : [0-9]+ ('.' [0-9]+)?
    ;

// Single and double-quoted strings
STRING
    : '"' ( '\\' . | ~["\\\r\n] )* '"'
    | '\'' ( '\\' . | ~['\\\r\n] )* '\''
    ;

// ---------------------------------------
// Deliverable 3 Keywords
// ---------------------------------------

// While loop keyword
WHILE
    : 'while'
    ;

// For loop keywords (Wesley).
// Must stay above IDENTIFIER so they are
// not matched as variable names.
FOR
    : 'for'
    ;

IN
    : 'in'
    ;


// ---------------------------------------
// Conditional Keywords
// ---------------------------------------

IF
    : 'if'
    ;

ELIF
    : 'elif'
    ;

ELSE
    : 'else'
    ;


// ---------------------------------------
// Logical Keywords
// ---------------------------------------

AND
    : 'and'
    ;

OR
    : 'or'
    ;

NOT
    : 'not'
    ;


// Variable identifiers
IDENTIFIER
    : [a-zA-Z_] [a-zA-Z_0-9]*
    ;


// ---------------------------------------
// Newlines and Comments
// ---------------------------------------

// Handles newline characters, blank lines,
// comment-only lines, and indentation.

NEWLINE
    : LINE_BREAK ( [ \t]* LINE_COMMENT? LINE_BREAK )* [ \t]*
    ;

fragment LINE_BREAK
    : '\r'? '\n'
    | '\r'
    ;

fragment LINE_COMMENT
    : '#' ~[\r\n]*
    ;

// Single-line comments
COMMENT
    : '#' ~[\r\n]* -> skip
    ;

// multiline comments - (Trevor):
// Add support for triple-quoted text
// used as multiline comments in
// project_deliverable_3.py.

MULTILINE_COMMENT
    : ( '"""' .*? '"""'
      | '\'\'\'' .*? '\'\'\''
      )
      -> skip
    ;

// Skip spaces and tabs between tokens.
// Leading indentation is handled by NEWLINE.
WS
    : [ \t]+ -> skip
    ;


// ---------------------------------------
// Part 6: Testing
// Deliverable 1 and 2: Group Members
// Deliverable 3: In Progress
// ---------------------------------------

// Deliverable 1:
// Tested with project_deliverable_1.py.
// All 21 statements parsed successfully.
//
// Deliverable 2:
// Tested with project_deliverable_2.py.
// if, elif, else, and indentation worked.
// Parse tree generated without reported errors.
//
// Deliverable 3:
// while loop rules added.
// for loop and range() rules added and
// tested, including while loops nested
// inside if statements inside for loops.
//
// Remaining:
// - Test while loops
// - Add multiline comment handling
// - Test nested structures
// - Test project_deliverable_3.py
// - Generate final parse tree image
