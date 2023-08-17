object fArticle22: TfArticle22
  Left = 295
  Top = 219
  HelpContext = 1000007000
  BorderStyle = bsDialog
  Caption = #1056#1072#1089#1095#1077#1090' '#1087#1088#1077#1076#1077#1083#1086#1074' '#1069#1048#1048#1052' '#1087#1086' '#1089#1090#1072#1090#1100#1077' 22'
  ClientHeight = 227
  ClientWidth = 544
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
  object gbArticle22: TGroupBox
    Left = 0
    Top = 0
    Width = 544
    Height = 227
    Align = alClient
    Color = clBtnFace
    ParentColor = False
    TabOrder = 0
    object Label1: TLabel
      Left = 32
      Top = 24
      Width = 39
      Height = 16
      Caption = 'Gmax:'
      ParentShowHint = False
      ShowHint = False
      Visible = False
    end
    object Label2: TLabel
      Left = 32
      Top = 56
      Width = 99
      Height = 16
      Caption = #1042#1085#1077#1086#1089#1077#1074#1086#1081' '#1091#1075#1086#1083':'
      Visible = False
    end
    object Label3: TLabel
      Left = 32
      Top = 104
      Width = 176
      Height = 32
      Caption = #1042#1072#1088#1080#1072#1085#1090' '#1088#1072#1089#1095#1077#1090#1072' '#1076#1080#1072#1075#1088#1072#1084#1084#1099' '#1085#1072#1087#1088#1072#1074#1083#1077#1085#1085#1086#1089#1090#1080' '#1072#1085#1090#1077#1085#1085#1099':'
      Visible = False
      WordWrap = True
    end
    object Label4: TLabel
      Left = 32
      Top = 152
      Width = 129
      Height = 16
      Caption = #1042#1085#1077#1086#1089#1077#1074#1086#1077' '#1091#1089#1080#1083#1077#1085#1080#1077':'
      Visible = False
    end
    object Label5: TLabel
      Left = 8
      Top = 24
      Width = 114
      Height = 16
      Caption = #1055#1086#1083#1086#1089#1072' '#1080#1079#1083#1091#1095#1077#1085#1080#1103':'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object Label6: TLabel
      Left = 8
      Top = 56
      Width = 160
      Height = 16
      Caption = #1058#1080#1087' '#1080#1079#1083#1091#1095#1072#1077#1084#1099#1093' '#1089#1080#1075#1085#1072#1083#1086#1074':'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object Label7: TLabel
      Left = 8
      Top = 88
      Width = 112
      Height = 32
      Alignment = taCenter
      Caption = #1059#1075#1083#1099' '#1074#1085#1077#1089#1086#1089#1077#1074#1086#1075#1086' '#1091#1089#1080#1083#1077#1085#1080#1103' ('#1075#1088#1072#1076'.)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      WordWrap = True
    end
    object Label8: TLabel
      Left = 312
      Top = 88
      Width = 120
      Height = 16
      Caption = #1054#1075#1088#1072#1085#1080#1095#1077#1085#1080#1103' '#1069#1048#1048#1052
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object cbType2: TComboBox
      Left = 240
      Top = 48
      Width = 289
      Height = 24
      Style = csDropDownList
      Ctl3D = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = []
      ItemHeight = 16
      ItemIndex = 0
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 7
      Text = #1051#1102#1073#1099#1077
      Items.Strings = (
        #1051#1102#1073#1099#1077)
    end
    object etArticle22Gmax: TEdit
      Left = 272
      Top = 16
      Width = 169
      Height = 22
      Hint = #1052#1072#1082#1089#1080#1084#1072#1083#1100#1085#1086#1077' '#1091#1089#1080#1083#1077#1085#1080#1077' '#1072#1085#1090#1077#1085#1085#1099
      Ctl3D = False
      ParentCtl3D = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      Text = '0'
      Visible = False
    end
    object etArticle22Phi: TEdit
      Left = 272
      Top = 50
      Width = 169
      Height = 22
      Ctl3D = False
      ParentCtl3D = False
      TabOrder = 1
      Text = '0'
      Visible = False
    end
    object etArticle22Gain: TEdit
      Left = 272
      Top = 152
      Width = 169
      Height = 24
      TabOrder = 2
      Text = '0'
      Visible = False
    end
    object BitBtn1: TBitBtn
      Left = 456
      Top = 152
      Width = 107
      Height = 25
      Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100
      TabOrder = 3
      Visible = False
      OnClick = BitBtn1Click
    end
    object cbArticle22Pattern: TComboBox
      Left = 272
      Top = 109
      Width = 169
      Height = 24
      Style = csDropDownList
      ItemHeight = 16
      ItemIndex = 0
      TabOrder = 4
      Text = #1055#1086' '#1089#1090#1072#1090#1100#1077' 22'
      Visible = False
      Items.Strings = (
        #1055#1086' '#1089#1090#1072#1090#1100#1077' 22')
    end
    object cbRanges: TComboBox
      Left = 240
      Top = 16
      Width = 289
      Height = 24
      Style = csDropDownList
      Ctl3D = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = []
      ItemHeight = 16
      ItemIndex = 0
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 5
      Text = '12.75-13.25,13.75-14,14-14.5 '#1043#1043#1094
      OnSelect = cbRangesSelect
      Items.Strings = (
        '12.75-13.25,13.75-14,14-14.5 '#1043#1043#1094
        '29.5-30 '#1043#1043#1094)
    end
    object cbType1: TComboBox
      Left = 240
      Top = 48
      Width = 289
      Height = 24
      Style = csDropDownList
      Ctl3D = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = []
      ItemHeight = 16
      ItemIndex = 0
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 6
      Text = #1063#1052'-'#1058#1042' '#1089' '#1076#1080#1089#1087#1077#1088#1089#1080#1077#1081' '#1101#1085#1077#1088#1075#1080#1080
      Items.Strings = (
        #1063#1052'-'#1058#1042' '#1089' '#1076#1080#1089#1087#1077#1088#1089#1080#1077#1081' '#1101#1085#1077#1088#1075#1080#1080
        #1063#1052'-'#1058#1042' '#1073#1077#1079' '#1076#1080#1089#1087#1077#1088#1089#1080#1080' '#1101#1085#1077#1088#1075#1080#1080
        #1044#1088#1091#1075#1080#1077)
    end
    object lbConstraints: TListBox
      Left = 208
      Top = 120
      Width = 321
      Height = 97
      Ctl3D = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = []
      ItemHeight = 16
      ParentCtl3D = False
      ParentFont = False
      ScrollWidth = 500
      TabOrder = 8
    end
    object memoAngles: TMemo
      Left = 24
      Top = 120
      Width = 65
      Height = 97
      Ctl3D = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = []
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 9
    end
    object STButton1: TSTButton
      Left = 98
      Top = 152
      Width = 99
      Height = 20
      BorderStyle = sbsSingle
      Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100' >>'
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      TabOrder = 10
      OnClick = BitBtn3Click
    end
  end
end
