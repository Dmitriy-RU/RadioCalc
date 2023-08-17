object fAzimuthElevationAngle: TfAzimuthElevationAngle
  Left = 215
  Top = 155
  BorderStyle = bsDialog
  Caption = #1056#1072#1089#1095#1077#1090' '#1072#1079#1080#1084#1091#1090#1072' '#1080' '#1091#1075#1083#1072' '#1084#1077#1089#1090#1072' '#1047#1057' '#1086#1090#1085#1086#1089#1080#1090#1077#1083#1100#1085#1086' '#1084#1077#1089#1090#1086#1087#1086#1083#1086#1078#1077#1085#1080#1103' '#1050#1057
  ClientHeight = 493
  ClientWidth = 466
  Color = 14155735
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -16
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 20
  object BitBtn3: TBitBtn
    Left = 188
    Top = 456
    Width = 90
    Height = 30
    Caption = '&'#1042#1099#1093#1086#1076
    TabOrder = 0
    Kind = bkClose
  end
  object GroupBox3: TGroupBox
    Left = 0
    Top = 0
    Width = 466
    Height = 441
    Align = alTop
    Caption = #1048#1089#1093#1086#1076#1085#1099#1077' '#1076#1072#1085#1085#1099#1077
    TabOrder = 1
    object pc: TPageControl
      Left = 2
      Top = 22
      Width = 462
      Height = 306
      ActivePage = tsDegreesOnly
      Align = alTop
      TabOrder = 0
      object tsDegreesOnly: TTabSheet
        Caption = #1043#1088#1072#1076#1091#1089#1099' '#1080' '#1076#1086#1083#1080' '#1075#1088#1072#1076#1091#1089#1086#1074
        OnShow = tsDegreesOnlyShow
        object Label34: TLabel
          Left = 416
          Top = 40
          Width = 9
          Height = 20
          Caption = 'o'
        end
        object Label45: TLabel
          Left = 16
          Top = 51
          Width = 199
          Height = 20
          Caption = #1064#1080#1088#1086#1090#1072' '#1047#1057' (-90...90, '#1075#1088#1072#1076'.)'
        end
        object Label50: TLabel
          Left = 416
          Top = 72
          Width = 9
          Height = 20
          Caption = 'o'
        end
        object Label51: TLabel
          Left = 16
          Top = 83
          Width = 224
          Height = 20
          Caption = #1044#1086#1083#1075#1086#1090#1072' '#1047#1057' (-180...180, '#1075#1088#1072#1076'.)'
        end
        object Label55: TLabel
          Left = 416
          Top = 136
          Width = 9
          Height = 20
          Caption = 'o'
        end
        object Label75: TLabel
          Left = 416
          Top = 168
          Width = 9
          Height = 20
          Caption = 'o'
        end
        object Label78: TLabel
          Left = 16
          Top = 19
          Width = 116
          Height = 20
          Caption = #1042#1099#1089#1086#1090#1072' '#1047#1057' ('#1082#1084')'
        end
        object Label79: TLabel
          Left = 16
          Top = 147
          Width = 210
          Height = 20
          Caption = #1064#1080#1088#1086#1090#1072' '#1048#1057#1047' (-90...90, '#1075#1088#1072#1076'.)'
        end
        object Label81: TLabel
          Left = 16
          Top = 115
          Width = 127
          Height = 20
          Caption = #1042#1099#1089#1086#1090#1072' '#1048#1057#1047' ('#1082#1084')'
        end
        object Label93: TLabel
          Left = 416
          Top = 200
          Width = 9
          Height = 20
          Caption = 'o'
        end
        object Label95: TLabel
          Left = 416
          Top = 232
          Width = 9
          Height = 20
          Caption = 'o'
        end
        object Label1: TLabel
          Left = 416
          Top = 24
          Width = 19
          Height = 20
          Caption = #1082#1084
        end
        object Label2: TLabel
          Left = 416
          Top = 120
          Width = 19
          Height = 20
          Caption = #1082#1084
        end
        object etStnLat: TEdit
          Left = 256
          Top = 48
          Width = 140
          Height = 28
          TabOrder = 1
          Text = '0'
        end
        object UpDown20: TUpDown
          Left = 396
          Top = 48
          Width = 16
          Height = 28
          Associate = etStnLat
          TabOrder = 8
        end
        object etStnLong: TEdit
          Left = 256
          Top = 80
          Width = 140
          Height = 28
          TabOrder = 2
          Text = '0'
        end
        object UpDown28: TUpDown
          Left = 396
          Top = 80
          Width = 16
          Height = 28
          Associate = etStnLong
          TabOrder = 9
        end
        object etStnHeightDegreesOnly: TEdit
          Left = 256
          Top = 16
          Width = 140
          Height = 28
          TabOrder = 0
          Text = '0'
        end
        object UpDown30: TUpDown
          Left = 396
          Top = 16
          Width = 16
          Height = 28
          Associate = etStnHeightDegreesOnly
          TabOrder = 10
        end
        object etSatLat: TEdit
          Left = 256
          Top = 144
          Width = 140
          Height = 28
          TabOrder = 4
          Text = '0'
        end
        object UpDown32: TUpDown
          Left = 396
          Top = 144
          Width = 16
          Height = 28
          Associate = etSatLat
          TabOrder = 11
        end
        object etSatLong: TEdit
          Left = 256
          Top = 176
          Width = 140
          Height = 28
          TabOrder = 5
          Text = '0'
        end
        object udSatLong: TUpDown
          Left = 396
          Top = 176
          Width = 16
          Height = 28
          Associate = etSatLong
          TabOrder = 13
        end
        object etSatHeightDegreesOnly: TEdit
          Left = 256
          Top = 112
          Width = 140
          Height = 28
          TabOrder = 3
          Text = '0'
        end
        object UpDown48: TUpDown
          Left = 396
          Top = 112
          Width = 16
          Height = 28
          Associate = etSatHeightDegreesOnly
          TabOrder = 12
        end
        object etElevation: TEdit
          Left = 256
          Top = 208
          Width = 140
          Height = 28
          Enabled = False
          TabOrder = 6
          Text = '0'
        end
        object udElevation: TUpDown
          Left = 396
          Top = 208
          Width = 16
          Height = 28
          Associate = etElevation
          Enabled = False
          TabOrder = 14
        end
        object etAzimuth: TEdit
          Left = 256
          Top = 240
          Width = 140
          Height = 28
          Enabled = False
          TabOrder = 7
          Text = '0'
        end
        object udAzimuth: TUpDown
          Left = 396
          Top = 240
          Width = 16
          Height = 28
          Associate = etAzimuth
          Enabled = False
          TabOrder = 15
        end
        object rbElevationDegreesOnly: TRadioButton
          Left = 0
          Top = 211
          Width = 249
          Height = 17
          Caption = #1059#1075#1086#1083' '#1084#1077#1089#1090#1072' (0...90, '#1075#1088#1072#1076'.)'
          TabOrder = 16
          OnClick = rbElevationDegreesOnlyClick
        end
        object rbAzimuthDegreesOnly: TRadioButton
          Left = 0
          Top = 243
          Width = 241
          Height = 17
          Caption = #1040#1079#1080#1084#1091#1090' (0...360, '#1075#1088#1072#1076'.)'
          TabOrder = 17
          OnClick = rbAzimuthDegreesOnlyClick
        end
        object rbSatLongDegreesOnly: TRadioButton
          Left = 0
          Top = 179
          Width = 257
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
        ImageIndex = 1
        OnShow = tsDegreesMinutesShow
        object Label56: TLabel
          Left = 299
          Top = 40
          Width = 9
          Height = 20
          Caption = 'o'
        end
        object Label59: TLabel
          Left = 355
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
          Left = 411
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
          Left = 299
          Top = 72
          Width = 9
          Height = 20
          Caption = 'o'
        end
        object Label62: TLabel
          Left = 355
          Top = 72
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
          Left = 411
          Top = 72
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
          Left = 299
          Top = 136
          Width = 9
          Height = 20
          Caption = 'o'
        end
        object Label68: TLabel
          Left = 355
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
        object Label69: TLabel
          Left = 411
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
        object Label86: TLabel
          Left = 299
          Top = 168
          Width = 9
          Height = 20
          Caption = 'o'
        end
        object Label87: TLabel
          Left = 355
          Top = 168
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
          Left = 411
          Top = 168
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
          Top = 51
          Width = 199
          Height = 20
          Caption = #1064#1080#1088#1086#1090#1072' '#1047#1057' (-90...90, '#1075#1088#1072#1076'.)'
        end
        object Label58: TLabel
          Left = 16
          Top = 83
          Width = 224
          Height = 20
          Caption = #1044#1086#1083#1075#1086#1090#1072' '#1047#1057' (-180...180, '#1075#1088#1072#1076'.)'
        end
        object Label80: TLabel
          Left = 16
          Top = 19
          Width = 116
          Height = 20
          Caption = #1042#1099#1089#1086#1090#1072' '#1047#1057' ('#1082#1084')'
        end
        object Label82: TLabel
          Left = 16
          Top = 147
          Width = 210
          Height = 20
          Caption = #1064#1080#1088#1086#1090#1072' '#1048#1057#1047' (-90...90, '#1075#1088#1072#1076'.)'
        end
        object Label83: TLabel
          Left = 16
          Top = 115
          Width = 127
          Height = 20
          Caption = #1042#1099#1089#1086#1090#1072' '#1048#1057#1047' ('#1082#1084')'
        end
        object Label84: TLabel
          Left = 299
          Top = 200
          Width = 9
          Height = 20
          Caption = 'o'
        end
        object Label85: TLabel
          Left = 355
          Top = 200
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
          Left = 411
          Top = 200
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
          Left = 299
          Top = 232
          Width = 9
          Height = 20
          Caption = 'o'
        end
        object Label98: TLabel
          Left = 355
          Top = 232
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
          Left = 411
          Top = 232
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
          Left = 416
          Top = 24
          Width = 19
          Height = 20
          Caption = #1082#1084
        end
        object Label6: TLabel
          Left = 416
          Top = 120
          Width = 19
          Height = 20
          Caption = #1082#1084
        end
        object etStnLatDegrees: TEdit
          Left = 256
          Top = 48
          Width = 25
          Height = 28
          TabOrder = 1
          Text = '0'
        end
        object UpDown34: TUpDown
          Left = 281
          Top = 48
          Width = 16
          Height = 28
          Associate = etStnLatDegrees
          Min = -90
          Max = 90
          TabOrder = 20
        end
        object etStnLatMinutes: TEdit
          Left = 312
          Top = 48
          Width = 25
          Height = 28
          TabOrder = 2
          Text = '0'
        end
        object UpDown35: TUpDown
          Left = 337
          Top = 48
          Width = 16
          Height = 28
          Associate = etStnLatMinutes
          Max = 59
          TabOrder = 21
        end
        object etStnLatSeconds: TEdit
          Left = 368
          Top = 48
          Width = 25
          Height = 28
          TabOrder = 3
          Text = '0'
        end
        object UpDown36: TUpDown
          Left = 393
          Top = 48
          Width = 16
          Height = 28
          Associate = etStnLatSeconds
          Max = 59
          TabOrder = 22
        end
        object etStnLongDegrees: TEdit
          Left = 256
          Top = 80
          Width = 25
          Height = 28
          TabOrder = 4
          Text = '0'
        end
        object UpDown37: TUpDown
          Left = 281
          Top = 80
          Width = 16
          Height = 28
          Associate = etStnLongDegrees
          Min = -180
          Max = 180
          TabOrder = 23
        end
        object etStnLongMinutes: TEdit
          Left = 312
          Top = 80
          Width = 25
          Height = 28
          TabOrder = 5
          Text = '0'
        end
        object UpDown38: TUpDown
          Left = 337
          Top = 80
          Width = 16
          Height = 28
          Associate = etStnLongMinutes
          Max = 59
          TabOrder = 24
        end
        object etStnLongSeconds: TEdit
          Left = 368
          Top = 80
          Width = 25
          Height = 28
          TabOrder = 6
          Text = '0'
        end
        object UpDown39: TUpDown
          Left = 393
          Top = 80
          Width = 16
          Height = 28
          Associate = etStnLongSeconds
          Max = 59
          TabOrder = 25
        end
        object etSatLatDegrees: TEdit
          Left = 256
          Top = 144
          Width = 25
          Height = 28
          TabOrder = 8
          Text = '0'
        end
        object UpDown43: TUpDown
          Left = 281
          Top = 144
          Width = 16
          Height = 28
          Associate = etSatLatDegrees
          Max = 90
          TabOrder = 26
        end
        object etSatLatMinutes: TEdit
          Left = 312
          Top = 144
          Width = 25
          Height = 28
          TabOrder = 9
          Text = '0'
        end
        object UpDown44: TUpDown
          Left = 337
          Top = 144
          Width = 16
          Height = 28
          Associate = etSatLatMinutes
          Max = 59
          TabOrder = 27
        end
        object etSatLatSeconds: TEdit
          Left = 368
          Top = 144
          Width = 25
          Height = 28
          TabOrder = 10
          Text = '0'
        end
        object UpDown45: TUpDown
          Left = 393
          Top = 144
          Width = 16
          Height = 28
          Associate = etSatLatSeconds
          Max = 59
          TabOrder = 28
        end
        object etSatLongDegrees: TEdit
          Left = 256
          Top = 176
          Width = 25
          Height = 28
          TabOrder = 11
          Text = '0'
        end
        object udSatLongDegrees: TUpDown
          Left = 281
          Top = 176
          Width = 16
          Height = 28
          Associate = etSatLongDegrees
          Max = 90
          TabOrder = 29
        end
        object etSatLongMinutes: TEdit
          Left = 312
          Top = 176
          Width = 25
          Height = 28
          TabOrder = 12
          Text = '0'
        end
        object udSatLongMinutes: TUpDown
          Left = 337
          Top = 176
          Width = 16
          Height = 28
          Associate = etSatLongMinutes
          Max = 59
          TabOrder = 30
        end
        object etSatLongSeconds: TEdit
          Left = 368
          Top = 176
          Width = 25
          Height = 28
          TabOrder = 13
          Text = '0'
        end
        object udSatLongSeconds: TUpDown
          Left = 393
          Top = 176
          Width = 16
          Height = 28
          Associate = etSatLongSeconds
          Max = 59
          TabOrder = 31
        end
        object rbElevationDegreesMinutes: TRadioButton
          Left = 0
          Top = 211
          Width = 249
          Height = 17
          Caption = #1059#1075#1086#1083' '#1084#1077#1089#1090#1072' (0...90, '#1075#1088#1072#1076'.)'
          TabOrder = 34
          OnClick = rbElevationDegreesMinutesClick
        end
        object rbAzimuthDegreesMinutes: TRadioButton
          Left = 0
          Top = 243
          Width = 241
          Height = 17
          Caption = #1040#1079#1080#1084#1091#1090' (0...360, '#1075#1088#1072#1076'.)'
          TabOrder = 33
          OnClick = rbAzimuthDegreesMinutesClick
        end
        object rbSatLongDegreesMinutes: TRadioButton
          Left = 0
          Top = 179
          Width = 249
          Height = 17
          Caption = #1044#1086#1083#1075#1086#1090#1072' '#1048#1057#1047' (-180...180, '#1075#1088#1072#1076'.)'
          Checked = True
          TabOrder = 32
          TabStop = True
          OnClick = rbSatLongDegreesMinutesClick
        end
        object etElevationDegrees: TEdit
          Left = 256
          Top = 208
          Width = 25
          Height = 28
          Enabled = False
          TabOrder = 14
          Text = '0'
        end
        object udElevationDegrees: TUpDown
          Left = 281
          Top = 208
          Width = 16
          Height = 28
          Associate = etElevationDegrees
          Enabled = False
          Max = 90
          TabOrder = 35
        end
        object etElevationMinutes: TEdit
          Left = 312
          Top = 208
          Width = 25
          Height = 28
          Enabled = False
          TabOrder = 15
          Text = '0'
        end
        object udElevationMinutes: TUpDown
          Left = 337
          Top = 208
          Width = 16
          Height = 28
          Associate = etElevationMinutes
          Enabled = False
          Max = 59
          TabOrder = 36
        end
        object etElevationSeconds: TEdit
          Left = 368
          Top = 208
          Width = 25
          Height = 28
          Enabled = False
          TabOrder = 16
          Text = '0'
        end
        object udElevationSeconds: TUpDown
          Left = 393
          Top = 208
          Width = 16
          Height = 28
          Associate = etElevationSeconds
          Enabled = False
          Max = 59
          TabOrder = 37
        end
        object etAzimuthDegrees: TEdit
          Left = 256
          Top = 240
          Width = 25
          Height = 28
          Enabled = False
          TabOrder = 17
          Text = '0'
        end
        object udAzimuthDegrees: TUpDown
          Left = 281
          Top = 240
          Width = 16
          Height = 28
          Associate = etAzimuthDegrees
          Enabled = False
          Max = 90
          TabOrder = 38
        end
        object etAzimuthMinutes: TEdit
          Left = 312
          Top = 240
          Width = 25
          Height = 28
          Enabled = False
          TabOrder = 18
          Text = '0'
        end
        object udAzimuthMinutes: TUpDown
          Left = 337
          Top = 240
          Width = 16
          Height = 28
          Associate = etAzimuthMinutes
          Enabled = False
          Max = 59
          TabOrder = 39
        end
        object etAzimuthSeconds: TEdit
          Left = 368
          Top = 240
          Width = 25
          Height = 28
          Enabled = False
          TabOrder = 19
          Text = '0'
        end
        object udAzimuthSeconds: TUpDown
          Left = 393
          Top = 240
          Width = 16
          Height = 28
          Associate = etAzimuthSeconds
          Enabled = False
          Max = 59
          TabOrder = 40
        end
        object etStnHeightDegreesMinutes: TEdit
          Left = 256
          Top = 16
          Width = 140
          Height = 28
          TabOrder = 0
          Text = '0'
        end
        object UpDown1: TUpDown
          Left = 396
          Top = 16
          Width = 16
          Height = 28
          Associate = etStnHeightDegreesMinutes
          TabOrder = 41
        end
        object etSatHeightDegreesMinutes: TEdit
          Left = 256
          Top = 112
          Width = 140
          Height = 28
          TabOrder = 7
          Text = '0'
        end
        object UpDown3: TUpDown
          Left = 396
          Top = 112
          Width = 16
          Height = 28
          Associate = etSatHeightDegreesMinutes
          TabOrder = 42
        end
      end
    end
    object btnCalculate: TBitBtn
      Left = 328
      Top = 368
      Width = 121
      Height = 25
      Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
      Default = True
      TabOrder = 1
      OnClick = btnCalculateClick
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333333333330000333333333333333333333333F33333333333
        00003333344333333333333333388F3333333333000033334224333333333333
        338338F3333333330000333422224333333333333833338F3333333300003342
        222224333333333383333338F3333333000034222A22224333333338F338F333
        8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
        33333338F83338F338F33333000033A33333A222433333338333338F338F3333
        0000333333333A222433333333333338F338F33300003333333333A222433333
        333333338F338F33000033333333333A222433333333333338F338F300003333
        33333333A222433333333333338F338F00003333333333333A22433333333333
        3338F38F000033333333333333A223333333333333338F830000333333333333
        333A333333333333333338330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
    object Memo: TMemo
      Left = 16
      Top = 336
      Width = 305
      Height = 89
      Lines.Strings = (
        '')
      ReadOnly = True
      TabOrder = 2
    end
  end
end
