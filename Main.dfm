object fMain: TfMain
  Left = 267
  Top = 144
  BorderStyle = bsSingle
  Caption = #1042#1089#1087#1086#1084#1086#1075#1072#1090#1077#1083#1100#1085#1099#1077' '#1074#1099#1095#1080#1089#1083#1077#1085#1080#1103' '#1080' '#1088#1072#1089#1095#1077#1090#1099
  ClientHeight = 382
  ClientWidth = 502
  Color = 14155735
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 56
    Top = 48
    Width = 352
    Height = 24
    Caption = #1056#1072#1089#1095#1077#1090' '#1093#1072#1088#1072#1082#1090#1077#1088#1080#1089#1090#1080#1082' '#1079#1077#1084#1085#1086#1081' '#1089#1090#1072#1085#1094#1080#1080
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -21
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object Label2: TLabel
    Left = 56
    Top = 224
    Width = 261
    Height = 24
    Caption = #1056#1072#1089#1095#1077#1090' '#1093#1072#1088#1072#1082#1090#1077#1088#1080#1089#1090#1080#1082' '#1069#1055#1055#1052
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -21
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object Label3: TLabel
    Left = 56
    Top = 152
    Width = 270
    Height = 24
    Caption = #1056#1072#1089#1095#1077#1090' '#1093#1072#1088#1072#1082#1090#1077#1088#1080#1089#1090#1080#1082' '#1072#1085#1090#1077#1085#1085
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -21
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object Bevel1: TBevel
    Left = 24
    Top = 8
    Width = 457
    Height = 41
    Shape = bsFrame
  end
  object Bevel2: TBevel
    Left = 24
    Top = 72
    Width = 457
    Height = 73
    Shape = bsFrame
  end
  object Bevel3: TBevel
    Left = 24
    Top = 176
    Width = 457
    Height = 41
    Shape = bsFrame
  end
  object Bevel4: TBevel
    Left = 24
    Top = 248
    Width = 457
    Height = 105
    Shape = bsFrame
  end
  object btnOffAxisGain: TBitBtn
    Left = 32
    Top = 184
    Width = 441
    Height = 25
    Caption = #1056#1072#1089#1095#1077#1090' '#1074#1085#1077#1086#1089#1077#1074#1086#1075#1086' '#1091#1089#1080#1083#1077#1085#1080#1103
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    OnClick = btnOffAxisGainClick
  end
  object btnArt22: TBitBtn
    Left = 32
    Top = 288
    Width = 441
    Height = 25
    Caption = #1056#1072#1089#1095#1077#1090' '#1087#1088#1077#1076#1077#1083#1086#1074' '#1069#1055#1055#1052' '#1087#1086' '#1089#1090#1072#1090#1100#1077' 22'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 5
    OnClick = btnArt22Click
  end
  object btnAzimuthElevAngle: TBitBtn
    Left = 32
    Top = 80
    Width = 441
    Height = 25
    Caption = #1056#1072#1089#1095#1077#1090' '#1072#1079#1080#1084#1091#1090#1072' '#1080' '#1091#1075#1083#1072' '#1084#1077#1089#1090#1072
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    OnClick = btnAzimuthElevAngleClick
  end
  object btnCalculator: TBitBtn
    Left = 32
    Top = 16
    Width = 441
    Height = 25
    Caption = #1042#1089#1087#1086#1084#1086#1075#1072#1090#1077#1083#1100#1085#1099#1077' '#1088#1072#1089#1095#1077#1090#1099
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    OnClick = btnCalculatorClick
  end
  object btnArcOfVisiblity: TBitBtn
    Left = 32
    Top = 112
    Width = 441
    Height = 25
    Caption = #1056#1072#1089#1095#1077#1090' '#1076#1091#1075#1080' '#1074#1080#1076#1080#1084#1086#1089#1090#1080' '#1043#1057#1054
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    OnClick = btnArcOfVisiblityClick
  end
  object btnArticle21: TBitBtn
    Left = 32
    Top = 256
    Width = 441
    Height = 25
    Caption = #1056#1072#1089#1095#1077#1090' '#1087#1088#1077#1076#1077#1083#1086#1074' '#1069#1055#1055#1052' '#1087#1086' '#1089#1090#1072#1090#1100#1077' 21'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 4
    OnClick = btnArticle21Click
  end
  object BitBtn1: TBitBtn
    Left = 32
    Top = 320
    Width = 441
    Height = 25
    Caption = #1056#1072#1089#1095#1077#1090' '#1087#1088#1077#1076#1077#1083#1086#1074' '#1069#1055#1055#1052' '#1087#1086' '#1088#1077#1082#1086#1084#1077#1085#1076#1072#1094#1080#1080' S.524-9'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 6
    OnClick = BitBtn1Click
  end
  object MainMenu1: TMainMenu
    object N1: TMenuItem
      Caption = #1060#1072#1081#1083
      object N2: TMenuItem
        Caption = #1042#1099#1093#1086#1076
        OnClick = N2Click
      end
    end
    object N3: TMenuItem
      Caption = #1055#1086#1084#1086#1097#1100
    end
  end
end
