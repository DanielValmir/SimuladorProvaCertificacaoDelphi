unit uProvaParser;

interface

uses
  System.SysUtils, System.Generics.Collections, FireDAC.Comp.Client, FireDAC.Stan.Def,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Phys.SQLite, FireDAC.Phys.SQLiteDef,
  FireDAC.Phys.SQLiteWrapper.Stat, FireDAC.UI.Intf, FireDAC.VCLUI.Wait,
  FireDAC.Stan.Intf, FireDAC.Comp.UI;

type
  TQuestao = record
    Numero: Integer;
    Enunciado: string;
    TextoOpcoes: TArray<string>;
    Letras: TArray<Char>;
    Corretas: TArray<Char>;
    Explicacao: string;
    Multipla: Boolean;
  end;

/// <summary>Lê o banco SQLite de questões e devolve o array estruturado.</summary>
function CarregarQuestoes(const pArquivo: string): TArray<TQuestao>;

implementation

/// <summary>Normaliza quebras de linha (LF ou CRLF) para sLineBreak, evitando que TMemo perca linhas/indentação com LF isolado.</summary>
function NormalizarQuebrasLinha(const pTexto: string): string;
begin
  Result := StringReplace(pTexto, sLineBreak, #10, [rfReplaceAll]);
  Result := StringReplace(Result, #10, sLineBreak, [rfReplaceAll]);
end;

/// <summary>Abre uma conexão FireDAC somente-leitura para o arquivo SQLite informado.</summary>
function AbrirConexao(const pArquivo: string): TFDConnection;
begin
  Result := TFDConnection.Create(nil);
  Result.DriverName := 'SQLite';
  Result.Params.Database := pArquivo;
  Result.Params.Add('OpenMode=ReadOnly');
  Result.Connected := True;
end;

function CarregarQuestoes(const pArquivo: string): TArray<TQuestao>;
var
  lConexao: TFDConnection;
  lQuestoes: TFDQuery;
  lOpcoes: TFDQuery;
  lMapaIndices: TDictionary<Integer, Integer>;
  lResultado: TArray<TQuestao>;
  lIndice: Integer;
  lNumero: Integer;
  lLetra: Char;
begin
  lConexao := AbrirConexao(pArquivo);
  try
    lQuestoes := TFDQuery.Create(nil);
    lOpcoes := TFDQuery.Create(nil);
    lMapaIndices := TDictionary<Integer, Integer>.Create;
    try
      lQuestoes.Connection := lConexao;
      lQuestoes.Open('SELECT numero, enunciado, pt, explicacao, codigo FROM questoes ORDER BY numero');

      lIndice := 0;
      while not lQuestoes.Eof do
      begin
        SetLength(lResultado, lIndice + 1);
        lResultado[lIndice].Numero := lQuestoes.FieldByName('numero').AsInteger;
        lResultado[lIndice].Enunciado := '[EN] ' + NormalizarQuebrasLinha(lQuestoes.FieldByName('enunciado').AsString);

        if not lQuestoes.FieldByName('pt').IsNull then
          lResultado[lIndice].Enunciado := lResultado[lIndice].Enunciado + sLineBreak + sLineBreak + '[BR] ' + NormalizarQuebrasLinha(lQuestoes.FieldByName('pt').AsString);

        lResultado[lIndice].Explicacao := NormalizarQuebrasLinha(lQuestoes.FieldByName('explicacao').AsString);

        if not lQuestoes.FieldByName('codigo').IsNull then
          lResultado[lIndice].Explicacao := lResultado[lIndice].Explicacao + sLineBreak + sLineBreak + NormalizarQuebrasLinha(lQuestoes.FieldByName('codigo').AsString);

        lMapaIndices.Add(lResultado[lIndice].Numero, lIndice);
        Inc(lIndice);
        lQuestoes.Next;
      end;

      lOpcoes.Connection := lConexao;
      lOpcoes.Open('SELECT questao_id, letra, texto, correta FROM opcoes ORDER BY questao_id, letra');
      while not lOpcoes.Eof do
      begin
        lNumero := lOpcoes.FieldByName('questao_id').AsInteger;
        lIndice := lMapaIndices[lNumero];
        lLetra := lOpcoes.FieldByName('letra').AsString[1];

        SetLength(lResultado[lIndice].Letras, Length(lResultado[lIndice].Letras) + 1);
        lResultado[lIndice].Letras[High(lResultado[lIndice].Letras)] := lLetra;
        SetLength(lResultado[lIndice].TextoOpcoes, Length(lResultado[lIndice].TextoOpcoes) + 1);
        lResultado[lIndice].TextoOpcoes[High(lResultado[lIndice].TextoOpcoes)] := lOpcoes.FieldByName('texto').AsString;

        if lOpcoes.FieldByName('correta').AsInteger = 1 then
        begin
          SetLength(lResultado[lIndice].Corretas, Length(lResultado[lIndice].Corretas) + 1);
          lResultado[lIndice].Corretas[High(lResultado[lIndice].Corretas)] := lLetra;
        end;

        lOpcoes.Next;
      end;

      for lIndice := 0 to High(lResultado) do
        lResultado[lIndice].Multipla := Length(lResultado[lIndice].Corretas) > 1;

      Result := lResultado;
    finally
      lMapaIndices.Free;
      lOpcoes.Free;
      lQuestoes.Free;
    end;
  finally
    lConexao.Free;
  end;
end;

{$IFDEF DEBUG}
procedure AutoCheck;
var
  lQuestoes: TArray<TQuestao>;
  lTemMultipla: Boolean;
  lCaminhoDB: string;
begin
  lCaminhoDB := ExtractFilePath(ParamStr(0)) + '\perguntas.db';
//  lQuestoes := CarregarQuestoes('D:\DelphiProva\Exemplos\perguntas.db');
  lQuestoes := CarregarQuestoes(lCaminhoDB);
  Assert(Length(lQuestoes) = 114, 'Esperado 114 questões, obtido ' + Length(lQuestoes).ToString);
  Assert(Length(lQuestoes[0].Letras) = 2, 'Questão 1 deveria ter 2 opções');
  Assert(lQuestoes[0].Corretas[0] = 'A', 'Questão 1 deveria ter resposta A');
  Assert(not lQuestoes[0].Multipla, 'Questão 1 não deveria ser múltipla');

  lTemMultipla := False;
  for var lQuestao in lQuestoes do
  begin
    if lQuestao.Multipla then
    begin
      lTemMultipla := True;
      Assert(Length(lQuestao.Corretas) >= 2, 'Questão múltipla deveria ter 2+ corretas');
    end;
  end;
  Assert(lTemMultipla, 'Deveria existir ao menos uma questão de resposta múltipla');
end;

initialization
  AutoCheck;
{$ENDIF}

end.
