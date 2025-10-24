# importa random e os
import os
import random

# loop while com a entrada dos números
NUMERO = random.randint(1, 100)
CONT = 0
PERG = 'sim'
while (PERG == 'sim'):
	RESP = int(input('Adivinhe o número entre 1 a 100 '))
	os.system('clear')

# se a resposta for o número	
	if RESP == NUMERO:
			PERG = 'não'
			NUMERO = random.randint(1, 100)
			
# se a resposta for maior que o número
	elif RESP > NUMERO:
			print('O número é menor, tente novamente.')
			CONT = CONT + 1
			
# se a resposta for menor que o número
	elif RESP < NUMERO:
			print('O número é maior, tente novamente.')
			CONT = CONT + 1
			
# se CONT for 1
	if PERG == 'não' and CONT == 1:
		print('Você acertou o número! Ele é', RESP, ' e acertou em', CONT, ' tentativas.')
		print('Uau, de primeira!')
		PERG = str(input('Você deseja continuar? '))
		os.system('clear')
	
# se CONT for 2 ou 3
	elif PERG == 'não' and CONT == 2 or CONT == 3:
		print('Você acertou o número! Ele é', RESP, ' e acertou em', CONT, ' tentativas.')
		print('É como dizem: aprendendo com os erros!')
		PERG = str(input('Você deseja continuar? '))
		os.system('clear')
		
# se CONT for 4
	elif PERG == 'não' and CONT >= 4:
		print('Você acertou o número! Ele é', RESP, ' e acertou em', CONT, ' tentativas.')
		print('Você vai conseguir de primeira na próxima!')
		PERG = str(input('Você deseja continuar? '))
		os.system('clear')