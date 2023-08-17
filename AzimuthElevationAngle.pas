unit AzimuthElevationAngle;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ToolWin, ComCtrls, StdCtrls, Buttons, TeEngine, Series,
  ExtCtrls, TeeProcs, Chart, ComObj;

type

  TfAzimuthElevationAngle = class(TForm)
    BitBtn3: TBitBtn;
    GroupBox3: TGroupBox;
    pc: TPageControl;
    tsDegreesOnly: TTabSheet;
    Label34: TLabel;
    Label45: TLabel;
    Label50: TLabel;
    Label51: TLabel;
    Label55: TLabel;
    Label75: TLabel;
    Label78: TLabel;
    Label79: TLabel;
    Label81: TLabel;
    Label93: TLabel;
    Label95: TLabel;
    etStnLat: TEdit;
    UpDown20: TUpDown;
    etStnLong: TEdit;
    UpDown28: TUpDown;
    etStnHeightDegreesOnly: TEdit;
    UpDown30: TUpDown;
    etSatLat: TEdit;
    UpDown32: TUpDown;
    etSatLong: TEdit;
    udSatLong: TUpDown;
    etSatHeightDegreesOnly: TEdit;
    UpDown48: TUpDown;
    etElevation: TEdit;
    udElevation: TUpDown;
    etAzimuth: TEdit;
    udAzimuth: TUpDown;
    rbElevationDegreesOnly: TRadioButton;
    rbAzimuthDegreesOnly: TRadioButton;
    rbSatLongDegreesOnly: TRadioButton;
    tsDegreesMinutes: TTabSheet;
    Label56: TLabel;
    Label59: TLabel;
    Label60: TLabel;
    Label61: TLabel;
    Label62: TLabel;
    Label63: TLabel;
    Label67: TLabel;
    Label68: TLabel;
    Label69: TLabel;
    Label86: TLabel;
    Label87: TLabel;
    Label88: TLabel;
    Label57: TLabel;
    Label58: TLabel;
    Label80: TLabel;
    Label82: TLabel;
    Label83: TLabel;
    Label84: TLabel;
    Label85: TLabel;
    Label96: TLabel;
    Label97: TLabel;
    Label98: TLabel;
    Label99: TLabel;
    etStnLatDegrees: TEdit;
    UpDown34: TUpDown;
    etStnLatMinutes: TEdit;
    UpDown35: TUpDown;
    etStnLatSeconds: TEdit;
    UpDown36: TUpDown;
    etStnLongDegrees: TEdit;
    UpDown37: TUpDown;
    etStnLongMinutes: TEdit;
    UpDown38: TUpDown;
    etStnLongSeconds: TEdit;
    UpDown39: TUpDown;
    etSatLatDegrees: TEdit;
    UpDown43: TUpDown;
    etSatLatMinutes: TEdit;
    UpDown44: TUpDown;
    etSatLatSeconds: TEdit;
    UpDown45: TUpDown;
    etSatLongDegrees: TEdit;
    udSatLongDegrees: TUpDown;
    etSatLongMinutes: TEdit;
    udSatLongMinutes: TUpDown;
    etSatLongSeconds: TEdit;
    udSatLongSeconds: TUpDown;
    rbElevationDegreesMinutes: TRadioButton;
    rbAzimuthDegreesMinutes: TRadioButton;
    rbSatLongDegreesMinutes: TRadioButton;
    etElevationDegrees: TEdit;
    udElevationDegrees: TUpDown;
    etElevationMinutes: TEdit;
    udElevationMinutes: TUpDown;
    etElevationSeconds: TEdit;
    udElevationSeconds: TUpDown;
    etAzimuthDegrees: TEdit;
    udAzimuthDegrees: TUpDown;
    etAzimuthMinutes: TEdit;
    udAzimuthMinutes: TUpDown;
    etAzimuthSeconds: TEdit;
    udAzimuthSeconds: TUpDown;
    btnCalculate: TBitBtn;
    Memo: TMemo;
    Label1: TLabel;
    Label2: TLabel;
    etStnHeightDegreesMinutes: TEdit;
    UpDown1: TUpDown;
    Label4: TLabel;
    etSatHeightDegreesMinutes: TEdit;
    UpDown3: TUpDown;
    Label6: TLabel;
    procedure btnCalculateClick(Sender: TObject);
    procedure rbSatLongDegreesOnlyClick(Sender: TObject);
    procedure rbElevationDegreesOnlyClick(Sender: TObject);
    procedure rbAzimuthDegreesOnlyClick(Sender: TObject);
    procedure rbElevationDegreesMinutesClick(Sender: TObject);
    procedure rbAzimuthDegreesMinutesClick(Sender: TObject);
    procedure rbSatLongDegreesMinutesClick(Sender: TObject);
    procedure tsDegreesOnlyShow(Sender: TObject);
    procedure tsDegreesMinutesShow(Sender: TObject);
  private
    { Private declarations }
  public
    function CalcAzimuth(stn_Lat,stn_Long,sat_Lat,sat_Long : double) : double;
    function CalcElevation(stn_Lat,stn_Long,stn_H,sat_Lat,sat_Long,sat_H : double) : double;
    function ConvertToExtDegreesString (Degrees : double) : string;
    { Public declarations }
  end;

var
  fAzimuthElevationAngle: TfAzimuthElevationAngle;

implementation

uses Constants,Math;

{$R *.dfm}
function DMod (D1,D2 : double) : double;
begin
    Result:=D1-Trunc(D1/D2)*D2;
end;

Function TfAzimuthElevationAngle.CalcAzimuth(stn_Lat,stn_Long,sat_Lat,sat_Long : double) : double;
Var
    Azimuth : double;
begin
    if stn_Lat>0 then
        if (stn_Lat-sat_Lat<0)then
            if (abs(stn_long-sat_Long)<90) then
                Azimuth:=DMod(360+arctan(tan((stn_Long-sat_Long)*pi/180)/sin((stn_Lat-sat_Lat)*pi/180))*180/pi,360)
            else
                Azimuth:=DMod(360+arctan(tan((-180-stn_Long+sat_Long)*pi/180)/sin((stn_Lat-sat_Lat)*pi/180))*180/pi,360)
        else
            if (stn_Lat-sat_Lat)>0 then
                if (abs(stn_long-sat_Long)<90) then
                    Azimuth:=180+arctan(tan((stn_Long-sat_Long)*pi/180)/sin((stn_Lat-sat_Lat)*pi/180))*180/pi
                else
                    Azimuth:=DMod(360+arctan(tan((180+stn_Long-sat_Long)*pi/180)/sin((stn_Lat-sat_Lat)*pi/180))*180/pi,360)
            else
                if stn_Long-sat_Long>0 then
                    Azimuth:=270
                else
                    if stn_Long-sat_Long<0 then
                        Azimuth:=90
                    else
                        Azimuth:=-1
    else
        if stn_Lat<0 then
            if (stn_Lat-sat_Lat)<0 then
                if (abs(stn_long-sat_Long)<90) then
                    Azimuth:=180+arctan(tan((stn_Long-sat_Long)*pi/180)/sin((stn_Lat-sat_Lat)*pi/180))*180/pi
                else
                    Azimuth:=arctan(tan((180+stn_Long-sat_Long)*pi/180)/sin((stn_Lat-sat_Lat)*pi/180))*180/pi
            else
                if (stn_Lat-sat_Lat)>0 then
                    if (abs(stn_long-sat_Long)<90) then
                        Azimuth:=DMod(360+arctan(tan((stn_Long-sat_Long)*pi/180)/sin((stn_Lat-sat_Lat)*pi/180))*180/pi,360)
                    else
                        Azimuth:=DMod(360+arctan(tan((-180-stn_Long+sat_Long)*pi/180)/sin((stn_Lat-sat_Lat)*pi/180))*180/pi,360)
                else
                    if stn_Long-sat_Long>0 then
                        Azimuth:=90
                    else
                        if stn_Long-sat_Long<0 then
                            Azimuth:=270
                        else
                            Azimuth:=-1
        else
            Azimuth:=-1;
    Result:=Azimuth;
end;

function TfAzimuthElevationAngle.CalcElevation(stn_Lat,stn_Long,stn_H,sat_Lat,sat_Long,sat_H : double) : double;
begin
    Result:=(arccos(((Re+stn_H)-(Re+sat_H)*cos((stn_Lat-sat_Lat)*pi/180)*cos((stn_Long-sat_Long)*pi/180))/
                    (sqrt(sqr(Re+sat_H)+sqr(Re+stn_H)-2*(Re+stn_H)*(Re+sat_H)*cos((stn_Lat-sat_Lat)*pi/180)*cos((stn_Long-sat_Long)*pi/180))))-pi/2)*180/pi;
end;

function TfAzimuthElevationAngle.ConvertToExtDegreesString (Degrees : double) : string;
begin
    Result:=FloatToStr(Trunc(Degrees))+'.'+FloatToStr(Abs(Trunc((Degrees-Trunc(Degrees))*60)))+chr(39)+FloatToStr(Abs(Trunc(((Degrees-Trunc(Degrees))*60-Trunc((Degrees-Trunc(Degrees))*60))*60)))+'"';
end;

procedure TfAzimuthElevationAngle.btnCalculateClick(Sender: TObject);
Var
    stn_Lat,stn_Long,stn_H : double;
    sat_Lat,sat_Long,sat_H : double;
    D,EAng,Azimuth : double;
begin
    if  pc.ActivePage=tsDegreesOnly then
      begin
        stn_Lat:=StrToFloat(etStnLat.Text);
        stn_Long:=StrToFloat(etStnLong.Text);
        stn_H:=StrToFloat(etStnHeightDegreesOnly.Text);
        sat_Lat:=StrToFloat(etSatLat.Text);
        sat_H:=StrToFloat(etSatHeightDegreesOnly.Text);
        sat_Long:=StrToFloat(etSatLong.Text);
        EAng:=StrToFloat(etElevation.Text);
        Azimuth:=StrToFloat(etAzimuth.Text);
      end
    else
      begin
        stn_Lat:=StrToFloat(etStnLatDegrees.Text)+StrToFloat(etStnLatMinutes.Text)/60+StrToFloat(etStnLatSeconds.Text)/3600;
        stn_Long:=StrToFloat(etStnLongDegrees.Text)+StrToFloat(etStnLongMinutes.Text)/60+StrToFloat(etStnLongSeconds.Text)/3600;
        stn_H:=StrToFloat(etStnHeightDegreesMinutes.Text);
        sat_Lat:=StrToFloat(etSatLatDegrees.Text)+StrToFloat(etSatLatMinutes.Text)/60+StrToFloat(etSatLatSeconds.Text)/3600;
        sat_H:=StrToFloat(etSatHeightDegreesMinutes.Text);
        sat_Long:=StrToFloat(etSatLongDegrees.Text)+StrToFloat(etSatLongMinutes.Text)/60+StrToFloat(etSatLongSeconds.Text)/3600;
        EAng:=StrToFloat(etElevationDegrees.Text)+StrToFloat(etElevationMinutes.Text)/60+StrToFloat(etElevationSeconds.Text)/3600;
        Azimuth:=StrToFloat(etAzimuthDegrees.Text)+StrToFloat(etAzimuthMinutes.Text)/60+StrToFloat(etAzimuthSeconds.Text)/3600;
      end;
    Memo.Lines.Clear;
    if rbSatLongDegreesOnly.Checked then
      begin
        try
            EAng:=CalcElevation(stn_Lat,stn_Long,stn_H,sat_Lat,sat_Long,sat_H);
            if pc.ActivePage=tsDegreesOnly then
                Memo.Lines.Add(SAzimuthElevationElevation+' '+FloatToStr(RoundTo(EAng,-4))+' '+SDegrees)
            else
                Memo.Lines.Add(SAzimuthElevationElevation+' '+ConvertToExtDegreesString(EAng));
        except
            Memo.Lines.Add(SAzimuthElevationElevation+' '+SAzimuthElevationUnknown);
        end;

        Azimuth:=CalcAzimuth(stn_Lat,stn_Long,sat_Lat,sat_Long);
        if Azimuth<>-1 then
            if pc.ActivePage=tsDegreesOnly then
                Memo.Lines.Add(SAzimuthElevationAzimuth+' '+FloatToStr(RoundTo(Azimuth,-4))+' '+SDegrees)
            else
                Memo.Lines.Add(SAzimuthElevationAzimuth+' '+ConvertToExtDegreesString(Azimuth))
        else
            Memo.Lines.Add(SAzimuthElevationAzimuth+' '+SAzimuthElevationUnknown)
      end
    else
        if rbElevationDegreesOnly.Checked then
          begin
            try
                D:=(Re+stn_H)*cos(EAng*pi/180+pi/2)+sqrt(sqr((Re+stn_H)*cos(EAng*pi/180+pi/2))+sqr(Re+sat_H)-sqr(Re+stn_H));
                sat_Long:=stn_Long+arccos((sqr(Re+sat_H)+sqr(Re+stn_H)-sqr(D))/(2*(Re+stn_H)*(Re+sat_H)*cos((stn_Lat-sat_Lat)*pi/180)))*180/pi;
                sat_Long:=sat_Long-360*(Trunc(sat_Long/180));
                if pc.ActivePage=tsDegreesOnly then
                    memo.Lines.Add(SAzimuthElevationSatPos+'(1) '+FloatToStr(RoundTo(sat_Long,-4))+' '+SDegrees)
                else
                    Memo.Lines.Add(SAzimuthElevationSatPos+'(1) '+ConvertToExtDegreesString(sat_Long));
            except
                memo.Lines.Add(SAzimuthElevationSatPos+'(1) '+SAzimuthElevationUnknown);
            end;
            Azimuth:=CalcAzimuth(stn_Lat,stn_Long,sat_Lat,sat_Long);
            if Azimuth<>-1 then
                if pc.ActivePage=tsDegreesOnly then
                    Memo.Lines.Add(SAzimuthElevationAzimuth+'(1) '+FloatToStr(RoundTo(Azimuth,-4))+' '+SDegrees)
                else
                    Memo.Lines.Add(SAzimuthElevationAzimuth+'(1) '+ConvertToExtDegreesString(Azimuth))
            else
                Memo.Lines.Add(SAzimuthElevationAzimuth+'(1) '+SAzimuthElevationUnknown);
            try
                D:=(Re+stn_H)*cos(EAng*pi/180+pi/2)+sqrt(sqr((Re+stn_H)*cos(EAng*pi/180+pi/2))+sqr(Re+sat_H)-sqr(Re+stn_H));
                sat_Long:=stn_Long-arccos((sqr(Re+sat_H)+sqr(Re+stn_H)-sqr(D))/(2*(Re+stn_H)*(Re+sat_H)*cos((stn_Lat-sat_Lat)*pi/180)))*180/pi;
                sat_Long:=sat_Long-360*(Trunc(sat_Long/180));
                if pc.ActivePage=tsDegreesOnly then
                    memo.Lines.Add(SAzimuthElevationSatPos+'(2) '+FloatToStr(RoundTo(sat_Long,-4))+' '+SDegrees)
                else
                    Memo.Lines.Add(SAzimuthElevationSatPos+'(2) '+ConvertToExtDegreesString(sat_Long));
            except
                memo.Lines.Add(SAzimuthElevationSatPos+'(2) '+SAzimuthElevationUnknown);
            end;
            Azimuth:=CalcAzimuth(stn_Lat,stn_Long,sat_Lat,sat_Long);
            if Azimuth<>-1 then
                if pc.ActivePage=tsDegreesOnly then
                    Memo.Lines.Add(SAzimuthElevationAzimuth+'(2) '+FloatToStr(RoundTo(Azimuth,-4))+' '+SDegrees)
                else
                    Memo.Lines.Add(SAzimuthElevationAzimuth+'(2) '+ConvertToExtDegreesString(Azimuth))
            else
                Memo.Lines.Add(SAzimuthElevationAzimuth+'(2) '+SAzimuthElevationUnknown)
          end
        else
            if rbAzimuthDegreesOnly.Checked then
              begin
                if (stn_Lat>0) then
                    if (stn_Lat-sat_Lat)>0 then
                      begin
                        try
                            if (Azimuth<90) or (Azimuth>270) then
                                sat_Long:=180+stn_Long-arctan(tan(Azimuth*pi/180)*sin((stn_Lat-sat_Lat)*pi/180))*180/pi-Trunc(Azimuth/270)*360
                            else
                                sat_Long:=stn_Long-arctan(tan(Azimuth*pi/180)*sin((stn_Lat-sat_Lat)*pi/180))*180/pi;
                            try
                                EAng:=CalcElevation(stn_Lat,stn_Long,stn_H,sat_Lat,sat_long,sat_H);
                                if pc.ActivePage=tsDegreesOnly then
                                    Memo.Lines.Add(SAzimuthElevationElevation+' '+FloatToStr(RoundTo(EAng,-4))+' '+SDegrees)
                                else
                                    Memo.Lines.Add(SAzimuthElevationElevation+' '+ConvertToExtDegreesString(EAng));
                                except
                                    Memo.Lines.Add(SAzimuthElevationElevation+' '+SAzimuthElevationUnknown);
                            end;
                            if pc.ActivePage=tsDegreesOnly then
                                memo.Lines.Add(SAzimuthElevationSatPos+' '+FloatToStr(RoundTo(sat_Long,-4))+' '+SDegrees)
                            else
                                Memo.Lines.Add(SAzimuthElevationSatPos+' '+ConvertToExtDegreesString(sat_Long))
                        except
                            memo.Lines.Add(SAzimuthElevationSatPos+' '+SAzimuthElevationUnknown);
                        end;
                      end
                    else
                      begin
                        try
                            if (Azimuth<90) or (Azimuth>270) then
                                sat_Long:=180-stn_Long+arctan(tan(Azimuth*pi/180)*sin((stn_Lat-sat_Lat)*pi/180))*180/pi-Trunc(Azimuth/270)*360
                            else
                                raise EInvalidArgument.Create('');
                            try
                                EAng:=CalcElevation(stn_Lat,stn_Long,stn_H,sat_Lat,sat_long,sat_H);
                                if pc.ActivePage=tsDegreesOnly then
                                    Memo.Lines.Add(SAzimuthElevationElevation+'(1) '+FloatToStr(RoundTo(EAng,-4))+' '+SDegrees)
                                else
                                    Memo.Lines.Add(SAzimuthElevationElevation+'(1) '+ConvertToExtDegreesString(EAng));
                            except
                                Memo.Lines.Add(SAzimuthElevationElevation+'(1) '+SAzimuthElevationUnknown);
                            end;
                            if pc.ActivePage=tsDegreesOnly then
                                memo.Lines.Add(SAzimuthElevationSatPos+'(1) '+FloatToStr(RoundTo(sat_Long,-4))+' '+SDegrees)
                            else
                                Memo.Lines.Add(SAzimuthElevationSatPos+'(1) '+ConvertToExtDegreesString(sat_Long))
                        except
                            memo.Lines.Add(SAzimuthElevationSatPos+'(1) '+SAzimuthElevationUnknown);
                        end;
                        try
                            if (Azimuth<90) or (Azimuth>270) then
                                sat_Long:=DMod(stn_Long-arctan(tan(Azimuth*pi/180)*sin((stn_Lat-sat_Lat)*pi/180))*180/pi-Trunc(Azimuth/270)*360,360)
                            else
                                raise EInvalidArgument.Create('');
                            try
                                EAng:=CalcElevation(stn_Lat,stn_Long,stn_H,sat_Lat,sat_long,sat_H);
                                if pc.ActivePage=tsDegreesOnly then
                                    Memo.Lines.Add(SAzimuthElevationElevation+'(2) '+FloatToStr(RoundTo(EAng,-4))+' '+SDegrees)
                                else
                                    Memo.Lines.Add(SAzimuthElevationElevation+'(2) '+ConvertToExtDegreesString(EAng));
                            except
                                Memo.Lines.Add(SAzimuthElevationElevation+'(2) '+SAzimuthElevationUnknown);
                            end;
                            if pc.ActivePage=tsDegreesOnly then
                                memo.Lines.Add(SAzimuthElevationSatPos+'(2) '+FloatToStr(RoundTo(sat_Long,-4))+' '+SDegrees)
                            else
                                Memo.Lines.Add(SAzimuthElevationSatPos+'(2) '+ConvertToExtDegreesString(sat_Long))
                        except
                            memo.Lines.Add(SAzimuthElevationSatPos+'(2) '+SAzimuthElevationUnknown);
                        end;
                      end
                else
                    if (stn_Lat-sat_Lat)<0 then
                      begin
                        try
                            if (Azimuth<90) or (Azimuth>270) then
                                sat_Long:=180+stn_Long-arctan(tan(Azimuth*pi/180)*sin((stn_Lat-sat_Lat)*pi/180))*180/pi-Trunc(Azimuth/270)*360
                            else
                                sat_Long:=stn_Long-arctan(tan(Azimuth*pi/180)*sin((stn_Lat-sat_Lat)*pi/180))*180/pi;
                            try
                                EAng:=CalcElevation(stn_Lat,stn_Long,stn_H,sat_Lat,sat_long,sat_H);
                                if pc.ActivePage=tsDegreesOnly then
                                    Memo.Lines.Add(SAzimuthElevationElevation+' '+FloatToStr(RoundTo(EAng,-4))+' '+SDegrees)
                                else
                                    Memo.Lines.Add(SAzimuthElevationElevation+' '+ConvertToExtDegreesString(EAng));
                            except
                                Memo.Lines.Add(SAzimuthElevationElevation+' '+SAzimuthElevationUnknown);
                            end;
                            if pc.ActivePage=tsDegreesOnly then
                                Memo.Lines.Add(SAzimuthElevationSatPos+' '+FloatToStr(RoundTo(sat_Long,-4))+' '+SDegrees)
                            else
                                Memo.Lines.Add(SAzimuthElevationSatPos+' '+ConvertToExtDegreesString(sat_Long))
                        except
                            Memo.Lines.Add(SAzimuthElevationSatPos+' '+SAzimuthElevationUnknown);
                        end;
                      end
                    else
                      begin
                        try
                            if (Azimuth<90) or (Azimuth>270) then
                                sat_Long:=-180-stn_Long+arctan(tan(Azimuth*pi/180)*sin((stn_Lat-sat_Lat)*pi/180))*180/pi+Trunc(Azimuth/270)*360
                            else
                                raise EInvalidArgument.Create('');
                            try
                                EAng:=CalcElevation(stn_Lat,stn_Long,stn_H,sat_Lat,sat_long,sat_H);
                                if pc.ActivePage=tsDegreesOnly then
                                    Memo.Lines.Add(SAzimuthElevationElevation+'(1) '+FloatToStr(RoundTo(EAng,-4))+' '+SDegrees)
                                else
                                    Memo.Lines.Add(SAzimuthElevationElevation+'(1) '+ConvertToExtDegreesString(EAng));
                            except
                                Memo.Lines.Add(SAzimuthElevationElevation+'(1) '+SAzimuthElevationUnknown);
                            end;
                            if pc.ActivePage=tsDegreesOnly then
                                Memo.Lines.Add(SAzimuthElevationSatPos+'(1) '+FloatToStr(RoundTo(sat_Long,-4))+' '+SDegrees)
                            else
                                Memo.Lines.Add(SAzimuthElevationSatPos+'(1) '+ConvertToExtDegreesString(sat_Long))
                        except
                            Memo.Lines.Add(SAzimuthElevationSatPos+'(1) '+SAzimuthElevationUnknown);
                        end;
                        try
                            if (Azimuth<90) or (Azimuth>270) then
                                sat_Long:=DMod(stn_Long-arctan(tan(Azimuth*pi/180)*sin((stn_Lat-sat_Lat)*pi/180))*180/pi+Trunc(Azimuth/270)*360,360)
                            else
                                raise EInvalidArgument.Create('');
                            try
                                EAng:=CalcElevation(stn_Lat,stn_Long,stn_H,sat_Lat,sat_long,sat_H);
                                if pc.ActivePage=tsDegreesOnly then
                                    Memo.Lines.Add(SAzimuthElevationElevation+'(2) '+FloatToStr(RoundTo(EAng,-4))+' '+SDegrees)
                                else
                                    Memo.Lines.Add(SAzimuthElevationElevation+'(2) '+ConvertToExtDegreesString(EAng));
                            except
                                Memo.Lines.Add(SAzimuthElevationElevation+'(2) '+SAzimuthElevationUnknown);
                            end;
                            if pc.ActivePage=tsDegreesOnly then
                                Memo.Lines.Add(SAzimuthElevationSatPos+'(2) '+FloatToStr(RoundTo(sat_Long,-4))+' '+SDegrees)
                            else
                                Memo.Lines.Add(SAzimuthElevationSatPos+'(2) '+ConvertToExtDegreesString(sat_Long))
                        except
                            Memo.Lines.Add(SAzimuthElevationSatPos+'(2) '+SAzimuthElevationUnknown);
                        end;
                      end
              end;
end;

procedure TfAzimuthElevationAngle.rbSatLongDegreesOnlyClick(
  Sender: TObject);
begin
    rbSatLongDegreesMinutes.Checked:=true;
    etSatLong.Enabled:=true;
    udSatLong.Enabled:=true;
    etAzimuth.Enabled:=false;
    udAzimuth.Enabled:=false;
    etElevation.Enabled:=false;
    udElevation.Enabled:=false;
end;

procedure TfAzimuthElevationAngle.rbElevationDegreesOnlyClick(
  Sender: TObject);
begin
    rbElevationDegreesMinutes.Checked:=true;
    etSatLong.Enabled:=false;
    udSatLong.Enabled:=false;
    etAzimuth.Enabled:=false;
    udAzimuth.Enabled:=false;
    etElevation.Enabled:=true;
    udElevation.Enabled:=true;

end;

procedure TfAzimuthElevationAngle.rbAzimuthDegreesOnlyClick(
  Sender: TObject);
begin
    rbAzimuthDegreesMinutes.Checked:=true;
    etSatLong.Enabled:=false;
    udSatLong.Enabled:=false;
    etAzimuth.Enabled:=true;
    udAzimuth.Enabled:=true;
    etElevation.Enabled:=false;
    udElevation.Enabled:=false;
end;

procedure TfAzimuthElevationAngle.rbElevationDegreesMinutesClick(
  Sender: TObject);
begin
    rbElevationDegreesOnly.Checked:=true;
    etSatLongDegrees.Enabled:=false;
    etSatLongMinutes.Enabled:=false;
    etSatLongSeconds.Enabled:=false;
    udSatLongDegrees.Enabled:=false;
    udSatLongMinutes.Enabled:=false;
    udSatLongSeconds.Enabled:=false;
    etAzimuthDegrees.Enabled:=false;
    etAzimuthMinutes.Enabled:=false;
    etAzimuthSeconds.Enabled:=false;
    udAzimuthDegrees.Enabled:=false;
    udAzimuthMinutes.Enabled:=false;
    udAzimuthSeconds.Enabled:=false;
    etElevationDegrees.Enabled:=true;
    etElevationMinutes.Enabled:=true;
    etElevationSeconds.Enabled:=true;
    udElevationDegrees.Enabled:=true;
    udElevationMinutes.Enabled:=true;
    udElevationSeconds.Enabled:=true;
end;

procedure TfAzimuthElevationAngle.rbAzimuthDegreesMinutesClick(
  Sender: TObject);
begin
    rbAzimuthDegreesOnly.Checked:=true;
    etSatLongDegrees.Enabled:=false;
    etSatLongMinutes.Enabled:=false;
    etSatLongSeconds.Enabled:=false;
    udSatLongDegrees.Enabled:=false;
    udSatLongMinutes.Enabled:=false;
    udSatLongSeconds.Enabled:=false;
    etAzimuthDegrees.Enabled:=true;
    etAzimuthMinutes.Enabled:=true;
    etAzimuthSeconds.Enabled:=true;
    udAzimuthDegrees.Enabled:=true;
    udAzimuthMinutes.Enabled:=true;
    udAzimuthSeconds.Enabled:=true;
    etElevationDegrees.Enabled:=false;
    etElevationMinutes.Enabled:=false;
    etElevationSeconds.Enabled:=false;
    udElevationDegrees.Enabled:=false;
    udElevationMinutes.Enabled:=false;
    udElevationSeconds.Enabled:=false;
end;

procedure TfAzimuthElevationAngle.rbSatLongDegreesMinutesClick(
  Sender: TObject);
begin
    rbSatLongDegreesOnly.Checked:=true;
    etSatLongDegrees.Enabled:=true;
    etSatLongMinutes.Enabled:=true;
    etSatLongSeconds.Enabled:=true;
    udSatLongDegrees.Enabled:=true;
    udSatLongMinutes.Enabled:=true;
    udSatLongSeconds.Enabled:=true;
    etAzimuthDegrees.Enabled:=false;
    etAzimuthMinutes.Enabled:=false;
    etAzimuthSeconds.Enabled:=false;
    udAzimuthDegrees.Enabled:=false;
    udAzimuthMinutes.Enabled:=false;
    udAzimuthSeconds.Enabled:=false;
    etElevationDegrees.Enabled:=false;
    etElevationMinutes.Enabled:=false;
    etElevationSeconds.Enabled:=false;
    udElevationDegrees.Enabled:=false;
    udElevationMinutes.Enabled:=false;
    udElevationSeconds.Enabled:=false;
end;

procedure TfAzimuthElevationAngle.tsDegreesOnlyShow(Sender: TObject);
begin
    etStnHeightDegreesOnly.Text:=etStnHeightDegreesMinutes.Text;
    etStnLat.Text:=FloatToStr(RoundTo(StrToFloat(etStnLatDegrees.Text)+StrToFloat(etStnLatMinutes.Text)/60+StrToFloat(etStnLatSeconds.Text)/3600,-5));
    etStnLong.Text:=FloatToStr(RoundTo(StrToFloat(etStnLongDegrees.Text)+StrToFloat(etStnLongMinutes.Text)/60+StrToFloat(etStnLongSeconds.Text)/3600,-5));
    etSatHeightDegreesOnly.Text:=etSatHeightDegreesMinutes.Text;
    etSatLat.Text:=FloatToStr(RoundTo(StrToFloat(etSatLatDegrees.Text)+StrToFloat(etSatLatMinutes.Text)/60+StrToFloat(etSatLatSeconds.Text)/3600,-5));
    etSatLong.Text:=FloatToStr(RoundTo(StrToFloat(etSatLongDegrees.Text)+StrToFloat(etSatLongMinutes.Text)/60+StrToFloat(etSatLongSeconds.Text)/3600,-5));
    etElevation.Text:=FloatToStr(RoundTo(StrToFloat(etElevationDegrees.Text)+StrToFloat(etElevationMinutes.Text)/60+StrToFloat(etElevationSeconds.Text)/3600,-5));
    etAzimuth.Text:=FloatToStr(RoundTo(StrToFloat(etAzimuthDegrees.Text)+StrToFloat(etAzimuthMinutes.Text)/60+StrToFloat(etAzimuthSeconds.Text)/3600,-5));
end;

procedure TfAzimuthElevationAngle.tsDegreesMinutesShow(Sender: TObject);
begin
    etStnHeightDegreesMinutes.Text:=etStnHeightDegreesOnly.Text;
    etStnLatDegrees.Text:=FloatToStr(Trunc(StrToFloat(etStnLat.Text)));
    etStnLatMinutes.Text:=FloatToStr(Trunc((StrToFloat(etStnLat.Text)-StrToFloat(etStnLatDegrees.Text))*60));
    etStnLatSeconds.Text:=FloatToStr(Trunc(((StrToFloat(etStnLat.Text)-StrToFloat(etStnLatDegrees.Text))*60-StrToFloat(etStnLatMinutes.Text))*60));
    etStnLongDegrees.Text:=FloatToStr(Trunc(StrToFloat(etStnLong.Text)));
    etStnLongMinutes.Text:=FloatToStr(Trunc((StrToFloat(etStnLong.Text)-StrToFloat(etStnLongDegrees.Text))*60));
    etStnLongSeconds.Text:=FloatToStr(Trunc(((StrToFloat(etStnLong.Text)-StrToFloat(etStnLongDegrees.Text))*60-StrToFloat(etStnLongMinutes.Text))*60));
    etSatHeightDegreesMinutes.Text:=etSatHeightDegreesOnly.Text;
    etSatLatDegrees.Text:=FloatToStr(Trunc(StrToFloat(etSatLat.Text)));
    etSatLatMinutes.Text:=FloatToStr(Trunc((StrToFloat(etSatLat.Text)-StrToFloat(etSatLatDegrees.Text))*60));
    etSatLatSeconds.Text:=FloatToStr(Trunc(((StrToFloat(etSatLat.Text)-StrToFloat(etSatLatDegrees.Text))*60-StrToFloat(etSatLatMinutes.Text))*60));
    etSatLongDegrees.Text:=FloatToStr(Trunc(StrToFloat(etSatLong.Text)));
    etSatLongMinutes.Text:=FloatToStr(Trunc((StrToFloat(etSatLong.Text)-StrToFloat(etSatLongDegrees.Text))*60));
    etSatLongSeconds.Text:=FloatToStr(Trunc(((StrToFloat(etSatLong.Text)-StrToFloat(etSatLongDegrees.Text))*60-StrToFloat(etSatLongMinutes.Text))*60));
    etElevationDegrees.Text:=FloatToStr(Trunc(StrToFloat(etElevation.Text)));
    etElevationMinutes.Text:=FloatToStr(Trunc((StrToFloat(etElevation.Text)-StrToFloat(etElevationDegrees.Text))*60));
    etElevationSeconds.Text:=FloatToStr(Trunc(((StrToFloat(etElevation.Text)-StrToFloat(etElevationDegrees.Text))*60-StrToFloat(etElevationMinutes.Text))*60));
    etAzimuthDegrees.Text:=FloatToStr(Trunc(StrToFloat(etAzimuth.Text)));
    etAzimuthMinutes.Text:=FloatToStr(Trunc((StrToFloat(etAzimuth.Text)-StrToFloat(etAzimuthDegrees.Text))*60));
    etAzimuthSeconds.Text:=FloatToStr(Trunc(((StrToFloat(etAzimuth.Text)-StrToFloat(etAzimuthDegrees.Text))*60-StrToFloat(etAzimuthMinutes.Text))*60));
end;

end.
