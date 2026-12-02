#include <stdio.h>
#include <stdlib.h>

int main(int argc, char *args[]){
    if(argc < 2) return 1;
    int willuse = atoi(args[1]);
    int use = 1024 * 1024 * willuse;
    int *p = malloc(use);
    printf("%d\n", willuse);
    printf("%zu\n", sizeof(int));
    return 0;
}