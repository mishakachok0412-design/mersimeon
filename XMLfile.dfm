object Form1: TForm1
  Left = 0
  Top = 0
  Caption = #1057#1095#1080#1090#1099#1074#1072#1090#1077#1083#1100' XML'
  ClientHeight = 822
  ClientWidth = 1091
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poDesigned
  TextHeight = 15
  object TreeView1: TTreeView
    Left = 32
    Top = 64
    Width = 289
    Height = 681
    Indent = 19
    TabOrder = 0
    OnClick = TreeView1Click
  end
  object Открыть: TButton
    Left = 32
    Top = 16
    Width = 75
    Height = 25
    Caption = #1054#1090#1082#1088#1099#1090#1100
    TabOrder = 1
    OnClick = ОткрытьClick
  end
  object Memo1: TMemo
    Left = 368
    Top = 64
    Width = 673
    Height = 681
    Lines.Strings = (
      '')
    TabOrder = 2
    OnChange = Memo1Change
  end
  object OpenDialog1: TOpenDialog
    Left = 136
    Top = 16
  end
  object XMLDocument1: TXMLDocument
    Left = 248
    Top = 16
  end
end
