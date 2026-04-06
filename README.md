# SenpaiLang Compiler v2
## Whitespace-Aware Anime Programming Language with Conditional Semantic Inversion

A mini-compiler built with Flex (lexical analysis) and Bison (syntax analysis +
semantic analysis + C code generation).

---

## Project Structure

```
SenpaiLang_Compiler/
|-- senpai.l        Flex lexer: tokenizes input and detects whitespace inversion
|-- senpai.y        Bison grammar: parsing, semantics, and C code generation
|-- Makefile        Build automation
|-- example.senpai  Sample SenpaiLang program showcasing inversion
|-- README.md       This file
```

---

## How to Build

Prerequisites:
```
sudo apt install flex bison gcc
```

Build the compiler:
```
make
```

---

## How to Run (Step by Step)

Step 1 — Write a SenpaiLang program, e.g. program.senpai

Step 2 — Compile it with SenpaiLang:
```
./senpailang program.senpai
```
This generates output.c

Step 3 — Compile the generated C:
```
gcc output.c -o output
```

Step 4 — Run:
```
./output
```

Shortcut (all steps at once):
```
make run FILE=program.senpai
```

Verbose mode (shows inversion decisions — useful for debugging/demo):
```
./senpailang -v program.senpai
make verbose FILE=program.senpai
```

---

## KEY FEATURE: Whitespace-Based Semantic Inversion

The core innovation of SenpaiLang: meaning is controlled by spacing.

  One space before an operator  => normal meaning
  Two or more spaces before it  => INVERTED meaning

This demonstrates that in compiler design, semantics are not only defined by
tokens, but can also be shaped by formatting context.

### Arithmetic inversion

  train x to x + 10     (1 space before +)  => C: x = x + 10   (normal)
  train x to x  + 10    (2 spaces before +) => C: x = x - 10   (INVERTED)

  train x to x - 10     (1 space before -)  => C: x = x - 10   (normal)
  train x to x  - 10    (2 spaces before -) => C: x = x + 10   (INVERTED)

### Condition inversion

  if x surpasses N      (1 space)  => C: if (x > N)
  if x  surpasses N     (2 spaces) => C: if (x < N)    INVERTED

  if x fallsBelow N     (1 space)  => C: if (x < N)
  if x  fallsBelow N    (2 spaces) => C: if (x > N)    INVERTED

  if x approaches N     (1 space)  => C: if (abs(x-N) <= 1)
  if x  approaches N    (2 spaces) => C: if (abs(x-N) >  1)  INVERTED

---

## Language Reference

### Program structure
```
begin saga
    ... statements ...
end saga
```

### Statements

  awaken x as N          Declare and initialize variable x = N
  train x to expr        Assign expression to x
  unleash x              Print value of x (no side effects)
  if x <cond> N { ... }  Conditional block
  training arc i from N to M { ... }   For loop: i from N to M (forward)

### Expressions

  x + N                  Add N to x (invertible by spacing)
  x - N                  Subtract N from x (invertible by spacing)
  combine a and b        a + b  (explicit addition, not invertible)
  divide a by b          a / b  (zero checked at compile time)

### Comparison keywords (all invertible by spacing)

  surpasses    normal => >     inverted => <
  fallsBelow   normal => <     inverted => >
  approaches   normal => abs(x-N) <= 1     inverted => abs(x-N) > 1

### Variable naming rules

  Must start with a lowercase letter
  Allowed: letters, digits, underscore
  Must be declared (awakened) before use
  Cannot be declared twice

---

## Compiler Phases

  Phase 1: Lexical Analysis (senpai.l)
    Flex tokenizes keywords, identifiers, and numbers.
    Tracks pre_spaces counter to detect 2+ spaces before operators.
    Returns PLUS vs PLUS_INV, MINUS vs MINUS_INV, SURPASSES vs SURPASSES_INV, etc.

  Phase 2: Syntax Analysis (senpai.y)
    Bison validates grammar rules using the token stream from Flex.

  Phase 3: Semantic Analysis (senpai.y)
    Symbol table enforces: declare-before-use, no double declaration.
    Division by zero caught at compile time.
    Invalid loop ranges caught at compile time.

  Phase 4: Code Generation (senpai.y)
    Emits equivalent C code with inversion applied.
    Inverted operations are annotated with comments in the C output.

---

## Error Messages

  Lexical error:   unknown symbol, uppercase variable name
  Syntax error:    malformed statement (with line number)
  Semantic error:  use before awaken, double awaken,
                   division by zero, invalid loop range

Example:
  Semantic Error (line 3): Power 'chakra' was never awakened before use.
  Semantic Error (line 5): Division by zero detected. This path leads to oblivion.
