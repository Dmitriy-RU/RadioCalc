unit UMain;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Math, ExtCtrls, ComCtrls, Menus, STButton;//, UResult;

type
  TfOffaxis = class(TForm)
    GrpBoxSt: TGroupBox;
    RBGeo: TRadioButton;
    RBEl: TRadioButton;
    Label1: TLabel;
    Label2: TLabel;
    EdStVZ: TEdit;
    EdStIsl: TEdit;
    MElev: TMemo;
    GrpBoxEStn: TGroupBox;
    EdUnStPointLng: TEdit;
    Label4: TLabel;
    MGmax: TMemo;
    Label5: TLabel;
    Label6: TLabel;
    CbDNA: TComboBox;
    Button1: TButton;
    Label7: TLabel;
    Label8: TLabel;
    LbLong: TLabel;
    RadioGroupEathStation: TRadioGroup;
    EdUnStPointLat: TEdit;
    LbLat: TLabel;
    TypeOfPolar: TRadioGroup;
    DateOfCoord: TRadioGroup;
    MainMenu1: TMainMenu;
    Hlp: TMenuItem;
    STButton1: TSTButton;
    function  FieldsCheck():boolean;
    function  AnglCalc(i: integer):double;
    procedure RBElClick(Sender: TObject);
    procedure RBGeoClick(Sender: TObject);
    function  Ap_7 (i, j : integer; f, Gmax : double):double;
    function  Ap_8 (i, j : integer; f, Gmax : double):double;
    function  REC_S465 (i, j : integer; f, Gmax : double):double;
    function  REC_S580 (i, j : integer; f, Gmax : double):double;
    function  f29_25logf (i, j : integer; f, Gmax : double):double;
    function  f32_25logf (i, j : integer; f, Gmax : double):double;
    function  REC_S731 (i, j : integer; f, Gmax : double):double;
    function  REC_BO1213co (i, j : integer; f, Gmax : double):double;
    function  REC_BO1213cross (i, j : integer; f, Gmax : double):double;
    function  REC_VSAT (i, j : integer; f, Gmax : double):double;
    procedure Button1Click(Sender: TObject);
    procedure RadioGroupEathStationClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure CbDNAChange(Sender: TObject);
    procedure HlpClick(Sender: TObject);
    procedure Exit1Click(Sender: TObject);
//

  private
    { Private declarations }

  public
    { Public declarations }


  end;


var
  fOffaxis: TfOffaxis;



implementation


Uses
    UResult, Constants;


{$R *.dfm}
function TfOffaxis.FieldsCheck():boolean;
var
  k:integer;
  GandFflag: boolean;
begin
  GandFflag:=true;
  result:=true;
  try
    if (StrToFloat(EdStVZ.Text)>360) or (StrToFloat(EdStVZ.Text)<0)
      then
      begin
        GandFflag:=false;
        MessageDlg('Координаты станций не должны выходить за пределы от 0 до 360 градусов', mtError, [mbOk], 0);
      end;

    if (RbGeo.Checked) then
      if (StrToFloat(EdStIsl.Text)>360) or (StrToFloat(EdStIsl.Text)<0)
        then
        begin
          GandFflag:=false;
          MessageDlg('Координаты станций не должны выходить за пределы от 0 до 360 градусов', mtError, [mbOk], 0);
        end;

    if (RbEl.Checked) then
      begin
      if MElev.Lines.Count=0 then
        begin
          GandFFlag:=false;
          MessageDlg('Не введено ниодног угла разноса', mtError, [mbOk], 0);
        end;
      for k:=0 to Melev.Lines.Count-1 do
          if (StrToFloat(MElev.Lines[k])>=180) or (StrToFloat(MElev.Lines[k])<=-180)
            then
            begin
              GandFflag:=false;
              MessageDlg('Угол разноса должен быть меньше 180 градусов', mtError, [mbOk], 0);
            end;
      end;

    for k:=0 to MGmax.Lines.Count-1 do
      if (StrToFloat(MGmax.Lines[k])>1000) or (StrToFloat(MGmax.Lines[k])<0)
        then
        begin
          GandFFlag:=false;
          MessageDlg('Gmax не должен выходить за пределы от 0 до 1000 дБ', mtError, [mbOk], 0);
        end;
    if MGMax.Lines.Count<=0 then
        begin
          GandFFlag:=false;
          MessageDlg('Не введено ниодног значения Gmax', mtError, [mbOk], 0);
        end;

    if (RadioGroupEathStation.ItemIndex=1) then
    begin
      if (StrToFloat(EdUnStPointLng.Text)<0) or (StrToFloat(EdUnStPointLng.Text)>360) or
          (StrToFloat(EdUnStPointLat.Text)>180) or (StrToFloat(EdUnStPointLat.Text)<-180)
          then
          begin
            GandFflag:=False;
            MessageDlg('Координаты станций не должны выходить за пределы от 0 до 360 градусов по долготе и от -180 до 180 по широте', mtError, [mbOk], 0);
          end;
    end;
  except
    on Exception do
      begin
        MessageDlg('Введены параметры неверного типа', mtError, [mbOk], 0);
        result:=false;
      end;
  end;
  if not (GandFflag) then
    begin
    result:=false;
//    MessageDlg('Введенные параметры выходят за пределы допустимых значений', mtError, [mbOk], 0);
    end;
end;

//----------------------------------------------------------------------
//----------------------------------------------------------------------

function TfOffaxis.AnglCalc(i: integer):double;
const
  Re=6348;//радиус земли
  Ro=42035;//радиус орбиты (Re+35687)
  GrToRad=180/pi;
var
  f, a1, a2: double;
  x_e_st, x1, x2, y_e_st, y1, y2, z_e_st, z1, z2: double; //координаты

begin
  if  RadioGroupEathStation.ItemIndex=0 then
    begin
      if not (RBGeo.Checked) then
               f:=ABS(StrToFloat(MElev.Lines[i-1]))//;
          else
                 if (ABS(StrToFloat(EdSTVZ.Text)-StrToFloat(EdStIsl.Text)))<(ABS((ABS(StrToFloat(EdSTVZ.Text)-StrToFloat(EdStIsl.Text))-360)))
                 then
                    f:=ABS(StrToFloat(EdSTVZ.Text)-StrToFloat(EdStIsl.Text))*1.1
                 else
                    f:=ABS(ABS(StrToFloat(EdSTVZ.Text)-StrToFloat(EdStIsl.Text))-360)*1.1;
       result:=f;
///Считаем угол места для второо спутника

       z_e_st:=Re*sin(0);
       x_e_st:=Re*cos(StrToFloat(EdStVZ.Text)/GrToRad)*cos(0);
       y_e_st:=Re*sin(StrToFloat(EdStVZ.Text)/GrToRad)*cos(0);

       z1:=Ro*sin(0);
       x1:=Ro*cos(StrToFloat(EdStVZ.Text)/GrToRad)*cos(0);
       y1:=Ro*sin(StrToFloat(EdStVZ.Text)/GrToRad)*cos(0);

       if (RbGeo.Checked) then
        begin
          z2:=Ro*sin(0);
          x2:=Ro*cos(StrToFloat(EdStIsl.Text)/GrToRad)*cos(0);
          y2:=Ro*sin(StrToFloat(EdStIsl.Text)/GrToRad)*cos(0);
        end
       else
        begin
          z2:=Ro*sin(0);
          if (StrToFloat(EdStVZ.Text)+StrToFloat(MElev.Lines[i-1]))<0 then
            begin
            x2:=Ro*cos((360+(StrToFloat(EdStVZ.Text)+StrToFloat(MElev.Lines[i-1])))/GrToRad)*cos(0);
            y2:=Ro*sin((360+(StrToFloat(EdStVZ.Text)+StrToFloat(MElev.Lines[i-1])))/GrToRad)*cos(0);
            end
          else
            if (StrToFloat(EdStVZ.Text)+StrToFloat(MElev.Lines[i-1]))>360 then
              begin
              x2:=Ro*cos(((StrToFloat(EdStVZ.Text)+StrToFloat(MElev.Lines[i-1]))-360)/GrToRad)*cos(0);
              y2:=Ro*sin(((StrToFloat(EdStVZ.Text)+StrToFloat(MElev.Lines[i-1]))-360)/GrToRad)*cos(0);
              end
            else
              begin
              x2:=Ro*cos((StrToFloat(EdStVZ.Text)+StrToFloat(MElev.Lines[i-1]))/GrToRad)*cos(0);
              y2:=Ro*sin((StrToFloat(EdStVZ.Text)+StrToFloat(MElev.Lines[i-1]))/GrToRad)*cos(0);
              end;
        end;
//       f:=arccos(((x1-x_e_st)*(x2-x_e_st)+(y1-y_e_st)*(y2-y_e_st)+(z1-z_e_st)*(z2-z_e_st))/(sqrt(sqr(x1-x_e_st)+sqr(y1-y_e_st)+sqr(z1-z_e_st))*sqrt(sqr(x2-x_e_st)+sqr(y2-y_e_st)+sqr(z2-z_e_st))))*GrToRad;
       //проверка угла места
      if (ABS(sin(((x1-x_e_st)*x_e_st+(y1-y_e_st)*y_e_st+(z1-z_e_st)*z_e_st)/(sqrt(sqr(x1-x_e_st)+sqr(y1-y_e_st)+sqr(z1-z_e_st))*sqrt(sqr(x_e_st)+sqr(y_e_st)+sqr(z_e_st))))-1))<power(10,5)
      then
      a1:=0
      else
      a1:=arccos(((x1-x_e_st)*x_e_st+(y1-y_e_st)*y_e_st+(z1-z_e_st)*z_e_st)/(sqrt(sqr(x1-x_e_st)+sqr(y1-y_e_st)+sqr(z1-z_e_st))*sqrt(sqr(x_e_st)+sqr(y_e_st)+sqr(z_e_st))))*GrToRad;
      a2:=arccos(((x2-x_e_st)*x_e_st+(y2-y_e_st)*y_e_st+(z2-z_e_st)*z_e_st)/(sqrt(sqr(x2-x_e_st)+sqr(y2-y_e_st)+sqr(z2-z_e_st))*sqrt(sqr(x_e_st)+sqr(y_e_st)+sqr(z_e_st))))*GrToRad;

    if (a1>90) or (a2>90) then
    begin
      result:=-1;
      MessageDlg('Угол места меньше 0 градусов a1='+CurrToStr(90-a1)+', a2='+CurrToStr(90-a2), mtError, [mbOk], 0);
    end;
//    else
    FResultForm.StringGrid1.Cells[i,FResultForm.StringGrid1.RowCount-1]:=' (a1='+CurrToStr(90-a1)+', a2='+CurrToStr(90-a2)+')';

    end //подспутниковая точка
    //Другая точка
    else
    begin

       z_e_st:=Re*sin(StrToFloat(EdUnStPointLat.Text)/GrToRad);
       x_e_st:=Re*cos(StrToFloat(EdUnStPointLng.Text)/GrToRad)*cos(StrToFloat(EdUnStPointLat.Text)/GrToRad);
       y_e_st:=Re*sin(StrToFloat(EdUnStPointLng.Text)/GrToRad)*cos(StrToFloat(EdUnStPointLat.Text)/GrToRad);

       z1:=Ro*sin(0);
       x1:=Ro*cos(StrToFloat(EdStVZ.Text)/GrToRad)*cos(0);
       y1:=Ro*sin(StrToFloat(EdStVZ.Text)/GrToRad)*cos(0);

       if (RbGeo.Checked) then
        begin
          z2:=Ro*sin(0);
          x2:=Ro*cos(StrToFloat(EdStIsl.Text)/GrToRad)*cos(0);
          y2:=Ro*sin(StrToFloat(EdStIsl.Text)/GrToRad)*cos(0);
        end
       else
        begin
          z2:=Ro*sin(0);
          if (StrToFloat(EdStVZ.Text)+StrToFloat(MElev.Lines[i-1]))<0 then
            begin
            x2:=Ro*cos((360+(StrToFloat(EdStVZ.Text)+StrToFloat(MElev.Lines[i-1])))/GrToRad)*cos(0);
            y2:=Ro*sin((360+(StrToFloat(EdStVZ.Text)+StrToFloat(MElev.Lines[i-1])))/GrToRad)*cos(0);
            end
          else
            if (StrToFloat(EdStVZ.Text)+StrToFloat(MElev.Lines[i-1]))>360 then
              begin
              x2:=Ro*cos(((StrToFloat(EdStVZ.Text)+StrToFloat(MElev.Lines[i-1]))-360)/GrToRad)*cos(0);
              y2:=Ro*sin(((StrToFloat(EdStVZ.Text)+StrToFloat(MElev.Lines[i-1]))-360)/GrToRad)*cos(0);
              end
            else
              begin
              x2:=Ro*cos((StrToFloat(EdStVZ.Text)+StrToFloat(MElev.Lines[i-1]))/GrToRad)*cos(0);
              y2:=Ro*sin((StrToFloat(EdStVZ.Text)+StrToFloat(MElev.Lines[i-1]))/GrToRad)*cos(0);
              end;
        end;
       f:=arccos(((x1-x_e_st)*(x2-x_e_st)+(y1-y_e_st)*(y2-y_e_st)+(z1-z_e_st)*(z2-z_e_st))/(sqrt(sqr(x1-x_e_st)+sqr(y1-y_e_st)+sqr(z1-z_e_st))*sqrt(sqr(x2-x_e_st)+sqr(y2-y_e_st)+sqr(z2-z_e_st))))*GrToRad;
       result:=f;
       //проверка угла места
      a1:=arccos(((x1-x_e_st)*x_e_st+(y1-y_e_st)*y_e_st+(z1-z_e_st)*z_e_st)/(sqrt(sqr(x1-x_e_st)+sqr(y1-y_e_st)+sqr(z1-z_e_st))*sqrt(sqr(x_e_st)+sqr(y_e_st)+sqr(z_e_st))))*GrToRad;
      a2:=arccos(((x2-x_e_st)*x_e_st+(y2-y_e_st)*y_e_st+(z2-z_e_st)*z_e_st)/(sqrt(sqr(x2-x_e_st)+sqr(y2-y_e_st)+sqr(z2-z_e_st))*sqrt(sqr(x_e_st)+sqr(y_e_st)+sqr(z_e_st))))*GrToRad;

    if (a1>90) or (a2>90) then
    begin
      result:=-1;
      MessageDlg('Угол места меньше 0 градусов a1='+CurrToStr(90-a1)+', a2='+CurrToStr(90-a2), mtError, [mbOk], 0);
    end;
//    else
    FResultForm.StringGrid1.Cells[i,FResultForm.StringGrid1.RowCount-1]:=' (a1='+CurrToStr(90-a1)+', a2='+CurrToStr(90-a2)+')';

    end;//другая точка

    if (f<0) or (f>180) then
      MessageDlg('Недопустимый угловой разнос', mtError, [mbOk], 0);
end;

//----------------------------------------------------------------------
//----------------------------------------------------------------------

procedure TfOffaxis.RBElClick(Sender: TObject);
begin //Change type of enter data
if RbEl.Checked then
  begin
    Melev.Enabled:=true;
    Melev.Color:=clWindow;
    EdStIsl.Enabled:=False;
    EdStIsl.Color:=cl3DLight;
//    EdStVZ.Enabled:=false;
//    EdStVZ.Color:=cl3DLight;
  end;
end;

//----------------------------------------------------------------------
//----------------------------------------------------------------------

procedure TfOffaxis.RBGeoClick(Sender: TObject);
begin //Change type of enter data
if RBGeo.Checked then
  begin
    Melev.Enabled:=false;
    Melev.Color:=cl3DLight;
    EdStIsl.Enabled:=true;
    EdStIsl.Color:=clWindow;
    EdStVZ.Enabled:=true;
    EdStVZ.Color:=clWindow;
  end;

end;

//----------------------------------------------------------------------
//----------------------------------------------------------------------

function TfOffaxis.Ap_7 (i, j : integer; f, Gmax : double):double;
var
  D2L, L2D, LogD2L, G1, fm, fr : double; //for Ap & REC

begin
          D2L:=power(10,(Gmax-7.7)/20);
          LogD2L:=log10(D2L);
          L2D:=1/D2L;
          if D2L<100 then
            begin
            G1:=-21+25*LogD2L;
            fr:=100*L2D;
            end
          else
            begin
            G1:=-1+15*LogD2L;
            fr:=15.85*power(D2L,-0.6);
            end;
          fm:=20*L2D*sqrt(Gmax-G1);
          if (f>0) and (f<fm) then
            result:=Gmax-2.5*power(10,-3)*power(D2L*f,2);
          if (f>=fm) and (f<fr) then
            result:=G1;
          if (f>=fr) and (f<36) then
            result:=29-25*log10(f);
          if (f>=36) and (f<180) then
            result:=-10;

//function FloatToStrF(Value: Extended; Format: TFloatFormat; Precision, Digits: Integer): string; overload; ffGeneral; ffExponent; ffFixed; ffNumber; ffCurrency
          FresultForm.StringGrid1.Cells[FResultForm.StringGrid1.ColCount-1,j]:='D/L='+FloatToStrF(D2L,ffExponent ,3,5)+'; 100*L/D='+FloatToStrF(100*L2D, ffExponent, 3, 5)+'; fm='+FloatToStrF(fm, ffExponent, 3, 5)+'; fr='+FloatToStrF(fr, ffExponent, 3, 5);
end;

//----------------------------------------------------------------------
//----------------------------------------------------------------------

function TfOffaxis.Ap_8 (i, j : integer; f, Gmax : double):double;
var
  D2L, L2D, LogD2L, G1, fm, fr : double; //for Ap & REC

begin
          D2L:=power(10,(Gmax-7.7)/20);
          L2D:=1/D2L;
          LogD2L:=log10(D2L);
          G1:=2+15*LogD2L;
          fm:=20*L2D*sqrt(Gmax-G1);
          if D2L>=100 then
            begin
              fr:=15.85*power(D2L,-0.6);
              if (f>0) and (f<fm) then
                result:=Gmax-2.5*power(10,-3)*power(D2L*f,2);
              if (f>=fm) and (f<fr) then
                result:=G1;
              if (f>=fr) and (f<48) then
                result:=32-25*log10(f);
              if (f>=48) and (f<180) then
                result:=-10;

            end//if
          else
            begin
              fr:=100*L2D;
              if (f>0) and (f<fm) then
                result:=Gmax-2.5*power(10,-3)*power(D2L*f,2);
              if (f>=fm) and (f<fr) then
                result:=G1;
              if (f>=fr) and (f<48) then
                result:=52-10*LogD2L-25*log10(f);
              if (f>=48) and (f<180) then
                result:=10-10*logD2L;

          end;//else
          FresultForm.StringGrid1.Cells[FResultForm.StringGrid1.ColCount-1,j]:='D/L='+FloatToStrF(D2L,ffExponent,3,5)+'; 100*L/D='+FloatToStrF(100*L2D,ffExponent,3,5)+'; fm='+FloatToStrF(fm,ffExponent,3,5)+'; fr='+FloatToStrF(fr,ffExponent,3,5);
end;

//----------------------------------------------------------------------
//----------------------------------------------------------------------

function TfOffaxis.REC_S465 (i, j : integer; f, Gmax : double):double;
var
  D2L, L2D, LogD2L, G1, fm, fr : double; //for Ap & REC

begin
      if DateOfCoord.ItemIndex=0 then
        begin
          D2L:=power(10,(Gmax-7.7)/20);
          L2D:=1/D2L;

          if D2L>=100 then
          begin
            fm:=Max(100*L2D,1);
            {if 100*L2D>1 then
              fm:=100*L2D
            else
              fm:=1; }
          end
          else
           fm:=Min(100*L2D,1);  //1..2.5
           {  if 100*L2D<1 then
              fm:=100*L2D
            else
              fm:=1;}

          if D2L<=100 then
            begin
//              if (f>=0) and (f<100*L2D) then
//                result:=Gmax-2.5*power(10,-3)*power(D2L*f,2);
              if (f>=100*L2D) and (f<48) then     //
                result:=52-10*log10(D2L)-25*log10(f);
              if (f>=48) and (f<=180) then
                result:=10-10*log10(D2L);
            end//if
          else
            begin
//              if (f>=0) and (f<fm) then
//                result:=Gmax-2.5*power(10,-3)*power(D2L*f,2);
              if (f>=fm) and (f<48) then
                result:=32-25*log10(f);
              if (f>=48) and (f<=180) then
                result:=-10;
            end;//else
        end //if DateOfCoord
      else // DateOfCoord
      begin
          D2L:=power(10,(Gmax-7.7)/20);
          L2D:=1/D2L;

          if D2L>=100 then
          begin
            fm:=Max(100*L2D,1);
            {if 100*L2D>1 then
              fm:=100*L2D
            else
              fm:=1; }
          end
          else
             fm:=Min(100*L2D,1);    //1..2.5
             {if 100*L2D<1 then
              fm:=100*L2D
            else
              fm:=1; }

//              if (f>=0) and (f<fm) then
//                result:=Gmax-2.5*power(10,-3)*power(D2L*f,2);
              if (f>=fm) and (f<48) then
                result:=32-25*log10(f);
              if (f>=48) and (f<=180) then
                result:=-10;
      end;//else DateOfCoord
          FresultForm.StringGrid1.Cells[FResultForm.StringGrid1.ColCount-1,j]:='D/L='+FloatToStrF(D2L,ffExponent,3,5)+'; 100*L/D='+FloatToStrF(100*L2D,ffExponent,3,5)+'; fm='+FloatToStrF(fm,ffExponent,3,5);
end;

//----------------------------------------------------------------------
//----------------------------------------------------------------------

function TfOffaxis.REC_S580 (i, j : integer; f, Gmax : double):double;
var
  D2L, L2D, LogD2L, G1, fm, fr : double; //for Ap & REC

begin
          D2L:=power(10,(Gmax-7.7)/20);
          L2D:=1/D2L;
          fm:=Max(100*L2D,1);
          {if 100*L2D>1 then
            fm:=100*L2D
          else
            fm:=1; }
          if (f>0) and (f<fm) then
            result:=Ap_7(i, j, f,Gmax);
            //result:=Gmax-2.5*power(10,-3)*power(D2L*f,2);
          if (f>=fm) and (f<=20) then
            result:=29-25*log10(f);
          if (f>20) and (f<=26.3001) then
            result:=-3.5;
          //if DateOfCoord.ItemIndex=0 then
          //begin
          if (f>26.3) and (f<=180) then
            result:=REC_S465(i, j, f,Gmax);
          {if (f>26.3) and (f<48) then
            if (D2L>100) then
              result:=32-25*log10(f)
            else
              result:=52-10*log10(D2L)-25*log10(f);
          if (f>=48) and (f<=180) then
            if (D2L>100) then
              result:=-10
            else
              result:=10-10*log10(D2L);
          end//DateOfCoord=0
          else//DateOfCoord=1
          begin
          if (f>26.3) and (f<48) then
              result:=32-25*log10(f);
          if (f>=48) and (f<=180) then
              result:=-10;
          end;//else DateOfCoord}
          FresultForm.StringGrid1.Cells[FResultForm.StringGrid1.ColCount-1,j]:='D/L='+FloatToStrF(D2L,ffExponent,3,5)+'; 100*L/D='+FloatToStrF(100*L2D,ffExponent,3,5)+'; fm='+FloatToStrF(fm,ffExponent,3,5);
end;

//----------------------------------------------------------------------
//----------------------------------------------------------------------

function TfOffaxis.f29_25logf (i, j : integer; f, Gmax : double):double;
var
  D2L, L2D, LogD2L, G1, fm, fr : double; //for Ap & REC

begin
/////fm if -10
          D2L:=power(10,(Gmax-7.7)/20);
          L2D:=1/D2L;
          fm:=Max(100*L2D,1);
          {if (100*(L2D))>1 then
            fm:=100*L2D
          else
            fm:=1; }
          if (f>=fm)and(f<48) then
            result:=29-25*log10(f);
          if (f>=48)and(f<=180) then
            result:=-10;
       FresultForm.StringGrid1.Cells[FResultForm.StringGrid1.ColCount-1,j]:='D/L='+FloatToStrF(D2L,ffExponent,3,5)+'; 100*L/D='+FloatToStrF(100*L2D,ffExponent,3,5)+'; fm='+FloatToStrF(fm,ffExponent,3,5);
end;

//----------------------------------------------------------------------
//----------------------------------------------------------------------

function TfOffaxis.f32_25logf (i, j : integer; f, Gmax : double):double;
var
  D2L, L2D, LogD2L, G1, fm, fr : double; //for Ap & REC

begin
//fm f -10
          D2L:=power(10,(Gmax-7.7)/20);
          L2D:=1/D2L;
          fm:=Max(100*L2D,1);
          {if (100*(L2D))>1 then
            fm:=100*L2D
          else
            fm:=1; }
          if (f>=fm)and(f<48) then
            result:=32-25*log10(f);
          if (f>=48)and(f<=180) then
            result:=-10;
          FresultForm.StringGrid1.Cells[FResultForm.StringGrid1.ColCount-1,j]:='D/L='+FloatToStrF(D2L,ffExponent,3,5)+'; 100*L/D='+FloatToStrF(100*L2D,ffExponent,3,5)+'; fm='+FloatToStrF(fm,ffExponent,3,5);
end;

//----------------------------------------------------------------------
//----------------------------------------------------------------------

function TfOffaxis.REC_S731 (i, j : integer; f, Gmax : double):double;
var
  D2L, L2D, LogD2L, G1, fm, fr : double; //for Ap & REC

begin
          D2L:=power(10,(Gmax-7.7)/20);
          L2D:=1/D2L;
          fr:=Max(100*L2D,1);
          {if (100*L2D>1) then
            fr:=100*L2D
          else
            fr:=1; }
//          if (f>=0) and (f<fr) then
//            result:=Gmax-2.5*power(10,-3)*power(D2L*f,2);
          if (f>=fr) and (f<=7) then
            result:=23-20*log10(f);
          if (f>7) and (f<=26.30001) then
            result:=20.2-16.7*log10(f);
          if (f>26.30001) and (f<=48) then
            result:=32-25*log10(f);
          if (f>48) and (f<=180) then
            result:=-10;
          FresultForm.StringGrid1.Cells[FResultForm.StringGrid1.ColCount-1,j]:='D/L='+FloatToStrF(D2L,ffExponent,3,5)+'; 100*L/D='+FloatToStrF(100*L2D,ffExponent,3,5)+'; fr='+FloatToStrF(fr,ffExponent,3,5);
end;

//----------------------------------------------------------------------
//----------------------------------------------------------------------

function TfOffaxis.REC_BO1213co (i, j : integer; f, Gmax : double):double;
var
  D2L, L2D, LogD2L, G1, fm, fr : double; //for Ap & REC

begin
          D2L:=power(10,(Gmax-7.7)/20);   //sqrt(power(10,gmax/10)/0.65)/pi;
          L2D:=1/D2L;
          fr:=95*L2D;
          G1:=29-25*log10(fr);
          fm:=L2D*sqrt(ABS(Gmax-G1)/0.0025);
          if (f>=0) and (f<fm) then
            result:=Gmax-2.5*power(10,-3)*power(D2L*f,2);
          if (f>=fm) and (f<fr) then
            result:=G1;
          if (f>=fr) and (f<power(10, 34/25)) then
            result:=29-25*log10(f);
          if (f>=power(10, 34/25)) and (f<70) then
            result:=-5;
          if (f>=70) and (f<180) then
            result:=0;
          FresultForm.StringGrid1.Cells[FResultForm.StringGrid1.ColCount-1,j]:='D/L='+FloatToStrF(D2L,ffExponent,3,5)+'; 100*L/D='+FloatToStrF(100*L2D,ffExponent,3,5)+'; fm='+FloatToStrF(fm,ffExponent,3,5)+'; fr='+FloatToStrF(fr,ffExponent,3,5);
end;

//----------------------------------------------------------------------
//----------------------------------------------------------------------

function TfOffaxis.REC_BO1213cross (i, j : integer; f, Gmax : double):double;
var
  D2L, L2D, LogD2L, G1, fm, fr : double; //for Ap & REC

begin
          D2L:=power(10,(Gmax-7.7)/20);         //D2L:=sqrt(power(10,gmax/10)/0.65)/pi;
          L2D:=1/D2L;
          fm:=2*L2D*sqrt(3/0.0025); //f0
          fr:=(fm/2)*sqrt(10.1875);         //f1
          G1:=21-25*log10(fr)-(Gmax-17);       //C
          if (f>=0) and (f<(0.25*fm)) then
            result:=Gmax-25;
          if (f>=(0.25*fm)) and (f<(0.44*fm)) then
            result:=Gmax-25+8*((f-0.25*fm)/(0.19*fm));
          if (f>=(0.44*fm)) and (f<fm) then
            result:=Gmax-17;
          if (f>=fm) and (f<fr) then
            result:=Gmax-17+G1*ABS((f-fm)/(fr-fm));
          if (f>=fr) and (f<power(10,26/25)) then
            result:=21-25*log10(f);
          if (f>=power(10,26/25)) and (f<70) then
            result:=-5;
          if (f>=70) and (f<180) then
            result:=0;
          FresultForm.StringGrid1.Cells[FResultForm.StringGrid1.ColCount-1,j]:='D/L='+FloatToStrF(D2L,ffExponent,3,5)+'; 100*L/D='+FloatToStrF(100*L2D,ffExponent,3,5)+'; f0='+FloatToStrF(fm,ffExponent,3,5)+'; f1='+FloatToStrF(fr,ffExponent,3,5);
end;

//----------------------------------------------------------------------
//----------------------------------------------------------------------

function TfOffaxis.REC_VSAT(i, j : integer; f, Gmax : double):double;
const
n : double = 0.65;
var
  D2L, L2D, logf, G1, f03, f20, fsxp : double; //for Ap & REC
begin
  logf:=log10(f);
  D2L:=sqrt(power(10,Gmax/10)/(n*pi*pi));
  L2D:=1/D2L;
  f03:=10.95*L2D;
  f20:=89.44*L2D;
  fsxp:=101*power(D2L,-0.99);
  if (f>0) and (f<=f03) then
    begin
      result:=Gmax-25;
    end;
  if (f>f03) and (f<=f20) then
    begin
      result:=Gmax-25;
    end;
  if (f>f20) and (f<=fsxp) then
    begin
      result:=Gmax-0.0025*power(D2L*f,2);
    end;
  if (f>fsxp) and (f<=7) then
    begin
      result:=23-20*logf;
    end;
  if (f>7) and (f<=26.3) then
    begin
      result:=20.2-16.7*logf;
    end;
  if (f>26.3) and (f<=48) then
    begin
      result:=32-25*logf;
    end;
  if (f>48) and (f<=180) then
    begin
      result:=-10;
    end;
  FresultForm.StringGrid1.Cells[FResultForm.StringGrid1.ColCount-1,j]:='D/L='+FloatToStrF(D2L,ffExponent,3,5)+'; 100*L/D='+FloatToStrF(100*L2D,ffExponent,3,5)+'; f0.3='+FloatToStrF(f03,ffExponent,3,5)+'; f20='+FloatToStrF(f20,ffExponent,3,5)+'; fsxp='+FloatToStrF(fsxp,ffExponent,3,5);
end;

//----------------------------------------------------------------------
//----------------------------------------------------------------------

procedure TfOffaxis.Button1Click(Sender: TObject);
label cancel;

var
  ColElev, ColGmax: integer;
  f, Gmax, D2L, L2D, LogD2L, G1, fm, fr, Gf : double; //for Ap & REC
  i, j : integer;
  //другая точка

//  Re, Ro: integer //радиусы земли и орбиты

begin

if not FieldsCheck() then
  goto cancel;

//Calc cols&rows
ColGmax:=MGmax.Lines.Count+1;
//if RadioGroupEathStation.ItemIndex=1 then
  FResultForm.StringGrid1.RowCount:=ColGmax+1;
//else
//  FResultForm.StringGrid1.RowCount:=ColGmax;
for i:=1 to ColGmax-1 do
  begin
    FResultForm.StringGrid1.Cells[0,i]:=MGmax.Lines[i-1];
  end;
if not (RbGeo.Checked) then
  begin
    ColElev:=MElev.Lines.Count+1;
    FResultForm.StringGrid1.ColCount:=ColElev+1;
    for i:=1 to ColGmax-1 do
      begin
        FResultForm.StringGrid1.Cells[i,0]:=MElev.Lines[i-1];
      end;
  end
  else
    begin
      FResultForm.StringGrid1.ColCount:=2+1;
//      FResultForm.StringGrid1.Cells[1,0]:=CurrToStr(ABS(StrToFloat(EdSTVZ.Text)-StrToFloat(EdStIsl.Text)));
      ColElev:=2;
    end;
//Calculation
case CbDNA.ItemIndex of
  //Ap.7
  0: begin
     for i:=1 to ColElev-1 do
      begin
      f:=AnglCalc(i);
      FResultForm.StringGrid1.Cells[i,0]:=CurrToStr(f);
      for j:= 1 to ColGmax-1 do
        begin
          Gmax:=StrToFloat(MGMax.Lines[j-1]);
          FResultForm.StringGrid1.Cells[0,j]:=CurrToStr(Gmax);
//////////////

        D2L:=power(10,(Gmax-7.7)/20);

        if (f<=0) or (f>=180) or (D2L<35) then
            begin
            if (D2L<35) then
            MessageDlg('D/L выходит за пределы допустимых значений (D/L>=35)  ['+CurrToStr(D2L)+']', mtError, [mbOk], 0);
            FResultForm.StringGrid1.Cells[i,j]:='N/A';
            end
        else
          begin
          Gf:=Ap_7 (i, j, f, Gmax);
          FResultForm.StringGrid1.Cells[i,j]:=CurrToStr(Gf);
          end;

        end;//for j
      end;//for i
    end;//0
  //Ap.8
  1: begin
     for i:=1 to ColElev-1 do
      begin
      f:=AnglCalc(i);
      FResultForm.StringGrid1.Cells[i,0]:=CurrToStr(f);
      for j:=1 to ColGmax-1 do
        begin
          Gmax:=StrToFloat(MGMax.Lines[j-1]);
          FResultForm.StringGrid1.Cells[0,j]:=CurrToStr(Gmax);
///////////////

          if (f<=0) or (f>=180) then
            begin
            FResultForm.StringGrid1.Cells[i,j]:='N/A';
            end
              else
              begin
                Gf:=Ap_8 (i, j, f, Gmax);
                FResultForm.StringGrid1.Cells[i,j]:=CurrToStr(Gf);
              end;

        end;//j
      end;//i
    end;//1
  //Rec. S.465-5
  2:begin
    for i:=1 to ColElev-1 do
      begin
      f:=AnglCalc(i);
      FResultForm.StringGrid1.Cells[i,0]:=CurrToStr(f);
      for j:=1 to ColGmax-1 do
        begin
          Gmax:=StrToFloat(MGMax.Lines[j-1]);
          FResultForm.StringGrid1.Cells[0,j]:=CurrToStr(Gmax);
//////////////


          D2L:=power(10,(Gmax-7.7)/20);
          L2D:=1/D2L;
          if D2L>=100 then
          begin
            if 100*L2D>1 then
              fm:=100*L2D
            else
              fm:=1;
          end
          else
             if 100*L2D<1 then
              fm:=100*L2D
            else
              fm:=1;

          if (f<=0) or (f>=180) or( ((DateOfCoord.ItemIndex=0)and(((f<100*L2D)and(D2L<=100))or((f<fm)and (D2L>100)))) or ((DateOfCoord.ItemIndex=1)and(f<fm)) ) then
            begin
            if ( ((DateOfCoord.ItemIndex=0)and(((f<100*L2D)and(D2L<=100))or((f<fm)and (D2L>100)))) or ((DateOfCoord.ItemIndex=1)and(f<fm)) ) then
            MessageDlg('Угол разноса f='+CurrToStr(f)+' не поддерживается данной рекомендацией', mtError, [mbOk], 0);
            FResultForm.StringGrid1.Cells[i,j]:='N/A';
            end
          else
          begin
            Gf:=REC_S465 (i, j, f, Gmax);
            FResultForm.StringGrid1.Cells[i,j]:=CurrToStr(Gf);
          end;
        end;//j
    end;//i
  end;//2
  //Rec. S.580-6
  3:begin
      for i:=1 to ColElev-1 do
      begin
      f:=AnglCalc(i);
      FResultForm.StringGrid1.Cells[i,0]:=CurrToStr(f);
      for j:=1 to ColGmax-1 do
        begin
          Gmax:=StrToFloat(MGMax.Lines[j-1]);
          FResultForm.StringGrid1.Cells[0,j]:=CurrToStr(Gmax);
////////////////

          if (f<=0) or (f>=180) then
            begin
            FResultForm.StringGrid1.Cells[i,j]:='N/A';
            end
          else
          begin
            Gf:=REC_S580 (i, j, f, Gmax);
            FResultForm.StringGrid1.Cells[i,j]:=CurrToStr(Gf);
          end;

        end;//j
    end;//i
  end;//3
  //29-25*Lg(f)
  4: begin
       for i:=1 to ColElev-1 do
      begin
      f:=AnglCalc(i);
      FResultForm.StringGrid1.Cells[i,0]:=CurrToStr(f);
      for j:=1 to ColGmax-1 do
        begin
          Gmax:=StrToFloat(MGMax.Lines[j-1]);
          FResultForm.StringGrid1.Cells[0,j]:=CurrToStr(Gmax);
///////////////

          D2L:=power(10,(Gmax-7.7)/20);
          L2D:=1/D2L;
          if (100*(L2D))>1 then
            fm:=100*L2D
          else
            fm:=1;

          if (f<=0) or (f>=180) or (f<fm) then
            begin
            if  (f<fm)  then
            MessageDlg('Угол разноса f='+CurrToStr(f)+' не поддерживается данной рекомендацией', mtError, [mbOk], 0);
            FResultForm.StringGrid1.Cells[i,j]:='N/A';
            end
          else
          begin

            Gf:=f29_25logf (i, j, f, Gmax);
            FResultForm.StringGrid1.Cells[i,j]:=CurrToStr(Gf);
          end;
        end;//j
    end;//i
  end;//4
  //32-25*Lg(f)
  5: begin
        for i:=1 to ColElev-1 do
      begin
      f:=AnglCalc(i);
      FResultForm.StringGrid1.Cells[i,0]:=CurrToStr(f);
      for j:=1 to ColGmax-1 do
        begin
          Gmax:=StrToFloat(MGMax.Lines[j-1]);
          FResultForm.StringGrid1.Cells[0,j]:=CurrToStr(Gmax);
//////////////////////

          D2L:=power(10,(Gmax-7.7)/20);
          L2D:=1/D2L;
          if (100*(L2D))>1 then
            fm:=100*L2D
          else
            fm:=1;

          if (f<=0) or (f>=180) or (f<fm) then
            begin
            if (f<fm) then
            MessageDlg('Угол разноса f='+CurrToStr(f)+' не поддерживается данной рекомендацией', mtError, [mbOk], 0);
            FResultForm.StringGrid1.Cells[i,j]:='N/A';
            end
          else
          begin
            Gf:=f32_25logf (i, j, f, Gmax);
            FResultForm.StringGrid1.Cells[i,j]:=CurrToStr(Gf);
          end;
        end;//j
    end;//i
  end;//5
  //Rec. S.731-1
  6:begin
      for i:=1 to ColElev-1 do
      begin
      f:=AnglCalc(i);
      FResultForm.StringGrid1.Cells[i,0]:=CurrToStr(f);
      for j:=1 to ColGmax-1 do
        begin
          Gmax:=StrToFloat(MGMax.Lines[j-1]);
          FResultForm.StringGrid1.Cells[0,j]:=CurrToStr(Gmax);
/////////////////

          D2L:=power(10,(Gmax-7.7)/20);
          L2D:=1/D2L;
          if (100*(L2D))>1 then
            fr:=100*L2D
          else
            fr:=1;

          if (f<=0) or (f>=180) or (f<fr) then
            begin
            if (f<fr) then
            MessageDlg('Угол разноса f='+CurrToStr(f)+' не поддерживается данной рекомендацией', mtError, [mbOk], 0);
            FResultForm.StringGrid1.Cells[i,j]:='N/A';
            end
          else
          begin
            Gf:=REC_S731 (i, j, f, Gmax);
            FResultForm.StringGrid1.Cells[i,j]:=CurrToStr(Gf);
          end;

        end;//j
    end//i
  end;//6
  //Rec BO.1213
  7:begin
      if TypeOfPolar.ItemIndex=0 then
      for i:=1 to ColElev-1 do
      begin
      f:=AnglCalc(i);
      FResultForm.StringGrid1.Cells[i,0]:=CurrToStr(f);
      for j:=1 to ColGmax-1 do
        begin
          Gmax:=StrToFloat(MGMax.Lines[j-1]);
          FResultForm.StringGrid1.Cells[0,j]:=CurrToStr(Gmax);
////////////////////

          D2L:=sqrt(power(10,gmax/10)/0.65)/pi;

          if (f<=0) or (f>=180) or (D2L<11) then
            begin
            if (D2L<11) then
            MessageDlg('D/L выходит за пределы допустимых значений (D/L>=35)  ['+CurrToStr(D2L)+']', mtError, [mbOk], 0);
            FResultForm.StringGrid1.Cells[i,j]:='N/A';
            end
          else
          begin
            Gf:=REC_BO1213co (i, j, f, Gmax);
            FResultForm.StringGrid1.Cells[i,j]:=CurrToStr(Gf);
          end;

        end;//j
    end//i
  else//if Cross-Polar
  for i:=1 to ColElev-1 do
      begin
      f:=AnglCalc(i);
      FResultForm.StringGrid1.Cells[i,0]:=CurrToStr(f);
      for j:=1 to ColGmax-1 do
        begin
          Gmax:=StrToFloat(MGMax.Lines[j-1]);
          FResultForm.StringGrid1.Cells[0,j]:=CurrToStr(Gmax);
//////////////////////

          D2L:=sqrt(power(10,gmax/10)/0.65)/pi;

          if (f<=0) or (f>=180) or (D2L<11) then
            begin
            if (D2L<11) then
            MessageDlg('D/L выходит за пределы допустимых значений (D/L>=35)  ['+CurrToStr(D2L)+']', mtError, [mbOk], 0);
            FResultForm.StringGrid1.Cells[i,j]:='N/A';
            end
          else
          begin
            Gf:=REC_BO1213cross (i, j, f, Gmax);
            FResultForm.StringGrid1.Cells[i,j]:=CurrToStr(Gf);
          end;

        end;//j
    end//i
  end;//7
  //REC. VSAT (S.1844)
  8:begin
    for i:=1 to ColElev-1 do
      begin
      f:=AnglCalc(i);
      FResultForm.StringGrid1.Cells[i,0]:=CurrToStr(f);
      for j:=1 to ColGmax-1 do
        begin
          Gmax:=StrToFloat(MGMax.Lines[j-1]);
          FResultForm.StringGrid1.Cells[0,j]:=CurrToStr(Gmax);
/////////////////

          D2L:=sqrt(power(10,Gmax/10)/(0.65*pi*pi));;
          if (f<=0) or (f>=180) then
            begin
            if (D2L<15) or (D2L>100) then
            MessageDlg('Отношение D/L='+CurrToStr(D2L)+' не поддерживается данной рекомендацией', mtError, [mbOk], 0);
            FResultForm.StringGrid1.Cells[i,j]:='N/A';
            end
          else
          begin
            Gf:=REC_VSAT (i, j, f, Gmax);
            FResultForm.StringGrid1.Cells[i,j]:=CurrToStr(Gf);
          end;
        end;//j
    end//i
  end;//8
else
  begin
  MessageDlg('Unknown Error!!!', mtError, [mbOk], 0);
  //showmessage('Unknown Error!!!');
  goto cancel;
  end;
end;
FResultForm.StringGrid1.Cells[0,0]:='Gmax\Angl';
//if  RadioGroupEathStation.ItemIndex=1 then
  FResultForm.StringGrid1.Cells[0,FResultForm.StringGrid1.RowCount-1]:='Углы места';
FResultForm.ShowModal;
cancel:
end;

//----------------------------------------------------------------------
//----------------------------------------------------------------------

procedure TfOffaxis.RadioGroupEathStationClick(Sender: TObject);
begin
 if  RadioGroupEathStation.ItemIndex=1 then
   begin
     EdUnStPointLng.Visible := true;
     EdUnStPointLat.Visible := true;
     LbLat.Visible:=true;
     LbLong.Visible:=true;
   end
 else
   begin
     EdUnStPointLng.Visible := false;
     EdUnStPointLat.Visible := false;
     LbLat.Visible:=false;
     LbLong.Visible:=False;
   end;
end;

//----------------------------------------------------------------------
//----------------------------------------------------------------------

procedure TfOffaxis.FormCreate(Sender: TObject);
var
  TekDir: string;
begin
//  Tekdir:=ExtractFilePath(Paramstr(0));
//  Application.HelpFile:=TekDir+'VneOsEmm.hlp';
//  Application.HelpSystem.ShowContextHelp(1,TekDir+'Help\VneOsEmm.hlp');

end;




procedure TfOffaxis.CbDNAChange(Sender: TObject);
begin
if (cbDNA.ItemIndex=7) then
   TypeOfPolar.Visible:=true
else
  TypeOfPolar.Visible:=false;

if (cbDNA.ItemIndex=2)or (cbDNA.ItemIndex=3) then
   DateOfCoord.Visible:=true
else
  DateOfCoord.Visible:=false;

end;

procedure TfOffaxis.HlpClick(Sender: TObject);
begin
    Application.HelpFile:=ExtractFilePath(Application.ExeName)+SHelpFile;
    Application.HelpJump('');
end;

procedure TfOffaxis.Exit1Click(Sender: TObject);
begin
Application.Terminate;
end;

end.
