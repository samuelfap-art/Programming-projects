programa {
  funcao inicio() {
    inteiro  opcao=-1, filmeOpcao, qtBilhetes=0, qtMenor = 0, qtPipocas=0, qtBebida=0, totalBilhetes=0, totalPipocas = 0, totalBebidas = 0
    real precobilhete=5.00, precobilheteMenor=3.00, totalApagar=0.00, totalComida=0.00, precoPipocas=1, precoBebida=2, totalVendas=0.00
    cadeia nomeFilme = "", tipoBebida ="", pausa
    caracter resposta

        // Filmes iniciais (alteráveis pelo gestor)
    cadeia filme1 = "Duna: Parte 2"
    cadeia filme2 = "Divertida-Mente 2"
    cadeia filme3 = "Gladiador 2"

    enquanto (opcao!=0){
      limpa()
      escreva("==========================\n")
      escreva("   Bilheteira de cinema   \n")
      escreva("==========================\n")
      escreva("=================================\n")
      escreva("1 - Comprar Bilhete\n")
      escreva("2 - Comprar Pipocas e Bebidas\n")
      escreva("3 - Ver Total do Caixa\n")
      escreva("4 - Gestor: Alterar Cartaz e preços\n")
      escreva("0 - Sair\n")
      escreva("=================================\n")
      escreva("Escolha uma opcao: ")
      leia(opcao)
     
      se (opcao ==1){
        limpa()
        qtMenor = 0
        escreva("--- COMPRA DE BILHETES ---\n")
        escreva("1 - ", filme1, "\n")
        escreva("2 - ", filme2, "\n")
        escreva("3 - ", filme3, "\n")
        escreva("Escolha o filme: \n")
        leia(filmeOpcao)

        se (filmeOpcao==1){
          nomeFilme=filme1
        }
        senao se(filmeOpcao==2){
          nomeFilme=filme2
        }
        senao se(filmeOpcao==3){
          nomeFilme=filme3
        }

        escreva("Quantos bilhetes quer? \n")
        leia(qtBilhetes)

        escreva("Alguém tem menos de 18 anos? S/N\n")
        leia(resposta)

        se (resposta=='s' ou resposta=='S'){
          escreva("Quantos?\n")
          leia(qtMenor)
        }
      
        totalApagar=(qtMenor*precobilheteMenor) + ((qtBilhetes-qtMenor)*precobilhete)
        totalBilhetes = totalBilhetes + qtBilhetes
        totalVendas = totalVendas + totalApagar

        escreva("São ", qtBilhetes, " bilhetes para o filme ", nomeFilme, " pelo preço de ",  totalApagar, " €")

        escreva("\nPrima ENTER para voltar ao menu...")
        leia(pausa)
      }
      
      se(opcao==2){
        limpa()
        qtPipocas = 0
        qtBebida = 0
        escreva("Quer pipocas?\n")
        leia(resposta)
        se(resposta=='s' ou resposta=='S'){
        escreva("Quantas?\n")
        leia(qtPipocas)
        }
        
        escreva("Quer bebida?\n")
        leia(resposta)
        se(resposta=='s' ou resposta=='S'){
          escreva("Qual?\n")
          leia(tipoBebida)
          escreva("Quantas quer?\n")
          leia(qtBebida)
        }
        totalComida = (qtPipocas * precoPipocas) + (qtBebida * precoBebida)
        totalPipocas = totalPipocas + qtPipocas
        totalBebidas = totalBebidas + qtBebida
        totalVendas = totalVendas + totalComida
        escreva("São ", totalComida, " € a pagar.\n")

        escreva("\nPrima ENTER para voltar ao menu...")
        leia(pausa)
        
      }

      se (opcao==3){
        limpa()
        escreva("---Total do Caixa---\n")
        escreva("Vendeu ", totalBilhetes, " bilhetes\n")
        escreva("Vendeu ", totalPipocas, " pipocas e ", totalBebidas, " bebidas\n")
        escreva("Teve um total de vendas de ", totalVendas, " €")

        escreva("\nPrima ENTER para voltar ao menu...")
        leia(pausa)
      }
    }

    limpa()
    escreva("=====Programa a encerrar=====")
  }
}
