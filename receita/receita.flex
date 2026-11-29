import java_cup.runtime.*;

%%

%class scanner
%unicode
%cup
%line
%column

%{
    private Symbol token(int tipo) {
        return new Symbol(tipo, yyline + 1, yycolumn + 1, yytext());
    }
    private Symbol token(int tipo, Object valor) {
        return new Symbol(tipo, yyline + 1, yycolumn + 1, valor);
    }
%}

%eofval{
    return new Symbol(sym.EOF, yyline + 1, yycolumn + 1, "fim do arquivo");
%eofval}

WHITESPACE = [ \t\n\r]+
DIGIT = [0-9]+
ID = [a-zA-Z_][a-zA-Z0-9_]*
COMENTARIO = "//" [^\r\n]*

%%

<YYINITIAL> {
    {WHITESPACE}  { }
    {COMENTARIO}  { }

    "receita"     { return token(sym.RECEITA); }
    "fim"         { return token(sym.FIM); }
    "ingrediente" { return token(sym.INGREDIENTE); }
    "se"          { return token(sym.SE); }
    "senao"       { return token(sym.SENAO); }
    "enquanto"    { return token(sym.ENQUANTO); }
    "servir"      { return token(sym.SERVIR); }
    "e"           { return token(sym.AND); }
    "ou"          { return token(sym.OR); }
    "nao"         { return token(sym.NOT); }

    "=="          { return token(sym.EQ); }
    "!="          { return token(sym.NEQ); }
    "<"           { return token(sym.LT); }
    ">"           { return token(sym.GT); }
    "="           { return token(sym.ASSIGN); }
    ";"           { return token(sym.SEMI); }
    "+"           { return token(sym.PLUS); }
    "-"           { return token(sym.MINUS); }
    "*"           { return token(sym.TIMES); }
    "/"           { return token(sym.DIVIDE); }
    "("           { return token(sym.LPAREN); }
    ")"           { return token(sym.RPAREN); }
    "{"           { return token(sym.LBRACE); }
    "}"           { return token(sym.RBRACE); }
    {DIGIT}       { try { return token(sym.NUMBER, Integer.parseInt(yytext())); }
                    catch (NumberFormatException e) {
                        Main.erro(yyline + 1, yycolumn + 1, "Erro lexico: numero grande demais '" + yytext() + "'");
                        return token(sym.NUMBER, 0);
                    } }
    {ID}          { return token(sym.ID, yytext()); }
    .             { Main.erro(yyline + 1, yycolumn + 1, "Erro lexico: caractere invalido '" + yytext() + "'"); }
}
