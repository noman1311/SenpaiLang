# SenpaiLang v3 — What Changed

## New Features Added

### 1. Functions (technique)
Two kinds of functions are now supported:

**Void function** (no return value):
```
technique myFunc {
    # statements
}
call myFunc
```

**Returning function** (yields a value):
```
technique getBonus yields {
    awaken bonus as 75
    return_power bonus
}
awaken x as call getBonus
```

### 2. else block
```
if power surpasses 50 {
    unleash power
} else {
    unleash level
}
```

### 3. Custom yyerror (rich syntax error messages)
Instead of a plain "syntax error", you now get:

```
╔══════════════════════════════════════════════════════╗
║        SenpaiLang — SYNTAX ERROR DETECTED            ║
╠══════════════════════════════════════════════════════╣
║  Line   : 12                                         ║
║  Reason : syntax error                               ║
╠══════════════════════════════════════════════════════╣
║  Quick hints:                                        ║
║   • Program must start with: begin saga              ║
║   • Declare a variable:  awaken x as 10              ║
║   • Loop:  training arc i from 1 to 5 { }           ║
║   • Func:  technique myFunc { }                      ║
║   ...                                                ║
╚══════════════════════════════════════════════════════╝
```

### 4. Improved semantic error messages
Every semantic error now has a helpful hint, e.g.:
- `"Power 'x' was already awakened. A warrior cannot be born twice!"`
- `"Technique 'f' was never mastered. Define it first with: technique f { ... }"`
- `"return_power used outside a technique. You cannot unleash power you never gathered!"`
- `"Training arc 'from 5 to 1' is invalid — a warrior cannot train backwards!"`

## Files Modified
| File | Change |
|------|--------|
| `senpai.l` | Added tokens: `TECHNIQUE`, `YIELDS`, `CALL`, `RETURN_POWER`, `ELSE` |
| `senpai.y` | Added grammar rules for functions, else, return; dual output buffers; custom yyerror |

## New Tokens (senpai.l)
| Keyword | Token |
|---------|-------|
| `technique` | `TECHNIQUE` |
| `yields` | `YIELDS` |
| `call` | `CALL` |
| `return_power` | `RETURN_POWER` |
| `else` | `ELSE` |

## Build (unchanged)
```bash
bison -d senpai.y
flex senpai.l
gcc lex.yy.c senpai.tab.c -o senpailang
./senpailang example_full.senpai
gcc output.c -o output && ./output
```
