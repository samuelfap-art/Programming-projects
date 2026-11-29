tarefas = []
while True:
    print("\n--- GESTOR DE TAREFAS ---")
    print("1. Adicionar tarefa")
    print("2. Ver tarefas")
    print("3. Remover tarefa")
    print("4. Sair")
    
    opcao = input("Escolha uma opção: ")
    
    if opcao == "1":
        nova = input("\nEscreve a tarefa: ")
        tarefas.append(nova)
        print("Tarefa adicionada")
        input("\nImprima enter para sair")
        
        
    elif opcao == "2":
        print("\nAs suas tarefas:")
        for indice, tarefa in enumerate(tarefas, 1):
            print(f"{indice}. {tarefa}")
            input("\nImprima enter para sair")
            
    elif opcao == "3":
        try:
            numero = int(input("\nIndique a tarefa que quer remover: "))
            if 0 < numero <= len(tarefas):
                removida = tarefas.pop(numero - 1)
                print(f"\nTarefa {removida} removida")
                input("\nImprima enter para sair")
            else:
                print("\nOpção inválida, digite um número válido.")
        except ValueError:
            print ("\nErro, digite apenas números")
            
    elif opcao == "4":
        print("A sair.....")
        break

    else:
        print("\nOpção inválida")
