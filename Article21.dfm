object fArticle21: TfArticle21
  Left = 254
  Top = 114
  HelpContext = 1000006000
  BorderStyle = bsDialog
  Caption = #1056#1072#1089#1095#1077#1090' '#1087#1088#1077#1076#1077#1083#1086#1074' '#1055#1055#1052' '#1087#1086' '#1089#1090#1072#1090#1100#1077' 21'
  ClientHeight = 518
  ClientWidth = 443
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Arial'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 16
  object gbPFDFrequency: TGroupBox
    Left = 0
    Top = 0
    Width = 443
    Height = 73
    Align = alTop
    Caption = #1063#1072#1089#1090#1086#1090#1085#1099#1077' '#1093#1072#1088#1072#1082#1090#1077#1088#1080#1089#1090#1080#1082#1080
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Arial'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    object Label89: TLabel
      Left = 376
      Top = 16
      Width = 25
      Height = 16
      Caption = #1052#1043#1094
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object Label90: TLabel
      Left = 56
      Top = 16
      Width = 84
      Height = 16
      Caption = #1063#1072#1089#1090#1086#1090#1072' Fmin:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object Label1: TLabel
      Left = 376
      Top = 40
      Width = 25
      Height = 16
      Caption = #1052#1043#1094
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object Label2: TLabel
      Left = 56
      Top = 40
      Width = 88
      Height = 16
      Caption = #1063#1072#1089#1090#1086#1090#1072' Fmax:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object etFreqMin: TEdit
      Left = 248
      Top = 16
      Width = 121
      Height = 22
      Ctl3D = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = []
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 0
      Text = '10'
      OnExit = etFreqMinExit
    end
    object etFreqMax: TEdit
      Left = 248
      Top = 40
      Width = 121
      Height = 22
      Ctl3D = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = []
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 1
      Text = '20'
      OnExit = etFreqMaxExit
    end
  end
  object gbPFDTransmitter: TGroupBox
    Left = 0
    Top = 129
    Width = 443
    Height = 344
    Align = alTop
    Caption = #1061#1072#1088#1072#1082#1090#1077#1088#1080#1089#1090#1080#1082#1080' '#1087#1077#1088#1077#1076#1072#1090#1095#1080#1082#1072
    Color = clBtnFace
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Arial'
    Font.Style = [fsBold]
    ParentColor = False
    ParentFont = False
    TabOrder = 2
    object Label91: TLabel
      Left = 328
      Top = 24
      Width = 111
      Height = 32
      Caption = #1076#1041#1042#1090' '#1074' '#1101#1090#1072#1083#1086#1085#1085#1086#1081' '#1087#1086#1083#1086#1089#1077' '#1095#1072#1089#1090#1086#1090
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      WordWrap = True
    end
    object Label92: TLabel
      Left = 16
      Top = 32
      Width = 146
      Height = 16
      Caption = #1052#1086#1097#1085#1086#1089#1090#1100' '#1087#1077#1088#1077#1076#1072#1090#1095#1080#1082#1072':'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      WordWrap = True
    end
    object Label93: TLabel
      Left = 16
      Top = 56
      Width = 153
      Height = 32
      Caption = #1052#1072#1082#1089#1080#1084#1072#1083#1100#1085#1086#1077' '#1091#1089#1080#1083#1077#1085#1080#1077' '#1087#1077#1088#1077#1076#1072#1102#1097#1077#1081' '#1072#1085#1090#1077#1085#1085#1099':'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      WordWrap = True
    end
    object Label94: TLabel
      Left = 328
      Top = 72
      Width = 24
      Height = 16
      Caption = #1076#1041#1080
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object Label4: TLabel
      Left = 16
      Top = 160
      Width = 171
      Height = 16
      Caption = #1044#1080#1072#1075#1088#1072#1084#1084#1072' '#1085#1072#1087#1088#1072#1074#1083#1077#1085#1085#1086#1089#1090#1080':'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 16
      Top = 112
      Width = 115
      Height = 16
      Caption = #1042#1099#1089#1086#1090#1072' '#1086#1088#1073#1080#1090#1099' '#1050#1057':'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object Label5: TLabel
      Left = 328
      Top = 112
      Width = 15
      Height = 16
      Caption = #1082#1084
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object etTransmitPower: TEdit
      Left = 200
      Top = 24
      Width = 121
      Height = 22
      Ctl3D = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = []
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 0
      Text = '10'
    end
    object etPeakGain: TEdit
      Left = 200
      Top = 64
      Width = 121
      Height = 22
      Ctl3D = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = []
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 1
      Text = '10'
    end
    object rbOffAxisGain: TRadioButton
      Left = 32
      Top = 208
      Width = 257
      Height = 17
      Caption = #1057' '#1091#1095#1077#1090#1086#1084' '#1074#1085#1077#1086#1089#1077#1074#1086#1075#1086' '#1091#1089#1080#1083#1077#1085#1080#1103':'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      TabOrder = 4
      OnClick = rbOffAxisGainClick
    end
    object rbGlobalBeam: TRadioButton
      Left = 32
      Top = 184
      Width = 193
      Height = 17
      Caption = #1043#1083#1086#1073#1072#1083#1100#1085#1099#1081' '#1083#1091#1095
      Checked = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      TabStop = True
      OnClick = rbGlobalBeamClick
    end
    object dbgrAngles: TDBGrid
      Left = 2
      Top = 230
      Width = 439
      Height = 112
      Align = alBottom
      Ctl3D = False
      DataSource = dsAngles
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = []
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 5
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
    end
    object etSatHeight: TEdit
      Left = 200
      Top = 104
      Width = 121
      Height = 22
      Ctl3D = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = []
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 2
      Text = '10'
      OnExit = etSatHeightExit
    end
  end
  object gbService: TGroupBox
    Left = 0
    Top = 73
    Width = 443
    Height = 56
    Align = alTop
    Caption = #1057#1083#1091#1078#1073#1072' '#1088#1072#1076#1080#1086#1089#1074#1103#1079#1080
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Arial'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 1
    object dbcbService: TDBLookupComboBox
      Left = 50
      Top = 22
      Width = 345
      Height = 22
      Ctl3D = False
      DataField = 'srv_id'
      DataSource = dsTblSrv
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = []
      KeyField = 'srv_id'
      ListField = 'desc'
      ListSource = dsService
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 0
    end
  end
  object STButton1: TSTButton
    Left = 8
    Top = 488
    Width = 136
    Height = 20
    BorderStyle = sbsSingle
    Caption = #1042#1099#1074#1077#1089#1090#1080' '#1074' MS Excel'
    Color = clBtnFace
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Arial'
    Font.Style = [fsBold]
    ParentColor = False
    ParentFont = False
    TabOrder = 3
    OnClick = BitBtn2Click
  end
  object acConnection: TADOConnection
    LoginPrompt = False
    Mode = cmShareDenyNone
    Provider = 'Microsoft.Jet.OLEDB.4.0'
    Left = 312
    Top = 16
  end
  object aqService: TADOQuery
    Connection = acConnection
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select * from service')
    Left = 272
    Top = 48
    object aqServicesrv_id: TAutoIncField
      FieldName = 'srv_id'
      ReadOnly = True
    end
    object aqServicedesc: TWideStringField
      FieldName = 'desc'
      Size = 70
    end
  end
  object dsService: TDataSource
    DataSet = aqService
    Left = 272
    Top = 81
  end
  object aqAngles: TADOQuery
    Connection = acConnection
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterInsert = aqAnglesAfterInsert
    OnCalcFields = aqAnglesCalcFields
    DataSource = dsService
    Parameters = <
      item
        Name = 'srv_id'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 510
        Value = '89'
      end
      item
        Name = 'freq_max'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 510
        Value = Null
      end
      item
        Name = 'freq_max'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 510
        Value = Null
      end
      item
        Name = 'freq_min'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 510
        Value = Null
      end
      item
        Name = 'freq_min'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 510
        Value = Null
      end>
    SQL.Strings = (
      'select distinct limit_angle,CDbl(0) as Gain from (((limits '
      'inner join tbl_lim on limits.limit_id=tbl_lim.limit_id)'
      'inner join table21 on tbl_lim.tbl_id=table21.tbl_id)'
      'inner join tbl_srv on table21.tbl_id=tbl_srv.tbl_id)'
      
        'where (srv_id=:srv_id) and (freq_max+(:freq_max)-abs(freq_max-(:' +
        'freq_max)) -freq_min-(:freq_min)-abs(freq_min-(:freq_min)))>0')
    Left = 312
    Top = 48
    object aqAngleslimit_angle: TFloatField
      DisplayLabel = #1059#1075#1086#1083' '#1084#1077#1089#1090#1072'('#1075#1088#1072#1076'.)'
      FieldName = 'limit_angle'
      ReadOnly = True
      Precision = 4
    end
    object aqAnglesoffaxis_angle: TFloatField
      DisplayLabel = #1042#1085#1077#1086#1089#1077#1074#1086#1081' '#1091#1075#1086#1083'('#1075#1088#1072#1076'.)'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'offaxis_angle'
      Calculated = True
    end
    object aqAnglesGain: TFloatField
      FieldName = 'Gain'
    end
  end
  object dsAngles: TDataSource
    DataSet = aqAngles
    Left = 312
    Top = 81
  end
  object aqTblSrv: TADOQuery
    Connection = acConnection
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select * from tbl_srv')
    Left = 232
    Top = 48
  end
  object dsTblSrv: TDataSource
    DataSet = aqTblSrv
    Left = 232
    Top = 81
  end
  object aqCalc: TADOQuery
    Connection = acConnection
    CursorType = ctStatic
    DataSource = dsService
    Parameters = <
      item
        Name = 'srv_id'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 510
        Value = '89'
      end
      item
        Name = 'freq_max'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 510
        Value = Null
      end
      item
        Name = 'freq_max'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 510
        Value = Null
      end
      item
        Name = 'freq_min'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 510
        Value = Null
      end
      item
        Name = 'freq_min'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 510
        Value = Null
      end>
    SQL.Strings = (
      
        'select distinct freq_min,freq_max,limit_angle,limit,1.1 as newga' +
        'in,1.1 as exceeding,comments from (((limits '
      'inner join tbl_lim on limits.limit_id=tbl_lim.limit_id)'
      'inner join table21 on tbl_lim.tbl_id=table21.tbl_id)'
      'inner join tbl_srv on table21.tbl_id=tbl_srv.tbl_id)'
      
        'where (srv_id=:srv_id) and (freq_max+(:freq_max)-abs(freq_max-(:' +
        'freq_max)) -freq_min-(:freq_min)-abs(freq_min-(:freq_min)))>0'
      'order by freq_min,freq_max,comments')
    Left = 352
    Top = 48
  end
end
