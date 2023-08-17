object fCalculation: TfCalculation
  Left = 229
  Top = 164
  BorderStyle = bsSingle
  Caption = 'fCalculation'
  ClientHeight = 328
  ClientWidth = 589
  Color = 14155735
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
    Height = 273
    ActivePage = tsTheta3dB
    Align = alTop
    TabOrder = 0
    object tsdbabs: TTabSheet
      Caption = 'dB-Abs'
      TabVisible = False
      object gbdbabs: TGroupBox
        Left = 0
        Top = 0
        Width = 581
        Height = 263
        Align = alClient
        TabOrder = 0
        object Label109: TLabel
          Left = 32
          Top = 48
          Width = 75
          Height = 20
          Caption = #1042#1077#1083#1080#1095#1080#1085#1072
        end
        object Label110: TLabel
          Left = 392
          Top = 48
          Width = 174
          Height = 20
          Caption = #1042#1077#1083#1080#1095#1080#1085#1072' '#1074' '#1076#1077#1094#1080#1073#1077#1083#1072#1093
        end
        object Label111: TLabel
          Left = 127
          Top = 144
          Width = 326
          Height = 40
          Alignment = taCenter
          Caption = 
            #1056#1072#1089#1095#1077#1090' '#1085#1077#1084#1086#1097#1085#1086#1089#1090#1085#1099#1093' '#1093#1072#1088#1072#1082#1090#1077#1088#1080#1089#1090#1080#1082' ('#1085#1072#1087#1088#1103#1078#1077#1085#1085#1086#1089#1090#1100', '#1085#1072#1087#1088#1103#1078#1077#1085#1080#1077', '#1090#1086 +
            #1082')'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          WordWrap = True
        end
        object Label56: TLabel
          Left = 140
          Top = 16
          Width = 301
          Height = 20
          Caption = #1056#1072#1089#1095#1077#1090' '#1084#1086#1097#1085#1086#1089#1090#1085#1099#1093' '#1093#1072#1088#1072#1082#1090#1077#1088#1080#1089#1090#1080#1082
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Bevel1: TBevel
          Left = 32
          Top = 120
          Width = 513
          Height = 18
          Shape = bsBottomLine
        end
        object Label1: TLabel
          Left = 40
          Top = 184
          Width = 75
          Height = 20
          Caption = #1042#1077#1083#1080#1095#1080#1085#1072
        end
        object Label2: TLabel
          Left = 392
          Top = 184
          Width = 174
          Height = 20
          Caption = #1042#1077#1083#1080#1095#1080#1085#1072' '#1074' '#1076#1077#1094#1080#1073#1077#1083#1072#1093
        end
        object etdBAbsAbs: TEdit
          Left = 16
          Top = 208
          Width = 121
          Height = 28
          TabOrder = 4
          Text = '1'
          OnKeyPress = OnKeyPress
        end
        object etdBAbsdB: TEdit
          Left = 432
          Top = 208
          Width = 121
          Height = 28
          TabOrder = 5
          Text = '0'
          OnKeyPress = OnKeyPress
        end
        object btndBAbsAbsToDb: TBitBtn
          Left = 210
          Top = 192
          Width = 161
          Height = 25
          Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100' >>'
          TabOrder = 6
          OnClick = btndBAbsAbsToDbClick
        end
        object btndBAbsDbToAbs: TBitBtn
          Left = 210
          Top = 224
          Width = 161
          Height = 25
          Caption = '<< '#1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
          TabOrder = 7
          OnClick = btndBAbsDbToAbsClick
        end
        object etdBAbsPAbs: TEdit
          Left = 8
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
        object btndBAbsPAbstoPdB: TBitBtn
          Left = 210
          Top = 56
          Width = 161
          Height = 25
          Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100' >>'
          TabOrder = 2
          OnClick = btndBAbsPAbstoPdBClick
        end
        object btndBAbsPdBtoPAbs: TBitBtn
          Left = 210
          Top = 88
          Width = 161
          Height = 25
          Caption = '<< '#1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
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
        Height = 263
        Align = alClient
        TabOrder = 0
        object Label3: TLabel
          Left = 48
          Top = 48
          Width = 65
          Height = 20
          Caption = #1063#1072#1089#1090#1086#1090#1072
        end
        object Label4: TLabel
          Left = 432
          Top = 48
          Width = 101
          Height = 20
          Caption = #1044#1083#1080#1085#1072' '#1074#1086#1083#1085#1099
        end
        object Label5: TLabel
          Left = 178
          Top = 32
          Width = 226
          Height = 20
          Caption = #1057#1082#1086#1088#1086#1089#1090#1100' '#1089#1074#1077#1090#1072' c=2.998e8 '#1084'/'#1089
        end
        object gbFreqWaveUnits: TGroupBox
          Left = 32
          Top = 112
          Width = 89
          Height = 89
          Caption = #1045#1076#1080#1085#1080#1094#1099
          TabOrder = 4
          object rbFreqWaveUnitsGHz: TRadioButton
            Left = 8
            Top = 16
            Width = 50
            Height = 17
            Caption = #1043#1043#1094
            Checked = True
            TabOrder = 0
            TabStop = True
          end
          object rbFreqWaveUnitsMHz: TRadioButton
            Left = 8
            Top = 32
            Width = 50
            Height = 17
            Caption = #1052#1043#1094
            TabOrder = 1
          end
          object rbFreqWaveUnitsKHz: TRadioButton
            Left = 8
            Top = 48
            Width = 50
            Height = 17
            Caption = #1050#1043#1094
            TabOrder = 2
          end
          object rbFreqWaveUnitsHz: TRadioButton
            Left = 8
            Top = 64
            Width = 50
            Height = 17
            Caption = #1043#1094
            TabOrder = 3
          end
        end
        object gbFreqWaveUnitsKm: TGroupBox
          Left = 448
          Top = 112
          Width = 89
          Height = 89
          Caption = #1045#1076#1080#1085#1080#1094#1099
          TabOrder = 5
          object rbFreqWaveUnitsKm: TRadioButton
            Left = 8
            Top = 16
            Width = 50
            Height = 17
            Caption = #1082#1084
            Checked = True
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
        object btnFreqWaveFreqtoWave: TBitBtn
          Left = 232
          Top = 56
          Width = 129
          Height = 25
          Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100' >>'
          TabOrder = 2
          OnClick = btnFreqWaveFreqtoWaveClick
        end
        object btnFreqWaveWaveToFreq: TBitBtn
          Left = 232
          Top = 88
          Width = 129
          Height = 25
          Caption = '<< '#1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
          TabOrder = 3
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
        Height = 263
        Align = alClient
        Caption = #1056#1072#1089#1095#1077#1090' '#1087#1086#1090#1077#1088#1100' '#1088#1072#1089#1087#1088#1086#1089#1090#1088#1072#1085#1077#1085#1080#1103
        TabOrder = 0
        object Label6: TLabel
          Left = 40
          Top = 48
          Width = 93
          Height = 20
          Caption = #1056#1072#1089#1089#1090#1086#1103#1085#1080#1077':'
        end
        object Label7: TLabel
          Left = 40
          Top = 80
          Width = 198
          Height = 20
          Caption = #1055#1086#1090#1077#1088#1080' '#1088#1072#1089#1087#1088#1086#1089#1090#1088#1072#1085#1077#1085#1080#1103':'
        end
        object Label8: TLabel
          Left = 376
          Top = 48
          Width = 19
          Height = 20
          Caption = #1082#1084
        end
        object Label9: TLabel
          Left = 376
          Top = 80
          Width = 22
          Height = 20
          Caption = #1076#1041
        end
        object etSpreadLossDistance: TEdit
          Left = 248
          Top = 40
          Width = 121
          Height = 28
          TabOrder = 0
          Text = '0'
          OnKeyPress = OnKeyPress
        end
        object etSpreadLossSpreadingLoss: TEdit
          Left = 248
          Top = 72
          Width = 121
          Height = 28
          TabOrder = 1
          Text = '0'
          OnKeyPress = OnKeyPress
        end
        object btnSpreadLossDistance: TBitBtn
          Left = 416
          Top = 40
          Width = 100
          Height = 25
          Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
          TabOrder = 2
          OnClick = btnSpreadLossDistanceClick
        end
        object btnSpreadLossSpreadingLoss: TBitBtn
          Left = 416
          Top = 72
          Width = 100
          Height = 25
          Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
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
        Height = 263
        Align = alClient
        Caption = #1056#1072#1089#1095#1077#1090' '#1087#1086#1090#1077#1088#1100' '#1088#1072#1089#1087#1088#1086#1089#1090#1088#1072#1085#1077#1085#1080#1103' '#1074' '#1089#1074#1086#1073#1086#1076#1085#1086#1084' '#1087#1088#1086#1089#1090#1088#1072#1085#1089#1090#1074#1077
        TabOrder = 0
        object Label10: TLabel
          Left = 392
          Top = 48
          Width = 19
          Height = 20
          Caption = #1082#1084
        end
        object Label11: TLabel
          Left = 40
          Top = 48
          Width = 93
          Height = 20
          Caption = #1056#1072#1089#1089#1090#1086#1103#1085#1080#1077':'
        end
        object Label12: TLabel
          Left = 40
          Top = 80
          Width = 69
          Height = 20
          Caption = #1063#1072#1089#1090#1086#1090#1072':'
        end
        object Label13: TLabel
          Left = 40
          Top = 208
          Width = 207
          Height = 40
          Caption = #1055#1086#1090#1077#1088#1080' '#1088#1072#1089#1087#1088#1086#1089#1090#1088#1072#1085#1077#1085#1080#1103' '#1074' '#1089#1074#1086#1073#1086#1076#1085#1086#1084' '#1087#1088#1086#1089#1090#1088#1072#1085#1089#1090#1074#1077':'
          WordWrap = True
        end
        object Label14: TLabel
          Left = 400
          Top = 224
          Width = 22
          Height = 20
          Caption = #1076#1041
        end
        object etPathLossDistance: TEdit
          Left = 264
          Top = 40
          Width = 121
          Height = 28
          TabOrder = 0
          Text = '20'
          OnKeyPress = OnKeyPress
        end
        object etPathLossFrequency: TEdit
          Left = 264
          Top = 72
          Width = 121
          Height = 28
          TabOrder = 1
          Text = '0'
          OnKeyPress = OnKeyPress
        end
        object btnPathLossDistance: TBitBtn
          Left = 448
          Top = 40
          Width = 100
          Height = 25
          Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
          TabOrder = 4
          OnClick = btnPathLossDistanceClick
        end
        object btnPathLOssFrequency: TBitBtn
          Left = 448
          Top = 72
          Width = 100
          Height = 25
          Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
          TabOrder = 5
          OnClick = btnPathLOssFrequencyClick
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
          Height = 28
          TabOrder = 3
          Text = '0'
          OnKeyPress = OnKeyPress
        end
        object btnPathLossPathLoss: TBitBtn
          Left = 448
          Top = 216
          Width = 100
          Height = 25
          Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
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
        Height = 263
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
        object btnNoiseTempThermalNoise: TBitBtn
          Left = 464
          Top = 74
          Width = 100
          Height = 25
          Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
          TabOrder = 3
          OnClick = btnNoiseTempThermalNoiseClick
        end
        object btnNoiseTempTemperature: TBitBtn
          Left = 464
          Top = 109
          Width = 100
          Height = 25
          Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
          TabOrder = 4
          OnClick = btnNoiseTempTemperatureClick
        end
        object btnNoiseTempBandwidth: TBitBtn
          Left = 464
          Top = 144
          Width = 100
          Height = 25
          Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
          TabOrder = 5
          OnClick = btnNoiseTempBandwidthClick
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
        Height = 263
        Align = alClient
        TabOrder = 0
        object Label22: TLabel
          Left = 32
          Top = 32
          Width = 166
          Height = 40
          Caption = #1042#1099#1089#1086#1090#1072' '#1089#1087#1091#1090#1085#1080#1082#1072' '#1085#1072#1076' '#1087#1086#1074#1077#1088#1093#1085#1086#1089#1090#1100#1102' '#1047#1077#1084#1083#1080':'
          WordWrap = True
        end
        object Label23: TLabel
          Left = 32
          Top = 88
          Width = 118
          Height = 20
          Caption = #1056#1072#1076#1080#1091#1089' '#1086#1088#1073#1080#1090#1099':'
        end
        object Label24: TLabel
          Left = 32
          Top = 144
          Width = 224
          Height = 20
          Caption = #1055#1077#1088#1080#1086#1076' '#1086#1073#1088#1072#1097#1077#1085#1080#1103' '#1089#1087#1091#1090#1085#1080#1082#1072':'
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
          Height = 28
          Enabled = False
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
          Height = 28
          Enabled = False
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
          Height = 28
          Enabled = False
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
        Height = 263
        Align = alClient
        TabOrder = 0
        object Label25: TLabel
          Left = 32
          Top = 64
          Width = 166
          Height = 40
          Caption = #1042#1099#1089#1086#1090#1072' '#1089#1087#1091#1090#1085#1080#1082#1072' '#1085#1072#1076' '#1087#1086#1074#1077#1088#1093#1085#1086#1089#1090#1100#1102' '#1079#1077#1084#1083#1080':'
          WordWrap = True
        end
        object Label26: TLabel
          Left = 32
          Top = 120
          Width = 209
          Height = 20
          Caption = #1059#1075#1086#1083' '#1084#1077#1089#1090#1072' '#1089' '#1079#1077#1084#1085#1086#1081' '#1090#1086#1095#1082#1080':'
        end
        object Label27: TLabel
          Left = 32
          Top = 160
          Width = 133
          Height = 20
          Caption = #1059#1075#1086#1083' '#1089#1086' '#1089#1087#1091#1090#1085#1080#1082#1072':'
        end
        object Label28: TLabel
          Left = 32
          Top = 200
          Width = 224
          Height = 20
          Caption = #1056#1072#1089#1089#1090#1086#1103#1085#1080#1077' '#1076#1086' '#1079#1077#1084#1085#1086#1081' '#1090#1086#1095#1082#1080':'
        end
        object Label29: TLabel
          Left = 440
          Top = 24
          Width = 127
          Height = 40
          Alignment = taCenter
          Caption = #1047#1072#1092#1080#1082#1089#1080#1088#1086#1074#1072#1090#1100' '#1087#1077#1088#1077#1084#1077#1085#1085#1091#1102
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
          Height = 28
          Enabled = False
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
          Height = 28
          Enabled = False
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
          Height = 28
          Enabled = False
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
          Height = 28
          Enabled = False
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
        Height = 263
        Align = alClient
        TabOrder = 0
        object Label30: TLabel
          Left = 24
          Top = 139
          Width = 141
          Height = 20
          Caption = #1044#1080#1072#1084#1077#1090#1088' '#1072#1085#1090#1077#1085#1085#1099':'
        end
        object Label31: TLabel
          Left = 24
          Top = 174
          Width = 236
          Height = 40
          Caption = #1050#1086#1101#1092#1092#1080#1094#1080#1077#1085#1090' '#1080#1089#1087#1086#1083#1100#1079#1086#1074#1072#1085#1080#1103' '#1087#1086#1074#1077#1088#1093#1085#1086#1089#1090#1080':'
          WordWrap = True
        end
        object Label32: TLabel
          Left = 24
          Top = 225
          Width = 191
          Height = 20
          Caption = #1052#1072#1082#1089#1080#1084#1072#1083#1100#1085#1086#1077' '#1091#1089#1080#1083#1077#1085#1080#1077':'
        end
        object Label33: TLabel
          Left = 424
          Top = 141
          Width = 11
          Height = 20
          Caption = #1084
        end
        object Label35: TLabel
          Left = 424
          Top = 224
          Width = 31
          Height = 20
          Caption = #1076#1041#1080
        end
        object Label37: TLabel
          Left = 24
          Top = 19
          Width = 69
          Height = 20
          Caption = #1063#1072#1089#1090#1086#1090#1072':'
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
        object btnGMaxDishSize: TBitBtn
          Left = 464
          Top = 138
          Width = 100
          Height = 25
          Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
          TabOrder = 6
          OnClick = btnGMaxDishSizeClick
        end
        object btnGmaxEfficiency: TBitBtn
          Left = 464
          Top = 181
          Width = 100
          Height = 25
          Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
          TabOrder = 7
          OnClick = btnGmaxEfficiencyClick
        end
        object btnGmaxPeakGain: TBitBtn
          Left = 464
          Top = 224
          Width = 100
          Height = 25
          Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
          TabOrder = 8
          OnClick = btnGmaxPeakGainClick
        end
        object gbGMaxUnits: TGroupBox
          Left = 312
          Top = 40
          Width = 89
          Height = 89
          Caption = #1045#1076#1080#1085#1080#1094#1099
          TabOrder = 1
          object rbGmaxUnitsGHz: TRadioButton
            Left = 8
            Top = 16
            Width = 50
            Height = 17
            Caption = #1043#1043#1094
            Checked = True
            TabOrder = 0
            TabStop = True
          end
          object rbGmaxUnitsMHz: TRadioButton
            Left = 8
            Top = 32
            Width = 50
            Height = 17
            Caption = #1052#1043#1094
            TabOrder = 1
          end
          object rbGmaxUnitsKHz: TRadioButton
            Left = 8
            Top = 48
            Width = 50
            Height = 17
            Caption = #1050#1043#1094
            TabOrder = 2
          end
          object rbGmaxUnitsHz: TRadioButton
            Left = 8
            Top = 64
            Width = 50
            Height = 17
            Caption = #1043#1094
            TabOrder = 3
          end
        end
        object btnGmaxFrequency: TBitBtn
          Left = 464
          Top = 18
          Width = 100
          Height = 25
          Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
          TabOrder = 5
          OnClick = btnGmaxFrequencyClick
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
        Height = 263
        Align = alClient
        TabOrder = 0
        object Label34: TLabel
          Left = 24
          Top = 51
          Width = 143
          Height = 40
          Caption = #1052#1072#1082#1089#1080#1084#1072#1083#1100#1085#1086#1077' '#1091#1089#1080#1083#1077#1085#1080#1077' '#1072#1085#1090#1077#1085#1085#1099':'
          WordWrap = True
        end
        object Label36: TLabel
          Left = 24
          Top = 102
          Width = 232
          Height = 40
          Caption = #1050#1086#1101#1092#1092#1080#1094#1080#1077#1085#1090' '#1080#1089#1087#1086#1083#1100#1079#1086#1074#1072#1085#1080#1103' '#1087#1086#1074#1077#1088#1093#1085#1086#1089#1090#1080':'
          WordWrap = True
        end
        object Label38: TLabel
          Left = 24
          Top = 153
          Width = 176
          Height = 40
          Caption = #1064#1080#1088#1080#1085#1072' '#1076#1080#1072#1075#1088#1072#1084#1084#1099' '#1087#1086' '#1087#1086#1083#1086#1074#1080#1085#1085#1086#1081' '#1084#1086#1097#1085#1086#1089#1090#1080':'
          WordWrap = True
        end
        object Label39: TLabel
          Left = 408
          Top = 53
          Width = 31
          Height = 20
          Caption = #1076#1041#1080
        end
        object Label41: TLabel
          Left = 408
          Top = 152
          Width = 40
          Height = 20
          Caption = #1075#1088#1072#1076'.'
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
        object btnTheta3dBPeakGain: TBitBtn
          Left = 464
          Top = 42
          Width = 100
          Height = 25
          Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
          TabOrder = 3
          OnClick = btnTheta3dBPeakGainClick
        end
        object btnTheta3dBEfficiency: TBitBtn
          Left = 464
          Top = 101
          Width = 100
          Height = 25
          Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
          TabOrder = 4
          OnClick = btnTheta3dBEfficiencyClick
        end
        object btnTheta3dBHalfPowerBW: TBitBtn
          Left = 464
          Top = 152
          Width = 100
          Height = 25
          Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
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
        Height = 263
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
        object btnGRelHalfPowerBW: TBitBtn
          Left = 456
          Top = 130
          Width = 100
          Height = 25
          Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
          TabOrder = 5
          OnClick = btnGRelHalfPowerBWClick
        end
        object btnGRelOffaxisAngle: TBitBtn
          Left = 456
          Top = 173
          Width = 100
          Height = 25
          Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
          TabOrder = 6
          OnClick = btnGRelOffaxisAngleClick
        end
        object btnGRelRelativeGain: TBitBtn
          Left = 456
          Top = 216
          Width = 100
          Height = 25
          Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
          TabOrder = 7
          OnClick = btnGRelRelativeGainClick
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
          TabOrder = 8
          Text = '0'
          Visible = False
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
        Height = 263
        Align = alClient
        TabOrder = 0
        object Label50: TLabel
          Left = 24
          Top = 51
          Width = 191
          Height = 40
          Caption = #1052#1072#1082#1089#1080#1084#1072#1083#1100#1085#1086#1077' '#1091#1089#1080#1083#1077#1085#1080#1077' '#1072#1085#1090#1077#1085#1085#1099':'
          WordWrap = True
        end
        object Label51: TLabel
          Left = 24
          Top = 110
          Width = 103
          Height = 20
          Caption = #1058#1077#1084#1087#1077#1088#1072#1090#1091#1088#1072':'
        end
        object Label52: TLabel
          Left = 24
          Top = 145
          Width = 208
          Height = 20
          Caption = #1044#1086#1073#1088#1086#1090#1085#1086#1089#1090#1100' '#1085#1072' '#1087#1088#1080#1077#1084' G/T:'
        end
        object Label53: TLabel
          Left = 384
          Top = 61
          Width = 31
          Height = 20
          Caption = #1076#1041#1080
        end
        object Label54: TLabel
          Left = 384
          Top = 144
          Width = 22
          Height = 20
          Caption = #1076#1041
        end
        object Label55: TLabel
          Left = 392
          Top = 104
          Width = 10
          Height = 20
          Caption = 'K'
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
        object btnGdivTPeakGain: TBitBtn
          Left = 464
          Top = 58
          Width = 100
          Height = 25
          Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
          TabOrder = 3
          OnClick = btnGdivTPeakGainClick
        end
        object btnGdivTTemperature: TBitBtn
          Left = 464
          Top = 101
          Width = 100
          Height = 25
          Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
          TabOrder = 4
          OnClick = btnGdivTTemperatureClick
        end
        object btnGdivTGdivT: TBitBtn
          Left = 464
          Top = 144
          Width = 100
          Height = 25
          Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
          TabOrder = 5
          OnClick = btnGdivTGdivTClick
        end
      end
    end
  end
  object BitBtn1: TBitBtn
    Left = 249
    Top = 288
    Width = 90
    Height = 30
    Caption = '&'#1042#1099#1093#1086#1076
    TabOrder = 1
    Kind = bkClose
  end
  object MainMenu1: TMainMenu
    Left = 8
    Top = 264
    object Help1: TMenuItem
      Caption = #1055#1086#1084#1086#1097#1100
    end
  end
end
