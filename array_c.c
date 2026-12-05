#include <stdio.h>

int main(){
    int array[10] = {0};
    for(int i = 0; i <= 10; i++){   //lo so che legge oltre l'array dichiarato ma sto specificatamente studiando l'assembly spuntato dal colpilatore con poi UB e ottimizzazione
        printf("valore: %d\n", array[i]); 
    }
    return 0;
}