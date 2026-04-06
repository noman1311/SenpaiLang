#ifndef SENPAI_TYPES_H
#define SENPAI_TYPES_H
#include <stdarg.h>

typedef struct { char name[64]; int value; int declared; } Symbol;
typedef struct { char line[256]; } ICLine;

extern Symbol symtab[];
extern int    sym_count;
extern ICLine ic[];
extern int    ic_count;
extern FILE  *cout;

void cwrite(const char *fmt, ...);
void emit(const char *fmt, ...);
char *new_temp(void);
char *new_label(void);
Symbol *sym_lookup(const char *name);
Symbol *sym_declare(const char *name, int value);
void sym_check(const char *name);

#endif
