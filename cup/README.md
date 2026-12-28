# Treća laboratorijska vežba – grupa 2

## Pokretanje

U IntelliJ IDEA otvori projekat `prevodioci`, izaberi konfiguraciju
`MPParser` i pokreni je. Ona koristi modul `cup` i čita `cup/src/input.txt`.
Za proveru oporavka u polje **Program arguments** upiši
`cup/src/input_greske.txt`.

Na Linuxu iz korena projekta možeš da pokreneš iste primere.

```sh
./cup/run.sh
./cup/run.sh cup/src/input_greske.txt
```

Prvi primer prolazi. U drugom parser prijavljuje tri greške u jednom
prolazu i vraća izlazni kod `1`. Redovi i kolone broje se od 1.

| Red | Šta nedostaje |
| --- | --- |
| 3 | Ime promenljive posle `int` |
| 5 | Vrednost sa desne strane dodele |
| 7 | Desni operand poređenja |

## Specifikacije

* `src/spec.flex` opisuje lekser. JFlex generiše `MPLexer.java`. Svaki
  poziv `next_token()` vraća nov `Symbol` sa oznakom tokena, redom,
  kolonom i tekstom.
* `src/parser_bez_oporavka.cup` sadrži osnovnu gramatiku. Analiza se
  završava na prvoj sintaksnoj grešci.
* `src/parser.cup` sadrži i pravila sa simbolom `error`. Iz ove verzije
  CUP generiše `MPParser.java` i `sym.java`.

Na primer, u petom redu lekser prepoznaje `x := ;` kao `ID ASSIGN SEMICOLON`.
Parser očekuje `Term` posle `ASSIGN`. Pravilo `ID ASSIGN error` omogućava
da prijavi praznu desnu stranu i iskoristi postojeći separator za nastavak
analize. Tako otkriva i grešku u sedmom redu.

## Ponovno generisanje

Posle izmene specifikacija iz korena projekta pokreni
`./cup/generate.sh`, pa `./cup/run.sh`. Generisanje zamenjuje tri
generisana Java fajla. Izmene pravila unosi u specifikacije.

Za pokretanje su potrebni JDK i fakultetski `cup/lib/jcup_runtime.jar`.
Za ponovno generisanje potrebni su i `JFLEX/lib/JFlex.jar` i raspakovan
CUP sa klasom `cup/jcup/java_cup_v10k/java_cup/Main.class`. Git u ovom
projektu podrazumevano preskače `.jar` i `.class` fajlove. Pri prenosu
projekta preko Git-a ove fajlove uzmi iz materijala za vežbu.
