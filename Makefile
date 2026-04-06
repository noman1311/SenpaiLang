# SenpaiLang Compiler v3 - Makefile
# Whitespace-Aware Semantic Inversion + Functions + else + Custom Errors

CC     = gcc
CFLAGS = -Wall -Wno-format-truncation
TARGET = senpailang

all: $(TARGET)

$(TARGET): lex.yy.c senpai.tab.c
	$(CC) $(CFLAGS) lex.yy.c senpai.tab.c -o $(TARGET)

senpai.tab.c senpai.tab.h: senpai.y
	bison -d senpai.y

lex.yy.c: senpai.l senpai.tab.h
	flex senpai.l

# Normal compile+run:   make run FILE=program.senpai
run: $(TARGET)
	./$(TARGET) $(FILE)
	$(CC) output.c -o output
	./output

# Verbose compile+run:  make verbose FILE=program.senpai
verbose: $(TARGET)
	./$(TARGET) -v $(FILE)
	$(CC) output.c -o output
	./output

clean:
	rm -f lex.yy.c senpai.tab.c senpai.tab.h $(TARGET) output.c output

.PHONY: all run verbose clean
