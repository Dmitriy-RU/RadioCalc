object fPFD: TfPFD
  Left = 149
  Top = 143
  BorderStyle = bsDialog
  Caption = #1056#1072#1089#1095#1077#1090' '#1087#1083#1086#1090#1085#1086#1089#1090#1080' '#1087#1086#1090#1086#1082#1072' '#1084#1086#1097#1085#1086#1089#1090#1080
  ClientHeight = 505
  ClientWidth = 533
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -16
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 19
  object gbPFDFrequency: TGroupBox
    Left = 0
    Top = 0
    Width = 533
    Height = 49
    Align = alTop
    TabOrder = 0
    object Label89: TLabel
      Left = 382
      Top = 24
      Width = 29
      Height = 19
      Caption = #1052#1043#1094
    end
    object Label90: TLabel
      Left = 16
      Top = 16
      Width = 64
      Height = 19
      Caption = #1063#1072#1089#1090#1086#1090#1072':'
    end
    object etPFDFrequency: TEdit
      Left = 290
      Top = 16
      Width = 90
      Height = 27
      TabOrder = 0
      Text = '10'
      OnExit = etPFDFrequencyExit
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
      OnClick = BitBtn36Click
    end
  end
  object gbPFDTransmitter: TGroupBox
    Left = 0
    Top = 49
    Width = 533
    Height = 176
    Align = alTop
    Caption = #1061#1072#1088#1072#1082#1090#1077#1088#1080#1089#1090#1080#1082#1080' '#1087#1077#1088#1077#1076#1072#1090#1095#1080#1082#1072
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    object Label91: TLabel
      Left = 382
      Top = 16
      Width = 136
      Height = 38
      Caption = #1076#1041#1042#1090' '#1074' '#1101#1090#1072#1083#1086#1085#1085#1086#1081' '#1087#1086#1083#1086#1089#1077' '#1095#1072#1089#1090#1086#1090
      WordWrap = True
    end
    object Label92: TLabel
      Left = 16
      Top = 24
      Width = 179
      Height = 19
      Caption = #1052#1086#1097#1085#1086#1089#1090#1100' '#1087#1077#1088#1077#1076#1072#1090#1095#1080#1082#1072':'
    end
    object Label93: TLabel
      Left = 16
      Top = 64
      Width = 250
      Height = 19
      Caption = #1052#1072#1082#1089#1080#1084#1072#1083#1100#1085#1086#1077' '#1091#1089#1080#1083#1077#1085#1080#1077' '#1072#1085#1090#1077#1085#1085#1099':'
    end
    object Label94: TLabel
      Left = 382
      Top = 64
      Width = 27
      Height = 19
      Caption = #1076#1041#1080
    end
    object Label95: TLabel
      Left = 382
      Top = 104
      Width = 18
      Height = 19
      Caption = #1076#1041
    end
    object Label96: TLabel
      Left = 16
      Top = 104
      Width = 258
      Height = 19
      Caption = #1054#1090#1085#1086#1089#1080#1090#1077#1083#1100#1085#1086#1077' '#1091#1089#1080#1083#1077#1085#1080#1077' '#1072#1085#1090#1077#1085#1085#1099':'
    end
    object Label97: TLabel
      Left = 16
      Top = 144
      Width = 158
      Height = 19
      Caption = #1055#1077#1088#1077#1076#1072#1074#1072#1077#1084#1072#1103' '#1069#1048#1048#1052':'
    end
    object Label98: TLabel
      Left = 382
      Top = 128
      Width = 136
      Height = 38
      Caption = #1076#1041#1042#1090' '#1074' '#1101#1090#1072#1083#1086#1085#1085#1086#1081' '#1087#1086#1083#1086#1089#1077' '#1095#1072#1089#1090#1086#1090
      WordWrap = True
    end
    object etPFDTransmitPower: TEdit
      Left = 290
      Top = 16
      Width = 90
      Height = 27
      TabOrder = 0
      Text = '10'
      OnExit = etPFDTransmitPowerExit
    end
    object etPFDTransmitPeakGain: TEdit
      Left = 290
      Top = 56
      Width = 90
      Height = 27
      TabOrder = 1
      Text = '10'
      OnExit = etPFDTransmitPeakGainExit
    end
    object etPFDTransmitRelativeGain: TEdit
      Left = 290
      Top = 96
      Width = 90
      Height = 27
      TabOrder = 2
      Text = '-10'
      OnExit = etPFDTransmitRelativeGainExit
    end
    object etPFDTransmitEIRP: TEdit
      Left = 290
      Top = 136
      Width = 90
      Height = 27
      TabOrder = 3
      Text = '10'
      OnExit = etPFDTransmitEIRPExit
    end
    object STButton2: TSTButton
      Left = 418
      Top = 59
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
      OnClick = BitBtn37Click
    end
    object STButton3: TSTButton
      Left = 418
      Top = 99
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
      OnClick = BitBtn38Click
    end
  end
  object gbPFDPath: TGroupBox
    Left = 0
    Top = 225
    Width = 533
    Height = 96
    Align = alTop
    Caption = #1056#1072#1089#1087#1088#1086#1089#1090#1088#1072#1085#1077#1085#1080#1077
    TabOrder = 2
    object Label99: TLabel
      Left = 382
      Top = 24
      Width = 18
      Height = 19
      Caption = #1076#1041
    end
    object Label100: TLabel
      Left = 24
      Top = 24
      Width = 191
      Height = 19
      Caption = #1055#1086#1090#1077#1088#1080' '#1088#1072#1089#1087#1088#1086#1089#1090#1088#1072#1085#1077#1085#1080#1103':'
    end
    object Label101: TLabel
      Left = 24
      Top = 64
      Width = 115
      Height = 19
      Caption = #1044#1088#1091#1075#1080#1077' '#1087#1086#1090#1077#1088#1080':'
    end
    object Label102: TLabel
      Left = 382
      Top = 64
      Width = 18
      Height = 19
      Caption = #1076#1041
    end
    object etPFDSpreadingFactor: TEdit
      Left = 290
      Top = 16
      Width = 90
      Height = 27
      TabOrder = 0
      Text = '10'
      OnExit = etPFDSpreadingFactorExit
    end
    object etPFDOtherLosses: TEdit
      Left = 290
      Top = 56
      Width = 90
      Height = 27
      TabOrder = 1
      Text = '10'
      OnExit = etPFDOtherLossesExit
    end
    object STButton4: TSTButton
      Left = 418
      Top = 18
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
      OnClick = BitBtn39Click
    end
  end
  object gbPFDReceiver: TGroupBox
    Left = 0
    Top = 321
    Width = 533
    Height = 120
    Align = alTop
    Caption = #1061#1072#1088#1072#1082#1090#1077#1088#1080#1089#1090#1080#1082#1080' '#1087#1088#1080#1077#1084#1085#1080#1082#1072
    TabOrder = 3
    object Label103: TLabel
      Left = 382
      Top = 48
      Width = 27
      Height = 19
      Caption = #1076#1041#1080
    end
    object Label104: TLabel
      Left = 16
      Top = 48
      Width = 250
      Height = 19
      Caption = #1052#1072#1082#1089#1080#1084#1072#1083#1100#1085#1086#1077' '#1091#1089#1080#1083#1077#1085#1080#1077' '#1072#1085#1090#1077#1085#1085#1099':'
    end
    object Label105: TLabel
      Left = 16
      Top = 88
      Width = 258
      Height = 19
      Caption = #1054#1090#1085#1086#1089#1080#1090#1077#1083#1100#1085#1086#1077' '#1091#1089#1080#1083#1077#1085#1080#1077' '#1072#1085#1090#1077#1085#1085#1099':'
    end
    object Label106: TLabel
      Left = 382
      Top = 88
      Width = 18
      Height = 19
      Caption = #1076#1041
    end
    object etPFDReceivePeakGain: TEdit
      Left = 290
      Top = 40
      Width = 90
      Height = 27
      Enabled = False
      TabOrder = 0
      Text = '10'
      OnExit = etPFDReceivePeakGainExit
    end
    object etPFDReceiveRelativeGain: TEdit
      Left = 290
      Top = 80
      Width = 90
      Height = 27
      TabOrder = 1
      Text = '-10'
      OnExit = etPFDReceiveRelativeGainExit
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
      TabOrder = 2
      OnClick = cbPFDIncludeReceiveGainClick
    end
    object btnPFDReceivePeakGain: TSTButton
      Left = 418
      Top = 42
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
      OnClick = btnPFDReceivePeakGainClick
    end
    object btnPFDReceiveRelativeGain: TSTButton
      Left = 418
      Top = 82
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
      OnClick = btnPFDReceiveRelativeGainClick
    end
  end
  object gbPFDPFD: TGroupBox
    Left = 0
    Top = 441
    Width = 533
    Height = 64
    Align = alTop
    Caption = #1055#1055#1052
    Color = clBtnFace
    ParentColor = False
    TabOrder = 4
    object Label107: TLabel
      Left = 382
      Top = 16
      Width = 146
      Height = 38
      Caption = #1076#1041#1042#1090'/'#1084'^2 '#1074' '#1101#1090#1072#1083#1086#1085'. '#1087#1086#1083#1086#1089#1077' '#1095#1072#1089#1090#1086#1090
      WordWrap = True
    end
    object Label108: TLabel
      Left = 50
      Top = 16
      Width = 144
      Height = 19
      Caption = #1055#1088#1080#1085#1080#1084#1072#1077#1084#1072#1103' '#1055#1055#1052':'
    end
    object lPFDReceivedEPFD: TLabel
      Left = 50
      Top = 16
      Width = 154
      Height = 19
      Caption = #1055#1088#1080#1085#1080#1084#1072#1077#1084#1072#1103' '#1069#1055#1055#1052':'
    end
    object etPFDPFD: TEdit
      Left = 290
      Top = 16
      Width = 90
      Height = 27
      TabOrder = 0
      Text = '10'
    end
  end
end
