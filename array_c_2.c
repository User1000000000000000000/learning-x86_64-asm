#include <stdio.h>

int main(){
    int array[10] = {0};
    printf("indirizzo iniziale: %p\n", (void*)&array);
    for(int i = 0; i <= 10; i++){ //chiaramente qui avviene una out-of-bound read ma è intenzionale perchè voglio vedere effetti di UB e ottimizzazione sull'assembly
        printf("indirizzi: %p\n", (void*)&array[i]);
    }
    return 0;
}