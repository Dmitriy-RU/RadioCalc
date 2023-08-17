object fArcOfVisibility: TfArcOfVisibility
  Left = 266
  Top = 251
  BorderStyle = bsDialog
  Caption = #1056#1072#1089#1095#1077#1090' '#1076#1091#1075#1080' '#1074#1080#1076#1080#1084#1086#1089#1090#1080' '#1043#1057#1054' '#1080#1079' '#1090#1086#1095#1082#1080' '#1088#1072#1079#1084#1077#1097#1077#1085#1080#1103' '#1079#1072#1076#1072#1085#1085#1086#1081' '#1047#1057
  ClientHeight = 266
  ClientWidth = 450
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
  object GroupBox1: TGroupBox
    Left = 0
    Top = 0
    Width = 450
    Height = 225
    Align = alTop
    Caption = #1048#1089#1093#1086#1076#1085#1099#1077' '#1076#1072#1085#1085#1099#1077
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object Label22: TLabel
      Left = 16
      Top = 188
      Width = 123
      Height = 20
      Caption = #1044#1091#1075#1072' '#1074#1080#1076#1080#1084#1086#1089#1090#1080
    end
    object Label23: TLabel
      Left = 272
      Top = 192
      Width = 40
      Height = 20
      Caption = #1075#1088#1072#1076'.'
    end
    object pcArcOfVisibility: TPageControl
      Left = 2
      Top = 22
      Width = 446
      Height = 154
      ActivePage = tsDegreesOnly
      Align = alTop
      TabOrder = 0
      object tsDegreesOnly: TTabSheet
        Caption = #1043#1088#1072#1076#1091#1089#1099' '#1080' '#1076#1086#1083#1080' '#1075#1088#1072#1076#1091#1089#1086#1074
        object Label4: TLabel
          Left = 336
          Top = 48
          Width = 9
          Height = 48
          Caption = '.'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -43
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label7: TLabel
          Left = 336
          Top = 16
          Width = 9
          Height = 48
          Caption = '.'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -43
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label1: TLabel
          Left = 336
          Top = -14
          Width = 9
          Height = 48
          Caption = '.'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -43
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label2: TLabel
          Left = 416
          Top = 0
          Width = 9
          Height = 20
          Caption = 'o'
        end
        object Label3: TLabel
          Left = 8
          Top = 16
          Width = 221
          Height = 20
          Caption = #1064#1080#1088#1086#1090#1072' '#1090#1086#1095#1082#1080' (-90...90, '#1075#1088#1072#1076'.)'
        end
        object Label5: TLabel
          Left = 416
          Top = 32
          Width = 9
          Height = 20
          Caption = 'o'
        end
        object Label6: TLabel
          Left = 8
          Top = 48
          Width = 246
          Height = 20
          Caption = #1044#1086#1083#1075#1086#1090#1072' '#1090#1086#1095#1082#1080' (-180...180, '#1075#1088#1072#1076'.)'
        end
        object Label8: TLabel
          Left = 416
          Top = 64
          Width = 9
          Height = 20
          Caption = 'o'
        end
        object Label9: TLabel
          Left = 8
          Top = 80
          Width = 237
          Height = 40
          Caption = #1052#1080#1085#1080#1084#1072#1083#1100#1085#1099#1081' '#1091#1075#1086#1083' '#1074#1080#1076#1080#1084#1086#1089#1090#1080' '#1043#1057#1054' (0...90, '#1075#1088#1072#1076'.)'
          WordWrap = True
        end
        object etLatIntPart: TEdit
          Left = 264
          Top = 8
          Width = 49
          Height = 28
          TabOrder = 0
          Text = '0'
        end
        object UpDown1: TUpDown
          Left = 313
          Top = 8
          Width = 16
          Height = 28
          Associate = etLatIntPart
          TabOrder = 1
        end
        object etLatFracPart: TEdit
          Left = 352
          Top = 8
          Width = 41
          Height = 28
          TabOrder = 2
          Text = '0'
        end
        object UpDown2: TUpDown
          Left = 393
          Top = 8
          Width = 16
          Height = 28
          Associate = etLatFracPart
          TabOrder = 3
        end
        object etLongIntPart: TEdit
          Left = 264
          Top = 40
          Width = 49
          Height = 28
          TabOrder = 4
          Text = '0'
        end
        object UpDown3: TUpDown
          Left = 313
          Top = 40
          Width = 16
          Height = 28
          Associate = etLongIntPart
          TabOrder = 5
        end
        object etLongFracPart: TEdit
          Left = 352
          Top = 40
          Width = 41
          Height = 28
          TabOrder = 6
          Text = '0'
        end
        object UpDown4: TUpDown
          Left = 393
          Top = 40
          Width = 16
          Height = 28
          Associate = etLongFracPart
          TabOrder = 7
        end
        object etMinAngleIntPart: TEdit
          Left = 264
          Top = 72
          Width = 49
          Height = 28
          TabOrder = 8
          Text = '0'
        end
        object UpDown5: TUpDown
          Left = 313
          Top = 72
          Width = 16
          Height = 28
          Associate = etMinAngleIntPart
          TabOrder = 9
        end
        object etMinAngleFracPart: TEdit
          Left = 352
          Top = 72
          Width = 41
          Height = 28
          TabOrder = 10
          Text = '0'
        end
        object UpDown6: TUpDown
          Left = 393
          Top = 72
          Width = 16
          Height = 28
          Associate = etMinAngleFracPart
          TabOrder = 11
        end
      end
      object tsDegreesMinutes: TTabSheet
        Caption = #1043#1088#1072#1076#1091#1089#1099', '#1084#1080#1085#1091#1090#1099', '#1089#1077#1082#1091#1085#1076#1099
        ImageIndex = 1
        object Label11: TLabel
          Left = 299
          Top = 0
          Width = 9
          Height = 20
          Caption = 'o'
        end
        object Label12: TLabel
          Left = 8
          Top = 16
          Width = 221
          Height = 20
          Caption = #1064#1080#1088#1086#1090#1072' '#1090#1086#1095#1082#1080' (-90...90, '#1075#1088#1072#1076'.)'
        end
        object Label15: TLabel
          Left = 8
          Top = 48
          Width = 246
          Height = 20
          Caption = #1044#1086#1083#1075#1086#1090#1072' '#1090#1086#1095#1082#1080' (-180...180, '#1075#1088#1072#1076'.)'
        end
        object Label18: TLabel
          Left = 8
          Top = 80
          Width = 237
          Height = 40
          Caption = #1052#1080#1085#1080#1084#1072#1083#1100#1085#1099#1081' '#1091#1075#1086#1083' '#1074#1080#1076#1080#1084#1086#1089#1090#1080' '#1043#1057#1054' (0...90, '#1075#1088#1072#1076'.)'
          WordWrap = True
        end
        object Label10: TLabel
          Left = 363
          Top = 0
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
        object Label13: TLabel
          Left = 419
          Top = 0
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
        object Label14: TLabel
          Left = 307
          Top = 32
          Width = 9
          Height = 20
          Caption = 'o'
        end
        object Label16: TLabel
          Left = 363
          Top = 32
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
        object Label17: TLabel
          Left = 419
          Top = 32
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
        object Label19: TLabel
          Left = 307
          Top = 64
          Width = 9
          Height = 20
          Caption = 'o'
        end
        object Label20: TLabel
          Left = 363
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
        object Label21: TLabel
          Left = 419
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
        object etLatDegrees: TEdit
          Left = 264
          Top = 8
          Width = 25
          Height = 28
          TabOrder = 0
          Text = '0'
        end
        object UpDown7: TUpDown
          Left = 289
          Top = 8
          Width = 16
          Height = 28
          Associate = etLatDegrees
          Min = -90
          Max = 90
          TabOrder = 1
        end
        object etLatMinutes: TEdit
          Left = 320
          Top = 8
          Width = 25
          Height = 28
          TabOrder = 2
          Text = '0'
        end
        object UpDown8: TUpDown
          Left = 345
          Top = 8
          Width = 16
          Height = 28
          Associate = etLatMinutes
          Max = 59
          TabOrder = 3
        end
        object etLatSeconds: TEdit
          Left = 376
          Top = 8
          Width = 25
          Height = 28
          TabOrder = 4
          Text = '0'
        end
        object UpDown13: TUpDown
          Left = 401
          Top = 8
          Width = 16
          Height = 28
          Associate = etLatSeconds
          Max = 59
          TabOrder = 5
        end
        object etLongDegrees: TEdit
          Left = 264
          Top = 40
          Width = 25
          Height = 28
          TabOrder = 6
          Text = '0'
        end
        object UpDown9: TUpDown
          Left = 289
          Top = 40
          Width = 16
          Height = 28
          Associate = etLongDegrees
          Min = -180
          Max = 180
          TabOrder = 7
        end
        object etLongMinutes: TEdit
          Left = 320
          Top = 40
          Width = 25
          Height = 28
          TabOrder = 8
          Text = '0'
        end
        object UpDown10: TUpDown
          Left = 345
          Top = 40
          Width = 16
          Height = 28
          Associate = etLongMinutes
          Max = 59
          TabOrder = 9
        end
        object etLongSeconds: TEdit
          Left = 376
          Top = 40
          Width = 25
          Height = 28
          TabOrder = 10
          Text = '0'
        end
        object UpDown11: TUpDown
          Left = 401
          Top = 40
          Width = 16
          Height = 28
          Associate = etLongSeconds
          Max = 59
          TabOrder = 11
        end
        object etMinAngleDegrees: TEdit
          Left = 264
          Top = 72
          Width = 25
          Height = 28
          TabOrder = 12
          Text = '0'
        end
        object UpDown12: TUpDown
          Left = 289
          Top = 72
          Width = 16
          Height = 28
          Associate = etMinAngleDegrees
          Max = 90
          TabOrder = 13
        end
        object etMinAngleMinutes: TEdit
          Left = 320
          Top = 72
          Width = 25
          Height = 28
          TabOrder = 14
          Text = '0'
        end
        object UpDown14: TUpDown
          Left = 345
          Top = 72
          Width = 16
          Height = 28
          Associate = etMinAngleMinutes
          Max = 59
          TabOrder = 15
        end
        object etMinAngleSeconds: TEdit
          Left = 376
          Top = 72
          Width = 25
          Height = 28
          TabOrder = 16
          Text = '0'
        end
        object UpDown15: TUpDown
          Left = 401
          Top = 72
          Width = 16
          Height = 28
          Associate = etMinAngleSeconds
          Max = 59
          TabOrder = 17
        end
      end
    end
    object BitBtn1: TBitBtn
      Left = 320
      Top = 184
      Width = 121
      Height = 25
      Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
      Default = True
      TabOrder = 1
      OnClick = BitBtn1Click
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
    object BitBtn2: TBitBtn
      Left = 56
      Top = 352
      Width = 89
      Height = 25
      Caption = #1069#1082#1089#1087#1086#1088#1090
      TabOrder = 2
    end
    object etArc: TEdit
      Left = 144
      Top = 184
      Width = 121
      Height = 28
      ReadOnly = True
      TabOrder = 3
      Text = '0'
    end
  end
  object BitBtn3: TBitBtn
    Left = 180
    Top = 232
    Width = 90
    Height = 30
    Caption = '&'#1042#1099#1093#1086#1076
    TabOrder = 1
    Kind = bkClose
  end
end
