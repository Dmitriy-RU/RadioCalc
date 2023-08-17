object fCdivNplusI: TfCdivNplusI
  Left = 283
  Top = 208
  BorderStyle = bsDialog
  Caption = #1056#1072#1089#1095#1077#1090' '#1086#1090#1085#1086#1096#1077#1085#1080#1103' '#1089#1080#1075#1085#1072#1083' / ('#1087#1086#1084#1077#1093#1072'+'#1096#1091#1084') C/(N+I)'
  ClientHeight = 245
  ClientWidth = 665
  Color = 14155735
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -16
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 20
  object gbCdivNplusI: TGroupBox
    Left = 0
    Top = 0
    Width = 665
    Height = 193
    Align = alTop
    Caption = #1056#1072#1089#1095#1077#1090' C/(N+I)'
    TabOrder = 0
    object Label80: TLabel
      Left = 24
      Top = 130
      Width = 149
      Height = 20
      Caption = #1057#1080#1075#1085#1072#1083' / '#1087#1086#1084#1077#1093#1072' C/I:'
    end
    object Label81: TLabel
      Left = 24
      Top = 102
      Width = 128
      Height = 20
      Caption = #1055#1086#1084#1077#1093#1072' / '#1096#1091#1084' I/N:'
    end
    object Label82: TLabel
      Left = 392
      Top = 101
      Width = 22
      Height = 20
      Caption = #1076#1041
    end
    object Label83: TLabel
      Left = 392
      Top = 152
      Width = 22
      Height = 20
      Caption = #1076#1041
    end
    object Label84: TLabel
      Left = 392
      Top = 77
      Width = 31
      Height = 20
      Caption = #1076#1041#1080
    end
    object Label85: TLabel
      Left = 24
      Top = 75
      Width = 132
      Height = 20
      Caption = #1057#1080#1075#1085#1072#1083' / '#1096#1091#1084' C/N:'
    end
    object Label87: TLabel
      Left = 24
      Top = 158
      Width = 225
      Height = 20
      Caption = #1057#1080#1075#1085#1072#1083' / ('#1087#1086#1084#1077#1093#1072'+'#1096#1091#1084')C/(N+I):'
    end
    object Label88: TLabel
      Left = 392
      Top = 125
      Width = 22
      Height = 20
      Caption = #1076#1041
    end
    object Label86: TLabel
      Left = 408
      Top = 24
      Width = 123
      Height = 40
      Alignment = taCenter
      Caption = #1047#1072#1092#1080#1082#1089#1080#1088#1086#1074#1072#1090#1100' '#1087#1077#1088#1077#1084#1077#1085#1085#1091#1102
      WordWrap = True
    end
    object etCdivNplusIIdivN: TEdit
      Left = 256
      Top = 96
      Width = 121
      Height = 28
      TabOrder = 0
      Text = '10'
      OnExit = etCdivNplusIIdivNExit
    end
    object etCdivNplusICdivI: TEdit
      Left = 256
      Top = 122
      Width = 121
      Height = 28
      TabOrder = 1
      Text = '10'
      OnExit = etCdivNplusICdivIExit
    end
    object etCdivNplusICdivNplusI: TEdit
      Left = 256
      Top = 148
      Width = 121
      Height = 28
      TabOrder = 2
      Text = '10'
      OnExit = etCdivNplusICdivNplusIExit
    end
    object BitBtn28: TBitBtn
      Left = 536
      Top = 66
      Width = 100
      Height = 25
      Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
      TabOrder = 3
      OnClick = BitBtn28Click
    end
    object BitBtn33: TBitBtn
      Left = 536
      Top = 93
      Width = 100
      Height = 25
      Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
      Enabled = False
      TabOrder = 4
      Visible = False
      OnClick = BitBtn33Click
    end
    object etCdivNplusICdivN: TEdit
      Left = 256
      Top = 69
      Width = 121
      Height = 28
      TabOrder = 5
      Text = '10'
      OnExit = etCdivNplusICdivNExit
    end
    object rbCdivNplusICdivN: TRadioButton
      Left = 464
      Top = 72
      Width = 17
      Height = 17
      Checked = True
      TabOrder = 6
      TabStop = True
    end
    object rbCdivNplusIIdivN: TRadioButton
      Left = 464
      Top = 96
      Width = 17
      Height = 17
      TabOrder = 7
    end
  end
  object BitBtn1: TBitBtn
    Left = 288
    Top = 207
    Width = 90
    Height = 30
    Caption = '&'#1042#1099#1093#1086#1076
    TabOrder = 1
    Kind = bkClose
  end
end
