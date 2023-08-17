unit Article21;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ADODB, Grids, DBGrids, StdCtrls, Buttons, DBCtrls,ComObj;

type
  TfArticle21 = class(TForm)
    gbPFDFrequency: TGroupBox;
    Label89: TLabel;
    Label90: TLabel;
    etFreqMin: TEdit;
    gbPFDTransmitter: TGroupBox;
    Label91: TLabel;
    Label92: TLabel;
    Label93: TLabel;
    Label94: TLabel;
    etTransmitPower: TEdit;
    etPeakGain: TEdit;
    BitBtn1: TBitBtn;
    Label1: TLabel;
    Label2: TLabel;
    etFreqMax: TEdit;
    gbService: TGroupBox;
    Label4: TLabel;
    gbPattern: TComboBox;
    rbOffAxisGain: TRadioButton;
    rbGlobalBeam: TRadioButton;
    dbgrAngles: TDBGrid;
    BitBtn2: TBitBtn;
    acConnection: TADOConnection;
    aqService: TADOQuery;
    dsService: TDataSource;
    aqAngles: TADOQuery;
    dsAngles: TDataSource;
    aqServicesrv_id: TAutoIncField;
    aqServicedesc: TWideStringField;
    aqAngleslimit_angle: TFloatField;
    aqAnglesGain: TIntegerField;
    dbcbService: TDBLookupComboBox;
    aqTblSrv: TADOQuery;
    dsTblSrv: TDataSource;
    aqCalc: TADOQuery;
    procedure rbGlobalBeamClick(Sender: TObject);
    procedure rbOffAxisGainClick(Sender: TObject);
    procedure etFreqMinExit(Sender: TObject);
    procedure aqAnglesAfterInsert(DataSet: TDataSet);
    procedure etFreqMaxExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  private
    { Private declarations }
  public
    procedure UpdateAnglesGrid;
    { Public declarations }
  end;

var
  fArticle21: TfArticle21;

implementation

{$R *.dfm}
Uses Math, Constants;
function PrepareConnectStr         (const DBPath : string) : WideString;
begin
        Result:=            'Provider=Microsoft.Jet.OLEDB.4.0';
        Result:=Result+     ';Password="";User ID=Admin';
        Result:=Result+     ';Data Source='+DBPath;
        Result:=Result+     ';Mode=Share Deny None';
        Result:=Result+     ';Extended Properties=""';
        Result:=Result+     ';Jet OLEDB:System database=""';
        Result:=Result+     ';Jet OLEDB:Registry Path=""';
        Result:=Result+     ';Jet OLEDB:Database Password=""';
        Result:=Result+     ';Jet OLEDB:Engine Type=5';
        Result:=Result+     ';Jet OLEDB:Database Locking Mode=1';
        Result:=Result+     ';Jet OLEDB:Global Partial Bulk Ops=2';
        Result:=Result+     ';Jet OLEDB:Global Bulk Transactions=1';
        Result:=Result+     ';Jet OLEDB:New Database Password=""';
        Result:=Result+     ';Jet OLEDB:Create System Database=False';
        Result:=Result+     ';Jet OLEDB:Encrypt Database=False';
        Result:=Result+     ';Jet OLEDB:Don''t Copy Locale on Compact=False';
        Result:=Result+     ';Jet OLEDB:Compact Without Replica Repair=False';
        Result:=Result+     ';Jet OLEDB:SFP=False';
end;

procedure TfArticle21.UpdateAnglesGrid;
var
    i : integer;
begin
    aqAngles.Active:=false;
    aqAngles.Prepared:=false;
    for i:=0 to aqAngles.Parameters.Count-1 do
        if CompareStr(aqAngles.Parameters[i].Name,'freq_min')=0 then
            aqAngles.Parameters[i].Value:=StrToFloat(etFreqMin.Text);
    for i:=0 to aqAngles.Parameters.Count-1 do
        if CompareStr(aqAngles.Parameters[i].Name,'freq_max')=0 then
            aqAngles.Parameters[i].Value:=StrToFloat(etFreqMax.Text);
    aqAngles.Prepared:=true;
    aqAngles.Active:=true;
    dbgrAngles.Repaint;
end;

procedure TfArticle21.rbGlobalBeamClick(Sender: TObject);
begin
    dbgrAngles.Enabled:=false;
    dbgrAngles.Repaint;
end;

procedure TfArticle21.rbOffAxisGainClick(Sender: TObject);
begin
    dbgrAngles.Enabled:=true;
    dbgrAngles.Repaint;
end;

procedure TfArticle21.etFreqMinExit(Sender: TObject);
begin
    UpdateAnglesGrid;
end;

procedure TfArticle21.aqAnglesAfterInsert(DataSet: TDataSet);
begin
    DataSet.Cancel;
end;

procedure TfArticle21.etFreqMaxExit(Sender: TObject);
begin
    UpdateAnglesGrid;
end;

procedure TfArticle21.FormShow(Sender: TObject);
begin
    UpdateAnglesGrid;
end;

procedure TfArticle21.BitBtn2Click(Sender: TObject);
var
    Excel,DBook,Sheet : variant;
    i,j : integer;
    DdivL,Gmax,G1,G : double;
    Fi,Fim,Fir,EAng : double;
    PathLoss : double;
    cur_freq_min,cur_freq_max : double;
    cur_comments : string;
begin
    aqCalc.Active:=false;
    aqCalc.Prepared:=false;
    for i:=0 to aqCalc.Parameters.Count-1 do
        if CompareStr(aqCalc.Parameters[i].Name,'freq_min')=0 then
            aqCalc.Parameters[i].Value:=StrToFloat(etFreqMin.Text);
    for i:=0 to aqCalc.Parameters.Count-1 do
        if CompareStr(aqCalc.Parameters[i].Name,'freq_max')=0 then
            aqCalc.Parameters[i].Value:=StrToFloat(etFreqMax.Text);
    aqCalc.Prepared:=true;
    aqCalc.Active:=true;

    Gmax:=StrToFloat(etPeakGain.Text);
    DdivL:=Power(10,(Gmax-7.7)/20);
    G1:=min(Gmax,-1+15*log10(DdivL));
    Fim:=20*sqrt(Gmax-G1)/DdivL;
    Fir:=15.85*Power(DdivL,-0.6);
    aqCalc.First;
    while not aqCalc.Eof do
      begin
        EAng:=aqCalc.FieldByName('limit_angle').AsFloat;
        Fi:=arcsin(Re*sin(EAng*pi/180+pi/2)/Ro)*180/pi;
        if rbGlobalBeam.Checked then
          begin
            if  (Fi<=Fim) and (Fi>=0) then
                G:=Gmax-0.0025*sqr(DdivL*Fi)
            else
                if Fi<=Fir then
                    G:=G1
                else
                    if Fi<=36.3 then
                        G:=29-25*log10(Fi)
                    else
                        if Fi<=180 then
                            G:=-10
                        else
                            raise EInvalidArgument.Create(SGRelError);
          end
        else
            G:=aqAngles.Lookup('limit_angle',aqCalc.FieldByName('limit_angle').AsString,'Gain');
        PathLoss:=20*log10(4*pi*sqrt(sqr(Ro)+sqr(Re)-2*Ro*Re*cos(pi/2-EAng*pi/180-Fi)));
        aqCalc.Edit;
        aqCalc.FieldByName('NewGain').AsFloat:=StrToFloat(etTransmitPower.Text)+StrToFloat(etPeakGain.Text)+G+PathLoss;
        aqCalc.FieldByName('Exceeding').AsFloat:=aqCalc.FieldByName('NewGain').AsFloat-aqCalc.FieldByName('Limit').AsFloat;
        aqCalc.Post;
        aqCalc.Next;
      end;


    Excel:=CreateOleObject('Excel.Application');
    DBook:=Excel.Workbooks.Add;
    Sheet := Dbook.Sheets.Item[1];
    Sheet.Cells[1,1]:=dbcbService.Text;
    Sheet.Range['A1'].Font.Size:=16;
    Sheet.Range['A1'].Font.Underline:=true;
    Sheet.Range['A1'].Font.Bold:=true;    
    j:=2;
    cur_freq_min:=StrToFloat(etFreqMin.Text);
    cur_freq_max:=StrToFloat(etFreqMin.Text);
    cur_comments:='';
    aqCalc.First;
    while not aqCalc.Eof do
      begin
        if (cur_freq_min<>aqCalc.FieldByName('FREQ_MIN').AsFloat) or
           (cur_freq_max<>aqCalc.FieldByName('FREQ_MAX').AsFloat) or
           (cur_comments<>aqCalc.FieldByName('COMMENTS').AsString)then
          begin
            if cur_freq_max<aqCalc.FieldByName('FREQ_MIN').AsFloat then
              begin
                Inc(j);
                Sheet.Range['A'+IntToStr(j),'C'+IntToStr(j)].Font.Bold:=true;
                Sheet.Range['A'+IntToStr(j),'C'+IntToStr(j)].NumberFormat:='@';
                Sheet.Range['A'+IntToStr(j),'D'+IntToStr(j)].Interior.Color:=clSilver;
                Sheet.Cells[j,1]:=FloatToStr(cur_freq_max)+'-'+aqCalc.FieldByName('FREQ_MIN').AsString;
                Inc(j);
                Sheet.Cells[j,1]:=SArticle21ReportNoLimits;
                Inc(j);
              end;
            Inc(j);
            cur_freq_min:=aqCalc.FieldByName('FREQ_MIN').AsFloat;
            cur_freq_max:=aqCalc.FieldByName('FREQ_MAX').AsFloat;
            cur_comments:=aqCalc.FieldByName('COMMENTS').AsString;
            Sheet.Range['A'+IntToStr(j),'C'+IntToStr(j)].Font.Bold:=true;
            Sheet.Range['A'+IntToStr(j),'C'+IntToStr(j)].NumberFormat:='@';
            Sheet.Range['A'+IntToStr(j),'D'+IntToStr(j)].Interior.Color:=clSilver;
            Sheet.Cells[j,1]:=aqCalc.FieldByName('FREQ_MIN').AsString+'-'+aqCalc.FieldByName('FREQ_MAX').AsString;
            Sheet.Cells[j,3]:=aqCalc.FieldByName('COMMENTS').AsString;
            Inc(j);
            Sheet.Range['A'+IntToStr(j),'D'+IntToStr(j)].WrapText:=true;
            Sheet.Range['A'+IntToStr(j),'D'+IntToStr(j)].Borders.Weight:=4;
            Sheet.Columns[1].ColumnWidth:=20;
            Sheet.Columns[2].ColumnWidth:=20;
            Sheet.Columns[3].ColumnWidth:=20;
            Sheet.Columns[4].ColumnWidth:=20;
            Sheet.Cells[j,1]:=SArticle21ReportAngle;
            Sheet.Cells[j,2]:=SArticle21ReportCalcGain;
            Sheet.Cells[j,3]:=SArticle21ReportLimit;
            Sheet.Cells[j,4]:=SArticle21ReportExceeding;
            Inc(j);
          end;
        Sheet.Cells[j,1]:=aqCalc.FieldByName('limit_angle').AsFloat;
        Sheet.Cells[j,2]:=aqCalc.FieldByName('newgain').AsFloat;
        Sheet.Cells[j,3]:=aqCalc.FieldByName('limit').AsFloat;
        Sheet.Cells[j,4]:=aqCalc.FieldByName('exceeding').AsFloat;
        Sheet.Range['A'+IntToStr(j),'D'+IntToStr(j)].Borders.Weight:=2;
        Inc(j);
        aqCalc.Next;
      end;
    if cur_freq_max<StrToFloat(etFreqMax.Text) then
      begin
        Inc(j);
        Sheet.Range['A'+IntToStr(j),'C'+IntToStr(j)].Font.Bold:=true;
        Sheet.Range['A'+IntToStr(j),'C'+IntToStr(j)].NumberFormat:='@';
        Sheet.Range['A'+IntToStr(j),'D'+IntToStr(j)].Interior.Color:=clSilver;
        Sheet.Cells[j,1]:=FloatToStr(cur_freq_max)+'-'+etFreqMax.Text;
        Inc(j);
        Sheet.Cells[j,1]:=SArticle21ReportNoLimits;
      end;
    Excel.Visible:=true;
end;

procedure TfArticle21.FormCreate(Sender: TObject);
begin
    acConnection.ConnectionString:=PrepareConnectStr(ExtractFilePath(Application.ExeName)+'data.mdb');
    acConnection.Open;
    aqAngles.Open;
    aqService.Open;
    aqTblSrv.Open;
end;

procedure TfArticle21.FormDestroy(Sender: TObject);
begin
    aqAngles.Close;
    aqService.Close;
    aqTblSrv.Close;
    acConnection.Close;
end;

end.
