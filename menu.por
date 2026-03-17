programa
{
	funcao inicio()
	{
		inteiro opcao

		faca
		{
			escreva("\n===== MENU =====\n")
			escreva("0 - Sair\n")
			escreva("1 - Exercício 1\n")
			escreva("2 - Exercício 2\n")
			escreva("3 - Exercício 3\n")
			escreva("4 - Exercício 4\n")
			escreva("5 - Exercício 5\n")
			escreva("6 - Exercício 6\n")
			escreva("7 - Exercício 7\n")
			escreva("8 - Exercício 8\n")
			escreva("9 - Exercício 9\n")
			escreva("10 - Exercício 10\n")

			leia(opcao)

			escolha(opcao)
			{

				caso 1:
				{
					inteiro n
					escreva("Digite um número: ")
					leia(n)

					se(n % 2 == 0)
						escreva("PAR\n")
					senao
						escreva("ÍMPAR\n")
					pare
				}

				caso 2:
				{
					inteiro a,b
					escreva("Digite dois números:\n")
					leia(a)
					leia(b)

					se(a>b)
						escreva("Maior: ",a,"\n")
					senao se(b>a)
						escreva("Maior: ",b,"\n")
					senao
						escreva("Iguais\n")
					pare
				}

				caso 3:
				{
					inteiro op
					real n1,n2

					escreva("1- Somar\n")
					escreva("2- Subtrair\n")
					escreva("3- Multiplicar\n")
					escreva("4- Dividir\n")

					leia(op)

					escreva("Digite dois números:\n")
					leia(n1)
					leia(n2)

					se(op==1)
						escreva("Resultado: ",n1+n2,"\n")

					senao se(op==2)
						escreva("Resultado: ",n1-n2,"\n")

					senao se(op==3)
						escreva("Resultado: ",n1*n2,"\n")

					senao se(op==4)
					{
						se(n2==0)
							escreva("Erro: divisão por zero\n")
						senao
							escreva("Resultado: ",n1/n2,"\n")
					}
					pare
				}

				caso 4:
				{
					real nota

					faca
					{
						escreva("Digite uma nota (0 a 100): ")
						leia(nota)

					} enquanto(nota<0 ou nota>100)

					escreva("Nota válida\n")
					pare
				}

				caso 5:
				{
					inteiro num, maior=-99999, menor=99999

					faca
					{
						escreva("Digite número (0 para parar): ")
						leia(num)

						se(num!=0)
						{
							se(num>maior)
								maior=num

							se(num<menor)
								menor=num
						}

					} enquanto(num!=0)

					escreva("Maior: ",maior,"\n")
					escreva("Menor: ",menor,"\n")
					pare
				}

				caso 6:
				{
					real saldo=1000, valor
					inteiro op

					faca
					{
						escreva("1- Depositar\n")
						escreva("2- Sacar\n")
						escreva("3- Ver saldo\n")
						escreva("4- Sair\n")

						leia(op)

						se(op==1)
						{
							escreva("Valor: ")
							leia(valor)

							se(valor>0)
								saldo = saldo + valor
						}

						senao se(op==2)
						{
							escreva("Valor: ")
							leia(valor)

							se(valor>0 e valor<=saldo)
								saldo = saldo - valor
						}

						senao se(op==3)
							escreva("Saldo: ",saldo,"\n")

					} enquanto(op!=4)

					escreva("Saldo final: ",saldo,"\n")
					pare
				}

				caso 7:
				{
					real valor, desconto, final
					inteiro categoria

					escreva("Valor da compra: ")
					leia(valor)

					escreva("Categoria (1,2,3): ")
					leia(categoria)

					se(categoria==1)
						desconto=valor*0.05

					senao se(categoria==2)
						desconto=valor*0.10

					senao se(categoria==3)
						desconto=valor*0.15

					senao
					{
						escreva("Categoria inválida\n")
						pare
					}

					final=valor-desconto

					escreva("Desconto: ",desconto,"\n")
					escreva("Valor final: ",final,"\n")
					pare
				}

				caso 8:
				{
					inteiro i,num,pos=0,neg=0,zero=0

					para(i=1;i<=10;i++)
					{
						escreva("Digite número: ")
						leia(num)

						se(num>0)
							pos++

						senao se(num<0)
							neg++

						senao
							zero++
					}

					escreva("Positivos: ",pos,"\n")
					escreva("Negativos: ",neg,"\n")
					escreva("Zeros: ",zero,"\n")
					pare
				}

				caso 9:
				{
					inteiro n,i,soma=0

					escreva("Digite N: ")
					leia(n)

					para(i=1;i<=n;i++)
						soma=soma+i

					escreva("Soma: ",soma,"\n")
					pare
				}

				caso 10:
				{
					inteiro n,i,soma=0

					escreva("Digite N: ")
					leia(n)

					para(i=n;i>=1;i--)
					{
						escreva(i," ")
						soma=soma+i
					}

					escreva("\nSoma = ",soma,"\n")
					pare
				}

			}

		} enquanto(opcao!=0)

	}
}
