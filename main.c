#include <stdio.h>
#include <stdlib.h>
#include <string.h>

/* These types must match senpai.y definitions */
typedef struct { char name[64]; int value; int declared; } Symbol;
typedef struct { char line[256]; } ICLine;

extern Symbol symtab[];
extern int    sym_count;
extern ICLine ic[];
extern int    ic_count;
extern FILE  *cout;

void print_symbol_table(void) {
    printf("\n+------------------+\n");
    printf("|  SYMBOL TABLE    |\n");
    printf("+----------+-------+\n");
    printf("|  Var     | Decl  |\n");
    printf("+----------+-------+\n");
    for (int i = 0; i < sym_count; i++)
        printf("|  %-8s| YES   |\n", symtab[i].name);
    printf("+----------+-------+\n");
}

void print_intermediate_code(void) {
    printf("\n+-----------------------------------------------------------+\n");
    printf("|       INTERMEDIATE CODE (3-Address)                       |\n");
    printf("+-----------------------------------------------------------+\n");
    for (int i = 0; i < ic_count; i++)
        printf("| [%03d] %-53s|\n", i+1, ic[i].line);
    printf("+-----------------------------------------------------------+\n");
}

int main(int argc, char *argv[]) {
    if (argc < 3) {
        printf("SenpaiLang Compiler v1.0\n");
        printf("Usage: %s <input.senpai> <output.c>\n", argv[0]);
        return 1;
    }

    extern FILE *yyin;
    yyin = fopen(argv[1], "r");
    if (!yyin) { perror("Cannot open input file"); return 1; }

    cout = fopen(argv[2], "w");
    if (!cout) { perror("Cannot open output file"); fclose(yyin); return 1; }

    printf("SenpaiLang Compiler v1.0\n");
    printf("Compiling: %s -> %s\n\n", argv[1], argv[2]);

    extern int yyparse(void);
    int result = yyparse();

    fclose(yyin);
    fclose(cout);

    if (result == 0) {
        printf("\nCompilation successful!\n");
        print_symbol_table();
        print_intermediate_code();
    }

    return result;
}
