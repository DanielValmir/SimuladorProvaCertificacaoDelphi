# Simulador de Prova de Certificação Delphi

Aplicação VCL em Delphi para simular provas de certificação, carregando
perguntas de um banco local (`perguntas.db`) e exibindo-as em uma interface
de quiz.

Colocar o perguntas.db na pasta do exe.

## Estrutura

- `ProvaDelphi.dpr` — projeto principal
- `uPrincipal.pas` / `uPrincipal.dfm` — formulário principal
- `uProvaParser.pas` — parser das perguntas
- `perguntas.db` / `perguntas.md` — base de perguntas
