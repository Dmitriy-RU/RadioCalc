object fOffaxis: TfOffaxis
  Left = 60
  Top = 121
  Width = 924
  Height = 393
  HelpContext = 1
  Caption = #1056#1072#1089#1095#1077#1090' '#1074#1085#1077#1086#1089#1077#1074#1086#1075#1086' '#1091#1089#1080#1083#1077#1085#1080#1103' '#1079#1077#1084#1085#1099#1093' '#1089#1090#1072#1085#1094#1080#1081' '#1074' '#1085#1072#1087#1088#1072#1074#1083#1077#1085#1080#1080' '#1085#1072' '#1043#1057#1054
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
  PixelsPerInch = 96
  TextHeight = 20
  object GrpBoxSt: TGroupBox
    Left = 8
    Top = 8
    Width = 441
    Height = 273
    Caption = #1052#1077#1089#1090#1086#1087#1086#1083#1086#1078#1077#1085#1080#1077' '#1089#1087#1091#1090#1085#1080#1082#1086#1074
    TabOrder = 0
    object Label1: TLabel
      Left = 8
      Top = 48
      Width = 205
      Height = 40
      Caption = #1058#1086#1095#1082#1072' '#1089#1090#1086#1103#1085#1080#1103' '#1089#1087#1091#1090#1085#1080#1082#1072' '#1074#1079#1072#1080#1084#1086#1076#1077#1081#1089#1090#1074#1091#1102#1097#1077#1075#1086' '#1089' '#1047#1057
      WordWrap = True
    end
    object Label2: TLabel
      Left = 248
      Top = 48
      Width = 179
      Height = 40
      Caption = #1058#1086#1095#1082#1072' '#1089#1090#1086#1103#1085#1080#1103' '#1080#1089#1089#1083#1077#1076#1091#1077#1084#1086#1075#1086' '#1089#1087#1091#1090#1085#1080#1082#1072
      WordWrap = True
    end
    object Label7: TLabel
      Left = 72
      Top = 96
      Width = 119
      Height = 20
      Caption = #1044#1086#1083#1075#1086#1090#1072' ('#1075#1088#1072#1076'.)'
    end
    object Label8: TLabel
      Left = 304
      Top = 96
      Width = 119
      Height = 20
      Caption = #1044#1086#1083#1075#1086#1090#1072' ('#1075#1088#1072#1076'.)'
    end
    object RBGeo: TRadioButton
      Left = 8
      Top = 32
      Width = 289
      Height = 17
      Caption = #1055#1086#1083#1086#1078#1077#1085#1080#1077' '#1085#1072' '#1043#1057#1054
      Checked = True
      TabOrder = 0
      TabStop = True
      OnClick = RBGeoClick
    end
    object RBEl: TRadioButton
      Left = 8
      Top = 120
      Width = 257
      Height = 25
      Caption = #1059#1075#1083#1086#1074#1086#1081' '#1088#1072#1079#1085#1086#1089' ('#1075#1088#1072#1076'.)'
      TabOrder = 1
      WordWrap = True
      OnClick = RBElClick
    end
    object EdStVZ: TEdit
      Left = 8
      Top = 88
      Width = 57
      Height = 28
      TabOrder = 2
    end
    object EdStIsl: TEdit
      Left = 240
      Top = 88
      Width = 57
      Height = 28
      TabOrder = 3
    end
    object MElev: TMemo
      Left = 8
      Top = 152
      Width = 65
      Height = 105
      Color = cl3DLight
      Enabled = False
      TabOrder = 4
    end
  end
  object GrpBoxEStn: TGroupBox
    Left = 464
    Top = 8
    Width = 441
    Height = 273
    Caption = #1047#1077#1084#1085#1072#1103' '#1089#1090#1072#1085#1094#1080#1103
    TabOrder = 1
    object Label4: TLabel
      Left = 80
      Top = 120
      Width = 181
      Height = 20
      Caption = #1055#1040#1056#1040#1052#1045#1058#1056#1067' '#1057#1058#1040#1053#1062#1048#1048
    end
    object Label5: TLabel
      Left = 8
      Top = 136
      Width = 152
      Height = 40
      Caption = #1052#1072#1082#1089#1080#1084#1072#1083#1100#1085#1086#1077' '#1091#1089#1080#1083#1077#1085#1080#1077' Gmax ('#1076#1041')'
      WordWrap = True
    end
    object Label6: TLabel
      Left = 208
      Top = 136
      Width = 228
      Height = 40
      Caption = #1054#1087#1080#1089#1072#1085#1080#1077' '#1092#1086#1088#1084#1099' '#1076#1080#1072#1075#1088#1072#1084#1084#1099' '#1085#1072#1087#1088#1072#1074#1083#1077#1085#1085#1086#1089#1090#1080' '#1072#1085#1090#1077#1085#1085#1099
      WordWrap = True
    end
    object LbLong: TLabel
      Left = 80
      Top = 88
      Width = 119
      Height = 20
      Caption = #1044#1086#1083#1075#1086#1090#1072' ('#1075#1088#1072#1076'.)'
      Visible = False
    end
    object LbLat: TLabel
      Left = 288
      Top = 88
      Width = 112
      Height = 20
      Caption = #1064#1080#1088#1086#1090#1072' ('#1075#1088#1072#1076'.)'
      Visible = False
    end
    object EdUnStPointLng: TEdit
      Left = 8
      Top = 80
      Width = 65
      Height = 28
      TabOrder = 0
      Visible = False
    end
    object MGmax: TMemo
      Left = 8
      Top = 176
      Width = 73
      Height = 81
      TabOrder = 1
    end
    object CbDNA: TComboBox
      Left = 216
      Top = 176
      Width = 145
      Height = 28
      ItemHeight = 20
      ItemIndex = 0
      TabOrder = 2
      Text = 'Ap7 '
      OnChange = CbDNAChange
      Items.Strings = (
        'Ap7 '
        'Ap8 '
        'Rec. S.465-5 '
        'Rec. S.580-6 '
        '29-25*Lg(f) '
        '32-25*Lg(f) '
        'Rec. S.731-1 '
        'Rec. BO.1213'
        'Rec. XP-VSAT')
    end
    object RadioGroupEathStation: TRadioGroup
      Left = 8
      Top = 16
      Width = 225
      Height = 57
      Caption = #1047#1077#1084#1085#1072#1103' '#1089#1090#1072#1085#1094#1080#1103
      ItemIndex = 0
      Items.Strings = (
        #1055#1086#1076#1089#1087#1091#1090#1085#1080#1082#1086#1074#1072#1103' '#1090#1086#1095#1082#1072
        #1044#1088#1091#1075#1072#1103' '#1090#1086#1095#1082#1072)
      TabOrder = 3
      OnClick = RadioGroupEathStationClick
    end
    object EdUnStPointLat: TEdit
      Left = 216
      Top = 80
      Width = 65
      Height = 28
      TabOrder = 4
      Visible = False
    end
    object TypeOfPolar: TRadioGroup
      Left = 216
      Top = 208
      Width = 153
      Height = 57
      Caption = #1055#1086#1083#1103#1088#1080#1079#1072#1094#1080#1103
      ItemIndex = 0
      Items.Strings = (
        #1057#1086#1074#1087#1072#1076#1072#1102#1097#1072#1103
        #1055#1086#1087#1077#1088#1077#1095#1085#1072#1103)
      TabOrder = 5
      Visible = False
    end
    object DateOfCoord: TRadioGroup
      Left = 216
      Top = 208
      Width = 153
      Height = 57
      Caption = #1050#1086#1086#1088#1076#1080#1085#1072#1094#1080#1103
      ItemIndex = 0
      Items.Strings = (
        #1076#1086' 1993'#1075
        #1087#1086#1089#1083#1077' 1993'#1075)
      TabOrder = 6
      Visible = False
    end
  end
  object Button1: TButton
    Left = 390
    Top = 296
    Width = 137
    Height = 33
    Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100' (F9)'
    ParentShowHint = False
    ShowHint = False
    TabOrder = 2
    OnClick = Button1Click
  end
  object MainMenu1: TMainMenu
    Left = 40
    Top = 296
    object Calc: TMenuItem
      Caption = 'File'
      object Calculate1: TMenuItem
        Caption = 'Calculate'
        ShortCut = 120
        OnClick = Button1Click
      end
      object Exit1: TMenuItem
        Caption = 'Exit'
        OnClick = Exit1Click
      end
    end
    object Hlp: TMenuItem
      Caption = 'Help'
      OnClick = HlpClick
    end
  end
end
