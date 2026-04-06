%{
/*
 * SenpaiLang Lexer v3 - Whitespace-Aware Semantic Inversion + Functions
 *
 * CORE MECHANISM:
 *   pre_spaces tracks the number of spaces immediately before each token.
 *   If pre_spaces >= 2 when an operator or comparison keyword is scanned,
 *   its inverted token variant is returned to the parser.
 *
 *   1 space  before +  -> PLUS      (normal: x + n  => x + n in C)
 *   2+ spaces before + -> PLUS_INV  (inverted: x + n => x - n in C)
 *
 * FUNCTIONS (new in v3):
 *   technique <name> { stmtlist }         -- define a void function
 *   call <name>                           -- call a function
 *   return_power <expr>                   -- return a value (int)
 *   technique <name> yields { stmtlist }  -- define a returning function
 *
 * VERBOSE MODE:
 *   Compile with -DVERBOSE or set env SENPAI_VERBOSE=1 to print
 *   token trace showing which tokens triggered inversion.
 */

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "senpai.tab.h"

int line_num   = 1;
int pre_spaces = 0;

/* verbose trace — enabled by passing -v flag to senpailang */
int verbose_mode = 0;

static void vtrace(const char *token, int inv, int spaces) {
    if (!verbose_mode) return;
    if (inv)
        fprintf(stderr, "  [LEXER] line %d | %-20s | %d space(s) before => INVERTED\n",
                line_num, token, spaces);
    else
        fprintf(stderr, "  [LEXER] line %d | %-20s | %d space(s) before => normal\n",
                line_num, token, spaces);
}
%}

DIGIT   [0-9]
ID      [a-z][a-zA-Z0-9_]*
NUMBER  {DIGIT}+

%%

"#".*    { /* ignore comment */ }

"begin saga"    { pre_spaces = 0; return BEGIN_SAGA;    }
"end saga"      { pre_spaces = 0; return END_SAGA;      }
"training arc"  { pre_spaces = 0; return TRAINING_ARC;  }
"return_power"  { pre_spaces = 0; return RETURN_POWER;  }
"technique"     { pre_spaces = 0; return TECHNIQUE;     }
"yields"        { pre_spaces = 0; return YIELDS;        }
"call"          { pre_spaces = 0; return CALL;          }
"else"          { pre_spaces = 0; return ELSE;          }

" "+   { pre_spaces  = (int)yyleng; }
"\t"+  { pre_spaces += (int)yyleng; }
"\n"   { line_num++; pre_spaces = 0; }
"\r"   { }

"+" {
    int sp = pre_spaces; int inv = (sp >= 2);
    vtrace("+", inv, sp); pre_spaces = 0;
    return inv ? PLUS_INV : PLUS;
}

"-" {
    int sp = pre_spaces; int inv = (sp >= 2);
    vtrace("-", inv, sp); pre_spaces = 0;
    return inv ? MINUS_INV : MINUS;
}

"surpasses" {
    int sp = pre_spaces; int inv = (sp >= 2);
    vtrace("surpasses", inv, sp); pre_spaces = 0;
    return inv ? SURPASSES_INV : SURPASSES;
}
"fallsBelow" {
    int sp = pre_spaces; int inv = (sp >= 2);
    vtrace("fallsBelow", inv, sp); pre_spaces = 0;
    return inv ? FALLSBELOW_INV : FALLSBELOW;
}
"approaches" {
    int sp = pre_spaces; int inv = (sp >= 2);
    vtrace("approaches", inv, sp); pre_spaces = 0;
    return inv ? APPROACHES_INV : APPROACHES;
}

"awaken"   { pre_spaces = 0; return AWAKEN;   }
"as"       { pre_spaces = 0; return AS;        }
"train"    { pre_spaces = 0; return TRAIN;     }
"to"       { pre_spaces = 0; return TO;        }
"proclaim" { pre_spaces = 0; return PROCLAIM;  }
"unleash"  { pre_spaces = 0; return UNLEASH;   }
"if"       { pre_spaces = 0; return IF;        }
"from"     { pre_spaces = 0; return FROM;      }
"combine"  { pre_spaces = 0; return COMBINE;   }
"and"      { pre_spaces = 0; return AND;       }
"divide"   { pre_spaces = 0; return DIVIDE;    }
"by"       { pre_spaces = 0; return BY;        }

"{"  { pre_spaces = 0; return LBRACE; }
"}"  { pre_spaces = 0; return RBRACE; }

{NUMBER}  { yylval.ival = atoi(yytext);    pre_spaces = 0; return NUMBER;     }
{ID}      { yylval.sval = strdup(yytext);  pre_spaces = 0; return IDENTIFIER; }

"\""[^\"]*"\""  {
    yytext[yyleng-1] = '\0';
    yylval.sval = strdup(yytext + 1);
    pre_spaces = 0;
    return STRING;
}

[A-Z][a-zA-Z0-9_]* {
    fprintf(stderr,
        "Lexical Error (line %d): Variable/function name '%s' must start with a lowercase letter.\n",
        line_num, yytext);
    exit(1);
}

. {
    fprintf(stderr,
        "Lexical Error (line %d): Unknown symbol '%s'.\n",
        line_num, yytext);
    exit(1);
}

%%

int yywrap(void) { return 1; }
