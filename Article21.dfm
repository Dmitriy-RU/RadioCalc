object fArticle21: TfArticle21
  Left = 271
  Top = 154
  BorderStyle = bsDialog
  Caption = #1056#1072#1089#1095#1077#1090' '#1087#1088#1077#1076#1077#1083#1086#1074' '#1069#1055#1055#1052' '#1087#1086' '#1089#1090#1072#1090#1100#1077' 21'
  ClientHeight = 482
  ClientWidth = 524
  Color = 14155735
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -16
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 20
  object gbPFDFrequency: TGroupBox
    Left = 0
    Top = 0
    Width = 524
    Height = 73
    Align = alTop
    Caption = #1063#1072#1089#1090#1086#1090#1085#1099#1077' '#1093#1072#1088#1072#1082#1090#1077#1088#1080#1089#1090#1080#1082#1080
    TabOrder = 0
    object Label89: TLabel
      Left = 448
      Top = 16
      Width = 31
      Height = 20
      Caption = #1052#1043#1094
    end
    object Label90: TLabel
      Left = 56
      Top = 16
      Width = 108
      Height = 20
      Caption = #1063#1072#1089#1090#1086#1090#1072' Fmin:'
    end
    object Label1: TLabel
      Left = 448
      Top = 40
      Width = 31
      Height = 20
      Caption = #1052#1043#1094
    end
    object Label2: TLabel
      Left = 56
      Top = 40
      Width = 112
      Height = 20
      Caption = #1063#1072#1089#1090#1086#1090#1072' Fmax:'
    end
    object etFreqMin: TEdit
      Left = 320
      Top = 16
      Width = 121
      Height = 28
      TabOrder = 0
      Text = '10'
      OnExit = etFreqMinExit
    end
    object etFreqMax: TEdit
      Left = 320
      Top = 40
      Width = 121
      Height = 28
      TabOrder = 1
      Text = '20'
      OnExit = etFreqMaxExit
    end
  end
  object gbPFDTransmitter: TGroupBox
    Left = 0
    Top = 129
    Width = 524
    Height = 304
    Align = alTop
    Caption = #1061#1072#1088#1072#1082#1090#1077#1088#1080#1089#1090#1080#1082#1080' '#1087#1077#1088#1077#1076#1072#1090#1095#1080#1082#1072
    TabOrder = 1
    object Label91: TLabel
      Left = 368
      Top = 24
      Width = 145
      Height = 40
      Caption = #1076#1041#1042#1090' '#1074' '#1101#1090#1072#1083#1086#1085#1085#1086#1081' '#1087#1086#1083#1086#1089#1077' '#1095#1072#1089#1090#1086#1090
      WordWrap = True
    end
    object Label92: TLabel
      Left = 16
      Top = 32
      Width = 187
      Height = 20
      Caption = #1052#1086#1097#1085#1086#1089#1090#1100' '#1087#1077#1088#1077#1076#1072#1090#1095#1080#1082#1072':'
      WordWrap = True
    end
    object Label93: TLabel
      Left = 16
      Top = 64
      Width = 191
      Height = 40
      Caption = #1052#1072#1082#1089#1080#1084#1072#1083#1100#1085#1086#1077' '#1091#1089#1080#1083#1077#1085#1080#1077' '#1087#1077#1088#1077#1076#1072#1102#1097#1077#1081' '#1072#1085#1090#1077#1085#1085#1099':'
      WordWrap = True
    end
    object Label94: TLabel
      Left = 368
      Top = 80
      Width = 31
      Height = 20
      Caption = #1076#1041#1080
    end
    object Label4: TLabel
      Left = 16
      Top = 120
      Width = 220
      Height = 20
      Caption = #1044#1080#1072#1075#1088#1072#1084#1084#1072' '#1085#1072#1087#1088#1072#1074#1083#1077#1085#1085#1086#1089#1090#1080':'
    end
    object etTransmitPower: TEdit
      Left = 240
      Top = 24
      Width = 121
      Height = 28
      TabOrder = 0
      Text = '10'
    end
    object etPeakGain: TEdit
      Left = 240
      Top = 72
      Width = 121
      Height = 28
      TabOrder = 1
      Text = '10'
    end
    object gbPattern: TComboBox
      Left = 240
      Top = 120
      Width = 121
      Height = 28
      Style = csDropDownList
      ItemHeight = 20
      ItemIndex = 0
      TabOrder = 2
      Text = '29-25log(Phi)'
      Items.Strings = (
        '29-25log(Phi)')
    end
    object rbOffAxisGain: TRadioButton
      Left = 32
      Top = 160
      Width = 257
      Height = 17
      Caption = #1057' '#1091#1095#1077#1090#1086#1084' '#1074#1085#1077#1086#1089#1077#1074#1086#1075#1086' '#1091#1089#1080#1083#1077#1085#1080#1103':'
      TabOrder = 3
      OnClick = rbOffAxisGainClick
    end
    object rbGlobalBeam: TRadioButton
      Left = 32
      Top = 144
      Width = 193
      Height = 17
      Caption = #1043#1083#1086#1073#1072#1083#1100#1085#1099#1081' '#1083#1091#1095
      Checked = True
      TabOrder = 4
      TabStop = True
      OnClick = rbGlobalBeamClick
    end
    object dbgrAngles: TDBGrid
      Left = 8
      Top = 184
      Width = 505
      Height = 112
      DataSource = dsAngles
      Enabled = False
      TabOrder = 5
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -16
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
    end
  end
  object BitBtn1: TBitBtn
    Left = 432
    Top = 443
    Width = 90
    Height = 30
    Caption = '&'#1042#1099#1093#1086#1076
    TabOrder = 2
    Kind = bkClose
  end
  object gbService: TGroupBox
    Left = 0
    Top = 73
    Width = 524
    Height = 56
    Align = alTop
    Caption = #1057#1083#1091#1078#1073#1072' '#1088#1072#1076#1080#1086#1089#1074#1103#1079#1080
    TabOrder = 3
    object dbcbService: TDBLookupComboBox
      Left = 90
      Top = 22
      Width = 345
      Height = 28
      DataField = 'srv_id'
      DataSource = dsTblSrv
      KeyField = 'srv_id'
      ListField = 'desc'
      ListSource = dsService
      TabOrder = 0
    end
  end
  object BitBtn2: TBitBtn
    Left = 8
    Top = 443
    Width = 169
    Height = 30
    Caption = #1042#1099#1074#1077#1089#1090#1080' '#1074' MS Excel'
    TabOrder = 4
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
    DataSource = dsService
    Parameters = <
      item
        Name = 'srv_id'
        Attributes = [paNullable]
        DataType = ftInteger
        NumericScale = 255
        Precision = 255
        Value = 89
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
      'select distinct limit_angle,0 as Gain from (((limits '
      'inner join tbl_lim on limits.limit_id=tbl_lim.limit_id)'
      'inner join table21 on tbl_lim.tbl_id=table21.tbl_id)'
      'inner join tbl_srv on table21.tbl_id=tbl_srv.tbl_id)'
      
        'where (srv_id=:srv_id) and (freq_max+(:freq_max)-abs(freq_max-(:' +
        'freq_max)) -freq_min-(:freq_min)-abs(freq_min-(:freq_min)))>0')
    Left = 312
    Top = 48
    object aqAngleslimit_angle: TFloatField
      DisplayLabel = #1059#1075#1086#1083
      FieldName = 'limit_angle'
      ReadOnly = True
      Precision = 4
    end
    object aqAnglesGain: TIntegerField
      DisplayLabel = #1042#1085#1077#1086#1089#1077#1074#1086#1077' '#1091#1089#1080#1083#1077#1085#1080#1077' '#1089#1087#1091#1090#1085#1080#1082#1086#1074#1086#1081' '#1072#1085#1090#1077#1085#1085#1099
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
