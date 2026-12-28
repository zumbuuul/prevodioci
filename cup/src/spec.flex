import java_cup.runtime.Symbol;

%%

%class MPLexer
%cup
%line
%column

%{
    private int lexicalErrors;

    public int getLexicalErrors() {
        return lexicalErrors;
    }

    // Za svaki token CUP dobija nov simbol, sa redom i kolonom od 1.
    private Symbol token(int type) {
        return new Symbol(type, yyline + 1, yycolumn + 1, yytext());
    }

    private void lexicalError(String message) {
        lexicalErrors++;
        System.err.printf("Leksicka greska (red %d, kolona %d) - %s%n",
                          yyline + 1, yycolumn + 1, message);
    }
%}

%eofval{
if (yystate() == COMMENT) {
    lexicalError("Nezatvoren komentar.");
    yybegin(YYINITIAL);
}
return new Symbol(sym.EOF, yyline + 1, yycolumn + 1);
%eofval}

%xstate COMMENT

letter = [a-zA-Z]
digit = [0-9]
identifier = {letter}({letter}|{digit})*
realConstant = {digit}+"."{digit}*(E[+-]?{digit}+)?
decimalInteger = {digit}+

%%

"/**"                    { yybegin(COMMENT); }
<COMMENT>"*/"            { yybegin(YYINITIAL); }
<COMMENT>[^*]+           { ; }
<COMMENT>"*"             { ; }

[\t\n\r ]+              { ; }

"main"                   { return token(sym.MAIN); }
"int"                    { return token(sym.INTEGER); }
"real"                   { return token(sym.REAL); }
"boolean"                { return token(sym.BOOLEAN); }
"if"                     { return token(sym.IF); }
"elif"                   { return token(sym.ELIF); }
"else"                   { return token(sym.ELSE); }
"true"|"false"           { return token(sym.CONST); }

\(                       { return token(sym.LEFTPAR); }
\)                       { return token(sym.RIGHTPAR); }
\{                       { return token(sym.LEFTCURL); }
\}                       { return token(sym.RIGHTCURL); }
"<="                    { return token(sym.LE); }
"=="                    { return token(sym.EQ); }
"<>"                    { return token(sym.NE); }
">="                    { return token(sym.GE); }
"<"                     { return token(sym.LT); }
">"                     { return token(sym.GT); }
":="                    { return token(sym.ASSIGN); }
":"                     { return token(sym.COLON); }
";"                     { return token(sym.SEMICOLON); }

// Ako ispred # nema oznake osnove, podrazumeva se osnova 16.
{realConstant}           |
{decimalInteger}         |
"2#"[01]+                |
"3#"[0-2]+               |
"4#"[0-3]+               |
"5#"[0-4]+               |
"6#"[0-5]+               |
"7#"[0-6]+               |
"8#"[0-7]+               |
"9#"[0-8]+               |
"10#"[0-9]+              |
"11#"[0-9Aa]+            |
"12#"[0-9A-Ba-b]+        |
"13#"[0-9A-Ca-c]+        |
"14#"[0-9A-Da-d]+        |
"15#"[0-9A-Ea-e]+        |
("16")?"#"[0-9A-Fa-f]+   { return token(sym.CONST); }

{identifier}             { return token(sym.ID); }

// Neispravan broj poput 2#102 prijavljujemo kao jednu gresku.
{digit}*"#"({letter}|{digit})* { lexicalError("Neispravan broj '" + yytext() + "'."); }
.                        { lexicalError("Nedozvoljen znak '" + yytext() + "'."); }
