%%

%class MPLexer
%function next_token
%line
%column
%debug
%type Yytoken

%eofval{
if (yystate() == COMMENT) {
    System.out.println("ERROR at line " + (yyline + 1)
        + ", column " + (yycolumn + 1) + ": unterminated comment");
    yybegin(YYINITIAL);
}
return new Yytoken(sym.EOF, null, yyline, yycolumn);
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

"main"                   { return new Yytoken(sym.MAIN, yytext(), yyline, yycolumn); }
"int"                    { return new Yytoken(sym.INTEGER, yytext(), yyline, yycolumn); }
"real"                   { return new Yytoken(sym.REAL, yytext(), yyline, yycolumn); }
"boolean"                { return new Yytoken(sym.BOOLEAN, yytext(), yyline, yycolumn); }
"if"                     { return new Yytoken(sym.IF, yytext(), yyline, yycolumn); }
"elif"                   { return new Yytoken(sym.ELIF, yytext(), yyline, yycolumn); }
"else"                   { return new Yytoken(sym.ELSE, yytext(), yyline, yycolumn); }
"true"|"false"           { return new Yytoken(sym.CONST, yytext(), yyline, yycolumn); }

\(                       { return new Yytoken(sym.LEFTPAR, yytext(), yyline, yycolumn); }
\)                       { return new Yytoken(sym.RIGHTPAR, yytext(), yyline, yycolumn); }
\{                       { return new Yytoken(sym.LEFTCURL, yytext(), yyline, yycolumn); }
\}                       { return new Yytoken(sym.RIGHTCURL, yytext(), yyline, yycolumn); }
"<="                    { return new Yytoken(sym.LE, yytext(), yyline, yycolumn); }
"=="                    { return new Yytoken(sym.EQ, yytext(), yyline, yycolumn); }
"<>"                    { return new Yytoken(sym.NE, yytext(), yyline, yycolumn); }
">="                    { return new Yytoken(sym.GE, yytext(), yyline, yycolumn); }
"<"                     { return new Yytoken(sym.LT, yytext(), yyline, yycolumn); }
">"                     { return new Yytoken(sym.GT, yytext(), yyline, yycolumn); }
":="                    { return new Yytoken(sym.ASSIGN, yytext(), yyline, yycolumn); }
":"                     { return new Yytoken(sym.COLON, yytext(), yyline, yycolumn); }
";"                     { return new Yytoken(sym.SEMICOLON, yytext(), yyline, yycolumn); }

// Bez oznake osnove iza znaka # slede heksadecimalne cifre.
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
("16")?"#"[0-9A-Fa-f]+   { return new Yytoken(sym.CONST, yytext(), yyline, yycolumn); }

{identifier}             { return new Yytoken(sym.ID, yytext(), yyline, yycolumn); }

// Neispravan broj poput 2#102 prijavljujemo kao jednu gresku.
{digit}*"#"({letter}|{digit})* |
.                        { System.out.println("ERROR at line " + (yyline + 1)
                              + ", column " + (yycolumn + 1) + ": " + yytext()); }
