//FUNZIONA SU WINDOWS

//ATTENZIONE ho limitato a così poco per sfruttare la cache L3 del processore
#define BUFFER_SIZE (2048*1024)//definizione della dimensione del buffer (2M) da stampare per sfrutture al meglio la cache L1-L2 del processore
#include <stdio.h> //Ho provato a usare direttamente WriteConsoleA() di windows.h ma limiti dell'array l'hanno reso una rottura troppo grande
//ATTENZIONE PRIMESIEVE È UNA DIPENDENZA DA INSTALLARE, NON È PREDEFINITA NELLA LIBRERIA C STANDARD
#include <primesieve.h> // utilizza funzioni ottimizzate del crivello di erastotene segmentato con fattorizzazione a ruota, GENERATORE DI NUMERI PRIMI
#include <stdint.h> //per definire il limite massimo di UINT64_MAX, tecnicamente incluso in primesieve.h ma meglio lasciarlo per chiarezza

//benchmark per un programma aggressivo per trovare primi in C
//misura della velocità di generazione di numeri primi

//static per evitare che venga distrutto ogni volta (in realtà essendo in globale non è un problema) però in questa maniera la variabile è visibile solo dentro il programma
static char buffer_primi_char[BUFFER_SIZE];

//tabella di lookup per superare in velocità sprintf()
//__attribute__((nonstring)) altrimenti il compilatore si lamenta
const char DIGITS_100[200U] __attribute__((nonstring)) =  //questo serve per superare in velocità sprintf()
"0001020304050607080910111213141516171819"
"2021222324252627282930313233343536373839"
"4041424344454647484950515253545556575859"
"6061626364656667686970717273747576777879"
"8081828384858687888990919293949596979899";

//funzione di conversione veloce da uint64_t per superare sprintf() e printf() in velocità
static inline char* inserire_in_stringa_veloce_uint64(char* destinazione, uint64_t valore) 
{
char temporaneo[24]; //introduzione di un char temporaneo all'apertura della funziona
unsigned int index = 0; //questo valore rimane sempre positivo
while (valore >= 100ULL){ //se il valore inserito è maggiore di 100 (formattato come unsigned long long)
    unsigned int resto = (unsigned int)(valore % 100ULL) * 2U; //impostiamo il resto = (valore % 100)*2 con formattazioni corrette
    valore = valore / 100ULL; //dividiamo a questo punto il valore per 100
    temporaneo[index++] = DIGITS_100[resto + 1U]; //SALVIAMO IN TEMPORANEO
    temporaneo[index++] = DIGITS_100[resto]; //SALVIAMO IN TEMPORANEO
}

if (valore >= 10ULL) { //se il valore inserito è maggiore di 10 (formattato con unsigned long long)
    unsigned int resto = (unsigned int)valore * 2U; //non è più necessario dividere per 100
    temporaneo[index++] = DIGITS_100[resto + 1U]; //SALVIAMO IN TEMPORANEO
    temporaneo[index++] = DIGITS_100[resto]; //SALVIAMO IN TEMPORANEO
}
else{
    temporaneo[index++] = (char)('0' + (unsigned int)valore); //SALVIAMO IN TEMPORANEO e terminiamo la stringa con il carattere "a capo"
}

while (index > 0){
    *destinazione++ = temporaneo[--index]; //salviamo i char nel temporaneo nei char della destinazione (pointer_inizio, che è collegato a buffer_primi_char)
}

*destinazione++ = '\n';
return destinazione;
}

int main(){
    uint64_t primo; //questa variabile è semplicemente un contenitore dove primesieve mette il numero primo
    primesieve_iterator ITERATORE; //dichiara la struttura vera e propria che costituisce il crivello
    //primesieve_init() parte già da 2 come limite minimo e UINT64_MAX come limite massimo
    primesieve_init(&ITERATORE); //inizializza la struttura e i puntatori con i valori predefiniti, infatti indichiamo il suo indirizzo in memoria

    char* pointer_inizio = buffer_primi_char; //dichiarazione di un puntatore che punta all'inizio del buffer di primi
    char* pointer_fine = buffer_primi_char + BUFFER_SIZE - 50U; // -50U è per sicurezza, evitare buffer overflow
    setvbuf(stdout, NULL, _IONBF, 0); //evita che fwrite() usi un buffer intermedio
    // stdout indica lo stream su cui intervenire, ovvero lo standard output.
    // NULL specifica che non viene fornito un buffer personalizzato in memoria (non necessario in modalità senza buffer).
    // _IONBF è la macro per Input/Output No Buffering, che impone la scrittura immediata dei dati.
    // 0 indica la dimensione del buffer in byte (ignorata quando si usa _IONBF)

    //ATTENZIONE, QUESTO while(true) CAUSEREBBE PROBLEMI QUANDO SI RAGGIUGE IL LIMITE DI uint64_t, ma richiederebbe anni
    while(true){ //accettato oramai true come keyword in C23
        primo = primesieve_next_prime(&ITERATORE); //impostiamo primo come un nuovo numero primo ogni volta che riparte il ciclo
        pointer_inizio = inserire_in_stringa_veloce_uint64(pointer_inizio, primo); //salvataggio del numero primo come stringa all'interno del buffer_primi_char

        //La stringa viene stampata dopo che il contatore supera una certa soglia, questo perchè printare a schermo è un operazione molto lenta
        if(pointer_inizio >= pointer_fine){
            //Ho provato a usare WriteConsoleA ma i limiti sull'array rompevano fin troppo le palle
            fwrite(buffer_primi_char, 1, (size_t)(pointer_inizio - buffer_primi_char), stdout); //Ho provato a usare WriteConsoleA ma i limiti sull'array rompevano fin troppo le palle, ho messo 1 al posto di sizeof(char)
            pointer_inizio = buffer_primi_char; //riinizializziamo il pointer_inizio all'inizio del buffer di numeri primi
        }
    }
    return 0;
}
