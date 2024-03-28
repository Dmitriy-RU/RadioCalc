unit UResult;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, Buttons, StdCtrls, ComObj, Math, Menus, STButton;

type
  TFResultForm = class(TForm)
    StringGrid1: TStringGrid;
    BtSave: TButton;
    BitBtn1: TBitBtn;
    Button1: TButton;
    Button2: TButton;
    STButton1: TSTButton;
    STButton2: TSTButton;
    STButton3: TSTButton;
    STButton4: TSTButton;
    procedure BtSaveClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure SaveAsExel1Click(Sender: TObject);
    procedure N3Click(Sender: TObject);
    procedure STButton1Click(Sender: TObject);

 
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FResultForm: TFResultForm;

implementation

{$R *.dfm}
   uses
    UMain;


procedure TFResultForm.BtSaveClick(Sender: TObject);
var
  i, j :integer;
  excel, excelDoc, excelSht: variant;
  CellName, TekDir: string;
begin
TekDir:=ExtractFilePath(Paramstr(0));
excel:=CreateOleObject('Excel.Application');
excel.visible:=false;
ExcelDoc:=excel.workbooks.add;  //(TekDir+'Reports\Report.xls');
excelSht:=excel.worksheets[1];

//excelSht.range['A1',Chr(ord('A')+(stringgrid1.ColCount-1))+'2'].Font.FontStyle:='полужирный';
//excelSht.range['A1','A1']:='Расчет внеосевого усиления земных станций в направлении на ГСО';
for i:=1 to  (stringgrid1.ColCount-1)+2 do
excelSht.cells[2,i].Font.FontStyle:='полужирный';
for i:=1 to  (stringgrid1.RowCount+2) do
excelSht.cells[i,1].Font.FontStyle:='полужирный';
excelSht.cells[1,1]:='Расчет внеосевого усиления земных станций в направлении на ГСО';

for i:=0 to stringgrid1.ColCount-1 do
  for j:=0 to stringgrid1.RowCount-1 do
    begin
    CellName:=Chr(ord('A')+i)+IntToStr(j+2);
    try
        excelSht.cells[j+2,i+1]:=StrToFloat(stringgrid1.Cells[i,j])//CellName,CellName
    except
        excelSht.cells[j+2,i+1]:=stringgrid1.Cells[i,j];//CellName,CellName
    end;
{    if ((i>0) and (j>0)) and (j<(stringgrid1.RowCount-1)) and (i<(stringgrid1.ColCount-1)) and (stringgrid1.Cells[i,j]<>'N/A') then
        excelSht.cells[j+2,i+1]:=StrToFloat(stringgrid1.Cells[i,j])//CellName,CellName
    else
        excelSht.cells[j+2,i+1]:=StrToFloat(stringgrid1.Cells[i,j]);//CellName,CellName}


    end;
excel.visible:=true;
excel:=UnAssigned;
end;

//----------------------------------------------------------------------
//----------------------------------------------------------------------

procedure TFResultForm.Button2Click(Sender: TObject);
var
  Formula :string;
  Id: integer;
  f, Gmax, D2L, L2d, fm, fr, G1: double;
begin
if (StringGrid1.Row<>StringGrid1.RowCount-1)and (StringGrid1.Col<>StringGrid1.ColCount-1)
  then
  begin
  f:=StrToFloat(StringGrid1.Cells[StringGrid1.col,0]);
  Gmax:=StrToFloat(StringGrid1.Cells[0,StringGrid1.Row]);
  id:=Umain.fOffAxis.CbDNA.ItemIndex;
  D2L:=power(10,(Gmax-7.7)/20);
  L2D:=1/D2L;
  case id of
  //Ap.7
  0: begin
          if D2L>=100 then
          begin
            fm:=20*L2D*sqrt(Gmax-(-1+15*log10(D2L)));
            fr:=15.85*power(D2L,-0.6);
          end
          else
          begin
            fm:=20*L2D*sqrt(Gmax-(-21+25*log10(D2L)));
            fr:=100*L2D;
          end;

          if (f>0) and (f<fm) then
            Formula:='Gmax-2.5*10^(-3)*(D/L*f)^2';
          if (f>=fm) and (f<fr) then
            Formula:='G1';
          if (f>=fr) and (f<36) then
            Formula:='29-25*log10(f)';
          if (f>=36) and (f<180) then
            Formula:='-10';
          if stringgrid1.Cells[stringgrid1.Col,stringgrid1.Row]='N/A' then
            Formula:='N/A';
    end;//0
  //Ap.8
  1: begin
           if D2L>=100 then
            begin
              fm:=20*L2D*sqrt(Gmax-(2+15*log10(D2L)));
              fr:=15.85*power(D2L,-0.6);
              if (f>0) and (f<fm) then
                Formula:='Gmax-2.5*10^(-3)*(D/L*f)^2';
              if (f>=fm) and (f<fr) then
                Formula:='G1';
              if (f>=fr) and (f<48) then
                Formula:='32-25*log10(f)';
              if (f>=48) and (f<180) then
                Formula:='-10';
            end
          else
            begin
              fm:=20*L2D*sqrt(Gmax-(2+15*log10(D2L)));
              fr:=100*L2D;
              if (f>=0) and (f<fm) then
                Formula:='Gmax-2.5*0^(-3)*(D/L*f)^2';
              if (f>=fm) and (f<fr) then
                Formula:='G1';
              if (f>=fr) and (f<48) then
                Formula:='52-10*Log(D/L)-25*log10(f)';
              if (f>=48) and (f<=180) then
                Formula:='10-10*log(D/L)';
            end;
          if stringgrid1.Cells[stringgrid1.Col,stringgrid1.Row]='N/A' then
            Formula:='N/A';

    end;//1
  //Rec. S.465-5
  2: begin
          if (D2L<=100) and (fOffAxis.DateOfCoord.ItemIndex=0) then
            begin
//              if (f>=0) and (f<100*L2D) then
//                Formula:='Gmax-2.5*10^(-3)*(D2L*f)^2';
              if (f>=100*L2D) and (f<48) then
                Formula:='52-10*log(D/L)-25*log(f)';
              if (f>=48) and (f<=180) then
                Formula:='10-10*log(D/L)';
            end//if
          else
            begin
              if (100*L2D)>1 then
                fm:=100*L2D
              else
                fm:=1;
//              if (f>=0) and (f<fm) then
//                Formula:='Gmax-2.5*10^(-3)*(D/L*f)^2';
              if (f>=fm) and (f<48) then
                Formula:='32-25*log(f)';
              if (f>=48) and (f<=180) then
                Formula:='-10';
            end;//else
          if stringgrid1.Cells[stringgrid1.Col,stringgrid1.Row]='N/A' then
            Formula:='N/A';

  end;//2
  //Rec. S.580-6
  3:begin
          D2L:=power(10,(Gmax-7.7)/20);
          L2D:=1/D2L;
          if 100*L2D>1 then
            fm:=100*L2D
          else
            fm:=1;

          if (f>=0) and (f<fm) then
            begin
              if D2L>=100 then
              begin
                fm:=20*L2D*sqrt(Gmax-(-1+15*log10(D2L)));
                fr:=15.85*power(D2L,-0.6);
              end
              else
              begin
                fm:=20*L2D*sqrt(Gmax-(-21+25*log10(D2L)));
                fr:=100*D2L;
              end;

              if (f>0) and (f<fm) then
                Formula:='Gmax-2.5*10^(-3)*(D/L*f)^2';
              if (f>=fm) and (f<fr) then
                Formula:='G1';
              if (f>=fr) and (f<36) then
                Formula:='29-25*log10(f)';
            end;

          if (f>=fm) and (f<=20) then
            Formula:='29-25*log(f)';
          if (f>20) and (f<=26.3) then
            Formula:='-3.5';

          if (f>26.3) and (f<48) then
            if (D2L<=100) and (fOffAxis.DateOfCoord.ItemIndex=0) then
              Formula:='52-10*log(D/L)-25*log(f)'
            else
              Formula:='32-25*log(f)';
          if (f>=48) and (f<=180) then
            if (D2L<=100) and (fOffAxis.DateOfCoord.ItemIndex=0) then
              Formula:='10-10*log(D/L)'
            else
              Formula:='-10';

          if stringgrid1.Cells[stringgrid1.Col,stringgrid1.Row]='N/A' then
            Formula:='N/A';

  end;//3
  //29-25*Lg(f)
  4: begin
          D2L:=power(10,(Gmax-7.7)/20);
          L2D:=1/D2L;
          if (100*(L2D))>1 then
            fm:=100*L2D
          else
            fm:=1;

          if (f>=fm)and(f<48) then
            Formula:='29-25*log(f)';
          if (f>=48)and(f<=180) then
            Formula:='-10';

          if stringgrid1.Cells[stringgrid1.Col,stringgrid1.Row]='N/A' then
            Formula:='N/A';

  end;//4
  //32-25*Lg(f)
  5: begin
          D2L:=power(10,(Gmax-7.7)/20);
          L2D:=1/D2L;
          if (100*(L2D))>1 then
            fm:=100*L2D
          else
            fm:=1;

          if (f>=fm)and(f<48) then
            Formula:='32-25*log(f)';
          if (f>=48)and(f<=180) then
            Formula:='-10';

          if stringgrid1.Cells[stringgrid1.Col,stringgrid1.Row]='N/A' then
            Formula:='N/A';

  end;//5
  //Rec. S.731-1
  6:begin
          if (100*L2D)>1 then
            fr:=100*L2D
          else
            fr:=1;

//          if (f>=0) and (f<fr) then
//            Formula:='Gmax-2.5*10^(-3)*(D2L*f)^2';
          if (f>=fr) and (f<=7) then
            Formula:='23-20*log(f)';
          if (f>7) and (f<=26.30001) then
            Formula:='20.2-16.7*log(f)';
          if (f>26.30001) and (f<=48) then
            Formula:='32-25*log10(f)';
          if (f>48) and (f<=180) then
            Formula:='-10';

          if stringgrid1.Cells[stringgrid1.Col,stringgrid1.Row]='N/A' then
            Formula:='N/A';

  end;//6
  //Rec BO.1213
  7:begin
  if fOffAxis.TypeOfPolar.ItemIndex=0 then
    begin
          D2L:=sqrt(power(10,gmax/10)/0.65)/pi;     //power(10,(Gmax-7.7)/20);
          L2D:=1/D2L;
          fr:=95*L2D;
          G1:=29-25*log10(fr);
          fm:=L2D*sqrt(ABS(Gmax-G1)/0.0025);
          if (f>=0) and (f<fm) then
            Formula:='Gmax-2.5*10^(-3)*(D2L*f)^2';
          if (f>=fm) and (f<fr) then
            Formula:='G1';
          if (f>=fr) and (f<power(10, 34/25)) then
            Formula:='29-25*log(f)';
          if (f>=power(10, 34/25)) and (f<70) then
            Formula:='-5';
          if (f>=70) and (f<=180) then
            Formula:='0';
      end
    else
      begin
          D2L:=sqrt(power(10,gmax/10)/0.65)/pi;     //D2L:=power(10,(Gmax-7.7)/20);
          L2D:=1/D2L;
          fm:=2*L2D*sqrt(3/0.0025); //f0
          fr:=(fm/2)*sqrt(10.1875);         //f1
          if (f>=0) and (f<(0.25*fm)) then
            Formula:='Gmax-25';
          if (f>=(0.25*fm)) and (f<(0.44*fm)) then
            Formula:='Gmax-25+8*((f-0.25*f0)/(0.19*f0))';
          if (f>=(0.44*fm)) and (f<fm) then
            Formula:='Gmax-17';
          if (f>=fm) and (f<fr) then
            Formula:='Gmax-17+C*|(f-f0)/(fr-f1)|';
          if (f>=fr) and (f<power(10,26/25)) then
            Formula:='21-25*log10(f)';
          if (f>=power(10,26/25)) and (f<70) then
            Formula:='-5';
          if (f>=70) and (f<=180) then
            Formula:='0';
      end;

          if stringgrid1.Cells[stringgrid1.Col,stringgrid1.Row]='N/A' then
            Formula:='N/A';

  end;//7
  //Rec. VSAT (S.1844)
  8:begin
          if (f>=0) and (f<=10.95*L2D) then
            Formula:='Gmax-25';
          if (f>10.95*L2D) and (f<=89.44*L2D) then
            Formula:='Gmax-20';
          if (f>89.44*L2D) and (f<=101*power(D2L,-0.99)) then
            Formula:='Gmax-0.0025*((D/L)*f)^2';
          if (f>101*power(D2L,-0.99)) and (f<=7) then
            Formula:='23-20*log(f)';
          if (f>7) and (f<=26.30001) then
            Formula:='20.2-16.7*log(f)';
          if (f>26.30001) and (f<=48) then
            Formula:='32-25*log(f)';
          if (f>48) and (f<=180) then
            Formula:='-10';

          if stringgrid1.Cells[stringgrid1.Col,stringgrid1.Row]='N/A' then
            Formula:='N/A';
  end;//8
else
  begin
  showmessage('Unknown Error!!!');
  //messagebox
  //goto cancel;
  end;

end;
  Application.MessageBox(PWideChar('G(f)='+Formula),'Расчетная формула',MB_OK);
end//if
end;

//----------------------------------------------------------------------
//----------------------------------------------------------------------

procedure TFResultForm.Button1Click(Sender: TObject);
var
  id: integer;
  TekDir: string;
begin
  id:=Umain.fOffAxis.CbDNA.ItemIndex;
  TekDir:=ExtractFilePath(Paramstr(0));
  case id of
  //Ap.7
  0..8: begin
  Application.HelpSystem.ShowContextHelp(id+2,TekDir+'VneOsEmm.hlp');
     end;//0
else
  begin
  showmessage('Unknown Error!!!');
  //messagebox
  //goto cancel;
  end;

end;

end;

//----------------------------------------------------------------------
//----------------------------------------------------------------------

procedure TFResultForm.FormCreate(Sender: TObject);
Var
  TekDir: string;
begin
//  TekDir:=ExtractFilePath(Paramstr(0));
//  Application.HelpFile:=TekDir+'VneOsEmm.hlp';

end;

//----------------------------------------------------------------------
//----------------------------------------------------------------------

procedure TFResultForm.FormResize(Sender: TObject);
begin
  StringGrid1.Height:=FResultForm.Height-99-20;
  StringGrid1.Width:=FResultForm.Width-41;
  BitBtn1.Top:=StringGrid1.Height+23;
  BtSave.Top:=StringGrid1.Height+23;
  Button1.Top:=StringGrid1.Height+23;
  Button2.Top:=StringGrid1.Height+23;
end;



procedure TFResultForm.SaveAsExel1Click(Sender: TObject);
begin
FResultForm.ModalResult:=mrOk;
end;

procedure TFResultForm.N3Click(Sender: TObject);
var
  TekDir: string;
begin
//  Tekdir:=ExtractFilePath(Paramstr(0));
//  Application.HelpSystem.ShowContextHelp(1,TekDir+'Help\VneOsEmm.hlp');
end;

procedure TFResultForm.STButton1Click(Sender: TObject);
begin
    ModalResult:=mrOk;
end;

end.
