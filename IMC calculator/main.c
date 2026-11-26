#include <stdio.h>

int main()
{
    
    float peso, altura, imc;
    
    printf ("=== Calculadora de IMC ===\n");
    printf ("Digite o seu peso\n");
    scanf ("%f", &peso);
    printf("Digite a sua altura\n");
    scanf ("%f", &altura);
    
    if (altura > 9.0) {
    altura = altura / 100.0;
    }
    
    imc = peso / (altura*altura);
    printf("O seu IMC e %.2f\n", imc);
    
    printf("Classificacao: ");
    if (imc < 18.5) {
        printf("Abaixo do peso\n");
    } else if (imc < 25.0) {
        printf("Peso normal\n");
    } else if (imc < 30.0) {
        printf("Excesso de peso\n");
    } else {
        printf("Obesidade\n");
    }

    return 0;
}
