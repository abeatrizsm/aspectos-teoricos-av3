import java.io.*;

public class Main {
    static int erros = 0;

    static void erro(int linha, int coluna, String msg) {
        System.out.println("  linha " + linha + ", coluna " + coluna + " -> " + msg);
        erros++;
    }

    public static void main(String[] args) throws Exception {
        for (String arquivo : args) {
            erros = 0;
            System.out.println("=============== " + arquivo + " ===============");
            System.out.println("Erros:");
            parser parser = new parser(new scanner(new FileReader(arquivo)));
            String arvore = null;
            try {
                arvore = (String) parser.parse().value;
            } catch (Exception e) {
                System.out.println("  analise interrompida: " + e.getMessage());
                erros++;
            }
            if (erros == 0) System.out.println("  nenhum :)");

            System.out.println("\nArvore sintatica:");
            System.out.println(arvore != null ? arvore : "  (nao deu pra montar)");

            System.out.println("\nTabela de simbolos (despensa):");
            System.out.printf("  %-12s %-6s %-6s %-6s %-5s%n", "NOME", "TIPO", "LINHA", "COLUNA", "USOS");
            for (String nome : parser.tabela.keySet()) {
                int[] info = parser.tabela.get(nome);
                System.out.printf("  %-12s %-6s %-6d %-6d %-5d%n", nome, "int", info[0], info[1], info[2]);
                if (info[2] == 0) System.out.println("    aviso: '" + nome + "' foi pra despensa mas nunca foi usado");
            }

            System.out.println("\nResultado: " + (erros == 0 ? "RECEITA ACEITA" : "RECEITA REJEITADA (" + erros + " erro(s))"));
            System.out.println();
        }
    }
}
