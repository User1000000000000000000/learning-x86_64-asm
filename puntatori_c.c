//PROGRAMMA INUTILE FATTO SOLO PER STUDIARE IL SUO ASSEMBLY

#include <stdio.h>

int array_non_inizializzato[100];

int array_int_globale[11] = {0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10}; //11 elementi, DICHIARAZIONE ARRAY GLOBALE

void scrivi_array(int* pointer, int dimensione){ //FUNZIONE PER SCRIVERE DENTRO I MIEI ARRAY
    for(int i = 0; i < dimensione; i++){
        *pointer = (i * 2);
        pointer++;
    }
}

void azzera_array(int* pointer, int dimensione){
    for(int i = 0; i < dimensione; i++){
        *pointer = 0;
        pointer++;
    }
}

int main(){
    //CHAR_CHAR
    char char_char = 'a';
    char* pointer_char = &char_char;
    char** pointer_2_char = &pointer_char;
    char*** pointer_3_char = &pointer_2_char;
    printf("char_char: %c\n", char_char);
    printf("sizeof(char_char): %ld\n", sizeof(char_char));
    printf("&char_char: %p\n", (void*)&char_char);
    printf("pointer_char: %p\n", (void*)pointer_char);      //POINTER_CHAR
    printf("*pointer_char: %c\n", *pointer_char);
    printf("&pointer_char: %p\n", (void*)&pointer_char);
    printf("sizeof(pointer_char): %ld\n", sizeof(pointer_char));
    printf("sizeof(*pointer_char): %ld\n", sizeof(*pointer_char));
    printf("sizeof(&pointer_char): %ld\n", sizeof(&pointer_char));
    printf("pointer_2_char: %p\n", (void*)pointer_2_char);      //POINTER_2_CHAR
    printf("*pointer_2_char: %p\n", (void*)(*pointer_2_char));
    printf("**pointer_2_char: %c\n", **pointer_2_char);
    printf("&pointer_2_char: %p\n", (void*)&pointer_2_char);
    printf("sizeof(pointer_2_char): %ld\n", sizeof(pointer_2_char));
    printf("sizeof(*pointer_2_char): %ld\n", sizeof(*pointer_2_char));
    printf("sizeof(**pointer_2_char): %ld\n", sizeof(**pointer_2_char));
    printf("sizeof(&pointer_2_char): %ld\n", sizeof(&pointer_2_char));
    printf("pointer_3_char: %p\n", (void*)pointer_3_char);      //POINTER_3_CHAR
    printf("*pointer_3_char: %p\n", (void*)(*pointer_3_char));
    printf("**pointer_3_char: %p\n", (void*)(**pointer_3_char));
    printf("***pointer_3_char: %c\n", ***pointer_3_char);
    printf("&pointer_3_char: %p\n", (void*)&pointer_3_char);
    printf("sizeof(pointer_3_char): %ld\n", sizeof(pointer_3_char));
    printf("sizeof(*pointer_3_char): %ld\n", sizeof(*pointer_3_char));
    printf("sizeof(**pointer_3_char): %ld\n", sizeof(**pointer_3_char));
    printf("sizeof(***pointer_3_char): %ld\n", sizeof(***pointer_3_char));
    printf("sizeof(&pointer_3_char): %ld\n", sizeof(&pointer_3_char));
    printf("\n");

    //INT_INT
    int int_int = 12345;
    int* pointer_int = &int_int;
    int** pointer_2_int = &pointer_int;
    int*** pointer_3_int = &pointer_2_int;
    printf("int_int: %d\n", int_int);
    printf("sizeof(int_int): %ld\n", sizeof(int_int));
    printf("&int_int): %p\n", (void*)&int_int);
    printf("pointer_int: %p\n", (void*)pointer_int);      //POINTER_INT
    printf("*pointer_int: %d\n", *pointer_int);
    printf("&pointer_int: %p\n", (void*)&pointer_int);
    printf("sizeof(pointer_int): %ld\n", sizeof(pointer_int));
    printf("sizeof(*pointer_int): %ld\n", sizeof(*pointer_int));
    printf("sizeof(&pointer_int): %ld\n", sizeof(&pointer_int));
    printf("pointer_2_int: %p\n", (void*)pointer_2_int);      //POINTER_2_INT
    printf("*pointer_2_int: %p\n", (void*)(*pointer_2_int));
    printf("**pointer_2_int: %d\n", **pointer_2_int);
    printf("&pointer_2_int: %p\n", (void*)&pointer_2_int);
    printf("sizeof(pointer_2_int): %ld\n", sizeof(pointer_2_int));
    printf("sizeof(*pointer_2_int): %ld\n", sizeof(*pointer_2_int));
    printf("sizeof(**pointer_2_int): %ld\n", sizeof(**pointer_2_int));
    printf("sizeof(&pointer_2_int): %ld\n", sizeof(&pointer_2_int));
    printf("pointer_3_int: %p\n", (void*)pointer_3_int);      //POINTER_3_INT
    printf("*pointer_3_int: %p\n", (void*)(*pointer_3_int));
    printf("**pointer_3_int: %p\n", (void*)(**pointer_3_int));
    printf("***pointer_3_int: %d\n", ***pointer_3_int);
    printf("&pointer_3_int: %p\n", (void*)&pointer_3_int);
    printf("sizeof(pointer_3_int): %ld\n", sizeof(pointer_3_int));
    printf("sizeof(*pointer_3_int): %ld\n", sizeof(*pointer_3_int));
    printf("sizeof(**pointer_3_int): %ld\n", sizeof(**pointer_3_int));
    printf("sizeof(***pointer_3_int): %ld\n", sizeof(***pointer_3_int));
    printf("sizeof(&pointer_3_int): %ld\n", sizeof(&pointer_3_int));
    printf("\n");


    //QUI STO GIOCANDO CON L'ARRAY GLOBALE
    for(int i = 0; i <= 10; i++){
        printf("array_int_globale[i]:%d\n", array_int_globale[i]);
    }
    printf("\n");
    int* pointer_global = array_int_globale;
    scrivi_array(pointer_global, (sizeof(array_int_globale)/4));
    for(int i = 0; i <= 10; i++){
        printf("array_int_globale[i] modificato:%d\n", array_int_globale[i]);
    }
    printf("\n");

    //QUI STO GIOCANDO CON L'ARRAY NON INIZIALIZZATO
    pointer_global = array_non_inizializzato;
    scrivi_array(pointer_global, (sizeof(array_non_inizializzato)/4));
    for(int i = 0; i < 100; i++){
        printf("array_non_inizializzato[i] modificato: %d\n", array_non_inizializzato[i]);
    }
    printf("\n");

    //QUI STO GIOCANDO CON L'ARRAY LOCALE
    int array_int_locale[11] = {10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0}; //DICHIARAZIONE ARRAY LOCALE
    for(int i = 0; i <= 10; i++){
        printf("array_int_locale[i]:%d\n", array_int_locale[i]);
    }
    printf("\n");
    pointer_global = array_int_locale;
    scrivi_array(pointer_global, (sizeof(array_int_locale)/4));
    for(int i = 0; i <= 10; i++){
        printf("array_int_locale[i] modificato: %d\n", array_int_locale[i]);
    }
    printf("\n");


    //AZZERIAMO TUTTI GLI ARRAY
    pointer_global = array_int_globale;
    azzera_array(pointer_global, (sizeof(array_int_globale)/4));
    pointer_global = array_non_inizializzato;
    azzera_array(pointer_global, (sizeof(array_non_inizializzato)/4));
    pointer_global = array_int_locale;
    azzera_array(pointer_global, (sizeof(array_int_locale)/4));
    printf("array_int_globale[i] azzerato: ");
    for(int i = 0; i <= 10; i++){
        printf("%d", array_int_globale[i]);
    }
    printf("\n");
    printf("array_non_inizializzato[i] azzerato: ");
    for(int i = 0; i < 100; i++){
        printf("%d", array_non_inizializzato[i]);
    }
    printf("\n");
    printf("array_int_locale[i] azzerato: ");
    for(int i = 0; i <= 10; i++){
        printf("%d", array_int_locale[i]);
    }


    return 0;
}