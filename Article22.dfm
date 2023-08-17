object fArticle22: TfArticle22
  Left = 296
  Top = 193
  BorderStyle = bsDialog
  Caption = #1056#1072#1089#1095#1077#1090' '#1087#1088#1077#1076#1077#1083#1086#1074' '#1069#1055#1055#1052' '#1087#1086' '#1089#1090#1072#1090#1100#1077' 22'
  ClientHeight = 237
  ClientWidth = 590
  Color = 14155735
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -16
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 20
  object BitBtn2: TBitBtn
    Left = 250
    Top = 200
    Width = 90
    Height = 30
    Caption = '&'#1042#1099#1093#1086#1076
    TabOrder = 0
    Kind = bkClose
  end
  object gbArticle22: TGroupBox
    Left = 0
    Top = 0
    Width = 590
    Height = 193
    Align = alTop
    TabOrder = 1
    object Label1: TLabel
      Left = 32
      Top = 32
      Width = 46
      Height = 20
      Caption = 'Gmax:'
      ParentShowHint = False
      ShowHint = False
    end
    object Label2: TLabel
      Left = 32
      Top = 72
      Width = 123
      Height = 20
      Caption = #1042#1085#1077#1086#1089#1077#1074#1086#1081' '#1091#1075#1086#1083':'
    end
    object Label3: TLabel
      Left = 32
      Top = 104
      Width = 226
      Height = 40
      Caption = #1042#1072#1088#1080#1072#1085#1090' '#1088#1072#1089#1095#1077#1090#1072' '#1076#1080#1072#1075#1088#1072#1084#1084#1099' '#1085#1072#1087#1088#1072#1074#1083#1077#1085#1085#1086#1089#1090#1080' '#1072#1085#1090#1077#1085#1085#1099':'
      WordWrap = True
    end
    object Label4: TLabel
      Left = 32
      Top = 152
      Width = 160
      Height = 20
      Caption = #1042#1085#1077#1086#1089#1077#1074#1086#1077' '#1091#1089#1080#1083#1077#1085#1080#1077':'
    end
    object etArticle22Gmax: TEdit
      Left = 272
      Top = 24
      Width = 169
      Height = 28
      Hint = #1052#1072#1082#1089#1080#1084#1072#1083#1100#1085#1086#1077' '#1091#1089#1080#1083#1077#1085#1080#1077' '#1072#1085#1090#1077#1085#1085#1099
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      Text = '0'
    end
    object etArticle22Phi: TEdit
      Left = 272
      Top = 66
      Width = 169
      Height = 28
      TabOrder = 1
      Text = '0'
    end
    object etArticle22Gain: TEdit
      Left = 272
      Top = 152
      Width = 169
      Height = 28
      TabOrder = 2
      Text = '0'
    end
    object BitBtn1: TBitBtn
      Left = 456
      Top = 152
      Width = 107
      Height = 25
      Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
      TabOrder = 3
      OnClick = BitBtn1Click
    end
    object cbArticle22Pattern: TComboBox
      Left = 272
      Top = 109
      Width = 169
      Height = 28
      Style = csDropDownList
      ItemHeight = 20
      ItemIndex = 0
      TabOrder = 4
      Text = #1055#1086' '#1089#1090#1072#1090#1100#1077' 22'
      Items.Strings = (
        #1055#1086' '#1089#1090#1072#1090#1100#1077' 22')
    end
  end
end
