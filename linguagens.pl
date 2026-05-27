% ============================================================
% linguagens.pl
% Base de conhecimento: Arvore Genealogica de Linguagens
% de Programacao
% ============================================================


% ------------------------------------------------------------
% FATOS: linguagem(Nome, AnoAproximado)
% ------------------------------------------------------------

linguagem('Fortran', 1955).
linguagem('Fortran 66', 1966).
linguagem('Fortran 77', 1977).
linguagem('Fortran 90', 1990).
linguagem('Fortran 97 (HPF)', 1997).
linguagem('Fortran 04', 2004).

linguagem('Basic', 1964).
linguagem('Visual Basic', 1991).
linguagem('VB NET', 2002).

linguagem('Cobol', 1959).
linguagem('Cobol 68', 1968).
linguagem('Cobol 74', 1974).
linguagem('Cobol 85', 1985).
linguagem('Cobol 02', 2002).

linguagem('PL/I', 1964).

linguagem('Algol 60', 1960).
linguagem('Algol 68', 1968).

linguagem('Modula 2', 1978).
linguagem('Modula 3', 1988).

linguagem('IAL', 1958).
linguagem('Jovial', 1959).

linguagem('Pascal', 1970).
linguagem('Concurrent Pascal', 1974).

linguagem('Ada 83', 1983).
linguagem('Ada 95', 1995).
linguagem('Spark/Ada', 2005).

linguagem('Simula', 1967).
linguagem('Smalltalk', 1980).
linguagem('Eiffel', 1985).

linguagem('JML', 2002).
linguagem('Java', 1995).
linguagem('Java 5', 2004).

linguagem('BCPL', 1967).
linguagem('C', 1972).
linguagem('C++', 1983).
linguagem('C++ 03', 2003).
linguagem('C#', 2000).

linguagem('Tcl/Tk', 1988).

linguagem('awk', 1977).
linguagem('Perl', 1987).
linguagem('PHP', 1994).

linguagem('Python', 1991).
linguagem('Python 2.4', 2004).

linguagem('CLOS', 1988).
linguagem('Common Lisp', 1984).

linguagem('APL', 1962).
linguagem('APL2', 1984).

linguagem('Lisp', 1958).
linguagem('Scheme', 1975).

linguagem('Miranda', 1985).
linguagem('Haskell', 1990).
linguagem('Haskell 98', 1998).

linguagem('Iswim', 1966).
linguagem('ML', 1973).
linguagem('SML', 1983).
linguagem('OCAML', 1996).

linguagem('Prolog', 1972).
linguagem('CLP', 1987).
linguagem('Prolog Standard', 1995).

linguagem('SEQUEL', 1974).
linguagem('SQL 92', 1992).
linguagem('SQL 99', 1999).


% ------------------------------------------------------------
% FATOS: predecessora(Linguagem, Predecessora)
% predecessora(L, LP) significa que LP deu origem a L
% ------------------------------------------------------------

predecessora('Fortran 66', 'Fortran').
predecessora('Fortran 77', 'Fortran 66').
predecessora('Fortran 90', 'Fortran 77').
predecessora('Fortran 97 (HPF)', 'Fortran 90').
predecessora('Fortran 04', 'Fortran 97 (HPF)').

predecessora('Cobol 68', 'Fortran').
predecessora('Cobol 68', 'Cobol').
predecessora('Cobol 74', 'Cobol 68').
predecessora('Cobol 85', 'Cobol 74').
predecessora('Cobol 02', 'Cobol 85').

predecessora('PL/I', 'Fortran').
predecessora('PL/I', 'Cobol').

predecessora('Basic', 'Fortran').

predecessora('Visual Basic', 'Basic').
predecessora('VB NET', 'Visual Basic').

predecessora('Algol 68', 'Algol 60').

predecessora('Jovial', 'IAL').

predecessora('Pascal', 'Algol 68').
predecessora('Pascal', 'Jovial').

predecessora('Concurrent Pascal', 'Pascal').

predecessora('Modula 2', 'Pascal').
predecessora('Modula 3', 'Modula 2').

predecessora('Ada 83', 'Pascal').
predecessora('Ada 83', 'Modula 2').
predecessora('Ada 95', 'Ada 83').
predecessora('Spark/Ada', 'Ada 95').

predecessora('Smalltalk', 'Simula').
predecessora('Eiffel', 'Smalltalk').
predecessora('Java', 'Smalltalk').
predecessora('Java', 'Eiffel').
predecessora('Java 5', 'Java').
predecessora('JML', 'Java').

predecessora('C', 'BCPL').
predecessora('C++', 'C').
predecessora('awk', 'C').
predecessora('C++ 03', 'C++').
predecessora('C#', 'C++ 03').
predecessora('Tcl/Tk', 'C++').
predecessora('Python', 'C++').
predecessora('Python 2.4', 'Python').
predecessora('Perl', 'awk').
predecessora('PHP', 'Perl').

predecessora('APL2', 'APL').

predecessora('Common Lisp', 'Lisp').
predecessora('Common Lisp', 'CLOS').
predecessora('CLOS', 'Lisp').
predecessora('Scheme', 'Lisp').

predecessora('Miranda', 'Scheme').
predecessora('Haskell', 'Miranda').
predecessora('Haskell 98', 'Haskell').

predecessora('ML', 'Iswim').
predecessora('SML', 'ML').
predecessora('OCAML', 'SML').

predecessora('CLP', 'Prolog').
predecessora('Prolog Standard', 'CLP').

predecessora('SQL 92', 'SEQUEL').
predecessora('SQL 99', 'SQL 92').


% ============================================================
% REGRAS
% ============================================================

% ------------------------------------------------------------
% 1. lingcompre(L)
%    True se L possui ao menos uma predecessora.
% ------------------------------------------------------------

lingcompre(L) :-
    predecessora(L, _).


% ------------------------------------------------------------
% 2. lingprecompre(L)
%    True se L possui predecessora E tambem e predecessora
%    de outra linguagem.
% ------------------------------------------------------------

lingprecompre(L) :-
    predecessora(L, _),
    predecessora(_, L).


% ------------------------------------------------------------
% 3. lingpreano(LP, Ano)
%    Informa as predecessoras (LP) das linguagens que
%    surgiram no ano Ano.
% ------------------------------------------------------------

lingpreano(LP, Ano) :-
    linguagem(L, Ano),
    predecessora(L, LP).


% ------------------------------------------------------------
% 4. lingnaosaopre(L)
%    Linguagens L que NAO sao predecessoras de nenhuma outra.
% ------------------------------------------------------------

lingnaosaopre(L) :-
    linguagem(L, _),
    \+ predecessora(_, L).


% ------------------------------------------------------------
% 5. lingnaotempre(L)
%    Linguagens L que NAO possuem predecessora.
% ------------------------------------------------------------

lingnaotempre(L) :-
    linguagem(L, _),
    \+ predecessora(L, _).


% ------------------------------------------------------------
% 6. lingdecada(L, Decada)
%    Linguagens L que surgiram na decada indicada.
%    Decada deve ser multiplo de 10 (ex: 1960, 1970).
% ------------------------------------------------------------

lingdecada(L, Decada) :-
    linguagem(L, Ano),
    Ano >= Decada,
    Ano < Decada + 10.


% ------------------------------------------------------------
% 7. lingprepre(LPP, LP, L)
%    LPP e predecessora de LP, e LP e predecessora de L.
% ------------------------------------------------------------

lingprepre(LPP, LP, L) :-
    predecessora(LP, LPP),
    predecessora(L, LP).


% ------------------------------------------------------------
% 8. lingtempo10(LP, LS)
%    LP e predecessora imediata de LS com diferenca de
%    pelo menos 10 anos entre elas.
% ------------------------------------------------------------

lingtempo10(LP, LS) :-
    predecessora(LS, LP),
    linguagem(LP, AnoLP),
    linguagem(LS, AnoLS),
    Diff is AnoLS - AnoLP,
    Diff >= 10.


% ------------------------------------------------------------
% 9. lingmesmapre(L1, L2, LP)
%    L1 e L2 sao linguagens diferentes que compartilham
%    a mesma predecessora LP.
% ------------------------------------------------------------

lingmesmapre(L1, L2, LP) :-
    predecessora(L1, LP),
    predecessora(L2, LP),
    L1 \= L2.
