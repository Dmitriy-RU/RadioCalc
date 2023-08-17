object fAzimuthElevationAngle: TfAzimuthElevationAngle
  Left = 340
  Top = 96
  HelpContext = 1000003000
  BorderStyle = bsDialog
  Caption = #1056#1072#1089#1095#1077#1090' '#1072#1079#1080#1084#1091#1090#1072' '#1080' '#1091#1075#1083#1072' '#1084#1077#1089#1090#1072' '#1050#1057' '#1086#1090#1085#1086#1089#1080#1090#1077#1083#1100#1085#1086' '#1084#1077#1089#1090#1086#1087#1086#1083#1086#1078#1077#1085#1080#1103' '#1047#1057
  ClientHeight = 382
  ClientWidth = 398
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Arial'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 16
  object GroupBox3: TGroupBox
    Left = 0
    Top = 0
    Width = 398
    Height = 382
    Align = alClient
    Caption = #1048#1089#1093#1086#1076#1085#1099#1077' '#1076#1072#1085#1085#1099#1077
    Color = clBtnFace
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Arial'
    Font.Style = [fsBold]
    ParentColor = False
    ParentFont = False
    TabOrder = 0
    object pc: TPageControl
      Left = 2
      Top = 18
      Width = 394
      Height = 247
      ActivePage = tsDegreesOnly
      Align = alTop
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      Style = tsFlatButtons
      TabOrder = 0
      object tsDegreesOnly: TTabSheet
        Caption = #1043#1088#1072#1076#1091#1089#1099' '#1080' '#1076#1086#1083#1080' '#1075#1088#1072#1076#1091#1089#1086#1074
        OnShow = tsDegreesOnlyShow
        object Label34: TLabel
          Left = 368
          Top = 32
          Width = 7
          Height = 16
          Caption = 'o'
        end
        object Label45: TLabel
          Left = 16
          Top = 43
          Width = 160
          Height = 16
          Caption = #1064#1080#1088#1086#1090#1072' '#1047#1057' (-90...90, '#1075#1088#1072#1076'.)'
        end
        object Label50: TLabel
          Left = 368
          Top = 56
          Width = 7
          Height = 16
          Caption = 'o'
        end
        object Label51: TLabel
          Left = 16
          Top = 67
          Width = 177
          Height = 16
          Caption = #1044#1086#1083#1075#1086#1090#1072' '#1047#1057' (-180...180, '#1075#1088#1072#1076'.)'
        end
        object Label55: TLabel
          Left = 368
          Top = 104
          Width = 7
          Height = 16
          Caption = 'o'
        end
        object Label75: TLabel
          Left = 368
          Top = 128
          Width = 7
          Height = 16
          Caption = 'o'
        end
        object Label78: TLabel
          Left = 16
          Top = 19
          Width = 92
          Height = 16
          Caption = #1042#1099#1089#1086#1090#1072' '#1047#1057' ('#1082#1084')'
        end
        object Label79: TLabel
          Left = 16
          Top = 115
          Width = 169
          Height = 16
          Caption = #1064#1080#1088#1086#1090#1072' '#1048#1057#1047' (-90...90, '#1075#1088#1072#1076'.)'
        end
        object Label81: TLabel
          Left = 16
          Top = 91
          Width = 101
          Height = 16
          Caption = #1042#1099#1089#1086#1090#1072' '#1048#1057#1047' ('#1082#1084')'
        end
        object Label93: TLabel
          Left = 368
          Top = 152
          Width = 7
          Height = 16
          Caption = 'o'
        end
        object Label95: TLabel
          Left = 368
          Top = 176
          Width = 7
          Height = 16
          Caption = 'o'
        end
        object Label1: TLabel
          Left = 368
          Top = 16
          Width = 15
          Height = 16
          Caption = #1082#1084
        end
        object Label2: TLabel
          Left = 368
          Top = 88
          Width = 15
          Height = 16
          Caption = #1082#1084
        end
        object etStnLat: TEdit
          Left = 208
          Top = 40
          Width = 140
          Height = 24
          TabOrder = 1
          Text = '0'
        end
        object UpDown20: TUpDown
          Left = 348
          Top = 40
          Width = 16
          Height = 24
          Associate = etStnLat
          Min = -90
          Max = 90
          TabOrder = 8
        end
        object etStnLong: TEdit
          Left = 208
          Top = 64
          Width = 140
          Height = 24
          TabOrder = 2
          Text = '0'
        end
        object UpDown28: TUpDown
          Left = 348
          Top = 64
          Width = 16
          Height = 24
          Associate = etStnLong
          Min = -180
          Max = 180
          TabOrder = 9
        end
        object etStnHeightDegreesOnly: TEdit
          Left = 208
          Top = 16
          Width = 140
          Height = 24
          TabOrder = 0
          Text = '0'
        end
        object UpDown30: TUpDown
          Left = 348
          Top = 16
          Width = 16
          Height = 24
          Associate = etStnHeightDegreesOnly
          Max = 32000
          TabOrder = 10
        end
        object etSatLat: TEdit
          Left = 208
          Top = 112
          Width = 140
          Height = 24
          TabOrder = 4
          Text = '0'
        end
        object UpDown32: TUpDown
          Left = 348
          Top = 112
          Width = 16
          Height = 24
          Associate = etSatLat
          Min = -90
          Max = 90
          TabOrder = 11
        end
        object etSatLong: TEdit
          Left = 208
          Top = 136
          Width = 140
          Height = 24
          TabOrder = 5
          Text = '0'
        end
        object udSatLong: TUpDown
          Left = 348
          Top = 136
          Width = 16
          Height = 24
          Associate = etSatLong
          Min = -180
          Max = 180
          TabOrder = 13
        end
        object etSatHeightDegreesOnly: TEdit
          Left = 208
          Top = 88
          Width = 140
          Height = 24
          TabOrder = 3
          Text = '0'
        end
        object UpDown48: TUpDown
          Left = 348
          Top = 88
          Width = 16
          Height = 24
          Associate = etSatHeightDegreesOnly
          Max = 32000
          TabOrder = 12
        end
        object etElevation: TEdit
          Left = 208
          Top = 160
          Width = 140
          Height = 24
          Enabled = False
          TabOrder = 6
          Text = '0'
        end
        object udElevation: TUpDown
          Left = 348
          Top = 160
          Width = 16
          Height = 24
          Associate = etElevation
          Enabled = False
          Max = 90
          TabOrder = 14
        end
        object etAzimuth: TEdit
          Left = 208
          Top = 184
          Width = 140
          Height = 24
          Enabled = False
          TabOrder = 7
          Text = '0'
        end
        object udAzimuth: TUpDown
          Left = 348
          Top = 184
          Width = 16
          Height = 24
          Associate = etAzimuth
          Enabled = False
          Max = 360
          TabOrder = 15
        end
        object rbElevationDegreesOnly: TRadioButton
          Left = 0
          Top = 163
          Width = 193
          Height = 17
          Caption = #1059#1075#1086#1083' '#1084#1077#1089#1090#1072' (0...90, '#1075#1088#1072#1076'.)'
          TabOrder = 16
          OnClick = rbElevationDegreesOnlyClick
        end
        object rbAzimuthDegreesOnly: TRadioButton
          Left = 0
          Top = 187
          Width = 201
          Height = 17
          Caption = #1040#1079#1080#1084#1091#1090' (0...360, '#1075#1088#1072#1076'.)'
          TabOrder = 17
          OnClick = rbAzimuthDegreesOnlyClick
        end
        object rbSatLongDegreesOnly: TRadioButton
          Left = 0
          Top = 139
          Width = 208
          Height = 17
          Caption = #1044#1086#1083#1075#1086#1090#1072' '#1048#1057#1047' (-180...180, '#1075#1088#1072#1076'.)'
          Checked = True
          TabOrder = 18
          TabStop = True
          OnClick = rbSatLongDegreesOnlyClick
        end
      end
      object tsDegreesMinutes: TTabSheet
        Caption = #1043#1088#1072#1076#1091#1089#1099', '#1084#1080#1085#1091#1090#1099', '#1089#1077#1082#1091#1085#1076#1099
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        ImageIndex = 1
        ParentFont = False
        OnShow = tsDegreesMinutesShow
        object Label56: TLabel
          Left = 251
          Top = 40
          Width = 7
          Height = 16
          Caption = 'o'
        end
        object Label59: TLabel
          Left = 307
          Top = 40
          Width = 7
          Height = 37
          Caption = #39
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -35
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label60: TLabel
          Left = 363
          Top = 40
          Width = 11
          Height = 37
          Caption = '"'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -35
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label61: TLabel
          Left = 251
          Top = 64
          Width = 7
          Height = 16
          Caption = 'o'
        end
        object Label62: TLabel
          Left = 307
          Top = 64
          Width = 7
          Height = 37
          Caption = #39
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -35
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label63: TLabel
          Left = 363
          Top = 64
          Width = 11
          Height = 37
          Caption = '"'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -35
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label67: TLabel
          Left = 251
          Top = 112
          Width = 7
          Height = 16
          Caption = 'o'
        end
        object Label68: TLabel
          Left = 307
          Top = 112
          Width = 7
          Height = 37
          Caption = #39
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -35
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label69: TLabel
          Left = 363
          Top = 112
          Width = 11
          Height = 37
          Caption = '"'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -35
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label86: TLabel
          Left = 251
          Top = 136
          Width = 7
          Height = 16
          Caption = 'o'
        end
        object Label87: TLabel
          Left = 307
          Top = 136
          Width = 7
          Height = 37
          Caption = #39
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -35
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label88: TLabel
          Left = 363
          Top = 136
          Width = 11
          Height = 37
          Caption = '"'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -35
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label57: TLabel
          Left = 16
          Top = 43
          Width = 160
          Height = 16
          Caption = #1064#1080#1088#1086#1090#1072' '#1047#1057' (-90...90, '#1075#1088#1072#1076'.)'
        end
        object Label58: TLabel
          Left = 16
          Top = 67
          Width = 177
          Height = 16
          Caption = #1044#1086#1083#1075#1086#1090#1072' '#1047#1057' (-180...180, '#1075#1088#1072#1076'.)'
        end
        object Label80: TLabel
          Left = 16
          Top = 19
          Width = 92
          Height = 16
          Caption = #1042#1099#1089#1086#1090#1072' '#1047#1057' ('#1082#1084')'
        end
        object Label82: TLabel
          Left = 16
          Top = 115
          Width = 169
          Height = 16
          Caption = #1064#1080#1088#1086#1090#1072' '#1048#1057#1047' (-90...90, '#1075#1088#1072#1076'.)'
        end
        object Label83: TLabel
          Left = 16
          Top = 91
          Width = 101
          Height = 16
          Caption = #1042#1099#1089#1086#1090#1072' '#1048#1057#1047' ('#1082#1084')'
        end
        object Label84: TLabel
          Left = 251
          Top = 160
          Width = 7
          Height = 16
          Caption = 'o'
        end
        object Label85: TLabel
          Left = 307
          Top = 160
          Width = 7
          Height = 37
          Caption = #39
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -35
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label96: TLabel
          Left = 363
          Top = 160
          Width = 11
          Height = 37
          Caption = '"'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -35
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label97: TLabel
          Left = 251
          Top = 184
          Width = 7
          Height = 16
          Caption = 'o'
        end
        object Label98: TLabel
          Left = 307
          Top = 184
          Width = 7
          Height = 37
          Caption = #39
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -35
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label99: TLabel
          Left = 363
          Top = 184
          Width = 11
          Height = 37
          Caption = '"'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -35
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label4: TLabel
          Left = 368
          Top = 16
          Width = 15
          Height = 16
          Caption = #1082#1084
        end
        object Label6: TLabel
          Left = 368
          Top = 88
          Width = 15
          Height = 16
          Caption = #1082#1084
        end
        object etStnLatDegrees: TEdit
          Left = 208
          Top = 40
          Width = 25
          Height = 24
          TabOrder = 1
          Text = '0'
        end
        object UpDown34: TUpDown
          Left = 233
          Top = 40
          Width = 16
          Height = 24
          Associate = etStnLatDegrees
          Min = -90
          Max = 90
          TabOrder = 20
        end
        object etStnLatMinutes: TEdit
          Left = 264
          Top = 40
          Width = 25
          Height = 24
          TabOrder = 2
          Text = '0'
        end
        object UpDown35: TUpDown
          Left = 289
          Top = 40
          Width = 16
          Height = 24
          Associate = etStnLatMinutes
          Max = 59
          TabOrder = 21
        end
        object etStnLatSeconds: TEdit
          Left = 320
          Top = 40
          Width = 25
          Height = 24
          TabOrder = 3
          Text = '0'
        end
        object UpDown36: TUpDown
          Left = 345
          Top = 40
          Width = 16
          Height = 24
          Associate = etStnLatSeconds
          Max = 59
          TabOrder = 22
        end
        object etStnLongDegrees: TEdit
          Left = 208
          Top = 64
          Width = 25
          Height = 24
          TabOrder = 4
          Text = '0'
        end
        object UpDown37: TUpDown
          Left = 233
          Top = 64
          Width = 16
          Height = 24
          Associate = etStnLongDegrees
          Min = -180
          Max = 180
          TabOrder = 23
        end
        object etStnLongMinutes: TEdit
          Left = 264
          Top = 64
          Width = 25
          Height = 24
          TabOrder = 5
          Text = '0'
        end
        object UpDown38: TUpDown
          Left = 289
          Top = 64
          Width = 16
          Height = 24
          Associate = etStnLongMinutes
          Max = 59
          TabOrder = 24
        end
        object etStnLongSeconds: TEdit
          Left = 320
          Top = 64
          Width = 25
          Height = 24
          TabOrder = 6
          Text = '0'
        end
        object UpDown39: TUpDown
          Left = 345
          Top = 64
          Width = 16
          Height = 24
          Associate = etStnLongSeconds
          Max = 59
          TabOrder = 25
        end
        object etSatLatDegrees: TEdit
          Left = 208
          Top = 112
          Width = 25
          Height = 24
          TabOrder = 8
          Text = '0'
        end
        object UpDown43: TUpDown
          Left = 233
          Top = 112
          Width = 16
          Height = 24
          Associate = etSatLatDegrees
          Min = -90
          Max = 90
          TabOrder = 26
        end
        object etSatLatMinutes: TEdit
          Left = 264
          Top = 112
          Width = 25
          Height = 24
          TabOrder = 9
          Text = '0'
        end
        object UpDown44: TUpDown
          Left = 289
          Top = 112
          Width = 16
          Height = 24
          Associate = etSatLatMinutes
          Max = 59
          TabOrder = 27
        end
        object etSatLatSeconds: TEdit
          Left = 320
          Top = 112
          Width = 25
          Height = 24
          TabOrder = 10
          Text = '0'
        end
        object UpDown45: TUpDown
          Left = 345
          Top = 112
          Width = 16
          Height = 24
          Associate = etSatLatSeconds
          Max = 59
          TabOrder = 28
        end
        object etSatLongDegrees: TEdit
          Left = 208
          Top = 136
          Width = 25
          Height = 24
          TabOrder = 11
          Text = '0'
        end
        object udSatLongDegrees: TUpDown
          Left = 233
          Top = 136
          Width = 16
          Height = 24
          Associate = etSatLongDegrees
          Min = -180
          Max = 180
          TabOrder = 29
        end
        object etSatLongMinutes: TEdit
          Left = 264
          Top = 136
          Width = 25
          Height = 24
          TabOrder = 12
          Text = '0'
        end
        object udSatLongMinutes: TUpDown
          Left = 289
          Top = 136
          Width = 16
          Height = 24
          Associate = etSatLongMinutes
          Max = 59
          TabOrder = 30
        end
        object etSatLongSeconds: TEdit
          Left = 320
          Top = 136
          Width = 25
          Height = 24
          TabOrder = 13
          Text = '0'
        end
        object udSatLongSeconds: TUpDown
          Left = 345
          Top = 136
          Width = 16
          Height = 24
          Associate = etSatLongSeconds
          Max = 59
          TabOrder = 31
        end
        object rbElevationDegreesMinutes: TRadioButton
          Left = 0
          Top = 163
          Width = 249
          Height = 17
          Caption = #1059#1075#1086#1083' '#1084#1077#1089#1090#1072' (0...90, '#1075#1088#1072#1076'.)'
          TabOrder = 34
          OnClick = rbElevationDegreesMinutesClick
        end
        object rbAzimuthDegreesMinutes: TRadioButton
          Left = 0
          Top = 187
          Width = 241
          Height = 17
          Caption = #1040#1079#1080#1084#1091#1090' (0...360, '#1075#1088#1072#1076'.)'
          TabOrder = 33
          OnClick = rbAzimuthDegreesMinutesClick
        end
        object rbSatLongDegreesMinutes: TRadioButton
          Left = 0
          Top = 139
          Width = 205
          Height = 17
          Caption = #1044#1086#1083#1075#1086#1090#1072' '#1048#1057#1047' (-180...180, '#1075#1088#1072#1076'.)'
          Checked = True
          TabOrder = 32
          TabStop = True
          OnClick = rbSatLongDegreesMinutesClick
        end
        object etElevationDegrees: TEdit
          Left = 208
          Top = 160
          Width = 25
          Height = 24
          Enabled = False
          TabOrder = 14
          Text = '0'
        end
        object udElevationDegrees: TUpDown
          Left = 233
          Top = 160
          Width = 16
          Height = 24
          Associate = etElevationDegrees
          Enabled = False
          Max = 90
          TabOrder = 35
        end
        object etElevationMinutes: TEdit
          Left = 264
          Top = 160
          Width = 25
          Height = 24
          Enabled = False
          TabOrder = 15
          Text = '0'
        end
        object udElevationMinutes: TUpDown
          Left = 289
          Top = 160
          Width = 16
          Height = 24
          Associate = etElevationMinutes
          Enabled = False
          Max = 59
          TabOrder = 36
        end
        object etElevationSeconds: TEdit
          Left = 320
          Top = 160
          Width = 25
          Height = 24
          Enabled = False
          TabOrder = 16
          Text = '0'
        end
        object udElevationSeconds: TUpDown
          Left = 345
          Top = 160
          Width = 16
          Height = 24
          Associate = etElevationSeconds
          Enabled = False
          Max = 59
          TabOrder = 37
        end
        object etAzimuthDegrees: TEdit
          Left = 208
          Top = 184
          Width = 25
          Height = 24
          Enabled = False
          TabOrder = 17
          Text = '0'
        end
        object udAzimuthDegrees: TUpDown
          Left = 233
          Top = 184
          Width = 16
          Height = 24
          Associate = etAzimuthDegrees
          Enabled = False
          Max = 360
          TabOrder = 38
        end
        object etAzimuthMinutes: TEdit
          Left = 264
          Top = 184
          Width = 25
          Height = 24
          Enabled = False
          TabOrder = 18
          Text = '0'
        end
        object udAzimuthMinutes: TUpDown
          Left = 289
          Top = 184
          Width = 16
          Height = 24
          Associate = etAzimuthMinutes
          Enabled = False
          Max = 59
          TabOrder = 39
        end
        object etAzimuthSeconds: TEdit
          Left = 320
          Top = 184
          Width = 25
          Height = 24
          Enabled = False
          TabOrder = 19
          Text = '0'
        end
        object udAzimuthSeconds: TUpDown
          Left = 345
          Top = 184
          Width = 16
          Height = 24
          Associate = etAzimuthSeconds
          Enabled = False
          Max = 59
          TabOrder = 40
        end
        object etStnHeightDegreesMinutes: TEdit
          Left = 208
          Top = 16
          Width = 140
          Height = 24
          TabOrder = 0
          Text = '0'
        end
        object UpDown1: TUpDown
          Left = 348
          Top = 16
          Width = 16
          Height = 24
          Associate = etStnHeightDegreesMinutes
          Max = 32000
          TabOrder = 41
        end
        object etSatHeightDegreesMinutes: TEdit
          Left = 208
          Top = 88
          Width = 140
          Height = 24
          TabOrder = 7
          Text = '0'
        end
        object UpDown3: TUpDown
          Left = 348
          Top = 88
          Width = 16
          Height = 24
          Associate = etSatHeightDegreesMinutes
          Max = 32000
          TabOrder = 42
        end
      end
    end
    object Memo: TMemo
      Left = 8
      Top = 272
      Width = 281
      Height = 97
      Ctl3D = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = []
      Lines.Strings = (
        '')
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 1
    end
    object STButton1: TSTButton
      Left = 296
      Top = 344
      Width = 79
      Height = 20
      BorderStyle = sbsSingle
      Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      TabOrder = 2
      OnClick = btnCalculateClick
    end
  end
end
