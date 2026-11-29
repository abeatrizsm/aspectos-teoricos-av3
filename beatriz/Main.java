import java.io.*;

public class Main {
    public static void main(String[] args) throws Exception {
        System.out.println("~~ Beatriz entrou em cena ~~");
        try {
            new parser(new scanner(new FileReader(args[0]))).parse();
        } catch (Exception e) {
            System.out.println("Beatriz se perdeu no texto :(");
        }
        System.out.println("~~ Beatriz saiu de cena ~~");
    }
}
