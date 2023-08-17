object fCalculation: TfCalculation
  Left = 313
  Top = 192
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'fCalculation'
  ClientHeight = 278
  ClientWidth = 589
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -16
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 20
  object pcCalculation: TPageControl
    Left = 0
    Top = 0
    Width = 589
    Height = 278
    ActivePage = tsdbabs
    Align = alClient
    Style = tsFlatButtons
    TabOrder = 0
    object tsdbabs: TTabSheet
      Caption = 'dB-Abs'
      TabVisible = False
      object gbdbabs: TGroupBox
        Left = 0
        Top = 0
        Width = 581
        Height = 268
        Align = alClient
        TabOrder = 0
        object Label109: TLabel
          Left = 8
          Top = 48
          Width = 164
          Height = 19
          Caption = #1040#1073#1089#1086#1083#1102#1090#1085#1072#1103' '#1074#1077#1083#1080#1095#1080#1085#1072
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label110: TLabel
          Left = 392
          Top = 48
          Width = 165
          Height = 19
          Caption = #1042#1077#1083#1080#1095#1080#1085#1072' '#1074' '#1076#1077#1094#1080#1073#1077#1083#1072#1093
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label56: TLabel
          Left = 73
          Top = 16
          Width = 406
          Height = 19
          Caption = #1055#1077#1088#1077#1074#1086#1076' '#1072#1073#1089#1086#1083#1102#1090#1085#1099#1093' '#1074#1077#1083#1080#1095#1080#1085' '#1074' '#1086#1090#1085#1086#1089#1080#1090#1077#1083#1100#1085#1099#1077
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object etdBAbsPAbs: TEdit
          Left = 32
          Top = 72
          Width = 121
          Height = 28
          TabOrder = 0
          Text = '1'
          OnKeyPress = OnKeyPress
        end
        object etdBAbsPdB: TEdit
          Left = 424
          Top = 72
          Width = 121
          Height = 28
          TabOrder = 1
          Text = '0'
          OnKeyPress = OnKeyPress
        end
        object STButton18: TSTButton
          Left = 224
          Top = 56
          Width = 136
          Height = 22
          BorderStyle = sbsSingle
          Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100' >>'
          Color = clBtnFace
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Verdana'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 2
          OnClick = btndBAbsPAbstoPdBClick
        end
        object STButton19: TSTButton
          Left = 224
          Top = 88
          Width = 136
          Height = 22
          BorderStyle = sbsSingle
          Caption = '<< '#1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
          Color = clBtnFace
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Verdana'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 3
          OnClick = btndBAbsPdBtoPAbsClick
        end
      end
    end
    object tsFreqWave: TTabSheet
      Caption = 'Freq-Wave'
      ImageIndex = 1
      TabVisible = False
      object gbFreqWave: TGroupBox
        Left = 0
        Top = 0
        Width = 581
        Height = 268
        Align = alClient
        TabOrder = 0
        object Label3: TLabel
          Left = 48
          Top = 48
          Width = 58
          Height = 19
          Caption = #1063#1072#1089#1090#1086#1090#1072
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label4: TLabel
          Left = 432
          Top = 48
          Width = 97
          Height = 19
          Caption = #1044#1083#1080#1085#1072' '#1074#1086#1083#1085#1099
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label5: TLabel
          Left = 178
          Top = 32
          Width = 222
          Height = 19
          Caption = #1057#1082#1086#1088#1086#1089#1090#1100' '#1089#1074#1077#1090#1072' c=2.998e8 '#1084'/'#1089
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object gbFreqWaveUnits: TGroupBox
          Left = 32
          Top = 112
          Width = 89
          Height = 89
          Caption = #1045#1076#1080#1085#1080#1094#1099
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 2
          object rbFreqWaveUnitsGHz: TRadioButton
            Left = 8
            Top = 16
            Width = 50
            Height = 17
            Caption = #1043#1043#1094
            Checked = True
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            TabStop = True
          end
          object rbFreqWaveUnitsMHz: TRadioButton
            Left = 8
            Top = 32
            Width = 50
            Height = 17
            Caption = #1052#1043#1094
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
          end
          object rbFreqWaveUnitsKHz: TRadioButton
            Left = 8
            Top = 48
            Width = 50
            Height = 17
            Caption = #1050#1043#1094
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 2
          end
          object rbFreqWaveUnitsHz: TRadioButton
            Left = 8
            Top = 64
            Width = 50
            Height = 17
            Caption = #1043#1094
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 3
          end
        end
        object gbFreqWaveUnitsKm: TGroupBox
          Left = 448
          Top = 112
          Width = 89
          Height = 89
          Caption = #1045#1076#1080#1085#1080#1094#1099
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 3
          object rbFreqWaveUnitsKm: TRadioButton
            Left = 8
            Top = 16
            Width = 50
            Height = 17
            Caption = #1082#1084
            Checked = True
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            TabStop = True
          end
          object gbFreqWaveUnitsm: TRadioButton
            Left = 8
            Top = 32
            Width = 50
            Height = 17
            Caption = #1084
            TabOrder = 1
          end
          object rbFreqWaveUnitscm: TRadioButton
            Left = 8
            Top = 48
            Width = 50
            Height = 17
            Caption = #1089#1084
            TabOrder = 2
          end
          object rbFreqWaveUnitsmm: TRadioButton
            Left = 8
            Top = 64
            Width = 50
            Height = 17
            Caption = #1084#1084
            TabOrder = 3
          end
        end
        object etFreqWaveFrequency: TEdit
          Left = 24
          Top = 72
          Width = 121
          Height = 28
          TabOrder = 0
          Text = '0'
          OnKeyPress = OnKeyPress
        end
        object etFreqWaveWavelength: TEdit
          Left = 424
          Top = 72
          Width = 121
          Height = 28
          TabOrder = 1
          Text = '0'
          OnKeyPress = OnKeyPress
        end
        object btnFreqWaveFreqtoWave: TSTButton
          Left = 232
          Top = 56
          Width = 136
          Height = 22
          BorderStyle = sbsSingle
          Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100' >>'
          Color = clBtnFace
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Verdana'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 4
          OnClick = btnFreqWaveFreqtoWaveClick
        end
        object btnFreqWaveWaveToFreq: TSTButton
          Left = 232
          Top = 88
          Width = 136
          Height = 22
          BorderStyle = sbsSingle
          Caption = '<< '#1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
          Color = clBtnFace
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Verdana'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 5
          OnClick = btnFreqWaveWaveToFreqClick
        end
      end
    end
    object tsSpreadLoss: TTabSheet
      Caption = 'SpreadLoss'
      ImageIndex = 2
      TabVisible = False
      object GroupBox3: TGroupBox
        Left = 0
        Top = 0
        Width = 581
        Height = 268
        Align = alClient
        Caption = #1056#1072#1089#1095#1077#1090' '#1087#1086#1090#1077#1088#1100' '#1088#1072#1089#1087#1088#1086#1089#1090#1088#1072#1085#1077#1085#1080#1103
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        object Label6: TLabel
          Left = 40
          Top = 48
          Width = 88
          Height = 19
          Caption = #1056#1072#1089#1089#1090#1086#1103#1085#1080#1077':'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label7: TLabel
          Left = 40
          Top = 80
          Width = 191
          Height = 19
          Caption = #1055#1086#1090#1077#1088#1080' '#1088#1072#1089#1087#1088#1086#1089#1090#1088#1072#1085#1077#1085#1080#1103':'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label8: TLabel
          Left = 376
          Top = 48
          Width = 18
          Height = 19
          Caption = #1082#1084
        end
        object Label9: TLabel
          Left = 376
          Top = 80
          Width = 18
          Height = 19
          Caption = #1076#1041
        end
        object etSpreadLossDistance: TEdit
          Left = 248
          Top = 40
          Width = 121
          Height = 27
          TabOrder = 0
          Text = '0'
          OnKeyPress = OnKeyPress
        end
        object etSpreadLossSpreadingLoss: TEdit
          Left = 248
          Top = 72
          Width = 121
          Height = 27
          TabOrder = 1
          Text = '0'
          OnKeyPress = OnKeyPress
        end
        object STButton2: TSTButton
          Left = 416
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
          TabOrder = 2
          OnClick = btnSpreadLossDistanceClick
        end
        object STButton5: TSTButton
          Left = 416
          Top = 75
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
          OnClick = btnSpreadLossSpreadingLossClick
        end
      end
    end
    object tsPathLoss: TTabSheet
      Caption = 'PathLoss'
      ImageIndex = 3
      TabVisible = False
      object gbPathLoss: TGroupBox
        Left = 0
        Top = 0
        Width = 581
        Height = 268
        Align = alClient
        Caption = #1056#1072#1089#1095#1077#1090' '#1087#1086#1090#1077#1088#1100' '#1088#1072#1089#1087#1088#1086#1089#1090#1088#1072#1085#1077#1085#1080#1103' '#1074' '#1089#1074#1086#1073#1086#1076#1085#1086#1084' '#1087#1088#1086#1089#1090#1088#1072#1085#1089#1090#1074#1077
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        object Label10: TLabel
          Left = 392
          Top = 48
          Width = 18
          Height = 19
          Caption = #1082#1084
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label11: TLabel
          Left = 40
          Top = 48
          Width = 88
          Height = 19
          Caption = #1056#1072#1089#1089#1090#1086#1103#1085#1080#1077':'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label12: TLabel
          Left = 40
          Top = 80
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
        object Label13: TLabel
          Left = 40
          Top = 208
          Width = 203
          Height = 38
          Caption = #1055#1086#1090#1077#1088#1080' '#1088#1072#1089#1087#1088#1086#1089#1090#1088#1072#1085#1077#1085#1080#1103' '#1074' '#1089#1074#1086#1073#1086#1076#1085#1086#1084' '#1087#1088#1086#1089#1090#1088#1072#1085#1089#1090#1074#1077':'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          WordWrap = True
        end
        object Label14: TLabel
          Left = 400
          Top = 224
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
        object etPathLossDistance: TEdit
          Left = 264
          Top = 40
          Width = 121
          Height = 27
          TabOrder = 0
          Text = '20'
          OnKeyPress = OnKeyPress
        end
        object etPathLossFrequency: TEdit
          Left = 264
          Top = 72
          Width = 121
          Height = 27
          TabOrder = 1
          Text = '0'
          OnKeyPress = OnKeyPress
        end
        object gbPathLossUnits: TGroupBox
          Left = 280
          Top = 104
          Width = 89
          Height = 89
          Caption = #1045#1076#1080#1085#1080#1094#1099
          TabOrder = 2
          object rbPathLossUnitsGHz: TRadioButton
            Left = 8
            Top = 16
            Width = 50
            Height = 17
            Caption = #1043#1043#1094
            Checked = True
            TabOrder = 0
            TabStop = True
          end
          object rbPathLossUnitsMHz: TRadioButton
            Left = 8
            Top = 32
            Width = 50
            Height = 17
            Caption = #1052#1043#1094
            TabOrder = 1
          end
          object rbPathLossUnitsKHz: TRadioButton
            Left = 8
            Top = 48
            Width = 50
            Height = 17
            Caption = #1050#1043#1094
            TabOrder = 2
          end
          object rbPathLossUnitsHz: TRadioButton
            Left = 8
            Top = 64
            Width = 50
            Height = 17
            Caption = #1043#1094
            TabOrder = 3
          end
        end
        object etPathLossPathLoss: TEdit
          Left = 272
          Top = 216
          Width = 121
          Height = 27
          TabOrder = 3
          Text = '0'
          OnKeyPress = OnKeyPress
        end
        object STButton6: TSTButton
          Left = 448
          Top = 40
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
          OnClick = btnPathLossDistanceClick
        end
        object STButton7: TSTButton
          Left = 448
          Top = 72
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
          OnClick = btnPathLOssFrequencyClick
        end
        object STButton8: TSTButton
          Left = 448
          Top = 216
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
          TabOrder = 6
          OnClick = btnPathLossPathLossClick
        end
      end
    end
    object tsNoiseTemp: TTabSheet
      Caption = 'NoiseTemp'
      ImageIndex = 4
      TabVisible = False
      object gbNoiseTemp: TGroupBox
        Left = 0
        Top = 0
        Width = 581
        Height = 268
        Align = alClient
        TabOrder = 0
        object Label15: TLabel
          Left = 126
          Top = 24
          Width = 330
          Height = 20
          Caption = #1055#1086#1089#1090#1086#1103#1085#1085#1072#1103' '#1041#1086#1083#1100#1094#1084#1072#1085#1072' k=-228.6 '#1076#1041#1042#1090'/'#1050'/'#1043#1094
        end
        object Label16: TLabel
          Left = 24
          Top = 83
          Width = 211
          Height = 20
          Caption = #1052#1086#1097#1085#1086#1089#1090#1100' '#1090#1077#1087#1083#1086#1074#1086#1075#1086' '#1096#1091#1084#1072':'
        end
        object Label17: TLabel
          Left = 24
          Top = 118
          Width = 174
          Height = 20
          Caption = #1064#1091#1084#1086#1074#1072#1103' '#1090#1077#1084#1087#1077#1088#1072#1090#1091#1088#1072':'
        end
        object Label18: TLabel
          Left = 24
          Top = 153
          Width = 122
          Height = 20
          Caption = #1064#1080#1088#1080#1085#1072' '#1087#1086#1083#1086#1089#1099':'
        end
        object Label19: TLabel
          Left = 400
          Top = 85
          Width = 42
          Height = 20
          Caption = #1076#1041#1042#1090
        end
        object Label20: TLabel
          Left = 400
          Top = 119
          Width = 10
          Height = 20
          Caption = 'K'
        end
        object Label21: TLabel
          Left = 400
          Top = 152
          Width = 18
          Height = 20
          Caption = #1043#1094
        end
        object Label75: TLabel
          Left = 392
          Top = 112
          Width = 6
          Height = 13
          Caption = 'o'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object etNoiseTempThermalNoise: TEdit
          Left = 264
          Top = 78
          Width = 121
          Height = 28
          TabOrder = 0
          Text = '0'
          OnKeyPress = OnKeyPress
        end
        object etNoiseTempTemperature: TEdit
          Left = 264
          Top = 113
          Width = 121
          Height = 28
          TabOrder = 1
          Text = '0'
          OnKeyPress = OnKeyPress
        end
        object etNoiseTempBandwidth: TEdit
          Left = 264
          Top = 148
          Width = 121
          Height = 28
          TabOrder = 2
          Text = '200'
          OnKeyPress = OnKeyPress
        end
        object STButton10: TSTButton
          Left = 464
          Top = 117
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
          OnClick = btnNoiseTempTemperatureClick
        end
        object STButton11: TSTButton
          Left = 464
          Top = 152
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
          OnClick = btnNoiseTempBandwidthClick
        end
        object STButton9: TSTButton
          Left = 464
          Top = 80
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
          OnClick = btnNoiseTempThermalNoiseClick
        end
      end
    end
    object tsPeriod: TTabSheet
      Caption = 'Period'
      ImageIndex = 5
      TabVisible = False
      object gbPeriod: TGroupBox
        Left = 0
        Top = 0
        Width = 581
        Height = 268
        Align = alClient
        TabOrder = 0
        object Label22: TLabel
          Left = 32
          Top = 32
          Width = 160
          Height = 38
          Caption = #1042#1099#1089#1086#1090#1072' '#1089#1087#1091#1090#1085#1080#1082#1072' '#1085#1072#1076' '#1087#1086#1074#1077#1088#1093#1085#1086#1089#1090#1100#1102' '#1047#1077#1084#1083#1080':'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          WordWrap = True
        end
        object Label23: TLabel
          Left = 32
          Top = 88
          Width = 116
          Height = 19
          Caption = #1056#1072#1076#1080#1091#1089' '#1086#1088#1073#1080#1090#1099':'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label24: TLabel
          Left = 32
          Top = 144
          Width = 219
          Height = 19
          Caption = #1055#1077#1088#1080#1086#1076' '#1086#1073#1088#1072#1097#1077#1085#1080#1103' '#1089#1087#1091#1090#1085#1080#1082#1072':'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object etPeriodStationHeight: TEdit
          Left = 304
          Top = 24
          Width = 121
          Height = 28
          TabOrder = 0
          Text = '0'
          OnExit = etPeriodStationHeightExit
          OnKeyPress = OnKeyPress
        end
        object etPeriodStationHeightUnit: TEdit
          Left = 448
          Top = 24
          Width = 41
          Height = 27
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
          Text = #1082#1084
        end
        object etPeriodRadiusOfOrbit: TEdit
          Left = 304
          Top = 80
          Width = 121
          Height = 28
          TabOrder = 2
          Text = '0'
          OnExit = etPeriodRadiusOfOrbitExit
          OnKeyPress = OnKeyPress
        end
        object etPeriodRadiusOfOrbitUnit: TEdit
          Left = 448
          Top = 80
          Width = 41
          Height = 27
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 3
          Text = #1082#1084
        end
        object etPeriodPeriodOfCircOrb: TEdit
          Left = 304
          Top = 136
          Width = 121
          Height = 28
          TabOrder = 4
          Text = '0'
          OnExit = etPeriodPeriodOfCircOrbExit
          OnKeyPress = OnKeyPress
        end
        object etPeriodPeriodOfCircOrbUnit: TEdit
          Left = 448
          Top = 136
          Width = 41
          Height = 27
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 5
          Text = #1084#1080#1085
        end
      end
    end
    object tsAngles: TTabSheet
      Caption = 'Angles'
      ImageIndex = 6
      TabVisible = False
      object gbAngles: TGroupBox
        Left = 0
        Top = 0
        Width = 581
        Height = 268
        Align = alClient
        TabOrder = 0
        object Label25: TLabel
          Left = 32
          Top = 64
          Width = 159
          Height = 38
          Caption = #1042#1099#1089#1086#1090#1072' '#1089#1087#1091#1090#1085#1080#1082#1072' '#1085#1072#1076' '#1087#1086#1074#1077#1088#1093#1085#1086#1089#1090#1100#1102' '#1079#1077#1084#1083#1080':'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          WordWrap = True
        end
        object Label26: TLabel
          Left = 32
          Top = 120
          Width = 203
          Height = 19
          Caption = #1059#1075#1086#1083' '#1084#1077#1089#1090#1072' '#1089' '#1079#1077#1084#1085#1086#1081' '#1090#1086#1095#1082#1080':'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label27: TLabel
          Left = 32
          Top = 160
          Width = 132
          Height = 19
          Caption = #1059#1075#1086#1083' '#1089#1086' '#1089#1087#1091#1090#1085#1080#1082#1072':'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label28: TLabel
          Left = 32
          Top = 200
          Width = 216
          Height = 19
          Caption = #1056#1072#1089#1089#1090#1086#1103#1085#1080#1077' '#1076#1086' '#1079#1077#1084#1085#1086#1081' '#1090#1086#1095#1082#1080':'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label29: TLabel
          Left = 448
          Top = 24
          Width = 117
          Height = 38
          Alignment = taCenter
          Caption = #1047#1072#1092#1080#1082#1089#1080#1088#1086#1074#1072#1090#1100' '#1087#1077#1088#1077#1084#1077#1085#1085#1091#1102
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          WordWrap = True
        end
        object etAnglesSatelliteHeight: TEdit
          Left = 264
          Top = 72
          Width = 121
          Height = 28
          TabOrder = 0
          Text = '0'
          OnExit = etAnglesSatelliteHeightExit
          OnKeyPress = OnKeyPress
        end
        object etAnglesSatelliteHeightUnit: TEdit
          Left = 408
          Top = 72
          Width = 49
          Height = 27
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
          Text = #1082#1084
        end
        object etAnglesElevationAngle: TEdit
          Left = 264
          Top = 112
          Width = 121
          Height = 28
          TabOrder = 2
          Text = '0'
          OnExit = etAnglesElevationAngleExit
          OnKeyPress = OnKeyPress
        end
        object etAnglesElevationAngleUnit: TEdit
          Left = 408
          Top = 112
          Width = 49
          Height = 27
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 3
          Text = #1075#1088#1072#1076'.'
        end
        object etAnglesAngleAtSatellite: TEdit
          Left = 264
          Top = 152
          Width = 121
          Height = 28
          TabOrder = 4
          Text = '0'
          OnExit = etAnglesAngleAtSatelliteExit
          OnKeyPress = OnKeyPress
        end
        object etAnglesAngleAtSatelliteUnit: TEdit
          Left = 408
          Top = 152
          Width = 49
          Height = 27
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 5
          Text = #1075#1088#1072#1076'.'
        end
        object etAnglesDistanceToEarth: TEdit
          Left = 264
          Top = 192
          Width = 121
          Height = 28
          TabOrder = 6
          Text = '0'
          OnExit = etAnglesDistanceToEarthExit
          OnKeyPress = OnKeyPress
        end
        object etAnglesDistanceToEarthUnit: TEdit
          Left = 408
          Top = 192
          Width = 49
          Height = 27
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 7
          Text = #1082#1084
        end
        object rbAnglesSatelliteHeight: TRadioButton
          Left = 504
          Top = 72
          Width = 20
          Height = 17
          Checked = True
          TabOrder = 8
          TabStop = True
        end
        object rbAnglesElevationAngle: TRadioButton
          Left = 504
          Top = 112
          Width = 20
          Height = 17
          TabOrder = 9
        end
        object rbAnglesAngleAtSatellite: TRadioButton
          Left = 504
          Top = 152
          Width = 20
          Height = 17
          TabOrder = 10
        end
        object rbAnglesDistanceToEarth: TRadioButton
          Left = 504
          Top = 192
          Width = 20
          Height = 17
          TabOrder = 11
        end
      end
    end
    object tsGMax: TTabSheet
      Caption = 'GMax'
      ImageIndex = 7
      TabVisible = False
      object gbGMax: TGroupBox
        Left = 0
        Top = 0
        Width = 581
        Height = 268
        Align = alClient
        Color = clBtnFace
        ParentColor = False
        TabOrder = 0
        object Label30: TLabel
          Left = 24
          Top = 139
          Width = 136
          Height = 19
          Caption = #1044#1080#1072#1084#1077#1090#1088' '#1072#1085#1090#1077#1085#1085#1099':'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label31: TLabel
          Left = 24
          Top = 174
          Width = 222
          Height = 38
          Caption = #1050#1086#1101#1092#1092#1080#1094#1080#1077#1085#1090' '#1080#1089#1087#1086#1083#1100#1079#1086#1074#1072#1085#1080#1103' '#1087#1086#1074#1077#1088#1093#1085#1086#1089#1090#1080':'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          WordWrap = True
        end
        object Label32: TLabel
          Left = 24
          Top = 225
          Width = 183
          Height = 19
          Caption = #1052#1072#1082#1089#1080#1084#1072#1083#1100#1085#1086#1077' '#1091#1089#1080#1083#1077#1085#1080#1077':'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label33: TLabel
          Left = 424
          Top = 141
          Width = 10
          Height = 19
          Caption = #1084
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label35: TLabel
          Left = 424
          Top = 224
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
        object Label37: TLabel
          Left = 24
          Top = 19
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
        object etGMaxDishSize: TEdit
          Left = 296
          Top = 134
          Width = 121
          Height = 28
          TabOrder = 2
          Text = '1'
          OnKeyPress = OnKeyPress
        end
        object etGmaxEfficiency: TEdit
          Left = 296
          Top = 177
          Width = 121
          Height = 28
          TabOrder = 3
          Text = '0'
          OnExit = etGmaxEfficiencyExit
          OnKeyPress = OnKeyPress
        end
        object etGmaxPeakGain: TEdit
          Left = 296
          Top = 220
          Width = 121
          Height = 28
          TabOrder = 4
          Text = '0'
          OnKeyPress = OnKeyPress
        end
        object gbGMaxUnits: TGroupBox
          Left = 312
          Top = 40
          Width = 89
          Height = 89
          Caption = #1045#1076#1080#1085#1080#1094#1099
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
          object rbGmaxUnitsGHz: TRadioButton
            Left = 8
            Top = 16
            Width = 50
            Height = 17
            Caption = #1043#1043#1094
            Checked = True
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            TabStop = True
          end
          object rbGmaxUnitsMHz: TRadioButton
            Left = 8
            Top = 32
            Width = 50
            Height = 17
            Caption = #1052#1043#1094
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
          end
          object rbGmaxUnitsKHz: TRadioButton
            Left = 8
            Top = 48
            Width = 50
            Height = 17
            Caption = #1050#1043#1094
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 2
          end
          object rbGmaxUnitsHz: TRadioButton
            Left = 8
            Top = 64
            Width = 50
            Height = 17
            Caption = #1043#1094
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 3
          end
        end
        object etGMaxFrequency: TEdit
          Left = 296
          Top = 14
          Width = 121
          Height = 28
          TabOrder = 0
          Text = '0'
          OnKeyPress = OnKeyPress
        end
        object STButton1: TSTButton
          Left = 464
          Top = 16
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
          OnClick = btnGmaxFrequencyClick
        end
        object btnGMaxDishSize: TSTButton
          Left = 464
          Top = 144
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
          TabOrder = 6
          OnClick = btnGMaxDishSizeClick
        end
        object STButton3: TSTButton
          Left = 464
          Top = 184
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
          TabOrder = 7
          OnClick = btnGmaxEfficiencyClick
        end
        object STButton4: TSTButton
          Left = 464
          Top = 224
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
          TabOrder = 8
          OnClick = btnGmaxPeakGainClick
        end
      end
    end
    object tsTheta3dB: TTabSheet
      Caption = 'Theta3dB'
      ImageIndex = 8
      TabVisible = False
      object gbTheta3dB: TGroupBox
        Left = 0
        Top = 0
        Width = 581
        Height = 268
        Align = alClient
        TabOrder = 0
        object Label34: TLabel
          Left = 24
          Top = 51
          Width = 140
          Height = 38
          Caption = #1052#1072#1082#1089#1080#1084#1072#1083#1100#1085#1086#1077' '#1091#1089#1080#1083#1077#1085#1080#1077' '#1072#1085#1090#1077#1085#1085#1099':'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          WordWrap = True
        end
        object Label36: TLabel
          Left = 24
          Top = 102
          Width = 222
          Height = 38
          Caption = #1050#1086#1101#1092#1092#1080#1094#1080#1077#1085#1090' '#1080#1089#1087#1086#1083#1100#1079#1086#1074#1072#1085#1080#1103' '#1087#1086#1074#1077#1088#1093#1085#1086#1089#1090#1080':'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          WordWrap = True
        end
        object Label38: TLabel
          Left = 24
          Top = 153
          Width = 174
          Height = 38
          Caption = #1064#1080#1088#1080#1085#1072' '#1076#1080#1072#1075#1088#1072#1084#1084#1099' '#1087#1086' '#1087#1086#1083#1086#1074#1080#1085#1085#1086#1081' '#1084#1086#1097#1085#1086#1089#1090#1080':'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          WordWrap = True
        end
        object Label39: TLabel
          Left = 408
          Top = 53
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
        object Label41: TLabel
          Left = 408
          Top = 152
          Width = 38
          Height = 19
          Caption = #1075#1088#1072#1076'.'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object etTheta3dBPeakGain: TEdit
          Left = 272
          Top = 46
          Width = 121
          Height = 28
          TabOrder = 0
          Text = '0'
          OnKeyPress = OnKeyPress
        end
        object etTheta3dBEfficiency: TEdit
          Left = 272
          Top = 97
          Width = 121
          Height = 28
          TabOrder = 1
          Text = '0'
          OnExit = etTheta3dBEfficiencyExit
          OnKeyPress = OnKeyPress
        end
        object etTheta3dBHalfPowerBW: TEdit
          Left = 272
          Top = 148
          Width = 121
          Height = 28
          Hint = #1064#1080#1088#1080#1085#1072' '#1076#1080#1072#1075#1088#1072#1084#1084#1099' '#1085#1072#1087#1088#1072#1074#1083#1077#1085#1085#1086#1089#1090#1080' '#1087#1086' '#1091#1088#1086#1074#1085#1102' '#1087#1086#1083#1086#1074#1080#1085#1085#1086#1081' '#1084#1086#1097#1085#1086#1089#1090#1080
          ParentShowHint = False
          ShowHint = True
          TabOrder = 2
          Text = '0'
          OnKeyPress = OnKeyPress
        end
        object btnTheta3dBPeakGain: TSTButton
          Left = 464
          Top = 48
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
          OnClick = btnTheta3dBPeakGainClick
        end
        object btnTheta3dBEfficiency: TSTButton
          Left = 464
          Top = 104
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
          OnClick = btnTheta3dBEfficiencyClick
        end
        object btnTheta3dBHalfPowerBW: TSTButton
          Left = 464
          Top = 160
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
          OnClick = btnTheta3dBHalfPowerBWClick
        end
      end
    end
    object tsGRel: TTabSheet
      Caption = 'GRel'
      ImageIndex = 9
      TabVisible = False
      object GroupBox6: TGroupBox
        Left = 0
        Top = 0
        Width = 581
        Height = 268
        Align = alClient
        TabOrder = 0
        object Label42: TLabel
          Left = 16
          Top = 174
          Width = 123
          Height = 20
          Caption = #1042#1085#1077#1086#1089#1077#1074#1086#1081' '#1091#1075#1086#1083':'
        end
        object Label43: TLabel
          Left = 16
          Top = 121
          Width = 176
          Height = 40
          Caption = #1064#1080#1088#1080#1085#1072' '#1076#1080#1072#1075#1088#1072#1084#1084#1099' '#1087#1086' '#1087#1086#1083#1086#1074#1080#1085#1085#1086#1081' '#1084#1086#1097#1085#1086#1089#1090#1080':'
          WordWrap = True
        end
        object Label44: TLabel
          Left = 408
          Top = 133
          Width = 40
          Height = 20
          Caption = #1075#1088#1072#1076'.'
        end
        object Label45: TLabel
          Left = 408
          Top = 224
          Width = 22
          Height = 20
          Caption = #1076#1041
        end
        object Label46: TLabel
          Left = 408
          Top = 69
          Width = 31
          Height = 20
          Caption = #1076#1041#1080
        end
        object Label47: TLabel
          Left = 16
          Top = 67
          Width = 191
          Height = 40
          Caption = #1052#1072#1082#1089#1080#1084#1072#1083#1100#1085#1086#1077' '#1091#1089#1080#1083#1077#1085#1080#1077' '#1072#1085#1090#1077#1085#1085#1099':'
          WordWrap = True
        end
        object Label48: TLabel
          Left = 16
          Top = 19
          Width = 222
          Height = 40
          Caption = #1042#1072#1088#1080#1072#1085#1090' '#1088#1072#1089#1095#1077#1090#1072' '#1076#1080#1072#1075#1088#1072#1084#1084#1099' '#1085#1072#1087#1088#1072#1074#1083#1077#1085#1085#1086#1089#1090#1080' '#1072#1085#1090#1077#1085#1085#1099':'
          WordWrap = True
        end
        object Label40: TLabel
          Left = 16
          Top = 214
          Width = 198
          Height = 20
          Caption = #1054#1090#1085#1086#1089#1080#1090#1077#1083#1100#1085#1086#1077' '#1091#1089#1080#1083#1077#1085#1080#1077':'
        end
        object Label49: TLabel
          Left = 408
          Top = 181
          Width = 40
          Height = 20
          Caption = #1075#1088#1072#1076'.'
        end
        object etGRelHalfPowerBW: TEdit
          Left = 248
          Top = 126
          Width = 153
          Height = 28
          Hint = #1064#1080#1088#1080#1085#1072' '#1076#1080#1072#1075#1088#1072#1084#1084#1099' '#1085#1072#1087#1088#1072#1074#1083#1077#1085#1085#1086#1089#1090#1080' '#1087#1086' '#1091#1088#1086#1074#1085#1102' '#1087#1086#1083#1086#1074#1080#1085#1085#1086#1081' '#1084#1086#1097#1085#1086#1089#1090#1080
          ParentShowHint = False
          ShowHint = True
          TabOrder = 2
          Text = '0'
          OnKeyPress = OnKeyPress
        end
        object etGRelOffaxisAngle: TEdit
          Left = 248
          Top = 169
          Width = 153
          Height = 28
          Hint = #1059#1075#1086#1083' '#1074#1085#1077#1086#1089#1077#1074#1086#1075#1086' '#1091#1089#1080#1083#1077#1085#1080#1103
          ParentShowHint = False
          ShowHint = True
          TabOrder = 3
          Text = '0'
          OnKeyPress = OnKeyPress
        end
        object etGRelRelativeGain: TEdit
          Left = 248
          Top = 212
          Width = 153
          Height = 28
          TabOrder = 4
          Text = '0'
          OnKeyPress = OnKeyPress
        end
        object etGRelPeakGain: TEdit
          Left = 248
          Top = 70
          Width = 153
          Height = 28
          Enabled = False
          TabOrder = 1
          Text = '0'
        end
        object cbGRelPattern: TComboBox
          Left = 248
          Top = 24
          Width = 153
          Height = 28
          ItemHeight = 20
          ItemIndex = 0
          TabOrder = 0
          Text = #1055#1072#1088#1072#1073#1086#1083#1080#1095#1077#1089#1082#1072#1103
          OnChange = cbGRelPatternChange
          Items.Strings = (
            #1055#1072#1088#1072#1073#1086#1083#1080#1095#1077#1089#1082#1072#1103
            '29-25log(phi)'
            '32-25log(phi)')
        end
        object etGRelEfficiency: TEdit
          Left = 248
          Top = 246
          Width = 153
          Height = 28
          Enabled = False
          TabOrder = 5
          Text = '0'
          Visible = False
        end
        object btnGRelHalfPowerBW: TSTButton
          Left = 456
          Top = 132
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
          TabOrder = 6
          OnClick = btnGRelHalfPowerBWClick
        end
        object btnGRelOffaxisAngle: TSTButton
          Left = 456
          Top = 172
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
          TabOrder = 7
          OnClick = btnGRelOffaxisAngleClick
        end
        object STButton14: TSTButton
          Left = 456
          Top = 212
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
          TabOrder = 8
          OnClick = btnGRelRelativeGainClick
        end
      end
    end
    object tsGdivT: TTabSheet
      Caption = 'GdivT'
      ImageIndex = 10
      TabVisible = False
      object GroupBox7: TGroupBox
        Left = 0
        Top = 0
        Width = 581
        Height = 268
        Align = alClient
        TabOrder = 0
        object Label50: TLabel
          Left = 24
          Top = 51
          Width = 182
          Height = 38
          Caption = #1052#1072#1082#1089#1080#1084#1072#1083#1100#1085#1086#1077' '#1091#1089#1080#1083#1077#1085#1080#1077' '#1072#1085#1090#1077#1085#1085#1099':'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          WordWrap = True
        end
        object Label51: TLabel
          Left = 24
          Top = 110
          Width = 101
          Height = 19
          Caption = #1058#1077#1084#1087#1077#1088#1072#1090#1091#1088#1072':'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label52: TLabel
          Left = 24
          Top = 145
          Width = 206
          Height = 19
          Caption = #1044#1086#1073#1088#1086#1090#1085#1086#1089#1090#1100' '#1085#1072' '#1087#1088#1080#1077#1084' G/T:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label53: TLabel
          Left = 384
          Top = 61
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
        object Label54: TLabel
          Left = 384
          Top = 144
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
        object Label55: TLabel
          Left = 392
          Top = 104
          Width = 9
          Height = 19
          Caption = 'K'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label57: TLabel
          Left = 384
          Top = 96
          Width = 6
          Height = 13
          Caption = 'o'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object etGdivTPeakGain: TEdit
          Left = 256
          Top = 54
          Width = 121
          Height = 28
          TabOrder = 0
          Text = '0'
          OnKeyPress = OnKeyPress
        end
        object etGdivTTemperature: TEdit
          Left = 256
          Top = 97
          Width = 121
          Height = 28
          TabOrder = 1
          Text = '0'
          OnKeyPress = OnKeyPress
        end
        object etGdivTGdivT: TEdit
          Left = 256
          Top = 140
          Width = 121
          Height = 28
          TabOrder = 2
          Text = '0'
          OnKeyPress = OnKeyPress
        end
        object STButton12: TSTButton
          Left = 464
          Top = 56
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
          OnClick = btnGdivTPeakGainClick
        end
        object STButton13: TSTButton
          Left = 464
          Top = 104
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
          OnClick = btnGdivTTemperatureClick
        end
        object STButton15: TSTButton
          Left = 464
          Top = 144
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
          OnClick = btnGdivTGdivTClick
        end
      end
    end
  end
  object MainMenu1: TMainMenu
    Left = 8
    Top = 8
    object Help1: TMenuItem
      Caption = #1055#1086#1084#1086#1097#1100
      OnClick = Help1Click
    end
  end
end
