# Linguagem Receita

Trabalho 3 de Compiladores: analisador léxico, sintático e semântico feito com JFlex e CUP.

É uma mini-linguagem para escrever receitas de cozinha. Os ingredientes são as variáveis, a despensa é a tabela de símbolos e `servir(...)` mostra o resultado na tela.

```
receita bolo
    ingrediente ovos = 3;
    ingrediente farinha = 2 * (ovos + 1);

    se (ovos > 2 e farinha < 10) {
        servir(farinha);
    } senao {
        servir(0);
    }

    enquanto (ovos > 0) {
        ovos = ovos - 1;
    }
fim
```

O analisador lê a receita e mostra:

- a árvore sintática que ele reconheceu;
- a tabela de símbolos (a "despensa");
- os erros léxicos, sintáticos e semânticos, com linha e coluna.

## O que tem em cada pasta

```
aspectos-teoricos-av3/
├── receita/                    o trabalho (versão final)
├── trabalho_aspectos_av3.pdf   relatório do trabalho
├── beatriz/                    teste de estudo
└── aula/                       código original da aula
```

O relatório com a gramática formal, a tabela de símbolos, as regras semânticas e os testes está em [trabalho_aspectos_av3.pdf](trabalho_aspectos_av3.pdf).

### receita

É a versão final do trabalho e a que deve ser avaliada.

| Arquivo | O que é |
|---|---|
| `receita.flex` | Analisador léxico (JFlex): define os tokens e acusa caracteres inválidos |
| `receita.cup` | Analisador sintático e semântico (CUP): gramática, árvore, tabela de símbolos e regras |
| `Main.java` | Abre os arquivos de teste, chama o parser e mostra os resultados |
| `testes/` | 5 receitas: 2 válidas e 3 com erros (léxico, sintático e semântico) |
| `run.sh` | Gera, compila e roda tudo |
| `cleanup.sh` | Apaga os arquivos gerados |
| `lib/` | O JFlex e o CUP (`.jar`), já incluídos |

### beatriz

Uma linguagem bem pequena, de brincadeira, que fiz para entender como o JFlex e o CUP funcionam juntos antes de montar a receita. Ela não monta árvore, só faz as contas na hora.

```
bia idade be 20;
be idade > 18 atriz beatriz(idade);
```

Isso cria `idade` valendo 20 e, se `idade > 18`, mostra a idade.

| Palavra | Significado |
|---|---|
| `bia` | cria uma variável |
| `be` | é o "=" (no começo da linha é o "se") |
| `atriz` | "então" |
| `beatriz(...)` | mostra o valor na tela |

### aula

O exemplo da calculadora que o professor passou em aula, com as minhas anotações nos comentários. Foi a base para os outros dois.

## Como baixar e executar

### 1. Instalar o Java

Precisa do Java JDK 11 ou mais novo. Para ver se já tem, abra o Terminal e digite:

```bash
java -version
javac -version
```

Se os dois mostrarem a versão, está pronto. Se não, instale:

- Mac: `brew install openjdk` ou pelo site [adoptium.net](https://adoptium.net)
- Windows e Linux: pelo site [adoptium.net](https://adoptium.net)

Não precisa instalar o JFlex nem o CUP, eles já estão na pasta `lib/` de cada projeto.

### 2. Baixar o projeto

Pelo terminal:

```bash
git clone https://github.com/abeatrizsm/aspectos-teoricos-av3.git
cd aspectos-teoricos-av3
```

Ou, na página do [repositório](https://github.com/abeatrizsm/aspectos-teoricos-av3), clique em Code > Download ZIP, descompacte e abra o Terminal dentro da pasta descompactada.

Os comandos abaixo partem dessa pasta.

### 3. Rodar a receita

```bash
cd receita
chmod +x run.sh cleanup.sh
./run.sh
```

O `chmod` só precisa ser feito na primeira vez.

O `./run.sh` faz tudo sozinho:

1. apaga os arquivos gerados antes;
2. gera o analisador léxico com o JFlex (`scanner.java`);
3. gera o analisador sintático com o CUP (`parser.java` e `sym.java`);
4. compila tudo com o `javac`;
5. roda os 5 testes da pasta `testes/`.

Para rodar só um arquivo, ou uma receita sua, passe o nome dele:

```bash
./run.sh testes/1_bolo.txt
./run.sh minha_receita.txt
```

### 4. Rodar os outros (opcional)

Beatriz (roda o exemplo `oi.bia`):

```bash
cd ../beatriz
chmod +x run.sh cleanup.sh
./run.sh
```

Calculadora da aula (depois digite contas como `2+2;` e `exit` para sair):

```bash
cd ../aula
chmod +x run.sh cleanup.sh
./run.sh
```

No Windows, rode os comandos no Git Bash ou no WSL.

## Exemplo de saída

```
=============== testes/1_bolo.txt ===============
Erros:
  nenhum :)

Arvore sintatica:
RECEITA bolo
|  INGREDIENTE ovos = 3
|  INGREDIENTE farinha = (2 * (ovos + 1))
|  INGREDIENTE forno
|  MUDA forno = 180
|  SE ((ovos > 2) e (farinha < 10))
|  |  SERVIR farinha
|  SENAO
|  |  SERVIR 0
|  ENQUANTO (forno > 100)
|  |  MUDA forno = (forno - 20)
|  SERVIR forno

Tabela de simbolos (despensa):
  NOME         TIPO   LINHA  COLUNA USOS
  ovos         int    3      17     2
  farinha      int    4      17     2
  forno        int    5      17     5

Resultado: RECEITA ACEITA
```

Quando tem erro:

```
=============== testes/5_erro_semantico.txt ===============
Erros:
  linha 4, coluna 17 -> Erro semantico: ingrediente 'queijo' ja foi declarado na linha 3
  linha 5, coluna 5 -> Erro semantico: ingrediente 'molho' nao foi declarado
  ...
Resultado: RECEITA REJEITADA (4 erro(s))
```

## A linguagem

| Comando | Exemplo |
|---|---|
| Declarar ingrediente | `ingrediente ovos = 3;` |
| Mudar o valor | `ovos = ovos - 1;` |
| Condição | `se (ovos > 2) { ... } senao { ... }` |
| Repetição | `enquanto (ovos > 0) { ... }` |
| Mostrar | `servir(ovos);` |
| Contas | `+  -  *  /  ( )` |
| Comparação e lógica | `<  >  ==  !=  e  ou  nao` |
| Comentário | `// isso é ignorado` |

A gramática formal, as regras semânticas e todos os testes estão no relatório ([trabalho_aspectos_av3.pdf](trabalho_aspectos_av3.pdf)).
