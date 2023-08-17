object fPFD: TfPFD
  Left = 254
  Top = 110
  BorderStyle = bsDialog
  Caption = #1056#1072#1089#1095#1077#1090' '#1087#1083#1086#1090#1085#1086#1089#1090#1080' '#1087#1086#1090#1086#1082#1072' '#1084#1086#1097#1085#1086#1089#1090#1080
  ClientHeight = 550
  ClientWidth = 628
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
  object gbPFDFrequency: TGroupBox
    Left = 0
    Top = 0
    Width = 628
    Height = 49
    Align = alTop
    TabOrder = 0
    object Label89: TLabel
      Left = 436
      Top = 24
      Width = 27
      Height = 20
      Caption = #1043#1043#1094
    end
    object Label90: TLabel
      Left = 16
      Top = 16
      Width = 69
      Height = 20
      Caption = #1063#1072#1089#1090#1086#1090#1072':'
    end
    object etPFDFrequency: TEdit
      Left = 292
      Top = 16
      Width = 121
      Height = 28
      TabOrder = 0
      Text = '10'
      OnExit = etPFDFrequencyExit
    end
    object BitBtn36: TBitBtn
      Left = 492
      Top = 16
      Width = 100
      Height = 25
      Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
      TabOrder = 1
      OnClick = BitBtn36Click
    end
  end
  object gbPFDTransmitter: TGroupBox
    Left = 0
    Top = 49
    Width = 628
    Height = 176
    Align = alTop
    Caption = #1061#1072#1088#1072#1082#1090#1077#1088#1080#1089#1090#1080#1082#1080' '#1087#1077#1088#1077#1076#1072#1090#1095#1080#1082#1072
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    object Label91: TLabel
      Left = 436
      Top = 16
      Width = 145
      Height = 40
      Caption = #1076#1041#1042#1090' '#1074' '#1101#1090#1072#1083#1086#1085#1085#1086#1081' '#1087#1086#1083#1086#1089#1077' '#1095#1072#1089#1090#1086#1090
      WordWrap = True
    end
    object Label92: TLabel
      Left = 16
      Top = 24
      Width = 187
      Height = 20
      Caption = #1052#1086#1097#1085#1086#1089#1090#1100' '#1087#1077#1088#1077#1076#1072#1090#1095#1080#1082#1072':'
    end
    object Label93: TLabel
      Left = 16
      Top = 64
      Width = 260
      Height = 20
      Caption = #1052#1072#1082#1089#1080#1084#1072#1083#1100#1085#1086#1077' '#1091#1089#1080#1083#1077#1085#1080#1077' '#1072#1085#1090#1077#1085#1085#1099':'
    end
    object Label94: TLabel
      Left = 436
      Top = 64
      Width = 31
      Height = 20
      Caption = #1076#1041#1080
    end
    object Label95: TLabel
      Left = 436
      Top = 104
      Width = 22
      Height = 20
      Caption = #1076#1041
    end
    object Label96: TLabel
      Left = 16
      Top = 104
      Width = 267
      Height = 20
      Caption = #1054#1090#1085#1086#1089#1080#1090#1077#1083#1100#1085#1086#1077' '#1091#1089#1080#1083#1077#1085#1080#1077' '#1072#1085#1090#1077#1085#1085#1099':'
    end
    object Label97: TLabel
      Left = 16
      Top = 144
      Width = 170
      Height = 20
      Caption = #1055#1077#1088#1077#1076#1072#1074#1072#1077#1084#1072#1103' '#1069#1048#1048#1052':'
    end
    object Label98: TLabel
      Left = 436
      Top = 128
      Width = 145
      Height = 40
      Caption = #1076#1041#1042#1090' '#1074' '#1101#1090#1072#1083#1086#1085#1085#1086#1081' '#1087#1086#1083#1086#1089#1077' '#1095#1072#1089#1090#1086#1090
      WordWrap = True
    end
    object etPFDTransmitPower: TEdit
      Left = 292
      Top = 16
      Width = 121
      Height = 28
      TabOrder = 0
      Text = '10'
      OnExit = etPFDTransmitPowerExit
    end
    object etPFDTransmitPeakGain: TEdit
      Left = 292
      Top = 56
      Width = 121
      Height = 28
      TabOrder = 1
      Text = '10'
      OnExit = etPFDTransmitPeakGainExit
    end
    object BitBtn37: TBitBtn
      Left = 492
      Top = 64
      Width = 100
      Height = 25
      Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
      TabOrder = 2
      OnClick = BitBtn37Click
    end
    object etPFDTransmitRelativeGain: TEdit
      Left = 292
      Top = 96
      Width = 121
      Height = 28
      TabOrder = 3
      Text = '-10'
      OnExit = etPFDTransmitRelativeGainExit
    end
    object BitBtn38: TBitBtn
      Left = 492
      Top = 104
      Width = 100
      Height = 25
      Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
      TabOrder = 4
      OnClick = BitBtn38Click
    end
    object etPFDTransmitEIRP: TEdit
      Left = 292
      Top = 136
      Width = 121
      Height = 28
      TabOrder = 5
      Text = '10'
      OnExit = etPFDTransmitEIRPExit
    end
  end
  object gbPFDPath: TGroupBox
    Left = 0
    Top = 225
    Width = 628
    Height = 96
    Align = alTop
    Caption = #1056#1072#1089#1087#1088#1086#1089#1090#1088#1072#1085#1077#1085#1080#1077
    TabOrder = 2
    object Label99: TLabel
      Left = 436
      Top = 24
      Width = 22
      Height = 20
      Caption = #1076#1041
    end
    object Label100: TLabel
      Left = 24
      Top = 24
      Width = 198
      Height = 20
      Caption = #1055#1086#1090#1077#1088#1080' '#1088#1072#1089#1087#1088#1086#1089#1090#1088#1072#1085#1077#1085#1080#1103':'
    end
    object Label101: TLabel
      Left = 24
      Top = 64
      Width = 115
      Height = 20
      Caption = #1044#1088#1091#1075#1080#1077' '#1087#1086#1090#1077#1088#1080':'
    end
    object Label102: TLabel
      Left = 436
      Top = 64
      Width = 22
      Height = 20
      Caption = #1076#1041
    end
    object etPFDSpreadingFactor: TEdit
      Left = 292
      Top = 16
      Width = 121
      Height = 28
      TabOrder = 0
      Text = '10'
      OnExit = etPFDSpreadingFactorExit
    end
    object BitBtn39: TBitBtn
      Left = 500
      Top = 24
      Width = 100
      Height = 25
      Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
      TabOrder = 1
      OnClick = BitBtn39Click
    end
    object etPFDOtherLosses: TEdit
      Left = 292
      Top = 56
      Width = 121
      Height = 28
      TabOrder = 2
      Text = '10'
      OnExit = etPFDOtherLossesExit
    end
  end
  object gbPFDReceiver: TGroupBox
    Left = 0
    Top = 321
    Width = 628
    Height = 120
    Align = alTop
    Caption = #1061#1072#1088#1072#1082#1090#1077#1088#1080#1089#1090#1080#1082#1080' '#1087#1088#1080#1077#1084#1085#1080#1082#1072
    TabOrder = 3
    object Label103: TLabel
      Left = 436
      Top = 48
      Width = 31
      Height = 20
      Caption = #1076#1041#1080
    end
    object Label104: TLabel
      Left = 16
      Top = 48
      Width = 260
      Height = 20
      Caption = #1052#1072#1082#1089#1080#1084#1072#1083#1100#1085#1086#1077' '#1091#1089#1080#1083#1077#1085#1080#1077' '#1072#1085#1090#1077#1085#1085#1099':'
    end
    object Label105: TLabel
      Left = 16
      Top = 88
      Width = 267
      Height = 20
      Caption = #1054#1090#1085#1086#1089#1080#1090#1077#1083#1100#1085#1086#1077' '#1091#1089#1080#1083#1077#1085#1080#1077' '#1072#1085#1090#1077#1085#1085#1099':'
    end
    object Label106: TLabel
      Left = 436
      Top = 88
      Width = 22
      Height = 20
      Caption = #1076#1041
    end
    object etPFDReceivePeakGain: TEdit
      Left = 292
      Top = 40
      Width = 121
      Height = 28
      Enabled = False
      TabOrder = 0
      Text = '10'
      OnExit = etPFDReceivePeakGainExit
    end
    object btnPFDReceivePeakGain: TBitBtn
      Left = 508
      Top = 40
      Width = 100
      Height = 25
      Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
      TabOrder = 1
      OnClick = btnPFDReceivePeakGainClick
    end
    object etPFDReceiveRelativeGain: TEdit
      Left = 292
      Top = 80
      Width = 121
      Height = 28
      TabOrder = 2
      Text = '-10'
      OnExit = etPFDReceiveRelativeGainExit
    end
    object btnPFDReceiveRelativeGain: TBitBtn
      Left = 508
      Top = 80
      Width = 100
      Height = 25
      Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
      TabOrder = 3
      OnClick = btnPFDReceiveRelativeGainClick
    end
    object cbPFDIncludeReceiveGain: TCheckBox
      Left = 16
      Top = 24
      Width = 481
      Height = 17
      Alignment = taLeftJustify
      Caption = #1042#1082#1083#1102#1095#1072#1103' '#1091#1089#1080#1083#1077#1085#1080#1077' '#1072#1085#1090#1077#1085#1085#1099' '#1087#1088#1080#1077#1084#1085#1080#1082#1072' ('#1076#1083#1103' '#1088#1072#1089#1095#1077#1090#1072' '#1069#1055#1055#1052'):'
      Checked = True
      State = cbChecked
      TabOrder = 4
      OnClick = cbPFDIncludeReceiveGainClick
    end
  end
  object gbPFDPFD: TGroupBox
    Left = 0
    Top = 441
    Width = 628
    Height = 64
    Align = alTop
    Caption = #1055#1055#1052
    TabOrder = 4
    object Label107: TLabel
      Left = 436
      Top = 16
      Width = 176
      Height = 40
      Caption = #1076#1041#1042#1090'/'#1084'^2 '#1074' '#1101#1090#1072#1083#1086#1085#1085#1086#1081' '#1087#1086#1083#1086#1089#1077' '#1095#1072#1089#1090#1086#1090
      WordWrap = True
    end
    object Label108: TLabel
      Left = 50
      Top = 16
      Width = 151
      Height = 20
      Caption = #1055#1088#1080#1085#1080#1084#1072#1077#1084#1072#1103' '#1055#1055#1052':'
    end
    object lPFDReceivedEPFD: TLabel
      Left = 50
      Top = 16
      Width = 163
      Height = 20
      Caption = #1055#1088#1080#1085#1080#1084#1072#1077#1084#1072#1103' '#1069#1055#1055#1052':'
    end
    object etPFDPFD: TEdit
      Left = 292
      Top = 16
      Width = 121
      Height = 28
      TabOrder = 0
      Text = '10'
    end
  end
  object BitBtn1: TBitBtn
    Left = 269
    Top = 515
    Width = 90
    Height = 30
    Caption = '&'#1042#1099#1093#1086#1076
    TabOrder = 5
    Kind = bkClose
  end
end
