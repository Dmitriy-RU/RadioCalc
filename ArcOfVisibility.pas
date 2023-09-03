unit ArcOfVisibility;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ComCtrls, TeEngine, Series, ExtCtrls,
  TeeProcs, Chart, ComObj, STButton;

type
  TfArcOfVisibility = class(TForm)
    GroupBox1: TGroupBox;
    pcArcOfVisibility: TPageControl;
    tsDegreesOnly: TTabSheet;
    tsDegreesMinutes: TTabSheet;
    etLatIntPart: TEdit;
    UpDown1: TUpDown;
    Label1: TLabel;
    etLatFracPart: TEdit;
    Label2: TLabel;
    UpDown2: TUpDown;
    Label3: TLabel;
    etLongIntPart: TEdit;
    UpDown3: TUpDown;
    Label4: TLabel;
    etLongFracPart: TEdit;
    Label5: TLabel;
    UpDown4: TUpDown;
    Label6: TLabel;
    etMinAngleIntPart: TEdit;
    UpDown5: TUpDown;
    Label7: TLabel;
    etMinAngleFracPart: TEdit;
    Label8: TLabel;
    UpDown6: TUpDown;
    Label9: TLabel;
    etLatDegrees: TEdit;
    UpDown7: TUpDown;
    etLatMinutes: TEdit;
    Label11: TLabel;
    UpDown8: TUpDown;
    Label12: TLabel;
    Label15: TLabel;
    Label18: TLabel;
    Label10: TLabel;
    etLatSeconds: TEdit;
    UpDown13: TUpDown;
    Label13: TLabel;
    etLongDegrees: TEdit;
    UpDown9: TUpDown;
    etLongMinutes: TEdit;
    Label14: TLabel;
    UpDown10: TUpDown;
    Label16: TLabel;
    etLongSeconds: TEdit;
    UpDown11: TUpDown;
    Label17: TLabel;
    etMinAngleDegrees: TEdit;
    UpDown12: TUpDown;
    etMinAngleMinutes: TEdit;
    Label19: TLabel;
    UpDown14: TUpDown;
    Label20: TLabel;
    etMinAngleSeconds: TEdit;
    UpDown15: TUpDown;
    Label21: TLabel;
    BitBtn2: TBitBtn;
    etArc: TEdit;
    Label22: TLabel;
    Label23: TLabel;
    STButton1: TSTButton;
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fArcOfVisibility: TfArcOfVisibility;

implementation

uses Constants,Math;

{$R *.dfm}

procedure TfArcOfVisibility.BitBtn1Click(Sender: TObject);
var
    Lat,Long,MinAngle : double;
    D : double;
    Long1,Long2 : double;
begin
    if  pcArcOfVisibility.ActivePage=tsDegreesOnly then
      begin
        Lat:=StrToFloat(etLatIntPart.Text+FormatSettings.DecimalSeparator+etLatFracPart.Text);
        Long:=StrToFloat(etLongIntPart.Text+FormatSettings.DecimalSeparator+etLongFracPart.Text);
        MinAngle:=StrToFloat(etMinAngleIntPart.Text+FormatSettings.DecimalSeparator+etMinAngleFracPart.Text);
      end
    else
      begin
        Lat:=StrToFloat(etLatDegrees.Text)+StrToFloat(etLatMinutes.Text)/60+StrToFloat(etLatSeconds.Text)/3600;
        Long:=StrToFloat(etLongDegrees.Text)+StrToFloat(etLongMinutes.Text)/60+StrToFloat(etLongSeconds.Text)/3600;
        MinAngle:=StrToFloat(etMinAngleDegrees.Text)+StrToFloat(etMinAngleMinutes.Text)/60+StrToFloat(etMinAngleSeconds.Text)/3600;
      end;
    etArc.Text:='';
    D:=Re*cos(MinAngle*pi/180+pi/2)+sqrt(sqr(Re*cos(MinAngle*pi/180+pi/2))+sqr(Ro)-sqr(Re));
    Long2:=Long+arccos((sqr(Ro)+sqr(Re)-sqr(D))/(2*Re*Ro*cos(Lat*pi/180)))*180/pi;
    Long2:=Long2-360*(Trunc(Long2/180));

    D:=Re*cos(MinAngle*pi/180+pi/2)+sqrt(sqr(Re*cos(MinAngle*pi/180+pi/2))+sqr(Ro)-sqr(Re));
    Long1:=Long-arccos((sqr(Ro)+sqr(Re)-sqr(D))/(2*Re*Ro*cos(Lat*pi/180)))*180/pi;
    Long1:=Long1-360*(Trunc(Long1/180));

    etArc.Text:=FloatToStr(RoundTo(Long1,-2))+'...'+FloatToStr(RoundTo(Long2,-2));
end;

end.
