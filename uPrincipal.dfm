object frmPrincipal: TfrmPrincipal
  Left = 0
  Top = 0
  Caption = 'Simulador de Prova - Delphi'
  ClientHeight = 622
  ClientWidth = 875
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poMainFormCenter
  OnCreate = FormCreate
  TextHeight = 15
  object pnlHeader: TPanel
    Left = 0
    Top = 0
    Width = 875
    Height = 40
    Align = alTop
    ParentBackground = False
    TabOrder = 0
    DesignSize = (
      875
      40)
    object lblProgresso: TLabel
      Left = 8
      Top = 11
      Width = 82
      Height = 15
      Caption = 'Quest'#227'o 1 / 114'
    end
    object lblPlacar: TLabel
      Left = 725
      Top = 11
      Width = 96
      Height = 15
      Anchors = [akTop, akRight]
      Caption = 'Acertos: 0  Erros: 0'
      ExplicitLeft = 750
    end
  end
  object mmEnunciado: TMemo
    Left = 0
    Top = 40
    Width = 875
    Height = 121
    Align = alTop
    Color = clWhite
    ReadOnly = True
    ScrollBars = ssVertical
    TabOrder = 1
  end
  object pnlRodape: TPanel
    Left = 0
    Top = 547
    Width = 875
    Height = 75
    Align = alBottom
    ParentBackground = False
    TabOrder = 2
    ExplicitTop = 461
    DesignSize = (
      875
      75)
    object lblResultado: TLabel
      Left = 1
      Top = 1
      Width = 873
      Height = 21
      Align = alTop
      Alignment = taCenter
      Anchors = [akTop, akRight]
      Caption = 'lblResultado'
      Color = clWindow
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Visible = False
      ExplicitWidth = 96
    end
    object btnAnterior: TButton
      Left = 8
      Top = 40
      Width = 90
      Height = 25
      Caption = 'Anterior'
      TabOrder = 0
      OnClick = btnAnteriorClick
    end
    object btnResponder: TButton
      Left = 392
      Top = 40
      Width = 93
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Responder'
      TabOrder = 1
      OnClick = btnResponderClick
    end
    object btnProxima: TButton
      Left = 748
      Top = 40
      Width = 108
      Height = 25
      Anchors = [akTop, akRight, akBottom]
      Caption = 'Pr'#243'xima'
      TabOrder = 2
      OnClick = btnProximaClick
    end
  end
  object mmExplicacao: TMemo
    Left = 0
    Top = 344
    Width = 875
    Height = 203
    Align = alBottom
    Color = clWhite
    ReadOnly = True
    ScrollBars = ssVertical
    TabOrder = 3
    Visible = False
  end
  object sbOpcoes: TScrollBox
    Left = 0
    Top = 161
    Width = 875
    Height = 183
    Align = alClient
    Color = clBtnFace
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentColor = False
    ParentFont = False
    TabOrder = 4
    ExplicitHeight = 166
  end
end
