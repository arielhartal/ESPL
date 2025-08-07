all: myshell mypipe

myshell: myshell.c
	gcc -g -m32 -Wall -o myshell myshell.c LineParser.c

mypipe: mypipe.c
	gcc -g -m32 -Wall -o mypipe mypipe.c

clean:
	rm -f myshell mypipe
