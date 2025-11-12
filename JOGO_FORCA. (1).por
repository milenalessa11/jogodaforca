programa {
  inclua  biblioteca Texto --> txt
  
  // declarações globais
  
  inteiro opcao, tentativas = 7, numChar, contLetra = 0, contAcertos = 0
  cadeia continuar, palavra, letra, vetorDaPalavra[100], letras[26]
  logico achouLetra = falso
  
  funcao inicio() {


    faca{
      limpa()
      escreva("Bem vindo ao Jogo da Forca\n")
      escreva("1- Jogar\n")
      escreva("0- Saída\n")
      leia(opcao)

      escreva("Digite enter para continuar\n")
      leia(continuar) 
      escolha(opcao){
        caso 1:
          iniciar()
          escreva("Digite enter para continuar\n")
          leia(continuar)
        pare
        caso 0: 

        escreva("Obrigado por jogar!\n")
        escreva("Digite enter para continuar\n")
        leia(continuar)
        pare
      }
    }enquanto ( opcao!=0 )
  }


  funcao iniciar(){
    limpa()
    escreva("O JOGO DA FORCA\n\n")
    escreva("para começar o jogo, digite a palavra: \n")
    leia(palavra)

    limpa()
    escreva("Maravilha! Palavra definida!\nVamos Começar\n")
    escreva("\n\nPresione 'enter' para continuar\n")
    leia(continuar)

    novaLetra()      
  }

  funcao novaLetra(){
    escreva("\n\n")
    listarPalavra()

    enquanto(tentativas >= 0){
      limpa()
      escreva("Jogo da Forca\n")
      escreva("\n A palavra possui " , numChar, " letras \n\n")
      listarTentativas()
      montarBoneco()

      se(tentativas == 100){ // condicao que ganha o jogo
        escreva("\n\nVocê acertou!\n\n")
        escreva("Digite 'enter' para começar")
        leia(continuar)
        iniciar()
      } senao {
        escreva("\n\nVoce tem ", tentativas, " tentativas!!!\n\n")
        escreva("digite uma letra: ")
        leia(letra)
        atualizarTentativas(letra)
        contLetra++
      }
   
    } 

    }

    funcao atualizarTentativas(cadeia letra) {
      escreva(":: jogo da forca ::\n\n")
      escreva("\nA palavra possui ", numChar, " letras: \n\n")
      para(inteiro i = 0; i < numChar; i++){
        se(txt.obter_caracter(palavra, i) == letra) {
          vetorDaPalavra[i] = letra + " "
          achouLetra = verdadeiro
          contAcertos++

          se(contAcertos == numChar){ // verificar se acertou todas as letras
            tentativas = 100
          }
        }
        escreva(vetorDaPalavra[i])
      }

      se(achouLetra == falso){
        tentativas--
      }

      achouLetra = falso
    }
  }

  funcao listarTentativas (){
    para(inteiro i = 0; i < numChar; i++){
      escreva(vetorDaPalavra[i], " ")
    }

    se(contLetra > 0){
      letras[contLetra] = letra
      escreva("\n________\n")
      escreva("Letras digitadas: ", contLetra, "\n\n")
      para(inteiro i = 1; i <= contLetra; i++){
        escreva(letras[i], " | ")
      }
      escreva("\n________\n")
    }
  }

  funcao listarPalavra (){
    numChar = txt.numero_caracteres(palavra)

    para(inteiro i=0; i<numChar;i++){
      vetorDaPalavra[i]="_"
      escreva(vetorDaPalavra[i])
    }
  }

  funcao montarBoneco(){
    escreva("\n")
    se (tentativas == 100){
      escreva(" _____\n")
      escreva("|     |\n")
      escreva("|\n")
      escreva("|\n")
      escreva("|      Õ\n")
      escreva("|     ⅃|L\n")
      escreva("|_____⅃ L_____\n")

      
    }
    se(tentativas == 7){
      escreva(" _____\n")
      escreva("|     |\n")
      escreva("|\n")
      escreva("|\n")
      escreva("|\n")
      escreva("|\n")
      escreva("|_\n")
    }
    se(tentativas == 6){
      escreva(" _____\n")
      escreva("|     |\n")
      escreva("|     Õ\n")
      escreva("|\n")
      escreva("|\n")
      escreva("|\n")
      escreva("|_\n")
    }
    se(tentativas == 5){
      escreva(" _____\n")
      escreva("|     |\n")
      escreva("|     Õ\n")
      escreva("|     |\n")
      escreva("|\n")
      escreva("|\n")
      escreva("|_\n")
    }
    se(tentativas == 4){
      escreva(" _____\n")
      escreva("|     |\n")
      escreva("|     Õ\n")
      escreva("|   --|\n")
      escreva("|\n")
      escreva("|\n")
      escreva("|_\n")
    }
    se(tentativas == 3){
      escreva(" _____\n")
      escreva("|     |\n")
      escreva("|     Õ\n")
      escreva("|   --|--\n")
      escreva("|\n")
      escreva("|\n")
      escreva("|_\n")
    }
    se(tentativas == 2){
      escreva(" _____\n")
      escreva("|     |\n")
      escreva("|     Õ\n")
      escreva("|   --|--\n")
      escreva("|    /\n")
      escreva("|\n ")
      escreva("|_\n")
    }
    se(tentativas == 1){
      escreva(" _____\n")
      escreva("|     |\n")
      escreva("|     Õ\n")
      escreva("|   --|--\n")
      escreva("|    / L\n")
      escreva("|\n ")
      escreva("|_\n")
    }
    se(tentativas == 0){
      escreva(" _____\n")
      escreva("|     |\n")
      escreva("|\n")
      escreva("|\n")
      escreva("|\n")
      escreva("|   --|--\n ")
      escreva("|__Õ_/ L_\n")
    }
  }

