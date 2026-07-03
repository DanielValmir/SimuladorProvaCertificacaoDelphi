# Delphi — 114 Questões com Explicação

## Questão 1

Delphi uses the semicolon character (;) as a statement separator, not a statement terminator.

A) True
B) False

PT: O Delphi usa ; como separador, não como terminador de instruções.

**Explicação:** Por isso o último `;` antes de `end` é opcional — `;` separa instruções, não fecha cada uma como em C.

**Resposta: A**

---

## Questão 2

Which one of the following statements causes a subroutine to immediately terminate (after executing any pending finally clauses)?

A) leave
B) return
C) exit
D) done

PT: Qual instrução termina uma sub-rotina imediatamente (após executar finally pendentes)?

**Explicação:** `Exit` sai da rotina atual imediatamente; se houver um `try..finally` pendente, o bloco `finally` ainda executa antes do retorno.

```pascal
procedure Foo;
begin
  try
    Exit; // finally abaixo ainda roda
  finally
    WriteLn('sempre executa');
  end;
end;
```

**Resposta: C**

---

## Questão 3

In a Windows application, which method of the TForm class do you call to close an instance of a form?

A) Done
B) WindowClose
C) Finalize
D) Close

PT: Qual método de TForm fecha uma instância de formulário?

**Explicação:** `TForm.Close` dispara `OnCloseQuery`/`OnClose` e esconde ou libera o form conforme `Action`; é o caminho padrão, diferente de `Free`, que destrói direto sem os eventos de fechamento.

**Resposta: D**

---

## Questão 4

The DFM file can be edited in the Delphi Code Editor.

A) True
B) False

PT: O arquivo DFM pode ser editado no Editor de Código (View as Text).

**Explicação:** Clicando com o botão direito no formulário e escolhendo "View as Text" o DFM vira texto editável no mesmo editor de código.

**Resposta: A**

---

## Questão 5

How many uses clauses can a Unit contain?

A) Zero, one, or two uses clauses
B) Any number of uses clauses
C) Exactly one uses clause
D) One or two uses clauses

PT: Quantas cláusulas uses uma Unit pode conter?

**Explicação:** Uma unit pode ter uma `uses` na `interface` e outra na `implementation` — logo, zero, uma ou duas.

**Resposta: A**

---

## Questão 6

Assuming that UpperCase is a function declared in the SysUtils unit, it is possible to invoke UpperCase by qualifying it by its unit name: if SysUtils.UpperCase(SomeValue) = 'A' then ...

A) True
B) False

PT: É possível qualificar UpperCase pelo nome da unit (SysUtils.UpperCase)?

**Explicação:** Qualificar pelo nome da unit resolve ambiguidade quando duas units declaram identificadores com o mesmo nome.

**Resposta: A**

---

## Questão 7

In which source file is the first line most likely to contain the reserved word "program"?

A) The DFM file
B) The DPR file
C) The DCU file
D) The PAS file

PT: Em qual arquivo a primeira linha contém a palavra "program"?

**Explicação:** O `.dpr` é o arquivo de projeto, que começa com `program NomeDoProjeto;`. Units (`.pas`) começam com `unit`.

**Resposta: B**

---

## Questão 8

A unit's implementation section can contain no more than one VAR declaration.

A) True
B) False

PT: A seção implementation de uma unit não pode ter mais de uma declaração VAR.

**Explicação:** Você pode ter quantos blocos `var` quiser em qualquer seção; não há limite de um.

**Resposta: B**

---

## Questão 9

Which of the following statements is true for Units? (Initialization/Finalization)

A) A unit can contain a Finalization section, but only if it also contains an Initialization section
B) A unit can contain an Initialization section, but not a Finalization section
C) A unit cannot contain an Initialization section or a Finalization section
D) A unit can contain a Finalization section but not an Initialization section

PT: Qual afirmação é verdadeira sobre Initialization/Finalization em Units?

**Explicação:** `finalization` depende da presença de `initialization` na estrutura da unit (mesmo que o bloco `initialization` fique vazio); não existe `finalization` sozinho.

**Resposta: A**

---

## Questão 10

When declaring a constant, you must assign it a value in that same declaration.

A) True
B) False

PT: Ao declarar uma constante, deve-se atribuir valor na mesma declaração.

**Explicação:** `const` exige valor imediato (`const MAX = 10;`); sem valor, não compila — diferente de `var`.

**Resposta: A**

---

## Questão 11

In the Delphi language, which symbols or words define the start and end of a code block?

A) { }
B) [ ]
C) Start End
D) Begin End

PT: Quais palavras definem início/fim de um bloco de código?

**Explicação:** `{ }` em Delphi são comentários, não blocos de código; blocos usam `begin..end`.

**Resposta: D**

---

## Questão 12

When declaring a variable, you must assign it a value in that same declaration.

A) True
B) False

PT: Ao declarar uma VARIÁVEL, é obrigatório atribuir valor na mesma declaração?

**Explicação:** Diferente de `const`, uma `var` pode ser declarada sem valor inicial (fica com lixo/zerada dependendo do contexto) e recebe valor depois.

**Resposta: B**

---

## Questão 13

The > (greater than) operator has a higher precedence than the negation (not) operator.

A) True
B) False

PT: O operador > tem precedência maior que not?

**Explicação:** `not` tem precedência mais alta (nível 1, como operador unário); operadores relacionais como `>` têm a precedência mais baixa (nível 4). Por isso `not A > B` avalia `not A` primeiro.

**Resposta: B**

---

## Questão 14

What function do you need to use to check whether a given character is contained within a set of characters?

A) inOpSet
B) CharSet
C) CharInSet
D) inOpArray

PT: Qual função você precisa usar para verificar se um determinado caractere está contido em um conjunto de caracteres?

**Explicação:** `CharInSet(C, ['a'..'z'])` testa se um Char pertence a um conjunto de forma segura no Delphi Unicode; o antigo `C in ['a'..'z']` gera warning com Char de 2 bytes.

```pascal
if CharInSet(Ch, ['0'..'9']) then ShowMessage('dígito');
```

**Resposta: C**

---

## Questão 15

In Delphi all variables need to be declared before they are used.

A) True
B) False

PT: No Delphi, todas as variáveis precisam ser declaradas antes de serem usadas.

**Explicação:** Delphi é uma linguagem fortemente tipada e exige declaração prévia (`var`) — não há inferência implícita de novas variáveis no meio do código como em scripts.

**Resposta: A**

---

## Questão 16

Which of the following declares a string as a Windows resource?

A) Var
B) Const
C) ResourceString
D) ExternalResource
E) None of the above

PT: Qual das opções declara uma string como um recurso (resource) do Windows?

**Explicação:** `resourcestring` cria strings gravadas no recurso do executável, úteis para tradução/localização, diferente de `const` que fica embutida no código.

**Resposta: C**

---

## Questão 17

What procedure defines the number of elements in a dynamic array?

A) Length
B) Resize
C) SetSize
D) SetLength

PT: Qual procedimento define o número de elementos de um array dinâmico?

**Explicação:** `SetLength(Arr, N)` aloca/realoca o array dinâmico para N elementos; `Length` apenas lê o tamanho atual.

```pascal
var A: array of Integer;
begin
  SetLength(A, 5);
end;
```

**Resposta: D**

---

## Questão 18

Assuming you have a pointer variable defined, what operator do you have to use to assign to it the address of another variable of the same type?

A) ^
B) @
C) |
D) %
E) None of the above

PT: Supondo que você tenha uma variável ponteiro declarada, qual operador deve ser usado para atribuir a ela o endereço de outra variável do mesmo tipo?

**Explicação:** `@` obtém o endereço de uma variável; `^` é usado para desreferenciar um ponteiro (acessar o valor apontado).

```pascal
var X: Integer; P: ^Integer;
begin
  P := @X;
end;
```

**Resposta: B**

---

## Questão 19

What special character defines a pointer type?

A) ^
B) @
C) |
D) %
E) None of the above

PT: Qual caractere especial DEFINE um tipo ponteiro (distinto do operador de atribuição de endereço acima).

**Explicação:** `^` na declaração de tipo (`P: ^Integer`) define um tipo ponteiro; `@` é usado na atribuição para obter um endereço.

**Resposta: A**

---

## Questão 20

What type best describes: TColors = (clRed, clYellow, clGreen, clCyan, clBlue, clViolet); TSuit = (clClub, clDiamond, clHeart, clSpade);

A) Subrange type
B) Set definition
C) Record type
D) Enumerated type

PT: Qual tipo melhor descreve: TColors = (clRed, clYellow, clGreen, clCyan, clBlue, clViolet); TSuit = (clClub, clDiamond, clHeart, clSpade);

**Explicação:** Uma lista de identificadores entre parênteses define um tipo enumerado (`enumerated type`); um conjunto (`set of`) seria construído a partir dele, mas aqui só há a enumeração.

**Resposta: D**

---

## Questão 21

In order to declare a constant you need to specify the data type.

A) True
B) False

PT: Para declarar uma constante é necessário especificar o tipo de dado.

**Explicação:** O tipo é inferido do valor atribuído (`const MAX = 10;` já é Integer); especificar o tipo é opcional, usado apenas para constantes tipadas.

**Resposta: B**

---

## Questão 22

When comparing two dynamic array variables, what is actually compared?

A) That they reference the same array
B) That they contain identical values
C) That they are the same length
D) That they are both dynamic arrays

PT: Ao comparar duas variáveis de array dinâmico, o que é realmente comparado?

**Explicação:** Arrays dinâmicos são tipos referência; `A = B` compara se as duas variáveis apontam para a mesma instância de array na memória, não o conteúdo elemento a elemento.

**Resposta: A**

---

## Questão 23

Which of the following are string data types in Delphi? (Select all the correct answers)

A) String
B) WideString
C) Char
D) AnsiString
E) AnsiChar
F) PChar

PT: Quais das opções a seguir são tipos de dados string no Delphi? (Selecione todas as corretas)

**Explicação:** `Char`, `AnsiChar` e `PChar` são tipos de caractere/ponteiro para caractere, não tipos string; `String`, `WideString` e `AnsiString` são os tipos string propriamente ditos.

**Resposta: A, B, D**

---

## Questão 24

What are the main differences between classes and records? (Select all the correct answers)

A) Records can contain variant parts; classes cannot
B) Record types cannot have destructors
C) Records do not allow operator overloading
D) Records are constructed automatically, classes must be explicitly constructed
E) Records are value types, Classes are reference types

PT: Quais são as principais diferenças entre classes e records? (Selecione todas as corretas)

**Explicação:** Records (advanced records) permitem sobrecarga de operadores, então C está errada. Records suportam `variant part` (case), não têm destrutor formal, são alocados automaticamente na stack (valor), enquanto classes são no heap (referência) e exigem `Create`.

**Resposta: A, B, D, E**

---

## Questão 25

If you need to manipulate data whose type varies or cannot be determined at compile time, how should you declare these variables and parameters?

A) Variant
B) TGeneric
C) TOleVariant
D) OleVariant
E) None of the above

PT: Se você precisa manipular dados cujo tipo varia ou não pode ser determinado em tempo de compilação, como essas variáveis e parâmetros devem ser declarados?

**Explicação:** `Variant` guarda qualquer tipo e resolve dinamicamente em tempo de execução; `OleVariant` é uma especialização voltada a COM/Automation.

**Resposta: A**

---

## Questão 26

The following record declaration is correct: TDateRecord = record Year: 1990..2011; Month: (mtJan..mtDec); Day: 1..31; end;

A) True
B) False

PT: A seguinte declaração de record está correta: TDateRecord = record Year: 1990..2011; Month: (mtJan..mtDec); Day: 1..31; end;

**Explicação:** `(mtJan..mtDec)` tenta declarar um tipo enumerado usando `..` dentro dos parênteses, o que não é sintaxe válida — um enum lista identificadores separados por vírgula, não um subrange dentro de parênteses.

**Resposta: B**

---

## Questão 27

Which of the following procedures produces a compiler error? (var / const / out X: Integer; body X := 42)

A) var X: Integer
B) X: Integer (por valor)
C) out X: Integer
D) const X: Integer

PT: Qual dos seguintes procedimentos produz um erro de compilação? (var / const / out X: Integer; corpo X := 42)

**Explicação:** Um parâmetro `const` não pode ser modificado dentro da rotina; `X := 42` num parâmetro `const` gera erro de compilação.

**Resposta: D**

---

## Questão 28

Which of the following functions is syntactically INCORRECT and produces a compiler error?

A) uso de Max := X (nome da função como retorno)
B) uso de Result := X
C) uso de Return(X)
D) uso de Exit(X)

PT: Qual das seguintes funções está sintaticamente INCORRETA e produz um erro de compilação?

**Explicação:** Delphi não tem a palavra reservada `Return`; o valor de retorno é definido via `Result :=`, atribuição ao nome da função, ou `Exit(valor)`.

**Resposta: C**

---

## Questão 29

What is the difference between a const and a var parameter?

A) For const, only real constants can be passed; for var, only real variables
B) A const parameter cannot be modified inside the routine, while a var parameter can
C) None of the above

PT: Qual é a diferença entre um parâmetro const e um parâmetro var?

**Explicação:** `const` recebe o valor apenas para leitura (o compilador impede reatribuição e evita cópia desnecessária); `var` passa por referência e permite alterar o valor original do chamador.

**Resposta: B**

---

## Questão 30

Which of the following alternatives is a correct way to overload: function CountChar(const Str: String): Integer; overload;

A) function CountChar(const Str: String; Max: Integer): Integer; overload;
B) function CountChar(const Str: String): Word; overload;
C) None of the above

PT: Qual das alternativas a seguir é uma forma correta de sobrecarregar (overload): function CountChar(const Str: String): Integer; overload;

**Explicação:** Sobrecarga (`overload`) exige assinatura de parâmetros diferente; mudar só o tipo de retorno (Integer → Word) mantendo os mesmos parâmetros não é permitido.

```pascal
function CountChar(const Str: String): Integer; overload;
function CountChar(const Str: String; Max: Integer): Integer; overload;
```

**Resposta: A**

---

## Questão 31

Given: type TFunctionParameter = function(Value: Integer): String; function DynamicFunction(f: TFunctionParameter; Value: Integer): String; Which are syntactically correct calls? (Select all)

A) DynamicFunction(IntToStr, 42);
B) DynamicFunction(@IntToStr, 42);
C) DynamicFunction(IntToStr(), 42);
D) DynamicFunction(IntToStr(42));

PT: Dado: type TFunctionParameter = function(Value: Integer): String; function DynamicFunction(f: TFunctionParameter; Value: Integer): String; Quais chamadas são sintaticamente corretas? (Selecione todas)

**Explicação:** Para passar uma função como valor de parâmetro procedural, usa-se o nome da função (compatibilidade de assinatura implícita) ou `@NomeDaFuncao`; `IntToStr()` chama a função e passaria seu resultado (String), o que não bate com o tipo `TFunctionParameter`.

**Resposta: A, B**

---

## Questão 32

Given an external function imported from TEST.DLL (SomeFunc external 'TEST.dll' name 'SomeFunction'), what happens if TEST.DLL cannot be loaded?

A) The calling application would be unable to start
B) The calling application would start, but calls to SomeFunc would fail with a run-time error
C) Calls to SomeFunction would fail
D) Calls redirected automatically

PT: Dada uma função externa importada de TEST.DLL (SomeFunc external 'TEST.dll' name 'SomeFunction'), o que acontece se TEST.DLL não puder ser carregada?

**Explicação:** Uma importação `external` estática é resolvida pelo loader do Windows na inicialização do processo; se a DLL não existe, o executável nem chega a iniciar (erro de dependência ausente).

**Resposta: A**

---

## Questão 33

Which is the name for the class reference type tied to the TObject class?

A) TClass
B) TObject
C) TPersistent
D) TDataSet
E) All of the above

PT: Qual é o nome do tipo de referência de classe associado à classe TObject?

**Explicação:** `TClass` é declarado como `class of TObject`, o tipo de referência de classe (metaclasse) usado para RTTI, `is`/`as` e criação dinâmica por classe.

**Resposta: A**

---

## Questão 34

The term "polymorphism" in Delphi generally indicates.

A) Assign base var to derived object, but always calling base version
B) Use RTTI to invoke method by name
C) Call any method for any class, even if not defined
D) Assign base var to derived object and invoke the appropriate virtual/dynamic implementation
E) Use interfaces for flexibility in single-inheritance language
F) Invoke any base method also on subclass

PT: O termo "polimorfismo" no Delphi geralmente indica.

**Explicação:** Polimorfismo é atribuir um objeto derivado a uma variável do tipo base e, ao chamar um método `virtual`/`dynamic`, a implementação da classe real do objeto (a mais derivada) é executada.

```pascal
var LBase: TFather;
begin
  LBase := TSon.Create; // implementação de TSon é chamada
  LBase.DoSomething;
end;
```

**Resposta: D**

---

## Questão 35

An object can have any number of methods.

A) True
B) False

PT: Um objeto pode ter qualquer número de métodos.

**Explicação:** Não há limite prático imposto pela linguagem para o número de métodos de uma classe.

**Resposta: A**

---

## Questão 36

In a Delphi class you can have two methods with the same name...

A) If virtual
B) If class
C) Never, impossible
D) Without special keyword
E) If overload
F) If reintroduce

PT: Em uma classe Delphi você pode ter dois métodos com o mesmo nome...

**Explicação:** Dois métodos com mesmo nome e assinaturas diferentes na mesma classe exigem a diretiva `overload`.

**Resposta: E**

---

## Questão 37

A class can have...

A) One or more methods and one or more fields
B) At least one method
C) Any number of methods and fields, including no methods and no fields
D) No more than 64 methods
E) At least one field

PT: Uma classe pode ter...

**Explicação:** Não há mínimo obrigatório — uma classe pode até ser declarada vazia (`TFoo = class end;`).

**Resposta: C**

---

## Questão 38

In a derived class, can you override methods declared as virtual in a base class?

A) True
B) False

PT: Em uma classe derivada, é possível sobrescrever (override) métodos declarados como virtual na classe base?

**Explicação:** Esse é justamente o propósito de `virtual` combinado com `override` na classe derivada.

**Resposta: A**

---

## Questão 39

Which are true about classes in Delphi? (Select all)

A) Can have multiple overload constructors all having the same name
B) Can have only one constructor called Create
C) Can have only one constructor with the name of the class itself
D) Can have multiple constructors each with different names

PT: Quais afirmações são verdadeiras sobre classes no Delphi? (Selecione todas)

**Explicação:** Construtores podem ter qualquer nome (não só `Create`) e podem ser sobrecarregados (`overload`) com o mesmo nome e assinaturas diferentes.

**Resposta: A, D**

---

## Questão 40

Which is the name of Delphi's base class, from which every other class inherits?

A) TDataSet
B) TPersistent
C) TObject
D) TClass

PT: Qual é o nome da classe base do Delphi, da qual todas as outras classes herdam?

**Explicação:** `TObject` é a raiz de toda a hierarquia de classes do Delphi.

**Resposta: C**

---

## Questão 41

If a class has a field referring to another class, which of the following is true?

A) Delphi will allocate memory for the internal object automatically
B) Delphi won't allocate the memory, so you must do it before using the object (and generally Free it in the destructor)
C) Delphi will allocate if you mark the field as auto
D) Delphi won't allocate; you must override special allocation functions
E) Delphi won't allocate; do it in the constructor and destructor
F) Delphi will use reference counting for the internal object

PT: Se uma classe tem um campo que referencia outra classe, qual das afirmações é verdadeira?

**Explicação:** Um campo do tipo classe é apenas uma referência; você precisa instanciá-lo (tipicamente no `Create`) e liberá-lo (tipicamente no `Destroy`), pois objetos comuns não têm contagem de referência automática.

```pascal
constructor TOrder.Create;
begin
  inherited;
  FItems := TStringList.Create;
end;

destructor TOrder.Destroy;
begin
  FItems.Free;
  inherited;
end;
```

**Resposta: B**

---

## Questão 42

Which constructor is called? (TFather.Create virtual; TSon = class(TFather) strict private constructor Create; override; end; LFather := TSon.Create;)

A) Both: TSon.Create then TFather.Create
B) Both: TFather.Create then TSon.Create
C) Only TFather.Create
D) Only TSon.Create

PT: Qual construtor é chamado? (TFather.Create virtual; TSon = class(TFather) strict private constructor Create; override; end; LFather := TSon.Create;)

**Explicação:** Como `TSon.Create` é `strict private`, a chamada `TSon.Create` fora da classe não compila diretamente para essa variável do tipo `TFather`; apenas `TFather.Create` é acessível/chamado.

**Resposta: C**

---

## Questão 43

"Strict private" defines the most restrictive visibility for a field, limiting it to the specific class no matter what.

A) True
B) False

PT: "Strict private" define a visibilidade mais restritiva para um campo, limitando-o à classe específica, não importa o quê.

**Explicação:** `strict private` restringe o acesso à própria classe declarante, mesmo dentro da mesma unit — diferente de `private` (sem `strict`), que é visível a toda a unit.

**Resposta: A**

---

## Questão 44

What function returns a pointer to the first occurrence of a given substring within a string?

A) StrLength
B) StrPos
C) StrScan
D) StrCopy

PT: Qual função retorna um ponteiro para a primeira ocorrência de uma determinada substring dentro de uma string?

**Explicação:** `StrPos` procura uma substring dentro de uma string PChar e retorna ponteiro para a primeira ocorrência; `StrScan` procura um único caractere, não substring.

**Resposta: B**

---

## Questão 45

What statements are correct about writing an array of TCustomer records to a typed File using Write(F, Customers[I]) inside try/finally with CloseFile?

A) You cannot use a Record type as parameter to Write
B) The code will raise an exception, because F was not assigned to a file
C) Write will save the content of each line based on record information

PT: Quais afirmações estão corretas sobre escrever um array de records TCustomer em um arquivo tipado usando Write(F, Customers[I]) dentro de um try/finally com CloseFile?

**Explicação:** Sem `AssignFile`/`Rewrite` antes do `Write`, a variável de arquivo `F` não está associada a um arquivo físico, o que gera exceção em tempo de execução.

**Resposta: B**

---

## Questão 46

What is the effect of the compiler directive {$I-}?

A) EFileError exception on I/O error
B) No exception on I/O error; check via IOResult
C) EInOutError exception on I/O error
D) None of the above

PT: Qual é o efeito da diretiva de compilador {$I-}?

**Explicação:** `{$I-}` desliga a checagem automática de erros de E/S — erros não geram exceção, você verifica manualmente via `IOResult`. `{$I+}` (padrão) faz o oposto.

**Resposta: B**

---

## Questão 47

The RemoveDir function only deletes an existing empty directory.

A) True
B) False

PT: A função RemoveDir só exclui um diretório existente e vazio.

**Explicação:** `RemoveDir` falha se o diretório contiver arquivos ou subpastas; para remover recursivamente é preciso outra abordagem (ex.: `TDirectory.Delete` com recursão).

**Resposta: A**

---

## Questão 48

In order to copy the contents of one directory to another, what method should you invoke?

A) IOUtils.TFile.Copy
B) IOUtils.TDirectory.Copy
C) IOUtils.TDirectory.CopyDirectory
D) None of the above

PT: Para copiar o conteúdo de um diretório para outro, qual método deve ser invocado?

**Explicação:** `TDirectory.Copy` (unit `IOUtils`) copia o conteúdo de um diretório para outro; `TFile.Copy` copia um único arquivo.

**Resposta: B**

---

## Questão 49

When invoking System.Rewrite, if the file does not exist it is created; if it exists, its content is lost and overwritten.

A) True
B) False

PT: Ao invocar System.Rewrite, se o arquivo não existir ele é criado; se existir, seu conteúdo é perdido e sobrescrito.

**Explicação:** `Rewrite` sempre cria um arquivo novo (vazio) associado à variável de arquivo, truncando o conteúdo anterior se já existir — diferente de `Reset`, que abre para leitura/escrita preservando o conteúdo.

**Resposta: A**

---

## Questão 50

What is the effect of the compiler directive {$I+}?

A) EFileError exception on I/O error
B) No exception, check via IOResult
C) EInOutError exception on I/O error
D) None of the above

PT: Qual é o efeito da diretiva de compilador {$I+}?

**Explicação:** `{$I+}` (padrão) faz com que erros de E/S levantem `EInOutError`, ao invés de exigir checagem manual via `IOResult`.

**Resposta: C**

---

## Questão 51

It is better to use a DLL rather than a package...

A) To call Windows API functions from the DLL
B) To better support translations / deployment flexibility
C) Never, packages are always better
D) To reduce app size (packages são maiores)
E) To make dynamic loading possible
F) Only when calling functions from a language other than Delphi

PT: É melhor usar uma DLL em vez de um pacote (package)...

**Explicação:** DLLs são o formato padrão de interoperabilidade binária do Windows; use DLL quando o código consumidor não é Delphi (C#, C++, etc.), pois packages exigem a runtime específica do Delphi (BPL).

**Resposta: F**

---

## Questão 52

Using Delphi's Integrated Translation Environment, special resource-only packages can be made to contain the translated resources of an application.

A) True
B) False

PT: Usando o Integrated Translation Environment do Delphi, pacotes especiais somente de recursos podem conter os recursos traduzidos de uma aplicação.

**Explicação:** O ITE gera pacotes "resource-only" (só recursos, sem código) por idioma, carregados dinamicamente para localizar a interface.

**Resposta: A**

---

## Questão 53

In Delphi, what can you do to your project compilation to create a more flexible application deployment?

A) Mark each class with "runtime" directive in special units compiled in a package
B) Implement the IPackaged interface
C) Simply compile some of the units in a package
D) Compile units in a special project, marking classes as export
E) Only components can be placed in runtime packages
F) Simply mark each class with "runtime" directive

PT: No Delphi, o que você pode fazer na compilação do projeto para criar uma implantação (deployment) mais flexível da aplicação?

**Explicação:** Basta compilar algumas units dentro de um pacote (`.bpl`) e usar esse pacote como runtime package do projeto — não há diretivas especiais de classe nem interfaces obrigatórias.

**Resposta: C**

---

## Questão 54

Which is the best way for loading a package dynamically at runtime?

A) LoadRuntimePackage
B) CreateComObject
C) LoadLibrary
D) GetProcAddress
E) Packages cannot be loaded dynamically
F) LoadPackage

PT: Qual é a melhor forma de carregar um pacote dinamicamente em tempo de execução?

**Explicação:** `LoadPackage` é a API específica para packages Delphi (cuida da inicialização RTTI/units), diferente de `LoadLibrary`, que é a API genérica do Windows para DLLs comuns.

**Resposta: F**

---

## Questão 55

What keywords do you use when creating a DLL in Delphi?

A) Keyword dll + functions external
B) library + functions external
C) dll + functions export
D) library + exports clause listing functions/procedures
E) library + functions delayed
F) dll no arquivo e nas funções

PT: Quais palavras-chave você usa ao criar uma DLL no Delphi?

**Explicação:** O projeto começa com `library NomeDaDLL;` e as funções a exportar são listadas na cláusula `exports`.

```pascal
library MyDll;
exports
  SomeFunction;
begin
end.
```

**Resposta: D**

---

## Questão 56

What keyword do you have to place at the beginning of the project file of a Delphi package?

A) project
B) package
C) program
D) None of the above

PT: Qual palavra-chave deve ser colocada no início do arquivo de projeto de um pacote Delphi?

**Explicação:** Um arquivo de pacote (`.dpk`) começa com `package NomeDoPackage;`, análogo a `program` para executáveis e `library` para DLLs.

**Resposta: B**

---

## Questão 57

By using runtime packages in a Delphi application you can:

A) Reduce executable size, but must deploy runtime packages too
B) Reduce size, but must deploy DRUN library
C) Reduce size via Delphi's smart linker
D) Much smaller exe and smaller install image
E) Smaller exe, but users need to download Delphi runtime
F) Same exe size, fewer packages to deploy

PT: Ao usar pacotes em tempo de execução (runtime packages) em uma aplicação Delphi, você pode:

**Explicação:** O código dos packages fica fora do exe (nos `.bpl`), reduzindo o tamanho do executável, mas esses `.bpl` precisam ser distribuídos junto com a aplicação.

**Resposta: A**

---

## Questão 58

Given IAncestor (empty), IDescendant(IAncestor) with Method1, and TMyClass = class(TInterfacedObject, IDescendant) implementing Method1 and Method2; var D: IDescendant; D := TMyClass.Create; D.Method1; D.Method2; — which statement best describes the error?

A) Method2 not declared on IAncestor, so cannot access via it
B) D is declared as IDescendant and references a TMyClass instance; cannot use it to access TMyClass.Method2 (não exposto na interface)
C) D is declared as TMyClass and cannot access Method2

PT: Dado IAncestor (vazio), IDescendant(IAncestor) com Method1, e TMyClass = class(TInterfacedObject, IDescendant) implementando Method1 e Method2; var D: IDescendant; D := TMyClass.Create; D.Method1; D.Method2; — qual afirmação melhor descreve o erro?

**Explicação:** Uma variável de interface só enxerga os métodos declarados nessa interface (e suas ancestrais); `Method2` existe na classe concreta, mas não está na interface `IDescendant`, então `D.Method2` não compila.

**Resposta: B**

---

## Questão 59

In Delphi all interfaces are implicitly derived from an interface called:

A) TInterface
B) IInterface
C) Unknown
D) TObject
E) None of the above

PT: No Delphi, todas as interfaces derivam implicitamente de uma interface chamada:

**Explicação:** Toda interface Delphi, mesmo sem declarar herança explícita, deriva de `IInterface` (equivalente a `IUnknown` do COM), que fornece `QueryInterface`, `_AddRef` e `_Release`.

**Resposta: B**

---

## Questão 60

In the case where a class implements multiple interfaces that have methods of the same signature but different implementations, you must use method resolution clauses to resolve the naming conflicts.

A) True
B) False

PT: No caso em que uma classe implementa múltiplas interfaces que possuem métodos com a mesma assinatura, mas implementações diferentes, é preciso usar cláusulas de resolução de método para resolver o conflito de nomes.

**Explicação:** Cláusulas `implements`/resolution clause (`procedure IA.Foo = FooA;`) resolvem o conflito quando duas interfaces declaram métodos de mesmo nome que precisam de implementações distintas.

**Resposta: A**

---

## Questão 61

In a Delphi interface declaration, property read and write specifiers must be methods.

A) True
B) False

PT: Em uma declaração de interface no Delphi, os especificadores read e write de uma propriedade devem ser métodos.

**Explicação:** Interfaces não têm campos, então uma property declarada nela só pode referenciar getters/setters (métodos), nunca um campo diretamente.

**Resposta: A**

---

## Questão 62

Which operator can be used to cast an interface reference back to the object from which it was obtained?

A) is
B) as
C) typecast
D) None of the above

PT: Qual operador pode ser usado para converter (cast) uma referência de interface de volta para o objeto do qual ela foi obtida?

**Explicação:** Nenhuma das opções listadas converte diretamente interface→objeto sem suporte adicional (RTTI/`TObject(Pointer(Intf))` ou implementar `IInterfaceComponentReference`); dentre as opções dadas, "typecast" (conversão explícita de tipo) é a resposta esperada, não os operadores `is`/`as` que trabalham com hierarquia de classes/interfaces, não com o objeto de origem.

**Resposta: C**

---

## Questão 63

Give an example of a class or type that requires manual memory management in Delphi.

A) Any class descending from TObject but not TComponent
B) Anything descending from TPersistent
C) Anything descending from TCustomField
D) All of the above

PT: Dê um exemplo de uma classe ou tipo que exige gerenciamento manual de memória no Delphi.

**Explicação:** `TComponent` é gerenciado automaticamente quando tem um `Owner` (o Owner libera os filhos); classes fora dessa hierarquia — incluindo `TPersistent` e `TCustomField`, que não são `TComponent` — exigem `Free` manual.

**Resposta: D**

---

## Questão 64

Given: LMessage := TStringList.create; what code technique should be used to keep best memory management practice?

A) Try-Finally
B) Composite Pattern
C) Observer Pattern

PT: Dado: LMessage := TStringList.create; qual técnica de código deve ser usada para manter a melhor prática de gerenciamento de memória?

**Explicação:** O padrão é criar o objeto antes do `try`, e liberar no `finally`, garantindo que `Free` execute mesmo se uma exceção ocorrer no meio.

```pascal
LMessage := TStringList.Create;
try
  LMessage.Add('linha');
finally
  LMessage.Free;
end;
```

**Resposta: A**

---

## Questão 65

Which memory area is used for strings and classes that descend from TObject?

A) Stack
B) Heap
C) Random access area

PT: Qual área de memória é usada para strings e classes que descendem de TObject?

**Explicação:** Objetos (instâncias de classes) e o conteúdo de strings são alocados dinamicamente no heap; apenas a referência/ponteiro fica na stack.

**Resposta: B**

---

## Questão 66

Select the classes and/or types whose memory is considered to be managed automatically in Delphi. (Select all)

A) Arrays
B) Records
C) Interfaces
D) Strings

PT: Selecione as classes e/ou tipos cuja memória é considerada gerenciada automaticamente no Delphi. (Selecione todas)

**Explicação:** Arrays dinâmicos, records (na stack), interfaces (contagem de referência) e strings têm ciclo de vida gerenciado automaticamente pelo compilador/runtime — diferente de classes comuns, que exigem `Free` explícito.

**Resposta: A, B, C, D**

---

## Questão 67

Which of the following procedure declarations consumes less memory at runtime?

A) procedure LogMessage(AMessage: string);
B) procedure LogMessage(const AMessage: string);

PT: Qual das seguintes declarações de procedimento consome menos memória em tempo de execução?

**Explicação:** `const` evita cópia da string (passagem por referência).

**Resposta: B**

---

## Questão 68

How many bytes will be allocated to store the string 'Hello' (excluding quotes/length info) as UnicodeString?

A) 5
B) 7
C) 10
D) 14

PT: Quantos bytes serão alocados para armazenar a string 'Hello' (excluindo aspas/informação de tamanho) como UnicodeString?

**Explicação:** UnicodeString usa 2 bytes por caractere (UTF-16): 5 x 2 = 10.

**Resposta: C**

---

## Questão 69

Which of the following declares an anonymous method type?

A) reference procedure; / reference function(...)
B) procedure; / function(...)
C) reference to procedure; / reference to function(...)
D) None of the above

PT: Qual das opções declara um tipo de método anônimo?

**Explicação:** A sintaxe exige as duas palavras `reference to` antes de `procedure`/`function`.

```pascal
type TCallback = reference to procedure(const Msg: string);
```

**Resposta: C**

---

## Questão 70

Generics allow you to define classes that do not specifically define the type of certain data members.

A) True
B) False

PT: Generics permitem definir classes que não especificam concretamente o tipo de certos membros de dados.

**Explicação:** O tipo genérico `T` fica indefinido até a instanciação (`TList<Integer>`, `TList<String>`), permitindo reuso de código para múltiplos tipos.

**Resposta: A**

---

## Questão 71

What kind of parameters can be passed to the attribute at compile time? (Select all)

A) Strings
B) Class reference
C) Ordinal values
D) anonymous method
E) Sets
F) out and var parameters

PT: Que tipos de parâmetros podem ser passados para o atributo em tempo de compilação? (Selecione todas)

**Explicação:** Atributos aceitam apenas valores constantes conhecidos em tempo de compilação — strings, referências de classe, valores ordinais e sets; métodos anônimos e parâmetros `out`/`var` não fazem sentido nesse contexto estático.

**Resposta: A, B, C, E**

---

## Questão 72

Which of the following code blocks (generic type constraints) are correct? (Select all)

A) TMyObject<T: ISerializable, ICloneable> = class ...
B) TMyObject = class ... FInternalType: T ...
C) TMyObject<T: class, constructor> = class ...
D) TMyObject<T: record, constructor> = class ...

PT: Quais dos seguintes blocos de código (restrições de tipo genérico) estão corretos? (Selecione todas)

**Explicação:** B usa `T` sem declarar `TMyObject<T>` como genérico — erro. D combina `record` com `constructor`, o que não é permitido (constraint `constructor` só se aplica a tipos classe, que têm construtor); A (múltiplas interfaces) e C (`class, constructor`) são combinações válidas.

**Resposta: A, C**

---

## Questão 73

From which class do you have to inherit to implement a new attribute class?

A) TAttribute
B) TRTTIAttribute
C) TNewAttribute
D) TCustomAttribute

PT: De qual classe você precisa herdar para implementar uma nova classe de atributo?

**Explicação:** Novos atributos personalizados herdam de `TCustomAttribute` (unit `System.Rtti`/`System.SysUtils`).

**Resposta: D**

---

## Questão 74

Which generics classes will destroy an object when removed from the list, assuming the list owns the object? (Select all)

A) TDictionary
B) TList
C) TObjectList
D) TObjectDictionary

PT: Quais classes genéricas destroem um objeto ao ser removido da lista, assumindo que a lista é dona (owns) do objeto? (Selecione todas)

**Explicação:** `TObjectList` e `TObjectDictionary` têm a opção de "ownership" (`TObjectList.OwnsObjects`, `doOwnsValues` em `TObjectDictionary`) que libera o objeto automaticamente ao remover; `TList` e `TDictionary` simples nunca liberam os objetos que guardam.

```pascal
var LList := TObjectList<TCustomer>.Create(True); // OwnsObjects = True
```

**Resposta: C, D**

---

## Questão 75

In the Delphi language, which symbols or words define the declaration of an attribute?

A) { }
B) < >
C) [ ]
D) & &

PT: Na linguagem Delphi, quais símbolos ou palavras definem a declaração de um atributo?

**Explicação:** Atributos são declarados entre colchetes, ex.: `[Table('Customers')] type TCustomer = class ...`.

**Resposta: C**

---

## Questão 76

Anonymous methods copy the variables and parameters they use to the heap when created, and keep them alive as long as the specific instance remains.

A) True
B) False

PT: Métodos anônimos copiam para o heap as variáveis e parâmetros que utilizam, no momento em que são criados, e os mantêm vivos enquanto a instância específica existir.

**Explicação:** Variáveis capturadas (closures) são movidas para o heap para sobreviver além do escopo original da função onde foram declaradas, mantidas vivas enquanto a referência ao método anônimo existir.

```pascal
function MakeCounter: TFunc<Integer>;
var LCount: Integer;
begin
  LCount := 0;
  Result :=
    function: Integer
    begin
      Inc(LCount);
      Result := LCount; // LCount sobrevive no heap
    end;
end;
```

**Resposta: A**

---

## Questão 77

An Anonymous method can be passed as parameter to a procedure or function.

A) True
B) False

PT: Um método anônimo pode ser passado como parâmetro para um procedimento ou função.

**Explicação:** É o uso mais comum de métodos anônimos: parâmetros de tipo `reference to procedure/function` (callbacks, eventos, `TThread.Queue`, etc.).

**Resposta: A**

---

## Questão 78

Given attributes Table, Relationship, StoredProcedure applied to TCustomer (dois atributos na classe, um em cada método), is there anything wrong with the code?

A) Yes, multiple attributes can't be applied to the same symbol
B) Yes, procedures do not support attributes
C) No, there is nothing wrong with that code

PT: Dados os atributos Table, Relationship, StoredProcedure aplicados a TCustomer (dois atributos na classe, um em cada método), há algo de errado com o código?

**Explicação:** Vários atributos podem ser aplicados ao mesmo símbolo e a métodos individuais sem restrição.

**Resposta: C**

---

## Questão 79

What types of constraints are supported in generics?

A) Class
B) Constructor
C) Class Type
D) Record
E) All of the above

PT: Que tipos de restrições (constraints) são suportados em generics?

**Explicação:** Generics suportam constraints de classe (`class`), tipo de classe específico, `constructor` (exige construtor sem parâmetros) e `record` (tipos valor).

**Resposta: E**

---

## Questão 80

In order to use TArray, TDictionary, TEnumerable, TList or TObjectList, what unit needs to be included in your uses clause?

A) Generics
B) Generics.Collections
C) Collections
D) None of the above

PT: Para usar TArray, TDictionary, TEnumerable, TList ou TObjectList, qual unit precisa ser incluída na cláusula uses?

**Explicação:** Essas classes genéricas de coleção estão na unit `System.Generics.Collections`.

**Resposta: B**

---

## Questão 81

When you use a try..finally block in your code, it means that you do not handle the exceptions that might occur.

A) True
B) False

PT: Ao usar um bloco try..finally no código, isso significa que você não está tratando as exceções que possam ocorrer.

**Explicação:** `try..finally` garante limpeza de recursos (ex.: `Free`), mas não captura/trata a exceção — ela continua se propagando após o `finally`. Tratar de fato exige `try..except`.

**Resposta: A**

---

## Questão 82

The exception handling block starts and ends with what keywords?

A) finally ... end
B) try ... end
C) except ... end
D) None of the above

PT: O bloco de tratamento de exceção começa e termina com quais palavras-chave?

**Explicação:** O bloco que efetivamente trata (captura) a exceção começa em `except` e termina em `end`, dentro de uma estrutura `try..except..end`.

**Resposta: C**

---

## Questão 83

When you need to perform special handling for an exception inside an existing try..except block and still allow the exception to flow to the other blocks, what command should you invoke?

A) Raise
B) Exception
C) Abort
D) Exit
E) None of the above

PT: Quando você precisa fazer um tratamento especial para uma exceção dentro de um bloco try..except existente e mesmo assim permitir que a exceção continue fluindo para os outros blocos, qual comando deve ser invocado?

**Explicação:** `raise;` sem argumentos dentro de um bloco `except` relança a exceção corrente, permitindo tratamento local (log, etc.) e propagação para blocos externos.

```pascal
try
  DoWork;
except
  on E: Exception do
  begin
    LogError(E.Message);
    raise; // repropaga
  end;
end;
```

**Resposta: A**

---

## Questão 84

When an assertion fails in Delphi code, what kind of exception is raised?

A) EConditionFailed
B) EAssertionFailed
C) EFailed
D) None of the above

PT: Quando uma assertion falha no código Delphi, que tipo de exceção é levantada?

**Explicação:** `Assert(Condicao)` levanta `EAssertionFailed` quando a condição é falsa (e as assertions estão habilitadas, `{$ASSERTIONS ON}`).

**Resposta: B**

---

## Questão 85

In order to intercept an unexpected condition and raise an exception, rather than allow execution to continue under unanticipated conditions, what should you do?

A) Raise a silent exception
B) Control the program using if..else
C) Use assert to evaluate the condition
D) None of the above

PT: Para interceptar uma condição inesperada e levantar uma exceção, em vez de permitir que a execução continue sob condições não previstas, o que deve ser feito?

**Explicação:** `Assert` verifica invariantes/pré-condições e levanta exceção automaticamente se a condição falhar, evitando continuar a execução em estado inválido.

**Resposta: C**

---

## Questão 86

When working with a large number of records in the dataset, what DataSet method should the application call to prevent data-aware controls from updating every time the active record changes?

A) BlockUpdate
B) DisableControls
C) Disable
D) None of the above

PT: Ao trabalhar com um grande número de registros no dataset, qual método do DataSet a aplicação deve chamar para evitar que os controles data-aware sejam atualizados a cada mudança do registro ativo?

**Explicação:** `DisableControls`/`EnableControls` suspendem a atualização visual dos controles ligados ao dataset durante operações em massa (loop de navegação), melhorando performance.

```pascal
Query.DisableControls;
try
  while not Query.Eof do
    Query.Next;
finally
  Query.EnableControls;
end;
```

**Resposta: B**

---

## Questão 87

Which class is the base class for all field components?

A) TFields
B) TField
C) TBaseField
D) TStringField

PT: Qual é a classe base para todos os componentes de campo (field)?

**Explicação:** `TField` é a classe base abstrata da qual `TStringField`, `TIntegerField`, etc. derivam; `TFields` é a coleção que os agrupa.

**Resposta: B**

---

## Questão 88

Considering a DataSet, in which TDataSetState is the DataSet when the data can be viewed but not changed?

A) dsInactive
B) dsBrowse
C) dsInsert
D) None of the above

PT: Considerando um DataSet, em qual TDataSetState o DataSet está quando os dados podem ser visualizados mas não alterados?

**Explicação:** `dsBrowse` é o estado padrão de navegação/visualização; edição real só ocorre em `dsEdit`/`dsInsert`.

**Resposta: B**

---

## Questão 89

What happens if you set the DataSource.Enabled property to false?

A) All associated controls will be blank
B) All associated controls will be displayed, but not editable
C) All associated controls will be hidden
D) None of the above

PT: O que acontece se você definir a propriedade DataSource.Enabled como false?

**Explicação:** Com `Enabled := False`, o `TDataSource` para de propagar mudanças do dataset para os controles visuais, que ficam em branco até ser reabilitado.

**Resposta: A**

---

## Questão 90

What is the major difference between Locate and FindKey?

A) Locate doesn't require indexed columns to search through the DataSet, FindKey does
B) FindKey does not use the index, Locate does
C) There is no difference
D) None of the above

PT: Qual é a principal diferença entre Locate e FindKey?

**Explicação:** `Locate` pode buscar em qualquer coluna, indexada ou não (busca sequencial se necessário); `FindKey` depende de um índice ativo correspondente às colunas buscadas.

**Resposta: A**

---

## Questão 91

What would be the best way to protect data displayed in the data controls from unintentional modification?

A) Set the Visible property of the controls to False
B) Set the TDataSet Active property to false
C) Set the DataSource.AutoEdit property to False
D) None of the above

PT: Qual seria a melhor forma de proteger os dados exibidos nos controles de dados contra modificação não intencional?

**Explicação:** `AutoEdit := False` impede que o dataset entre em modo de edição automaticamente ao digitar num controle, mantendo os dados visíveis mas protegidos — as outras opções escondem ou desativam os dados, o que não é o objetivo.

**Resposta: C**

---

## Questão 92

If the cursor is at the first record of a 10-record dataset, then the EOF property will be true.

A) True
B) False

PT: Se o cursor estiver no primeiro registro de um dataset com 10 registros, a propriedade EOF será verdadeira.

**Explicação:** `Eof` só é `True` quando o cursor está além do último registro; no primeiro registro de um dataset com dados, `Eof` é `False`.

**Resposta: B**

---

## Questão 93

Which class is the base class for all dataset components that represent data in rows and columns?

A) TClientDataSet
B) TDataSet
C) TSQLDataSet
D) TDBDataSet
E) None of the above

PT: Qual é a classe base para todos os componentes de dataset que representam dados em linhas e colunas?

**Explicação:** `TDataSet` é a classe abstrata base de toda a arquitetura de acesso a dados do Delphi (dbGo, FireDAC, IBX, etc. derivam dela).

**Resposta: B**

---

## Questão 94

If a TDataSet has no persistent TFields, other than one or more TAggregateFields, TField descendants are created automatically when the TDataSet is activated.

A) True
B) False

PT: Se um TDataSet não possui TFields persistentes, exceto um ou mais TAggregateFields, os descendentes de TField são criados automaticamente quando o TDataSet é ativado.

**Explicação:** Sem campos persistentes definidos no Fields Editor, o Delphi cria automaticamente os `TField` correspondentes às colunas físicas ao ativar o dataset; `TAggregateField` (campo calculado de agregação) não conta como persistente para esse efeito.

**Resposta: A**

---

## Questão 95

Which object contains all field type information in a dataset and is available without opening the dataset?

A) TFieldDef
B) TFieldDefs
C) TArrayField
D) TADTField
E) None of the above

PT: Qual objeto contém todas as informações de tipo de campo em um dataset e está disponível sem abrir o dataset?

**Explicação:** `TFieldDefs` é a coleção de definições de campo (metadados) acessível via `FieldDefs.Update` mesmo com o dataset fechado; `TField` só existe com o dataset aberto.

**Resposta: B**

---

## Questão 96

What would be the value for a TStringField if the method Clear is invoked?

A) Empty String
B) NULL
C) String with one space
D) None of the above

PT: Qual seria o valor de um TStringField se o método Clear for invocado?

**Explicação:** `TField.Clear` define o campo como `Null`, não como string vazia — a distinção importa para comparações SQL (`IS NULL` vs `= ''`).

**Resposta: B**

---

## Questão 97

What is the difference between AppendRecord and InsertRecord?

A) Both add, populate, and post a new record. AppendRecord adds at the end of the dataset; InsertRecord adds at the current cursor position
B) Both add/populate/post. InsertRecord adds at the end; AppendRecord adds at the cursor
C) These methods do not exist in TDataSet
D) None of the above

PT: Qual é a diferença entre AppendRecord e InsertRecord?

**Explicação:** Ambos criam, preenchem com os valores passados e já dão `Post`; `AppendRecord` insere no fim, `InsertRecord` insere na posição atual do cursor.

**Resposta: A**

---

## Questão 98

If you need to move forward by 10 records in a DataSet, what is the most efficient approach?

A) Execute the method Next 10 times
B) MoveBy(10)
C) MoveNext(10)

PT: Se você precisa avançar 10 registros em um DataSet, qual é a abordagem mais eficiente?

**Explicação:** `MoveBy(10)` move diretamente N registros de uma vez (e retorna quantos moveu de fato), evitando o overhead de 10 chamadas individuais a `Next` (cada uma dispara eventos como `AfterScroll`).

**Resposta: B**

---

## Questão 99

If you need to pass string data of any code page without doing any code page conversions, what type should you use?

A) AnsiString
B) UnicodeString
C) WideString
D) RawByteString
E) None of the above

PT: Se você precisa passar dados de string de qualquer code page sem fazer conversões de code page, que tipo deve ser usado?

**Explicação:** `RawByteString` (na prática `AnsiString` com code page `$FFFF`) transporta bytes crus sem forçar conversão implícita de code page — é o tipo pensado para parâmetros que devem aceitar qualquer AnsiString sem recodificação.

**Resposta: D**

---

## Questão 100

How do you raise an exception without displaying a message box?

A) Raise an EAbort exception
B) Execute the command Abort
C) Execute the command Break
D) Execute the command raise

PT: Como levantar uma exceção sem exibir uma caixa de mensagem?

**Explicação:** `Abort` internamente levanta `EAbort`; o tratador de exceções padrão da VCL trata `EAbort` de forma silenciosa (sem exibir mensagem), diferente de outras exceções.

**Resposta: A, B**

---

## Questão 101

Which of the following is not an exception declared in the runtime library (RTL)?

A) ERangeError
B) EDivByZero
C) EIntegerError
D) EIntOverflow
E) EIntError

PT: Qual das opções a seguir não é uma exceção declarada na runtime library (RTL)?

**Explicação:** `EIntegerError` não existe na RTL do Delphi (as classes reais de erro de inteiro são `EIntError` e suas descendentes `EDivByZero`, `EIntOverflow`, `ERangeError`).

**Resposta: C**

---

## Questão 102

Which statement is true about an interface declaration?

A) Fields are allowed in interfaces
B) All members of an interface are public
C) Methods can be declared as virtual, dynamic, abstract, or override
D) None of the above

PT: Qual afirmação é verdadeira sobre uma declaração de interface?

**Explicação:** Interfaces não têm campos nem seções de visibilidade — todo membro declarado é implicitamente público; `virtual`/`override`/`abstract` são conceitos de classes, não de interfaces.

**Resposta: B**

---

## Questão 103

A Delphi Package is a DLL with some specific initialization code.

A) True
B) False

PT: Um Package do Delphi é uma DLL com algum código de inicialização específico.

**Explicação:** Um `.bpl` é fisicamente uma DLL do Windows, mas com código adicional de inicialização/finalização de RTTI e registro de classes exigido pela runtime do Delphi.

**Resposta: A**

---

## Questão 104

What procedure associates the name of an external file with a file variable?

A) Open
B) Reset
C) AssignFile
D) Rewrite

PT: Qual procedimento associa o nome de um arquivo externo a uma variável de arquivo?

**Explicação:** `AssignFile(F, 'caminho.txt')` vincula a variável de arquivo ao caminho físico; só depois disso `Reset`/`Rewrite` podem realmente abrir o arquivo.

**Resposta: C**

---

## Questão 105

In Delphi, you have to remember to destroy objects you have created. Which of the following is FALSE?

A) You do not have to check if an object is nil before calling Free, as the method will do the checking for you
B) Calling Free won't set the object to nil: set it manually or call FreeAndNil
C) If you call Free twice in a row, you get an Access Violation
D) Since Free calls Destroy, you make your code faster by calling Destroy directly
E) To ensure Free is called, you should place it in a finally block if possible
F) You can use the default memory manager to check for memory leaks

PT: No Delphi, você precisa lembrar de destruir os objetos que criou. Qual das afirmações a seguir é FALSA?

**Explicação:** `Free` já verifica `nil` antes de chamar `Destroy`, então chamar `Destroy` diretamente não traz ganho de performance — só remove a checagem de segurança contra `nil` (podendo causar AV). Por isso a afirmação D é a falsa.

```pascal
LObj.Free; // seguro mesmo se LObj for nil
```

**Resposta: D**

---

## Questão 106

In Delphi, methods can have...

A) Default values for parameters
B) Overloading
C) Support for inline code
D) A virtual definition
E) All of the above

PT: No Delphi, métodos podem ter...

**Explicação:** Métodos podem ter parâmetros com valor padrão, sobrecarga (`overload`), expansão `inline` e serem `virtual` — todas as opções são válidas.

**Resposta: E**

---

## Questão 107

Which of the following is not a valid calling convention for 32-bit Delphi routines?

A) register
B) dynamic
C) stdcall
D) cdecl

PT: Qual das opções não é uma convenção de chamada (calling convention) válida para rotinas Delphi de 32 bits?

**Explicação:** `dynamic` é uma diretiva de despacho de método (como `virtual`), não uma convenção de chamada; convenções válidas incluem `register` (padrão), `stdcall`, `cdecl`, `pascal`, `safecall`.

**Resposta: B**

---

## Questão 108

Which directive must be used for imported external routines written in C that have a variable number of arguments?

A) cdecl; register;
B) cdecl; varargs;
C) cdecl; variant;
D) fastcall; varargs;

PT: Qual diretiva deve ser usada para rotinas externas importadas escritas em C que têm um número variável de argumentos?

**Explicação:** Funções C com número variável de argumentos (`...`) exigem a convenção `cdecl` (quem chama limpa a stack) combinada com a diretiva `varargs`.

```pascal
function printf(Format: PAnsiChar): Integer cdecl varargs; external 'msvcrt.dll';
```

**Resposta: B**

---

## Questão 109

What is the underlying type of the TDateTime type?

A) Double
B) TObject
C) String
D) Integer

PT: Qual é o tipo subjacente do tipo TDateTime?

**Explicação:** `TDateTime` é um `Double` onde a parte inteira representa o dia (desde 30/12/1899) e a fração representa a hora do dia.

**Resposta: A**

---

## Questão 110

What method is used to create a new directory, including the creation of parent directories as needed?

A) CreateDirectories
B) ForceDirectories
C) CreateDir
D) ExtractDir

PT: Qual método cria um novo diretório, incluindo diretórios pai conforme necessário?

**Explicação:** `ForceDirectories` cria toda a cadeia de pastas necessárias; `CreateDir` falha se a pasta pai não existir.

**Resposta: B**

---

## Questão 111

Delphi Package can contain components, non-visual classes, but not forms.

A) True
B) False

PT: Um Package Delphi pode conter componentes, classes não visuais, mas não formulários.

**Explicação:** Packages podem, sim, conter forms (inclusive forms compartilhados entre módulos de uma aplicação) — a afirmação é falsa.

**Resposta: B**

---

## Questão 112

The IUnknown interface maps to the IInterface interface:

A) True
B) False

PT: A interface IUnknown corresponde à interface IInterface.

**Explicação:** No Delphi, `IUnknown` é apenas um alias/mapeamento para `IInterface`, mantido por compatibilidade com nomenclatura COM.

**Resposta: A**

---

## Questão 113

In which memory area are local variables and procedure parameters stored?

A) Stack
B) Heap
C) Random access area

PT: Em qual área de memória variáveis locais e parâmetros de procedimento são armazenados?

**Explicação:** Variáveis locais e parâmetros (exceto o conteúdo de objetos/strings/arrays dinâmicos, que fica no heap) residem na stack do thread, sendo desalocados automaticamente ao sair da rotina.

**Resposta: A**

---

## Questão 114

Abort automatically raises an EAbort exception, which breaks out of the current operation without displaying an error message.

A) True
B) False

PT: Abort dispara automaticamente uma exceção EAbort, que interrompe a operação atual sem exibir mensagem de erro.

**Explicação:** O tratador padrão de exceções da VCL reconhece `EAbort` e a ignora silenciosamente (sem popup), tornando `Abort` a forma idiomática de cancelar uma operação sem alarmar o usuário.

**Resposta: A**

---
