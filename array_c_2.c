#include <stdio.h>

int main(){
    int array[10] = {0};
    printf("indirizzo iniziale: %p\n", (void*)&array);
    for(int i = 0; i <= 10; i++){
        printf("indirizzi: %p\n", (void*)&array[i]);
    }
    return 0;
}