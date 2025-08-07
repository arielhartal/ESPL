all: myshell mypipeline

myshell: myshell.c
	gcc -g -m32 -o myshell myshell.c LineParser.c

mypipe: mypipe.c
	gcc -g -m32 -o mypipeline mypipeline.c LineParser.c

clean:
	rm -f myshell mypipeline
