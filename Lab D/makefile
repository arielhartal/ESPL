all: multi
multi:
	nasm -f elf32 -w+all -g -o multi.o multi.s
	gcc -g -Wall -m32 -o multi multi.o

.PHONY: clean
clean:
	rm -f *.o multi