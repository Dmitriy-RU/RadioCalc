object fCdivN: TfCdivN
  Left = 221
  Top = 76
  BorderStyle = bsDialog
  Caption = #1041#1102#1076#1078#1077#1090' '#1088#1072#1076#1080#1086#1083#1080#1085#1080#1080
  ClientHeight = 499
  ClientWidth = 661
  Color = 14155735
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -16
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 20
  object gbCdivNFrequency: TGroupBox
    Left = 0
    Top = 0
    Width = 661
    Height = 49
    Align = alTop
    Caption = #1063#1072#1089#1090#1086#1090#1072
    TabOrder = 0
    object lCdivNFrequencyUnit: TLabel
      Left = 490
      Top = 24
      Width = 31
      Height = 20
      Caption = #1052#1043#1094
    end
    object Label57: TLabel
      Left = 72
      Top = 24
      Width = 69
      Height = 20
      Caption = #1063#1072#1089#1090#1086#1090#1072':'
    end
    object etCdivNFrequency: TEdit
      Left = 360
      Top = 16
      Width = 121
      Height = 28
      TabOrder = 0
      Text = '200'
      OnExit = etCdivNFrequencyExit
    end
    object BitBtn27: TBitBtn
      Left = 540
      Top = 16
      Width = 100
      Height = 25
      Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
      TabOrder = 1
      OnClick = BitBtn27Click
    end
  end
  object gbCdivNTransmitter: TGroupBox
    Left = 0
    Top = 49
    Width = 661
    Height = 128
    Align = alTop
    Caption = #1061#1072#1088#1072#1082#1090#1077#1088#1080#1089#1090#1080#1082#1080' '#1087#1077#1088#1077#1076#1072#1090#1095#1080#1082#1072
    TabOrder = 1
    object Label58: TLabel
      Left = 490
      Top = 24
      Width = 42
      Height = 20
      Caption = #1076#1041#1042#1090
    end
    object Label59: TLabel
      Left = 16
      Top = 24
      Width = 187
      Height = 20
      Caption = #1052#1086#1097#1085#1086#1089#1090#1100' '#1087#1077#1088#1077#1076#1072#1090#1095#1080#1082#1072':'
    end
    object Label66: TLabel
      Left = 16
      Top = 48
      Width = 260
      Height = 20
      Caption = #1052#1072#1082#1089#1080#1084#1072#1083#1100#1085#1086#1077' '#1091#1089#1080#1083#1077#1085#1080#1077' '#1072#1085#1090#1077#1085#1085#1099':'
    end
    object Label67: TLabel
      Left = 490
      Top = 48
      Width = 31
      Height = 20
      Caption = #1076#1041#1080
    end
    object Label76: TLabel
      Left = 490
      Top = 72
      Width = 22
      Height = 20
      Caption = #1076#1041
    end
    object Label77: TLabel
      Left = 16
      Top = 72
      Width = 267
      Height = 20
      Caption = #1054#1090#1085#1086#1089#1080#1090#1077#1083#1100#1085#1086#1077' '#1091#1089#1080#1083#1077#1085#1080#1077' '#1072#1085#1090#1077#1085#1085#1099':'
    end
    object Label78: TLabel
      Left = 16
      Top = 96
      Width = 170
      Height = 20
      Caption = #1055#1077#1088#1077#1076#1072#1074#1072#1077#1084#1072#1103' '#1069#1048#1048#1052':'
    end
    object Label79: TLabel
      Left = 490
      Top = 96
      Width = 42
      Height = 20
      Caption = #1076#1041#1042#1090
    end
    object etCdivNTransmitPower: TEdit
      Left = 360
      Top = 16
      Width = 121
      Height = 28
      TabOrder = 0
      Text = '0'
      OnExit = etCdivNTransmitPowerExit
    end
    object etCdivNTransmitPeakGain: TEdit
      Left = 360
      Top = 40
      Width = 121
      Height = 28
      TabOrder = 1
      Text = '20'
      OnExit = etCdivNTransmitPeakGainExit
    end
    object BitBtn32: TBitBtn
      Left = 540
      Top = 40
      Width = 100
      Height = 25
      Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
      TabOrder = 2
      OnClick = BitBtn32Click
    end
    object etCdivNTransmitRelativeGain: TEdit
      Left = 360
      Top = 64
      Width = 121
      Height = 28
      TabOrder = 3
      Text = '-20'
      OnExit = etCdivNTransmitRelativeGainExit
    end
    object BitBtn31: TBitBtn
      Left = 540
      Top = 64
      Width = 100
      Height = 25
      Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
      TabOrder = 4
      OnClick = BitBtn31Click
    end
    object etCdivNTransmitEIRP: TEdit
      Left = 360
      Top = 88
      Width = 121
      Height = 28
      TabOrder = 5
      Text = '0'
      OnExit = etCdivNTransmitEIRPExit
    end
  end
  object gbCdivNPath: TGroupBox
    Left = 0
    Top = 177
    Width = 661
    Height = 80
    Align = alTop
    Caption = #1056#1072#1089#1087#1088#1086#1089#1090#1088#1072#1085#1077#1085#1080#1077
    TabOrder = 2
    object Label60: TLabel
      Left = 490
      Top = 24
      Width = 22
      Height = 20
      Caption = #1076#1041
    end
    object Label61: TLabel
      Left = 16
      Top = 24
      Width = 272
      Height = 20
      Caption = #1055#1086#1090#1077#1088#1080' '#1074' '#1089#1074#1086#1073#1086#1076#1085#1086#1084' '#1087#1088#1086#1089#1090#1088#1072#1085#1089#1090#1074#1077':'
    end
    object Label68: TLabel
      Left = 16
      Top = 48
      Width = 115
      Height = 20
      Caption = #1044#1088#1091#1075#1080#1077' '#1087#1086#1090#1077#1088#1080':'
    end
    object Label69: TLabel
      Left = 490
      Top = 48
      Width = 22
      Height = 20
      Caption = #1076#1041
    end
    object etCdivNFreeSpacePathLoss: TEdit
      Left = 360
      Top = 16
      Width = 121
      Height = 28
      TabOrder = 0
      Text = '20'
      OnExit = etCdivNFreeSpacePathLossExit
    end
    object BitBtn29: TBitBtn
      Left = 540
      Top = 16
      Width = 100
      Height = 25
      Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
      TabOrder = 1
      OnClick = BitBtn29Click
    end
    object etCdivNOtherLosses: TEdit
      Left = 360
      Top = 40
      Width = 121
      Height = 28
      TabOrder = 2
      Text = '0'
      OnExit = etCdivNOtherLossesExit
    end
  end
  object gbCdivNReceiver: TGroupBox
    Left = 0
    Top = 257
    Width = 661
    Height = 80
    Align = alTop
    Caption = #1061#1072#1088#1072#1082#1090#1077#1088#1080#1089#1090#1080#1082#1080' '#1087#1088#1080#1077#1084#1085#1080#1082#1072
    TabOrder = 3
    object Label62: TLabel
      Left = 490
      Top = 24
      Width = 31
      Height = 20
      Caption = #1076#1041#1080
    end
    object Label63: TLabel
      Left = 16
      Top = 24
      Width = 260
      Height = 20
      Caption = #1052#1072#1082#1089#1080#1084#1072#1083#1100#1085#1086#1077' '#1091#1089#1080#1083#1077#1085#1080#1077' '#1072#1085#1090#1077#1085#1085#1099':'
    end
    object Label70: TLabel
      Left = 16
      Top = 48
      Width = 267
      Height = 20
      Caption = #1054#1090#1085#1086#1089#1080#1090#1077#1083#1100#1085#1086#1077' '#1091#1089#1080#1083#1077#1085#1080#1077' '#1072#1085#1090#1077#1085#1085#1099':'
    end
    object Label71: TLabel
      Left = 490
      Top = 48
      Width = 22
      Height = 20
      Caption = #1076#1041
    end
    object etCdivNReceivePeakGain: TEdit
      Left = 360
      Top = 16
      Width = 121
      Height = 28
      TabOrder = 0
      Text = '20'
      OnExit = etCdivNReceivePeakGainExit
    end
    object BitBtn30: TBitBtn
      Left = 540
      Top = 16
      Width = 100
      Height = 25
      Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
      TabOrder = 1
      OnClick = BitBtn30Click
    end
    object etCdivNReceiveRelativeGain: TEdit
      Left = 360
      Top = 40
      Width = 121
      Height = 28
      TabOrder = 2
      Text = '-20'
      OnExit = etCdivNReceiveRelativeGainExit
    end
    object BitBtn34: TBitBtn
      Left = 540
      Top = 40
      Width = 100
      Height = 25
      Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
      TabOrder = 3
      OnClick = BitBtn34Click
    end
  end
  object gbCdivNLink: TGroupBox
    Left = 0
    Top = 337
    Width = 661
    Height = 104
    Align = alTop
    Caption = #1056#1072#1076#1080#1086#1083#1080#1085#1080#1103
    TabOrder = 4
    object Label64: TLabel
      Left = 490
      Top = 24
      Width = 42
      Height = 20
      Caption = #1076#1041#1042#1090
    end
    object Label65: TLabel
      Left = 18
      Top = 24
      Width = 206
      Height = 20
      Caption = #1055#1088#1080#1085#1080#1084#1072#1077#1084#1072#1103' '#1084#1086#1097#1085#1086#1089#1090#1100' C:'
    end
    object Label72: TLabel
      Left = 14
      Top = 48
      Width = 50
      Height = 20
      Caption = #1064#1091#1084' N:'
    end
    object Label73: TLabel
      Left = 490
      Top = 48
      Width = 42
      Height = 20
      Caption = #1076#1041#1042#1090
    end
    object Label74: TLabel
      Left = 16
      Top = 72
      Width = 132
      Height = 20
      Caption = #1057#1080#1075#1085#1072#1083' / '#1096#1091#1084' C/N:'
    end
    object Label75: TLabel
      Left = 490
      Top = 72
      Width = 22
      Height = 20
      Caption = #1076#1041
    end
    object lInterferingSignalI: TLabel
      Left = 16
      Top = 24
      Width = 126
      Height = 20
      Caption = #1057#1080#1075#1085#1072#1083' '#1087#1086#1084#1077#1093#1080' I:'
      Visible = False
    end
    object lCdivI: TLabel
      Left = 16
      Top = 72
      Width = 149
      Height = 20
      Caption = #1057#1080#1075#1085#1072#1083' / '#1087#1086#1084#1077#1093#1072' C/I:'
      Visible = False
    end
    object etCdivNReceivePowerC: TEdit
      Left = 360
      Top = 16
      Width = 121
      Height = 28
      TabOrder = 0
      Text = '0'
      OnExit = etCdivNReceivePowerCExit
    end
    object etCdivNNoiseN: TEdit
      Left = 360
      Top = 40
      Width = 121
      Height = 28
      TabOrder = 1
      Text = '0'
      OnExit = etCdivNNoiseNExit
    end
    object BitBtn35: TBitBtn
      Left = 540
      Top = 40
      Width = 100
      Height = 25
      Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
      TabOrder = 2
      OnClick = BitBtn35Click
    end
    object etCdivNCdivN: TEdit
      Left = 360
      Top = 64
      Width = 121
      Height = 28
      TabOrder = 3
      Text = '0'
      OnExit = etCdivNCdivNExit
    end
    object etCdivNInterferingSignalI: TEdit
      Left = 360
      Top = 16
      Width = 121
      Height = 28
      TabOrder = 4
      Text = '10'
      Visible = False
    end
    object etCdivNCdivI: TEdit
      Left = 360
      Top = 64
      Width = 121
      Height = 28
      TabOrder = 5
      Text = '10'
      Visible = False
    end
  end
  object BitBtn1: TBitBtn
    Left = 290
    Top = 462
    Width = 81
    Height = 25
    Caption = '&'#1042#1099#1093#1086#1076
    TabOrder = 5
    Kind = bkClose
  end
end
