%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

/* Flex I/O */
extern FILE *yyin;
extern FILE *yyout;
%}


DIGIT      [0-9]
LETTER     [a-zA-Z]
ID         {LETTER}({LETTER}|{DIGIT}|_)*
NUMBER     {DIGIT}+

%%


"begin saga"        { fprintf(yyout, "BEGIN_SAGA\n"); }
"end saga"          { fprintf(yyout, "END_SAGA\n"); }


"awaken"            { fprintf(yyout, "AWAKEN\n"); }
"as"                { fprintf(yyout, "AS\n"); }


"training arc"      { fprintf(yyout, "TRAINING_ARC\n"); }
"from"              { fprintf(yyout, "FROM\n"); }
"to"                { fprintf(yyout, "TO\n"); }
"if"                { fprintf(yyout, "IF\n"); }


"train"             { fprintf(yyout, "TRAIN\n"); }
"unleash"           { fprintf(yyout, "UNLEASH\n"); }


"surpasses"         { fprintf(yyout, "SURPASSES\n"); }
"fallsBelow"        { fprintf(yyout, "FALLSBELOW\n"); }


"+"                 { fprintf(yyout, "PLUS\n"); }
"-"                 { fprintf(yyout, "MINUS\n"); }


{NUMBER}            {
                        fprintf(yyout, "NUMBER(%s)\n", yytext);
                    }


{ID}                {
                        fprintf(yyout, "IDENTIFIER(%s)\n", yytext);
                    }


"{"                 { fprintf(yyout, "LBRACE\n"); }
"}"                 { fprintf(yyout, "RBRACE\n"); }


[ \t\r\n]+          { /* ignore whitespace */ }


.                   {
                        fprintf(yyout,
                                "Lexical Error: Unknown symbol '%s'\n",
                                yytext);
                        exit(1);
                    }

%%

int yywrap(void) {
    return 1;
}


int main(int argc, char *argv[]) {

    if (argc != 3) {
        printf("Usage: %s <input_file> <output_file>\n", argv[0]);
        return 1;
    }

    FILE *inputFile = fopen(argv[1], "r");
    if (!inputFile) {
        printf("Error: Cannot open input file.\n");
        return 1;
    }

    FILE *outputFile = fopen(argv[2], "w");
    if (!outputFile) {
        printf("Error: Cannot open output file.\n");
        fclose(inputFile);
        return 1;
    }

    yyin  = inputFile;
    yyout = outputFile;

    yylex();

    fclose(inputFile);
    fclose(outputFile);

    return 0;
}
