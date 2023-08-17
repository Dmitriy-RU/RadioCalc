object fCdivN: TfCdivN
  Left = 458
  Top = 214
  BorderStyle = bsDialog
  Caption = #1041#1102#1076#1078#1077#1090' '#1088#1072#1076#1080#1086#1083#1080#1085#1080#1080
  ClientHeight = 439
  ClientWidth = 533
  Color = clBtnFace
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
    Width = 533
    Height = 49
    Align = alTop
    Caption = #1063#1072#1089#1090#1086#1090#1072
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object lCdivNFrequencyUnit: TLabel
      Left = 382
      Top = 24
      Width = 29
      Height = 19
      Caption = #1052#1043#1094
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label57: TLabel
      Left = 16
      Top = 24
      Width = 64
      Height = 19
      Caption = #1063#1072#1089#1090#1086#1090#1072':'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object etCdivNFrequency: TEdit
      Left = 290
      Top = 16
      Width = 90
      Height = 27
      TabOrder = 0
      Text = '200'
      OnExit = etCdivNFrequencyExit
    end
    object STButton1: TSTButton
      Left = 418
      Top = 19
      Width = 105
      Height = 22
      BorderStyle = sbsSingle
      Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Verdana'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      TabOrder = 1
      OnClick = BitBtn27Click
    end
  end
  object gbCdivNTransmitter: TGroupBox
    Left = 0
    Top = 49
    Width = 533
    Height = 128
    Align = alTop
    Caption = #1061#1072#1088#1072#1082#1090#1077#1088#1080#1089#1090#1080#1082#1080' '#1087#1077#1088#1077#1076#1072#1090#1095#1080#1082#1072
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    object Label58: TLabel
      Left = 382
      Top = 24
      Width = 35
      Height = 19
      Caption = #1076#1041#1042#1090
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label59: TLabel
      Left = 16
      Top = 24
      Width = 179
      Height = 19
      Caption = #1052#1086#1097#1085#1086#1089#1090#1100' '#1087#1077#1088#1077#1076#1072#1090#1095#1080#1082#1072':'
    end
    object Label66: TLabel
      Left = 16
      Top = 48
      Width = 250
      Height = 19
      Caption = #1052#1072#1082#1089#1080#1084#1072#1083#1100#1085#1086#1077' '#1091#1089#1080#1083#1077#1085#1080#1077' '#1072#1085#1090#1077#1085#1085#1099':'
    end
    object Label67: TLabel
      Left = 382
      Top = 48
      Width = 27
      Height = 19
      Caption = #1076#1041#1080
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label76: TLabel
      Left = 382
      Top = 72
      Width = 18
      Height = 19
      Caption = #1076#1041
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label77: TLabel
      Left = 16
      Top = 72
      Width = 258
      Height = 19
      Caption = #1054#1090#1085#1086#1089#1080#1090#1077#1083#1100#1085#1086#1077' '#1091#1089#1080#1083#1077#1085#1080#1077' '#1072#1085#1090#1077#1085#1085#1099':'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label78: TLabel
      Left = 16
      Top = 96
      Width = 158
      Height = 19
      Caption = #1055#1077#1088#1077#1076#1072#1074#1072#1077#1084#1072#1103' '#1069#1048#1048#1052':'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label79: TLabel
      Left = 382
      Top = 96
      Width = 35
      Height = 19
      Caption = #1076#1041#1042#1090
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object etCdivNTransmitPower: TEdit
      Left = 290
      Top = 16
      Width = 90
      Height = 27
      TabOrder = 0
      Text = '0'
      OnExit = etCdivNTransmitPowerExit
    end
    object etCdivNTransmitPeakGain: TEdit
      Left = 290
      Top = 40
      Width = 90
      Height = 27
      TabOrder = 1
      Text = '20'
      OnExit = etCdivNTransmitPeakGainExit
    end
    object etCdivNTransmitRelativeGain: TEdit
      Left = 290
      Top = 64
      Width = 90
      Height = 27
      TabOrder = 2
      Text = '-20'
      OnExit = etCdivNTransmitRelativeGainExit
    end
    object etCdivNTransmitEIRP: TEdit
      Left = 290
      Top = 88
      Width = 90
      Height = 27
      TabOrder = 3
      Text = '0'
      OnExit = etCdivNTransmitEIRPExit
    end
    object STButton2: TSTButton
      Left = 418
      Top = 43
      Width = 105
      Height = 22
      BorderStyle = sbsSingle
      Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Verdana'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      TabOrder = 4
      OnClick = BitBtn32Click
    end
    object STButton3: TSTButton
      Left = 418
      Top = 67
      Width = 105
      Height = 22
      BorderStyle = sbsSingle
      Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Verdana'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      TabOrder = 5
      OnClick = BitBtn31Click
    end
  end
  object gbCdivNPath: TGroupBox
    Left = 0
    Top = 177
    Width = 533
    Height = 80
    Align = alTop
    Caption = #1056#1072#1089#1087#1088#1086#1089#1090#1088#1072#1085#1077#1085#1080#1077
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    object Label60: TLabel
      Left = 382
      Top = 24
      Width = 18
      Height = 19
      Caption = #1076#1041
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label61: TLabel
      Left = 16
      Top = 24
      Width = 261
      Height = 19
      Caption = #1055#1086#1090#1077#1088#1080' '#1074' '#1089#1074#1086#1073#1086#1076#1085#1086#1084' '#1087#1088#1086#1089#1090#1088#1072#1085#1089#1090#1074#1077':'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label68: TLabel
      Left = 16
      Top = 48
      Width = 115
      Height = 19
      Caption = #1044#1088#1091#1075#1080#1077' '#1087#1086#1090#1077#1088#1080':'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label69: TLabel
      Left = 382
      Top = 48
      Width = 18
      Height = 19
      Caption = #1076#1041
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object etCdivNFreeSpacePathLoss: TEdit
      Left = 290
      Top = 16
      Width = 90
      Height = 27
      TabOrder = 0
      Text = '20'
      OnExit = etCdivNFreeSpacePathLossExit
    end
    object etCdivNOtherLosses: TEdit
      Left = 290
      Top = 40
      Width = 90
      Height = 27
      TabOrder = 1
      Text = '0'
      OnExit = etCdivNOtherLossesExit
    end
    object STButton4: TSTButton
      Left = 418
      Top = 19
      Width = 105
      Height = 22
      BorderStyle = sbsSingle
      Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Verdana'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      TabOrder = 2
      OnClick = BitBtn29Click
    end
  end
  object gbCdivNReceiver: TGroupBox
    Left = 0
    Top = 257
    Width = 533
    Height = 80
    Align = alTop
    Caption = #1061#1072#1088#1072#1082#1090#1077#1088#1080#1089#1090#1080#1082#1080' '#1087#1088#1080#1077#1084#1085#1080#1082#1072
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    object Label62: TLabel
      Left = 382
      Top = 24
      Width = 27
      Height = 19
      Caption = #1076#1041#1080
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label63: TLabel
      Left = 16
      Top = 24
      Width = 250
      Height = 19
      Caption = #1052#1072#1082#1089#1080#1084#1072#1083#1100#1085#1086#1077' '#1091#1089#1080#1083#1077#1085#1080#1077' '#1072#1085#1090#1077#1085#1085#1099':'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label70: TLabel
      Left = 16
      Top = 48
      Width = 258
      Height = 19
      Caption = #1054#1090#1085#1086#1089#1080#1090#1077#1083#1100#1085#1086#1077' '#1091#1089#1080#1083#1077#1085#1080#1077' '#1072#1085#1090#1077#1085#1085#1099':'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label71: TLabel
      Left = 382
      Top = 48
      Width = 18
      Height = 19
      Caption = #1076#1041
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object etCdivNReceivePeakGain: TEdit
      Left = 290
      Top = 16
      Width = 90
      Height = 27
      TabOrder = 0
      Text = '20'
      OnExit = etCdivNReceivePeakGainExit
    end
    object etCdivNReceiveRelativeGain: TEdit
      Left = 290
      Top = 40
      Width = 90
      Height = 27
      TabOrder = 1
      Text = '-20'
      OnExit = etCdivNReceiveRelativeGainExit
    end
    object STButton5: TSTButton
      Left = 418
      Top = 19
      Width = 105
      Height = 22
      BorderStyle = sbsSingle
      Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Verdana'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      TabOrder = 2
      OnClick = BitBtn30Click
    end
    object STButton6: TSTButton
      Left = 418
      Top = 43
      Width = 105
      Height = 22
      BorderStyle = sbsSingle
      Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Verdana'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      TabOrder = 3
      OnClick = BitBtn34Click
    end
  end
  object gbCdivNLink: TGroupBox
    Left = 0
    Top = 337
    Width = 533
    Height = 104
    Align = alTop
    Caption = #1056#1072#1076#1080#1086#1083#1080#1085#1080#1103
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 4
    object Label64: TLabel
      Left = 382
      Top = 24
      Width = 35
      Height = 19
      Caption = #1076#1041#1042#1090
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label65: TLabel
      Left = 18
      Top = 24
      Width = 198
      Height = 19
      Caption = #1055#1088#1080#1085#1080#1084#1072#1077#1084#1072#1103' '#1084#1086#1097#1085#1086#1089#1090#1100' C:'
    end
    object Label72: TLabel
      Left = 14
      Top = 48
      Width = 54
      Height = 19
      Caption = #1064#1091#1084' N:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label73: TLabel
      Left = 382
      Top = 48
      Width = 35
      Height = 19
      Caption = #1076#1041#1042#1090
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label74: TLabel
      Left = 16
      Top = 72
      Width = 136
      Height = 19
      Caption = #1057#1080#1075#1085#1072#1083' / '#1096#1091#1084' C/N:'
    end
    object Label75: TLabel
      Left = 382
      Top = 72
      Width = 18
      Height = 19
      Caption = #1076#1041
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lInterferingSignalI: TLabel
      Left = 16
      Top = 24
      Width = 127
      Height = 19
      Caption = #1057#1080#1075#1085#1072#1083' '#1087#1086#1084#1077#1093#1080' I:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      Visible = False
    end
    object lCdivI: TLabel
      Left = 16
      Top = 72
      Width = 153
      Height = 19
      Caption = #1057#1080#1075#1085#1072#1083' / '#1087#1086#1084#1077#1093#1072' C/I:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      Visible = False
      OnClick = BitBtn27Click
    end
    object etCdivNReceivePowerC: TEdit
      Left = 290
      Top = 16
      Width = 90
      Height = 27
      TabOrder = 0
      Text = '0'
      OnExit = etCdivNReceivePowerCExit
    end
    object etCdivNNoiseN: TEdit
      Left = 290
      Top = 40
      Width = 90
      Height = 27
      TabOrder = 1
      Text = '-200'
      OnExit = etCdivNNoiseNExit
    end
    object etCdivNCdivN: TEdit
      Left = 290
      Top = 64
      Width = 90
      Height = 27
      TabOrder = 2
      Text = '0'
      OnExit = etCdivNCdivNExit
    end
    object etCdivNInterferingSignalI: TEdit
      Left = 290
      Top = 16
      Width = 90
      Height = 27
      TabOrder = 3
      Text = '10'
      Visible = False
    end
    object etCdivNCdivI: TEdit
      Left = 290
      Top = 64
      Width = 90
      Height = 27
      TabOrder = 4
      Text = '10'
      Visible = False
    end
    object STButton7: TSTButton
      Left = 418
      Top = 43
      Width = 105
      Height = 22
      BorderStyle = sbsSingle
      Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Verdana'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      TabOrder = 5
      OnClick = BitBtn35Click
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
