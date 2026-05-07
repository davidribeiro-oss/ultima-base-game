programa {
	inclua biblioteca Util --> u

	funcao inicio() {
		// --- DECLARAÇÃO E INICIALIZAÇÃO DE VARIÁVEIS ---
		// Inicializamos com 0 para evitar o erro de "variável não iniciada"
		inteiro faccao = 0
		inteiro dificuldade = 0
		inteiro turno = 1
		inteiro acao = 0
		inteiro energia = 0 
		inteiro energia_max = 100
		inteiro chance_evento = 0
		inteiro dano_evento = 20
		
		logico vivo = verdadeiro
		logico chegou_na_base = falso

		// Variáveis para o Relatório Final
		inteiro total_exploracoes = 0
		inteiro total_descansos = 0
		inteiro total_suprimentos = 0
		inteiro total_eventos = 0

		// Variáveis do Desafio (Sistema de Kit Médico)
		inteiro kits_medicos = 0

		// proximo turno 
		cadeia tecla_enter 

		// escolha manual do kit 
		cadeia escolha_kit

		// --- NOVAS VARIÁVEIS DO DESAFIO: SISTEMA DE ANIMAIS ---
		logico tem_animal = falso
		cadeia tipo_animal = ""
		inteiro chance_animal = 50 // 50% de chance de encontrar um animal ao explorar


		escreva("=== A ÚLTIMA BASE HUMANA ===\n")
		escreva("Sobreviva à Cidade. Chegue à Base.\n\n")

		// --- NOVO: EXPLICAÇÃO DOS ANIMAIS NO INÍCIO ---
		escreva("--- GUIA DE COMPANHEIROS ANIMAIS ---\n")
		escreva("[Cachorro]: Proteção fiel. Reduz o dano sofrido em eventos perigosos,Dano evento = -10,.\n")
		escreva("[Gato]    : Conforto no caos. Aumenta a recuperação de energia ao descansar, Descansar = +5,.\n")
		escreva("[Papagaio]: Sentinela alado. Avisa sobre perigos e ajuda a achar suprimentos, tem 60% de avistar um evento perigoso,\nreduz a chance de evento em -10,.\n")
		escreva("------------------------------------\n\n")

		// --- 1. ESCOLHA DA FACÇÃO ---
		faca {
			escreva("Escolha sua Facção:\n")
			escreva("1 - Militares (eventos = -10, inves de 20, descansar = -8, inves de 5.)\n")
			escreva("2 - Médicos (procurar suprimentos = -15, inves de 10, energia inicial = -10.)\n")
			escreva("3 - Saqueadores (40% de chance de encontrar itens extras recuperando +10 de energia mas sofrem 25 de dano em eventos, inves de 20.)\n")
			escreva("Opção: ")
			leia(faccao)
			
			se (faccao < 1 ou faccao > 3) {
				limpa()
				escreva("Erro: Facção inexistente! Escolha 1, 2 ou 3.\n")
				
			}
		} enquanto (faccao < 1 ou faccao > 3)

		// --- 2 e 3. DIFICULDADE E VALIDAÇÃO ---
		faca {
			escreva("\nEscolha a Dificuldade:\n")
			escreva("1 - Sobrevivente (Fácil: 90 Energia)\n")
			escreva("2 - Veterano (Normal: 65 Energia)\n")
			escreva("3 - Apocalipse (Difícil: 40 Energia)\n")
			escreva("Opção: ")
			leia(dificuldade)

			escolha(dificuldade) {
				caso 1: 
					energia = 90
					chance_evento = 10
					pare
				caso 2: 
					energia = 65
					chance_evento = 20
					pare
				caso 3: 
					energia = 40
					chance_evento = 30
					pare
				caso contrario:
					limpa()				
					escreva("Erro: Escolha uma das 3 dificuldades!\n")
			}
		} enquanto (dificuldade < 1 ou dificuldade > 3)

		// Ajustes iniciais de Facção (Trade-offs)
		se (faccao == 2 ou faccao == 3) {
			energia = energia - 10 // Médicos e Saqueadores começam com menos energia
		}

		escreva("\n--- INICIANDO JORNADA RUMO À BASE AURORA ---\n")

		// --- 4. JORNADA DE 10 TURNOS ---
		enquanto (turno <= 10 e vivo) {
			escreva("\n-------------------------------------------")
			escreva("\nTURNO: ", turno, " de 10 | ENERGIA: ", energia, " | KITS: ", kits_medicos)
			escreva("\n-------------------------------------------\n")
			
			// 5. Menu de Ações
			faca {
				escreva("O que deseja fazer?\n")
				escreva("1 - Explorar a Cidade (-15 energia)\n")
				escreva("2 - Descansar em Abrigo (-5 energia, Militares -8)\n")
				escreva("3 - Procurar Suprimentos (+10 energia, Médicos +15)\n")
				escreva("Ação: ")
				leia(acao)
				
				se (acao < 1 ou acao > 3) escreva("Ação inválida! Escolha 1, 2 ou 3.\n")
			} enquanto (acao < 1 ou acao > 3)

			// 5.2 Atualização de Energia baseada na Facção e Ação
			escolha(acao) {
				caso 1:
					energia = energia - 15
					total_exploracoes = total_exploracoes + 1
					escreva("> Você avançou pelas ruas perigosas.\n")
					
						// LÓGICA DE ENCONTRAR ANIMAL
					se (nao tem_animal e u.sorteia(1, 100) <= chance_animal) {
						inteiro animal_sorteado = u.sorteia(1, 3)
						inteiro decisao
						
						se (animal_sorteado == 1) tipo_animal = "Cachorro"
						senao se (animal_sorteado == 2) tipo_animal = "Gato"
						senao tipo_animal = "Papagaio"

						escreva("\n[EVENTO] Você encontrou um ", tipo_animal, " assustado em um beco!\n")
						escreva("Deseja adotá-lo? (1-Sim / 2-Não): ")
						leia(decisao)

						se (decisao == 1) {
							tem_animal = verdadeiro
							escreva("> Agora o ", tipo_animal, " segue seus passos.\n")
						} senao {
							tipo_animal = ""
						}
					}
					pare


				caso 2:
					se (faccao == 1) { 
						energia = energia - 8 // Militar descansa pior
					} senao {
						energia = energia - 5 
					}


					// BÔNUS DO GATO: Melhora o descanso
					se (tipo_animal == "Gato") {
						energia = energia + 7
						escreva("> O Gato ronrona ao seu lado. Descanso melhorado! (+7)\n")
					}

					total_descansos = total_descansos + 1
					escreva ("Voce descansou normalmente")
					pare
				caso 3:
					se (faccao == 2) {
						energia = energia + 15 // Médicos curam mais
					} senao {
						energia = energia + 10
					}

					
					// Bônus do Saqueador
					se (faccao == 3 e u.sorteia(1, 100) <= 40) {
						energia = energia + 10
						escreva("> Faro de Saqueador! Você achou comida extra (+10).\n")
					}

					// DESAFIO: Chance de encontrar Kit Médico
					se (u.sorteia(1, 100) <= 20) {
						kits_medicos = kits_medicos + 1
						escreva("> [DESAFIO] Sorte! Você encontrou um Kit Médico.\n")
					}
					
					total_suprimentos = total_suprimentos + 1
					escreva("> Você vasculhou latas e caixas em busca de algo útil.\n")
					pare
			}

			// Garante que a energia não passe de 100
			se (energia > energia_max) {
				energia = energia_max
			}

			// --- 4. ALERTA DO PAPAGAIO (NOVA LÓGICA) ---
			se (tipo_animal == "Papagaio" e u.sorteia(1, 100) <= 60) {
				// O papagaio tem 60% de chance de detectar um evento antes dele ocorrer
				escreva("\n[AVISO DO PAPAGAIO] *CRUÁ! PERIGO À FRENTE! CRUÁ!*\n")
				escreva("> Você se preparou melhor e a chance de emboscada diminuiu.\n")
				chance_evento = chance_evento - 10 // Reduz a chance do evento acontecer neste turno
			}

			// --- 6. EVENTOS ALEATÓRIOS ---
			se (u.sorteia(1, 100) <= chance_evento) {
				total_eventos = total_eventos + 1
				
				// Cálculo de dano por facção
				se (faccao == 1) {
					dano_evento = 10 // Militares sofrem menos
				} senao se (faccao == 3) {
					dano_evento = 25 // Saqueadores sofrem mais
				} senao {
					dano_evento = 20 // Padrão
				}
				
				// BÔNUS DO CACHORRO: Reduz dano de eventos
				se (tipo_animal == "Cachorro") {
					dano_evento = dano_evento - 8
					escreva("> O Cachorro rosnou avisando do perigo! Dano reduzido.\n")
				}
				se (dano_evento < 0) dano_evento = 0


				// Descrição do Evento
				inteiro qual_evento = u.sorteia(1, 10)
				escreva("!! PERIGO: ")
				escolha(qual_evento) {
					caso 1: escreva("Uma horda de zumbis te cercou!\n") pare
					caso 2: escreva("Um carro disparou o alarme e atraiu infectados!\n") pare
					caso 3: escreva("Você caiu em uma armadilha de outros sobreviventes!\n") pare
					caso 4: escreva("Um cão infectado te atacou pelas costas!\n") pare
					caso 5: escreva("Zumbi corredor: Um infectado extremamente rápido começa a persegui-lo!\n") pare 
					caso 6: escreva("Prédio em colapso: Parte de um prédio desmorona sobre o caminho!\n") pare 
					caso 7: escreva("Armadilha improvisada: Um sobrevivente hostil montou armadilhas aqui!\n") pare 
					caso 8: escreva("Cão infectado: Um animal contaminado aparece e te ataca!\n") pare 
					caso 9: escreva("Neblina tóxica: Um vazamento químico reduz sua resistência física!\n") pare 
					caso 10: escreva("Rádio com sinal estranho: O som alto atrai zumbis para sua localização!\n") pare 
				}
				
				energia = energia - dano_evento
				escreva("Você perdeu ", dano_evento, " de energia tentando escapar.\n")
			}

			// --- 6 USO MANUAL DO KIT MÉDICO (DESAFIO) ---
			se (kits_medicos > 0 e vivo) {
				escreva("\nVocê possui ", kits_medicos, " kit(s) médico(s). Deseja usar um agora? (s/n): ")
				leia(escolha_kit)

				se (escolha_kit == "s" ou escolha_kit == "S") {
					se (energia == energia_max) {
						escreva("> Você já está com a energia máxima! Kit conservado.\n")
					} senao {
						energia = energia + 30
						kits_medicos = kits_medicos - 1
						se (energia > energia_max) energia = energia_max
						escreva("> [DESAFIO] Você usou um Kit Médico (+30). Energia atual: ", energia, "\n")
					}
				}
			}

			// --- 7. CONDIÇÕES DE ENCERRAMENTO ---
			se (energia <= 0) {
				energia = 0
				vivo = falso
			} senao se (turno == 10) {
				chegou_na_base = verdadeiro
			}

			turno = turno + 1

			escreva("\nPressione ENTER para continuar")
 			leia(tecla_enter) 
 			limpa()	
		}
		
		// --- 8. RELATÓRIO FINAL ---
		escreva("\n===========================================")
		escreva("\n           RELATÓRIO DA MISSÃO             ")
		escreva("\n===========================================\n")
		escreva("Resistiu por: ", (turno - 1), " turnos.\n")
		escreva("Energia final: ", energia, "\n")
		escreva("Explorações feitas: ", total_exploracoes, "\n")
		escreva("Descansos realizados: ", total_descansos, "\n")
		escreva("Companheiro animal   : ", tipo_animal, "\n")
		escreva("Buscas por suprimentos: ", total_suprimentos, "\n")
		escreva("Eventos perigosos enfrentados: ", total_eventos, "\n")
		
		se (chegou_na_base) {
			escreva("\nRESULTADO: Você avistou as luzes da Base Aurora e os militares te resgataram. VOCÊ SOBREVIVEU!\n")
		} senao {
			escreva("\nRESULTADO: Você não resistiu aos ferimentos e se tornou apenas mais uma sombra na cidade. FIM DE JOGO.\n")
		}
	}
}
/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 8991; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */
