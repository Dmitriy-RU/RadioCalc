object fArcOfVisibility: TfArcOfVisibility
  Left = 239
  Top = 177
  HelpContext = 1000004000
  BorderStyle = bsDialog
  Caption = #1056#1072#1089#1095#1077#1090' '#1076#1091#1075#1080' '#1074#1080#1076#1080#1084#1086#1089#1090#1080' '#1043#1057#1054' '#1080#1079' '#1090#1086#1095#1082#1080' '#1088#1072#1079#1084#1077#1097#1077#1085#1080#1103' '#1079#1072#1076#1072#1085#1085#1086#1081' '#1047#1057
  ClientHeight = 222
  ClientWidth = 450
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
  object GroupBox1: TGroupBox
    Left = 0
    Top = 0
    Width = 450
    Height = 222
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
    object Label22: TLabel
      Left = 16
      Top = 188
      Width = 96
      Height = 16
      Caption = #1044#1091#1075#1072' '#1074#1080#1076#1080#1084#1086#1089#1090#1080
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object Label23: TLabel
      Left = 272
      Top = 192
      Width = 31
      Height = 16
      Caption = #1075#1088#1072#1076'.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object pcArcOfVisibility: TPageControl
      Left = 2
      Top = 18
      Width = 446
      Height = 154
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
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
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
          Height = 18
          Caption = 'o'
        end
        object Label3: TLabel
          Left = 8
          Top = 16
          Width = 175
          Height = 16
          Caption = #1064#1080#1088#1086#1090#1072' '#1090#1086#1095#1082#1080' (-90...90, '#1075#1088#1072#1076'.)'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
        end
        object Label5: TLabel
          Left = 416
          Top = 32
          Width = 9
          Height = 18
          Caption = 'o'
        end
        object Label6: TLabel
          Left = 8
          Top = 48
          Width = 192
          Height = 16
          Caption = #1044#1086#1083#1075#1086#1090#1072' '#1090#1086#1095#1082#1080' (-180...180, '#1075#1088#1072#1076'.)'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
        end
        object Label8: TLabel
          Left = 416
          Top = 64
          Width = 9
          Height = 18
          Caption = 'o'
        end
        object Label9: TLabel
          Left = 8
          Top = 80
          Width = 217
          Height = 32
          Caption = #1052#1080#1085#1080#1084#1072#1083#1100#1085#1099#1081' '#1091#1075#1086#1083' '#1074#1080#1076#1080#1084#1086#1089#1090#1080' '#1043#1057#1054' (0...90, '#1075#1088#1072#1076'.)'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          WordWrap = True
        end
        object etLatIntPart: TEdit
          Left = 264
          Top = 8
          Width = 49
          Height = 24
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          Text = '0'
        end
        object UpDown1: TUpDown
          Left = 313
          Top = 8
          Width = 16
          Height = 24
          Associate = etLatIntPart
          Min = -90
          Max = 90
          TabOrder = 1
        end
        object etLatFracPart: TEdit
          Left = 352
          Top = 8
          Width = 41
          Height = 24
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          TabOrder = 2
          Text = '0'
        end
        object UpDown2: TUpDown
          Left = 393
          Top = 8
          Width = 16
          Height = 24
          Associate = etLatFracPart
          Max = 99
          TabOrder = 3
        end
        object etLongIntPart: TEdit
          Left = 264
          Top = 40
          Width = 49
          Height = 24
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          TabOrder = 4
          Text = '0'
        end
        object UpDown3: TUpDown
          Left = 313
          Top = 40
          Width = 16
          Height = 24
          Associate = etLongIntPart
          Min = -180
          Max = 180
          TabOrder = 5
        end
        object etLongFracPart: TEdit
          Left = 352
          Top = 40
          Width = 41
          Height = 24
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          TabOrder = 6
          Text = '0'
        end
        object UpDown4: TUpDown
          Left = 393
          Top = 40
          Width = 16
          Height = 24
          Associate = etLongFracPart
          Max = 99
          TabOrder = 7
        end
        object etMinAngleIntPart: TEdit
          Left = 264
          Top = 72
          Width = 49
          Height = 24
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          TabOrder = 8
          Text = '0'
        end
        object UpDown5: TUpDown
          Left = 313
          Top = 72
          Width = 16
          Height = 24
          Associate = etMinAngleIntPart
          Max = 90
          TabOrder = 9
        end
        object etMinAngleFracPart: TEdit
          Left = 352
          Top = 72
          Width = 41
          Height = 24
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          TabOrder = 10
          Text = '0'
        end
        object UpDown6: TUpDown
          Left = 393
          Top = 72
          Width = 16
          Height = 24
          Associate = etMinAngleFracPart
          Max = 99
          TabOrder = 11
        end
      end
      object tsDegreesMinutes: TTabSheet
        Caption = #1043#1088#1072#1076#1091#1089#1099', '#1084#1080#1085#1091#1090#1099', '#1089#1077#1082#1091#1085#1076#1099
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Tahoma'
        Font.Style = []
        ImageIndex = 1
        ParentFont = False
        object Label11: TLabel
          Left = 307
          Top = 0
          Width = 9
          Height = 19
          Caption = 'o'
        end
        object Label12: TLabel
          Left = 8
          Top = 16
          Width = 175
          Height = 16
          Caption = #1064#1080#1088#1086#1090#1072' '#1090#1086#1095#1082#1080' (-90...90, '#1075#1088#1072#1076'.)'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
        end
        object Label15: TLabel
          Left = 8
          Top = 48
          Width = 192
          Height = 16
          Caption = #1044#1086#1083#1075#1086#1090#1072' '#1090#1086#1095#1082#1080' (-180...180, '#1075#1088#1072#1076'.)'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
        end
        object Label18: TLabel
          Left = 8
          Top = 80
          Width = 217
          Height = 32
          Caption = #1052#1080#1085#1080#1084#1072#1083#1100#1085#1099#1081' '#1091#1075#1086#1083' '#1074#1080#1076#1080#1084#1086#1089#1090#1080' '#1043#1057#1054' (0...90, '#1075#1088#1072#1076'.)'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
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
          Height = 19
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
          Height = 19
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
          Height = 24
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          Text = '0'
        end
        object UpDown7: TUpDown
          Left = 289
          Top = 8
          Width = 16
          Height = 24
          Associate = etLatDegrees
          Min = -90
          Max = 90
          TabOrder = 1
        end
        object etLatMinutes: TEdit
          Left = 320
          Top = 8
          Width = 25
          Height = 24
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          TabOrder = 2
          Text = '0'
        end
        object UpDown8: TUpDown
          Left = 345
          Top = 8
          Width = 16
          Height = 24
          Associate = etLatMinutes
          Max = 59
          TabOrder = 3
        end
        object etLatSeconds: TEdit
          Left = 376
          Top = 8
          Width = 25
          Height = 24
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          TabOrder = 4
          Text = '0'
        end
        object UpDown13: TUpDown
          Left = 401
          Top = 8
          Width = 16
          Height = 24
          Associate = etLatSeconds
          Max = 59
          TabOrder = 5
        end
        object etLongDegrees: TEdit
          Left = 264
          Top = 40
          Width = 25
          Height = 24
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          TabOrder = 6
          Text = '0'
        end
        object UpDown9: TUpDown
          Left = 289
          Top = 40
          Width = 16
          Height = 24
          Associate = etLongDegrees
          Min = -180
          Max = 180
          TabOrder = 7
        end
        object etLongMinutes: TEdit
          Left = 320
          Top = 40
          Width = 25
          Height = 24
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          TabOrder = 8
          Text = '0'
        end
        object UpDown10: TUpDown
          Left = 345
          Top = 40
          Width = 16
          Height = 24
          Associate = etLongMinutes
          Max = 59
          TabOrder = 9
        end
        object etLongSeconds: TEdit
          Left = 376
          Top = 40
          Width = 25
          Height = 24
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          TabOrder = 10
          Text = '0'
        end
        object UpDown11: TUpDown
          Left = 401
          Top = 40
          Width = 16
          Height = 24
          Associate = etLongSeconds
          Max = 59
          TabOrder = 11
        end
        object etMinAngleDegrees: TEdit
          Left = 264
          Top = 72
          Width = 25
          Height = 24
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          TabOrder = 12
          Text = '0'
        end
        object UpDown12: TUpDown
          Left = 289
          Top = 72
          Width = 16
          Height = 24
          Associate = etMinAngleDegrees
          Max = 90
          TabOrder = 13
        end
        object etMinAngleMinutes: TEdit
          Left = 320
          Top = 72
          Width = 25
          Height = 24
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          TabOrder = 14
          Text = '0'
        end
        object UpDown14: TUpDown
          Left = 345
          Top = 72
          Width = 16
          Height = 24
          Associate = etMinAngleMinutes
          Max = 59
          TabOrder = 15
        end
        object etMinAngleSeconds: TEdit
          Left = 376
          Top = 72
          Width = 25
          Height = 24
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          TabOrder = 16
          Text = '0'
        end
        object UpDown15: TUpDown
          Left = 401
          Top = 72
          Width = 16
          Height = 24
          Associate = etMinAngleSeconds
          Max = 59
          TabOrder = 17
        end
      end
    end
    object BitBtn2: TBitBtn
      Left = 56
      Top = 352
      Width = 89
      Height = 25
      Caption = #1069#1082#1089#1087#1086#1088#1090
      TabOrder = 1
    end
    object etArc: TEdit
      Left = 144
      Top = 184
      Width = 121
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 2
      Text = '0'
    end
    object STButton1: TSTButton
      Left = 352
      Top = 184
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
      TabOrder = 3
      OnClick = BitBtn1Click
    end
  end
end
