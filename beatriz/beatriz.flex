import java_cup.runtime.*;

%%

%class scanner
%unicode
%cup
%line

WHITESPACE = [ \t\n\r]+
DIGIT = [0-9]+
ID = [a-z]+

%%

<YYINITIAL> {
    {WHITESPACE}  { }
    "bia"         { return new Symbol(sym.BIA); }
    "be"          { return new Symbol(sym.BE); }
    "beatriz"     { return new Symbol(sym.BEATRIZ); }
    "atriz"       { return new Symbol(sym.ATRIZ); }
    ">"           { return new Symbol(sym.GT); }
    "<"           { return new Symbol(sym.LT); }
    "=="          { return new Symbol(sym.EQ); }
    ";"           { return new Symbol(sym.SEMI); }
    "+"           { return new Symbol(sym.PLUS); }
    "-"           { return new Symbol(sym.MINUS); }
    "*"           { return new Symbol(sym.TIMES); }
    "("           { return new Symbol(sym.LPAREN); }
    ")"           { return new Symbol(sym.RPAREN); }
    {DIGIT}       { return new Symbol(sym.NUMBER, Integer.parseInt(yytext())); }
    {ID}          { return new Symbol(sym.ID, yyline + 1, 0, yytext()); }
    .             { System.out.println("Beatriz nao entendeu '" + yytext() + "' na linha " + (yyline + 1) + " :("); }
}
