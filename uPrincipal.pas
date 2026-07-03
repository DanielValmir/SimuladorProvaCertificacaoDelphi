unit uPrincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.ExtCtrls, uProvaParser;

type
  TfrmPrincipal = class(TForm)
    pnlHeader: TPanel;
    lblProgresso: TLabel;
    lblPlacar: TLabel;
    mmEnunciado: TMemo;
    pnlRodape: TPanel;
    lblResultado: TLabel;
    btnAnterior: TButton;
    btnResponder: TButton;
    btnProxima: TButton;
    mmExplicacao: TMemo;
    sbOpcoes: TScrollBox;
    procedure FormCreate(Sender: TObject);
    procedure btnAnteriorClick(Sender: TObject);
    procedure btnResponderClick(Sender: TObject);
    procedure btnProximaClick(Sender: TObject);
  strict private
    FQuestoes: TArray<TQuestao>;
    FIndice: Integer;
    FAcertos: Integer;
    FErros: Integer;
    FRespondidas: TArray<Boolean>;
    /// <summary>Localiza o banco perguntas.db seguindo a ordem de candidatos; pede via diálogo se nenhum existir.</summary>
    function LocalizarArquivoQuestoes: string;
    /// <summary>Exibe a questão de índice pIndice: enunciado, opções dinâmicas e estado dos botões.</summary>
    procedure MostrarQuestao(pIndice: Integer);
    /// <summary>Libera os controles de opção (radio/checkbox) criados para a questão anterior.</summary>
    procedure LimparOpcoes;
    /// <summary>Atualiza o rótulo de placar com a contagem atual de acertos e erros.</summary>
    procedure AtualizarPlacar;
    /// <summary>Devolve o conjunto de letras marcadas pelo usuário em sbOpcoes.</summary>
    function ObterLetrasMarcadas: TArray<Char>;
  public
    { Public declarations }
  end;

var
  frmPrincipal: TfrmPrincipal;

implementation

{$R *.dfm}

type
  TConjuntoLetras = set of AnsiChar;

/// <summary>Converte um array de letras em um set para comparação por igualdade.</summary>
function LetrasParaConjunto(const pLetras: TArray<Char>): TConjuntoLetras;
begin
  Result := [];
  for var lLetra in pLetras do
    Include(Result, AnsiChar(lLetra));
end;

/// <summary>Converte um array de letras em texto "A, C" para exibição.</summary>
function LetrasParaTexto(const pLetras: TArray<Char>): string;
begin
  Result := '';
  for var lLetra in pLetras do
  begin
    if Result <> '' then
      Result := Result + ', ';
    Result := Result + lLetra;
  end;
end;

procedure TfrmPrincipal.FormCreate(Sender: TObject);
var
  lArquivo: string;
begin
  lArquivo := LocalizarArquivoQuestoes;
  if lArquivo = '' then
    Exit;
  FQuestoes := CarregarQuestoes(lArquivo);
  SetLength(FRespondidas, Length(FQuestoes));
  FIndice := 0;
  FAcertos := 0;
  FErros := 0;
  MostrarQuestao(0);
end;

function TfrmPrincipal.LocalizarArquivoQuestoes: string;
var
  lCandidatos: TArray<string>;
  lOpenDialog: TOpenDialog;
begin
  lCandidatos := [
    ExtractFilePath(ParamStr(0)) + 'perguntas.db',
    'D:\DelphiProva\Exemplos\perguntas.db'];

  Result := '';
  for var lCandidato in lCandidatos do
  begin
    if (Result = '') and FileExists(lCandidato) then
      Result := lCandidato;
  end;

  if Result = '' then
  begin
    lOpenDialog := TOpenDialog.Create(Self);
    try
      lOpenDialog.Filter := 'SQLite (*.db)|*.db|Todos os arquivos (*.*)|*.*';
      if lOpenDialog.Execute then
        Result := lOpenDialog.FileName;
    finally
      lOpenDialog.Free;
    end;
  end;
end;

procedure TfrmPrincipal.LimparOpcoes;
begin
  while sbOpcoes.ControlCount > 0 do
    sbOpcoes.Controls[0].Free;
end;

procedure TfrmPrincipal.MostrarQuestao(pIndice: Integer);
var
  lQuestao: TQuestao;
  lControleOpcao: TControl;
begin
  FIndice := pIndice;
  lQuestao := FQuestoes[FIndice];

  lblProgresso.Caption := Format('Questão %d / %d', [FIndice + 1, Length(FQuestoes)]);
  mmEnunciado.Text := lQuestao.Enunciado;

  LimparOpcoes;
  for var i := 0 to High(lQuestao.TextoOpcoes) do
  begin
    if lQuestao.Multipla then
    begin
      var lCheckBox := TCheckBox.Create(Self);
      lCheckBox.Caption := lQuestao.Letras[i] + ') ' + lQuestao.TextoOpcoes[i];
      lControleOpcao := lCheckBox;
    end
    else
    begin
      var lRadioButton := TRadioButton.Create(Self);
      lRadioButton.Caption := lQuestao.Letras[i] + ') ' + lQuestao.TextoOpcoes[i];
      lControleOpcao := lRadioButton;
    end;
    lControleOpcao.Parent := sbOpcoes;
    lControleOpcao.Left := 8;
    lControleOpcao.Top := 8 + i * 24;
    lControleOpcao.Width := sbOpcoes.ClientWidth - 24;
    lControleOpcao.Tag := Ord(lQuestao.Letras[i]);
  end;

  lblResultado.Visible := False;
  mmExplicacao.Visible := False;
  btnAnterior.Enabled := FIndice > 0;
  btnProxima.Enabled := FIndice < High(FQuestoes);
  AtualizarPlacar;
end;

procedure TfrmPrincipal.AtualizarPlacar;
begin
  lblPlacar.Caption := Format('Acertos: %d  Erros: %d', [FAcertos, FErros]);
end;

function TfrmPrincipal.ObterLetrasMarcadas: TArray<Char>;
var
  lMarcadas: TArray<Char>;
  lMarcado: Boolean;
begin
  SetLength(lMarcadas, 0);
  for var i := 0 to sbOpcoes.ControlCount - 1 do
  begin
    lMarcado := False;
    if sbOpcoes.Controls[i] is TRadioButton then
      lMarcado := TRadioButton(sbOpcoes.Controls[i]).Checked
    else if sbOpcoes.Controls[i] is TCheckBox then
      lMarcado := TCheckBox(sbOpcoes.Controls[i]).Checked;
    if lMarcado then
    begin
      SetLength(lMarcadas, Length(lMarcadas) + 1);
      lMarcadas[High(lMarcadas)] := Char(sbOpcoes.Controls[i].Tag);
    end;
  end;
  Result := lMarcadas;
end;

procedure TfrmPrincipal.btnResponderClick(Sender: TObject);
var
  lQuestao: TQuestao;
  lAcertou: Boolean;
begin
  lQuestao := FQuestoes[FIndice];
  lAcertou := LetrasParaConjunto(ObterLetrasMarcadas) = LetrasParaConjunto(lQuestao.Corretas);

  if lAcertou then
  begin
    lblResultado.Caption := 'Correto!';
    lblResultado.Font.Color := clGreen;
  end
  else
  begin
    lblResultado.Caption := 'Errado — resposta certa: ' + LetrasParaTexto(lQuestao.Corretas);
    lblResultado.Font.Color := clRed;
  end;
  lblResultado.Visible := True;
  mmExplicacao.Text := lQuestao.Explicacao;
  mmExplicacao.Visible := True;

  if not FRespondidas[FIndice] then
  begin
    FRespondidas[FIndice] := True;
    if lAcertou then
      Inc(FAcertos)
    else
      Inc(FErros);
    AtualizarPlacar;
  end;
end;

procedure TfrmPrincipal.btnAnteriorClick(Sender: TObject);
begin
  if FIndice > 0 then
    MostrarQuestao(FIndice - 1);
end;

procedure TfrmPrincipal.btnProximaClick(Sender: TObject);
begin
  if FIndice < High(FQuestoes) then
    MostrarQuestao(FIndice + 1);
end;

end.
