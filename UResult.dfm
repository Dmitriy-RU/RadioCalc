object FResultForm: TFResultForm
  Left = 317
  Top = 203
  Width = 420
  Height = 443
  HelpContext = 1
  Caption = 'Result'
  Color = 14155735
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -16
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  Menu = MainMenu1
  OldCreateOrder = False
  OnCreate = FormCreate
  OnResize = FormResize
  PixelsPerInch = 96
  TextHeight = 20
  object StringGrid1: TStringGrid
    Left = 16
    Top = 8
    Width = 377
    Height = 305
    ColCount = 2
    RowCount = 2
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goColSizing]
    TabOrder = 0
    ColWidths = (
      64
      67)
  end
  object BtSave: TButton
    Left = 288
    Top = 328
    Width = 105
    Height = 41
    Caption = #1057#1086#1093#1088#1072#1085#1080#1090#1100' '#1074' MS Excel'
    TabOrder = 1
    WordWrap = True
    OnClick = BtSaveClick
  end
  object BitBtn1: TBitBtn
    Left = 16
    Top = 328
    Width = 57
    Height = 41
    TabOrder = 2
    Kind = bkOK
  end
  object Button1: TButton
    Left = 80
    Top = 328
    Width = 97
    Height = 41
    HelpContext = 1
    Caption = #1055#1086#1082#1072#1079#1072#1090#1100' '#1084#1077#1090#1086#1076#1080#1082#1091
    TabOrder = 3
    WordWrap = True
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 184
    Top = 328
    Width = 97
    Height = 41
    Caption = #1055#1086#1082#1072#1079#1072#1090#1100'  '#1092#1086#1088#1084#1091#1083#1091
    TabOrder = 4
    WordWrap = True
    OnClick = Button2Click
  end
  object MainMenu1: TMainMenu
    Left = 8
    Top = 288
    object File1: TMenuItem
      Caption = 'File'
      object SaveAsExel1: TMenuItem
        Caption = 'Save As Exel'
        ShortCut = 16467
        OnClick = BtSaveClick
      end
      object Done1: TMenuItem
        Caption = 'Done'
        OnClick = SaveAsExel1Click
      end
    end
    object Help1: TMenuItem
      Caption = 'Help'
      object N1: TMenuItem
        Caption = #1055#1086#1082#1072#1079#1072#1090#1100' '#1084#1077#1090#1086#1076#1080#1082#1091
        OnClick = Button1Click
      end
      object N2: TMenuItem
        Caption = #1055#1086#1082#1072#1079#1072#1090#1100' '#1092#1086#1088#1084#1091#1083#1091
        OnClick = Button2Click
      end
      object N3: TMenuItem
        Caption = #1057#1087#1088#1072#1074#1082#1072
        OnClick = N3Click
      end
    end
  end
end
