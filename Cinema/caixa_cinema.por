programa {
  //biblioteca Tipos
  inclua biblioteca Tipos --> tp

  funcao inicio() {
    inteiro  opcao=-1, qtBilhetes=0, qtMenor = 0, qtPipocas=0, qtBebida=0, totalBilhetes=0
    inteiro  totalPipocas = 0, totalBebidas = 0, opcaoGestor, opcaoFilme, opcaoPreco, filmeOpcao
    real precobilhete=5.00, precobilheteMenor=3.00, totalApagar=0.00, totalComida=0.00, precoPipocas=1, precoBebida=2, totalVendas=0.00
    cadeia nomeFilme = "", pausa, resposta
    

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
      opcao = lerInteiro("Escolha uma opcao: ")

      //1 - Comprar Bilhete
      se (opcao ==1){
        limpa()
        qtMenor = 0
        escreva("--- COMPRA DE BILHETES ---\n")
        escreva("1 - ", filme1, "\n")
        escreva("2 - ", filme2, "\n")
        escreva("3 - ", filme3, "\n")
        filmeOpcao = lerInteiro("Escolha o filme: ")

        enquanto (filmeOpcao < 1 ou filmeOpcao > 3) {
          escreva("Opção inválida!\n")
          filmeOpcao = lerInteiro("Escolha o filme (1, 2 ou 3): ")
        }

        se (filmeOpcao==1){
          nomeFilme=filme1
        }
        senao se(filmeOpcao==2){
          nomeFilme=filme2
        }
        senao se(filmeOpcao==3){
          nomeFilme=filme3
        }
        //opcao diferente de 1, 2 ou 3 dá inválido
      

        qtBilhetes = lerInteiro("Quantos bilhetes quer? \n")
        enquanto(qtBilhetes<=0){
          qtBilhetes = lerInteiro("Quantidade inválida! Digite pelo menos 1 bilhete: \n")
          }
        

        escreva("Alguém tem menos de 18 anos? S/N\n")
        leia(resposta)
        
        // Valida se a letra digitada é S ou N
        enquanto (resposta != "s" e resposta != "S" e resposta != "n" e resposta != "N")
        {
            escreva("Resposta inválida! Digite apenas S ou N: ")
            leia(resposta)
        }
        se (resposta=="s" ou resposta=="S"){
          
          qtMenor = lerInteiro("Quantos?\n")

          enquanto (qtMenor > qtBilhetes ou qtMenor <= 0){
            escreva("Quantidade inválida! Deve ser entre 1 e ", qtBilhetes, ".\n")
            qtMenor = lerInteiro("Quantos menores são?\n")
          }
        }
      
        totalApagar=(qtMenor*precobilheteMenor) + ((qtBilhetes-qtMenor)*precobilhete)
        totalBilhetes = totalBilhetes + qtBilhetes
        totalVendas = totalVendas + totalApagar

        escreva("São ", qtBilhetes, " bilhetes para o filme ", nomeFilme, " pelo preço de ",  totalApagar, " €")

        escreva("\nPrima ENTER para voltar ao menu...")
        leia(pausa)
      }
      

      //2 - Comprar Pipocas e Bebidas
      senao se (opcao==2){
        limpa()
        qtPipocas = 0
        qtBebida = 0
        escreva("Quer pipocas?\n")
        leia(resposta)
        // Valida se a letra digitada é S ou N
        enquanto (resposta != "s" e resposta != "S" e resposta != "n" e resposta != "N")
        {
            escreva("Resposta inválida! Digite apenas S ou N: ")
            leia(resposta)
        }
        se(resposta=="s" ou resposta=="S"){
          qtPipocas = lerInteiro("Quantas?\n")
          enquanto(qtPipocas <= 0){
            qtPipocas = lerInteiro("Quantidade inválida! Digite pelo menos 1: \n")
          }
        }
        
        escreva("Quer bebida?\n")
        leia(resposta)
        // Valida se a letra digitada é S ou N
        enquanto (resposta != "s" e resposta != "S" e resposta != "n" e resposta != "N")
        {
            escreva("Resposta inválida! Digite apenas S ou N: ")
            leia(resposta)
        }
        se(resposta=="s" ou resposta=="S"){
          
          qtBebida = lerInteiro("Quantas quer?\n")
          enquanto(qtBebida <= 0){
            qtBebida = lerInteiro("Quantidade inválida! Digite pelo menos 1: \n")
          }
        }
        totalComida = (qtPipocas * precoPipocas) + (qtBebida * precoBebida)
        totalPipocas = totalPipocas + qtPipocas
        totalBebidas = totalBebidas + qtBebida
        totalVendas = totalVendas + totalComida
        escreva("São ", totalComida, " € a pagar.\n")

        escreva("\nPrima ENTER para voltar ao menu...")
        leia(pausa)
        
      }


      //3 - Ver Total do Caixa
      senao se (opcao==3){
        limpa()
        escreva("---Total do Caixa---\n")
        escreva("Vendeu ", totalBilhetes, " bilhetes\n")
        escreva("Vendeu ", totalPipocas, " pipocas e ", totalBebidas, " bebidas\n")
        escreva("Teve um total de vendas de ", totalVendas, " €")

        escreva("\nPrima ENTER para voltar ao menu...")
        leia(pausa)
      }


      //4 - Gestor: Alterar Cartaz e preços
      senao se (opcao==4){
        limpa()
        escreva("--- MENU GESTOR ---\n")
				escreva("1 - Alterar Cartaz (Filmes)\n")
				escreva("2 - Alterar Preços\n")
			
        opcaoGestor = lerInteiro("Escolha uma opção: ")
        se(opcaoGestor==1){
         limpa()
         escreva("Indique o número do filme que quer alterar: \n")
         escreva("Filme 1: ", filme1, ".\n")
         escreva("Filme 2: ", filme2,".\n")
         escreva("Filme 3: ", filme3,".\n")
				 
         opcaoFilme = lerInteiro("")

				  se (opcaoFilme==1){
            escreva("Indique o nome do novo filme\n")
            leia(filme1)
          }
          senao se (opcaoFilme==2){
            escreva("Indique o nome do novo filme\n")
            leia(filme2)
          }
          senao se (opcaoFilme==3){
            escreva("Indique o nome do novo filme\n")
            leia(filme3)
          }
         escreva("\nPrima ENTER para voltar ao menu...")
         leia(pausa)
        } 

        senao se (opcaoGestor==2){
         limpa()
         escreva("Alterar preço da bebida - digite 1\n")
         escreva("Alterar preço das pipocas - digite 2\n")
         escreva("Alterar preço do bilhetes de adulto - digite 3\n")
         escreva("Alterar preço da bilhetes de criança - digite 4\n")
         
         opcaoPreco = lerInteiro("")

          se(opcaoPreco==1){
            precoBebida = lerReal("Indique o novo preço: ")
          }
          senao se (opcaoPreco==2){
            precoPipocas = lerReal("Indique o novo preço: ")
          }
          senao se(opcaoPreco==3){
            precobilhete = lerReal("Indique o novo preço: ")
          }
          senao se(opcaoPreco==4){
            precobilheteMenor = lerReal("Indique o novo preço: ")
          }
         escreva("\nPrima ENTER para voltar ao menu...")
         leia(pausa) 
        }
      }
      
    }

  
   limpa()
    escreva("=====Programa a encerrar=====")
   
  }

  //Lê caracteres e confirma que é um inteiro
  funcao inteiro lerInteiro(cadeia mensagem) {
    cadeia entrada
      enquanto (verdadeiro) {
        escreva(mensagem)
        leia(entrada)
        se (tp.cadeia_e_inteiro(entrada, 10)) {
          retorne tp.cadeia_para_inteiro(entrada, 10)
        }
      escreva("Entrada inválida! Digite apenas um número inteiro.\n")
    }
  retorne 0
  }

  //Lê caracteres e confirma que é um real
  funcao real lerReal(cadeia mensagem) {
    cadeia entrada
    enquanto (verdadeiro) {
      escreva(mensagem)
      leia(entrada)
      se (tp.cadeia_e_real(entrada) ou tp.cadeia_e_inteiro(entrada, 10)) {
        retorne tp.cadeia_para_real(entrada)
      }
      escreva("Entrada inválida! Digite um valor numérico válido (ex: 3.50).\n")
    }
    retorne 0.0
  }


}
