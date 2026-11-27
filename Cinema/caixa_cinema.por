programa {
  funcao inicio() {
    inteiro idade, opcao, filmeOpcao
    real precobilhete=5
    cadeia nomeFilme = ""
    logico dia=verdadeiro

        // Filmes iniciais (alteráveis pelo gestor)
    cadeia filme1 = "Duna: Parte 2"
    cadeia filme2 = "Divertida-Mente 2"
    cadeia filme3 = "Gladiador 2"

    escreva("==========================\n")
    escreva("   Bilheteira de cinema   \n")
    escreva("==========================\n")
    escreva("=================================\n")
    escreva("1 - Comprar Bilhete\n")
    escreva("2 - Comprar Pipocas e Bebidas\n")
    escreva("3 - Ver Total do Caixa\n")
    escreva("4 - Gestor: Alterar Cartaz\n")
    escreva("0 - Sair\n")
    escreva("=================================\n")
    escreva("Escolha uma opcao: ")
    leia(opcao)

    se (opcao ==1){
      limpa()
      escreva("--- COMPRA DE BILHETES ---\n")
      escreva("1 - ", filme1, "\n")
      escreva("2 - ", filme2, "\n")
      escreva("3 - ", filme3, "\n")
      escreva("Escolha o filme: ")
      leia(filmeOpcao)

       se (filmeOpcao==1){
        nomeFilme=filme1
       }
       senao se(filmeOpcao==1){
        nomeFilme=filme2
       }
       senao se(filmeOpcao==3){
        nomeFilme=filme3
       }

       escreva("Filme ", nomeFilme)
    }

  }
}
