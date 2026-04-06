/* A Bison parser, made by GNU Bison 3.8.2.  */

/* Bison interface for Yacc-like parsers in C

   Copyright (C) 1984, 1989-1990, 2000-2015, 2018-2021 Free Software Foundation,
   Inc.

   This program is free software: you can redistribute it and/or modify
   it under the terms of the GNU General Public License as published by
   the Free Software Foundation, either version 3 of the License, or
   (at your option) any later version.

   This program is distributed in the hope that it will be useful,
   but WITHOUT ANY WARRANTY; without even the implied warranty of
   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
   GNU General Public License for more details.

   You should have received a copy of the GNU General Public License
   along with this program.  If not, see <https://www.gnu.org/licenses/>.  */

/* As a special exception, you may create a larger work that contains
   part or all of the Bison parser skeleton and distribute that work
   under terms of your choice, so long as that work isn't itself a
   parser generator using the skeleton or a modified version thereof
   as a parser skeleton.  Alternatively, if you modify or redistribute
   the parser skeleton itself, you may (at your option) remove this
   special exception, which will cause the skeleton and the resulting
   Bison output files to be licensed under the GNU General Public
   License without this special exception.

   This special exception was added by the Free Software Foundation in
   version 2.2 of Bison.  */

/* DO NOT RELY ON FEATURES THAT ARE NOT DOCUMENTED in the manual,
   especially those whose name start with YY_ or yy_.  They are
   private implementation details that can be changed or removed.  */

#ifndef YY_YY_SENPAI_TAB_H_INCLUDED
# define YY_YY_SENPAI_TAB_H_INCLUDED
/* Debug traces.  */
#ifndef YYDEBUG
# define YYDEBUG 0
#endif
#if YYDEBUG
extern int yydebug;
#endif

/* Token kinds.  */
#ifndef YYTOKENTYPE
# define YYTOKENTYPE
  enum yytokentype
  {
    YYEMPTY = -2,
    YYEOF = 0,                     /* "end of file"  */
    YYerror = 256,                 /* error  */
    YYUNDEF = 257,                 /* "invalid token"  */
    BEGIN_SAGA = 258,              /* BEGIN_SAGA  */
    END_SAGA = 259,                /* END_SAGA  */
    AWAKEN = 260,                  /* AWAKEN  */
    AS = 261,                      /* AS  */
    TRAIN = 262,                   /* TRAIN  */
    TO = 263,                      /* TO  */
    UNLEASH = 264,                 /* UNLEASH  */
    PROCLAIM = 265,                /* PROCLAIM  */
    IF = 266,                      /* IF  */
    ELSE = 267,                    /* ELSE  */
    TRAINING_ARC = 268,            /* TRAINING_ARC  */
    FROM = 269,                    /* FROM  */
    TECHNIQUE = 270,               /* TECHNIQUE  */
    YIELDS = 271,                  /* YIELDS  */
    CALL = 272,                    /* CALL  */
    RETURN_POWER = 273,            /* RETURN_POWER  */
    SURPASSES = 274,               /* SURPASSES  */
    SURPASSES_INV = 275,           /* SURPASSES_INV  */
    FALLSBELOW = 276,              /* FALLSBELOW  */
    FALLSBELOW_INV = 277,          /* FALLSBELOW_INV  */
    APPROACHES = 278,              /* APPROACHES  */
    APPROACHES_INV = 279,          /* APPROACHES_INV  */
    COMBINE = 280,                 /* COMBINE  */
    AND = 281,                     /* AND  */
    DIVIDE = 282,                  /* DIVIDE  */
    BY = 283,                      /* BY  */
    LBRACE = 284,                  /* LBRACE  */
    RBRACE = 285,                  /* RBRACE  */
    PLUS = 286,                    /* PLUS  */
    PLUS_INV = 287,                /* PLUS_INV  */
    MINUS = 288,                   /* MINUS  */
    MINUS_INV = 289,               /* MINUS_INV  */
    NUMBER = 290,                  /* NUMBER  */
    IDENTIFIER = 291,              /* IDENTIFIER  */
    STRING = 292                   /* STRING  */
  };
  typedef enum yytokentype yytoken_kind_t;
#endif

/* Value type.  */
#if ! defined YYSTYPE && ! defined YYSTYPE_IS_DECLARED
union YYSTYPE
{
#line 90 "senpai.y"

    int   ival;
    char *sval;
    struct { char s[512]; } expr;

#line 107 "senpai.tab.h"

};
typedef union YYSTYPE YYSTYPE;
# define YYSTYPE_IS_TRIVIAL 1
# define YYSTYPE_IS_DECLARED 1
#endif


extern YYSTYPE yylval;


int yyparse (void);


#endif /* !YY_YY_SENPAI_TAB_H_INCLUDED  */
