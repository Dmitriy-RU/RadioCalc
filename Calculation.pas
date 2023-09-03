unit Calculation;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ComCtrls, ExtCtrls, Menus, STButton;

type
  TfCalculation = class(TForm)
    pcCalculation: TPageControl;
    tsdbabs: TTabSheet;
    tsFreqWave: TTabSheet;
    tsSpreadLoss: TTabSheet;
    tsPathLoss: TTabSheet;
    tsNoiseTemp: TTabSheet;
    gbdbabs: TGroupBox;
    gbFreqWave: TGroupBox;
    gbFreqWaveUnits: TGroupBox;
    gbFreqWaveUnitsKm: TGroupBox;
    rbFreqWaveUnitsGHz: TRadioButton;
    rbFreqWaveUnitsMHz: TRadioButton;
    rbFreqWaveUnitsKHz: TRadioButton;
    rbFreqWaveUnitsHz: TRadioButton;
    rbFreqWaveUnitsKm: TRadioButton;
    gbFreqWaveUnitsm: TRadioButton;
    rbFreqWaveUnitscm: TRadioButton;
    rbFreqWaveUnitsmm: TRadioButton;
    etFreqWaveFrequency: TEdit;
    etFreqWaveWavelength: TEdit;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    GroupBox3: TGroupBox;
    etSpreadLossDistance: TEdit;
    etSpreadLossSpreadingLoss: TEdit;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    gbPathLoss: TGroupBox;
    etPathLossDistance: TEdit;
    etPathLossFrequency: TEdit;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    gbPathLossUnits: TGroupBox;
    rbPathLossUnitsGHz: TRadioButton;
    rbPathLossUnitsMHz: TRadioButton;
    rbPathLossUnitsKHz: TRadioButton;
    rbPathLossUnitsHz: TRadioButton;
    etPathLossPathLoss: TEdit;
    Label13: TLabel;
    Label14: TLabel;
    gbNoiseTemp: TGroupBox;
    Label15: TLabel;
    etNoiseTempThermalNoise: TEdit;
    etNoiseTempTemperature: TEdit;
    etNoiseTempBandwidth: TEdit;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    tsPeriod: TTabSheet;
    gbPeriod: TGroupBox;
    Label22: TLabel;
    etPeriodStationHeight: TEdit;
    etPeriodStationHeightUnit: TEdit;
    Label23: TLabel;
    etPeriodRadiusOfOrbit: TEdit;
    etPeriodRadiusOfOrbitUnit: TEdit;
    Label24: TLabel;
    etPeriodPeriodOfCircOrb: TEdit;
    etPeriodPeriodOfCircOrbUnit: TEdit;
    tsAngles: TTabSheet;
    gbAngles: TGroupBox;
    Label25: TLabel;
    etAnglesSatelliteHeight: TEdit;
    etAnglesSatelliteHeightUnit: TEdit;
    Label26: TLabel;
    etAnglesElevationAngle: TEdit;
    etAnglesElevationAngleUnit: TEdit;
    Label27: TLabel;
    etAnglesAngleAtSatellite: TEdit;
    etAnglesAngleAtSatelliteUnit: TEdit;
    Label28: TLabel;
    etAnglesDistanceToEarth: TEdit;
    etAnglesDistanceToEarthUnit: TEdit;
    rbAnglesSatelliteHeight: TRadioButton;
    rbAnglesElevationAngle: TRadioButton;
    rbAnglesAngleAtSatellite: TRadioButton;
    rbAnglesDistanceToEarth: TRadioButton;
    Label29: TLabel;
    tsGMax: TTabSheet;
    gbGMax: TGroupBox;
    etGMaxDishSize: TEdit;
    etGmaxEfficiency: TEdit;
    etGmaxPeakGain: TEdit;
    Label30: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    Label35: TLabel;
    gbGMaxUnits: TGroupBox;
    rbGmaxUnitsGHz: TRadioButton;
    rbGmaxUnitsMHz: TRadioButton;
    rbGmaxUnitsKHz: TRadioButton;
    rbGmaxUnitsHz: TRadioButton;
    etGMaxFrequency: TEdit;
    Label37: TLabel;
    tsTheta3dB: TTabSheet;
    gbTheta3dB: TGroupBox;
    etTheta3dBPeakGain: TEdit;
    etTheta3dBEfficiency: TEdit;
    etTheta3dBHalfPowerBW: TEdit;
    Label34: TLabel;
    Label36: TLabel;
    Label38: TLabel;
    Label39: TLabel;
    Label41: TLabel;
    tsGRel: TTabSheet;
    GroupBox6: TGroupBox;
    Label42: TLabel;
    Label43: TLabel;
    Label44: TLabel;
    Label45: TLabel;
    etGRelHalfPowerBW: TEdit;
    etGRelOffaxisAngle: TEdit;
    etGRelRelativeGain: TEdit;
    Label46: TLabel;
    etGRelPeakGain: TEdit;
    Label47: TLabel;
    cbGRelPattern: TComboBox;
    Label48: TLabel;
    Label40: TLabel;
    Label49: TLabel;
    tsGdivT: TTabSheet;
    GroupBox7: TGroupBox;
    Label50: TLabel;
    Label51: TLabel;
    Label52: TLabel;
    Label53: TLabel;
    Label54: TLabel;
    etGdivTPeakGain: TEdit;
    etGdivTTemperature: TEdit;
    etGdivTGdivT: TEdit;
    Label55: TLabel;
    etdBAbsPAbs: TEdit;
    etdBAbsPdB: TEdit;
    Label109: TLabel;
    Label110: TLabel;
    etGRelEfficiency: TEdit;
    MainMenu1: TMainMenu;
    Help1: TMenuItem;
    Label75: TLabel;
    Label57: TLabel;
    STButton1: TSTButton;
    btnGMaxDishSize: TSTButton;
    STButton3: TSTButton;
    STButton4: TSTButton;
    btnTheta3dBPeakGain: TSTButton;
    btnTheta3dBEfficiency: TSTButton;
    btnTheta3dBHalfPowerBW: TSTButton;
    STButton2: TSTButton;
    STButton5: TSTButton;
    STButton6: TSTButton;
    STButton7: TSTButton;
    STButton8: TSTButton;
    STButton10: TSTButton;
    STButton11: TSTButton;
    STButton9: TSTButton;
    btnGRelHalfPowerBW: TSTButton;
    btnGRelOffaxisAngle: TSTButton;
    STButton14: TSTButton;
    STButton12: TSTButton;
    STButton13: TSTButton;
    STButton15: TSTButton;
    btnFreqWaveFreqtoWave: TSTButton;
    btnFreqWaveWaveToFreq: TSTButton;
    STButton18: TSTButton;
    STButton19: TSTButton;
    procedure btndBAbsPAbstoPdBClick(Sender: TObject);
    procedure btndBAbsPdBtoPAbsClick(Sender: TObject);
    procedure btnGmaxPeakGainClick(Sender: TObject);
    procedure btnFreqWaveFreqtoWaveClick(Sender: TObject);
    procedure btnFreqWaveWaveToFreqClick(Sender: TObject);
    procedure btnTheta3dBPeakGainClick(Sender: TObject);
    procedure btnTheta3dBEfficiencyClick(Sender: TObject);
    procedure btnTheta3dBHalfPowerBWClick(Sender: TObject);
    procedure btnSpreadLossSpreadingLossClick(Sender: TObject);
    procedure btnSpreadLossDistanceClick(Sender: TObject);
    procedure btnGRelRelativeGainClick(Sender: TObject);
    procedure btnGRelOffaxisAngleClick(Sender: TObject);
    procedure btnGRelHalfPowerBWClick(Sender: TObject);
    procedure btnPathLossPathLossClick(Sender: TObject);
    procedure btnPathLossDistanceClick(Sender: TObject);
    procedure btnPathLOssFrequencyClick(Sender: TObject);
    procedure btnGdivTGdivTClick(Sender: TObject);
    procedure btnGdivTTemperatureClick(Sender: TObject);
    procedure btnGdivTPeakGainClick(Sender: TObject);
    procedure btnNoiseTempThermalNoiseClick(Sender: TObject);
    procedure btnNoiseTempTemperatureClick(Sender: TObject);
    procedure btnNoiseTempBandwidthClick(Sender: TObject);
    procedure etAnglesSatelliteHeightExit(Sender: TObject);
    procedure etAnglesElevationAngleExit(Sender: TObject);
    procedure etAnglesAngleAtSatelliteExit(Sender: TObject);
    procedure etAnglesDistanceToEarthExit(Sender: TObject);
    procedure etPeriodRadiusOfOrbitExit(Sender: TObject);
    procedure etPeriodStationHeightExit(Sender: TObject);
    procedure etPeriodPeriodOfCircOrbExit(Sender: TObject);
    procedure OnKeyPress(Sender: TObject; var Key: Char);
    procedure btnGmaxEfficiencyClick(Sender: TObject);
    procedure btnGMaxDishSizeClick(Sender: TObject);
    procedure btnGmaxFrequencyClick(Sender: TObject);
    procedure etGmaxEfficiencyExit(Sender: TObject);
    procedure etTheta3dBEfficiencyExit(Sender: TObject);
    procedure Help1Click(Sender: TObject);
    procedure cbGRelPatternChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fCalculation: TfCalculation;

implementation

{$R *.dfm}
Uses Math, Constants;

procedure TfCalculation.btndBAbsPAbstoPdBClick(Sender: TObject);
begin
    etdBAbsPdB.Text:=FloatToStr(RoundTo(10*log10(StrToFloat(etdBAbsPAbs.Text)),RoundToRange));
end;

procedure TfCalculation.btndBAbsPdBtoPAbsClick(Sender: TObject);
begin
    etdBAbsPAbs.Text:=FloatToStr(RoundTo(Power(10,StrToFloat(etdBAbsPdB.Text)/10),RoundToRange));
end;

procedure TfCalculation.btnGmaxPeakGainClick(Sender: TObject);
var
    f : double;
begin
    f:=StrToFloat(etGmaxFrequency.Text);
    if rbGmaxUnitsGHz.Checked then
        f:=Power(10,9)*f
    else
        if rbGmaxUnitsMHz.Checked then
            f:=Power(10,6)*f
        else
            if rbGmaxUnitsKHz.Checked then
                f:=Power(10,3)*f;
    etGmaxPeakGain.Text:=FloatToStr(RoundTo(10*log10(StrToFloat(etGMaxEfficiency.Text)*sqr(pi*StrToFloat(etGMaxDishSize.Text)*f/light_velocity)),RoundToRange));
end;

procedure TfCalculation.btnGmaxEfficiencyClick(Sender: TObject);
var
    f : double;
begin
    f:=StrToFloat(etGmaxFrequency.Text);
    if rbGmaxUnitsGHz.Checked then
        f:=Power(10,9)*f
    else
        if rbGmaxUnitsMHz.Checked then
            f:=Power(10,6)*f
        else
            if rbGmaxUnitsKHz.Checked then
                f:=Power(10,3)*f;
    etGmaxEfficiency.Text:=FloatToStr(RoundTo(Power(10,StrToFloat(etGmaxPeakGain.Text)/10)*sqr(light_velocity)/sqr(pi*StrToFloat(etGmaxDishSize.Text)*f),RoundToRange));
end;


procedure TfCalculation.btnGmaxFrequencyClick(Sender: TObject);
var
    f : double;
begin
    f:=light_velocity*sqrt(Power(10,StrToFloat(etGmaxPeakGain.Text)/10)/(sqr(pi*StrToFloat(etGmaxDishSize.Text))*StrToFloat(etGmaxEfficiency.Text)));
    if rbGmaxUnitsGHz.Checked then
        f:=f/Power(10,9)
    else
        if rbGmaxUnitsMHz.Checked then
            f:=f/Power(10,6)
        else
            if rbGmaxUnitsKHz.Checked then
                f:=f/Power(10,3);
    etGmaxFrequency.Text:=FloatToStr(RoundTo(f,RoundToRange));
end;

procedure TfCalculation.btnGMaxDishSizeClick(Sender: TObject);
var
    f : double;
begin
    f:=StrToFloat(etGmaxFrequency.Text);
    if rbGmaxUnitsGHz.Checked then
        f:=Power(10,9)*f
    else
        if rbGmaxUnitsMHz.Checked then
            f:=Power(10,6)*f
        else
            if rbGmaxUnitsKHz.Checked then
                f:=Power(10,3)*f;
    etGmaxDishSize.Text:=FloatToStr(RoundTo(light_velocity*sqrt(Power(10,StrToFloat(etGmaxPeakGain.Text)/10)/(sqr(pi*f)*StrToFloat(etGmaxEfficiency.Text))),RoundToRange));
end;

procedure TfCalculation.btnFreqWaveFreqtoWaveClick(Sender: TObject);
var
    f,l : double;
begin
    f:=StrToFloat(etFreqWaveFrequency.Text);
    if rbFreqWaveUnitsGHz.Checked then
        f:=power(10,9)*f
    else
        if rbFreqWaveUnitsMHz.Checked then
            f:=power(10,6)*f
        else
            if rbFreqWaveUnitsKHz.Checked then
                f:=power(10,3)*f;
    l:=light_velocity/f;
    if rbFreqWaveUnitskm.Checked then
        l:=l*0.001
    else
        if rbFreqWaveUnitscm.Checked then
            l:=l*100
        else
            if rbFreqWaveUnitsmm.Checked then
                l:=l*1000;
    etFreqWaveWavelength.Text:=FloatToStr(RoundTo(l,RoundToRange));
end;

procedure TfCalculation.btnFreqWaveWaveToFreqClick(Sender: TObject);
var
    f,l : double;
begin
    l:=StrToFloat(etFreqWaveWavelength.Text);
    if rbFreqWaveUnitskm.Checked then
        l:=l*1000
    else
        if rbFreqWaveUnitscm.Checked then
            l:=l*0.01
        else
            if rbFreqWaveUnitsmm.Checked then
                l:=l*0.001;
    f:=light_velocity/l;
    if rbFreqWaveUnitsGHz.Checked then
        f:=f/power(10,9)
    else
        if rbFreqWaveUnitsMHz.Checked then
            f:=f/power(10,6)
        else
            if rbFreqWaveUnitsKHz.Checked then
                f:=f/power(10,3);
    etFreqWaveFrequency.Text:=FloatToStr(RoundTo(f,RoundToRange));
end;

procedure TfCalculation.btnTheta3dBPeakGainClick(Sender: TObject);
begin
    etTheta3dBPeakGain.Text:=FloatToStr(RoundTo(10*log10(StrToFloat(etTheta3dBEfficiency.Text)*sqr(pi*70/StrToFloat(etTheta3dBHalfPowerBW.Text))),RoundToRange));
end;

procedure TfCalculation.btnTheta3dBEfficiencyClick(Sender: TObject);
begin
    etTheta3dBEfficiency.Text:=FloatToStr(RoundTo(Power(10,StrToFloat(etTheta3dBPeakGain.Text)/10)*sqr(StrToFloat(etTheta3dBHalfPowerBW.Text))/sqr(pi*70),RoundToRange));
end;

procedure TfCalculation.btnTheta3dBHalfPowerBWClick(Sender: TObject);
begin
    etTheta3dBHalfPowerBW.Text:=FloatToStr(RoundTo(70*pi*sqrt(StrToFloat(etTheta3dBEfficiency.Text)/Power(10,StrToFloat(etTheta3dBPeakGain.Text)/10)),RoundToRange));
end;

procedure TfCalculation.btnSpreadLossSpreadingLossClick(Sender: TObject);
begin
    etSpreadLossSpreadingLoss.Text:=FloatToStr(RoundTo(abs(10*log10(1/(4*pi*sqr(StrToFloat(etSpreadLossDistance.Text)*1000)))),RoundToRange));
end;

procedure TfCalculation.btnSpreadLossDistanceClick(Sender: TObject);
begin
    etSpreadLossDistance.Text:=FloatToStr(RoundTo(sqrt(1/(4*pi*Power(10,-StrToFloat(etSpreadLossSpreadingLoss.Text)/10)))/1000,RoundToRange));
end;

function AP_8(Fi,Gmax : double) : double;
var
    DdivL : double;
    Fim,Fir,G1 : double;
begin
    DdivL:=Power(10,(Gmax-7.7)/20);
    G1:=2+15*log10(DdivL);
    Fim:=20/DdivL*sqrt(Gmax-G1);
    if DdivL>=100 then
      begin
        Fir:=15.85*Power(DdivL,-0.6);
        if Fi<=0 then
            raise EInvalidArgument.Create(SGRelError)
        else
            if Fi<Fim then
                Result:=Gmax-2.5*0.001*sqr(DdivL*Fi)
            else
                if Fi<Fir then
                    Result:=G1
                else
                    if Fi<48 then
                        Result:=32-25*log10(Fi)
                    else
                        if Fi<=180 then
                            Result:=-10
                        else
                            raise EInvalidArgument.Create(SGRelError);
      end
    else
      begin
        Fir:=100/DdivL;
        if Fi<=0 then
            raise EInvalidArgument.Create(SGRelError)
        else
            if Fi<Fim then
                Result:=Gmax-2.5*0.001*sqr(DdivL*Fi)
            else
                if Fi<Fir then
                    Result:=G1
                else
                    if Fi<48 then
                        Result:=52-10*log10(DdivL)-25*log10(Fi)
                    else
                        if Fi<=180 then
                            Result:=10-10*log10(DdivL)
                        else
                            raise EInvalidArgument.Create(SGRelError);
      end;

end;

procedure TfCalculation.btnGRelRelativeGainClick(Sender: TObject);
var
    DdivL,{G1,}Gmax,Fi,Fim{,Fir} : double;
begin
    Fi:=StrToFloat(etGRelOffaxisAngle.Text);
    case cbGRelPattern.ItemIndex of
        0 : begin
                Gmax:=Power(10,StrToFloat(etGRelPeakGain.Text)/10);
                DdivL:=sqrt(abs(Gmax)/(sqr(pi)*StrToFloat(etGRelEfficiency.Text)));
                Gmax:=StrToFloat(etGRelPeakGain.Text);
                Fim:=max(1,100/DdivL);
                if Fi<Fim then
                    etGRelRelativeGain.Text:=FloatToStr(RoundTo(AP_8(Fi,Gmax)-Gmax,RoundToRange))
                else
                    if Fi<48 then
                        etGRelRelativeGain.Text:=FloatToStr(RoundTo(29-25*log10(Fi)-Gmax,RoundToRange))
                    else
                        if (Fi<=180) then
                            etGRelRelativeGain.Text:=FloatToStr(RoundTo(-10-Gmax,RoundToRange))

{
                Gmax:=StrToFloat(etGRelPeakGain.Text);
                G1:=min(Gmax,-1+15*log10(DdivL));
                Fim:=20*sqrt(Gmax-G1)/DdivL;
                Fir:=15.85*Power(DdivL,-0.6);
                if  (Fi<=Fim) and (Fi>=0) then
                    etGRelRelativeGain.Text:=FloatToStr(RoundTo(-0.0025*sqr(DdivL*Fi),RoundToRange))
                else
                    if Fi<=Fir then
                        etGRelRelativeGain.Text:=FloatToStr(RoundTo(G1-Gmax,RoundToRange))
                    else
                        if Fi<=36.3 then
                            etGRelRelativeGain.Text:=FloatToStr(RoundTo(29-25*log10(Fi)-Gmax,RoundToRange))
                        else
                            if Fi<=180 then
                                etGRelRelativeGain.Text:=FloatToStr(RoundTo(-10-Gmax,RoundToRange))}
                            else
                                raise EInvalidArgument.Create(SGRelError);
            end;
        1 : begin
                Gmax:=Power(10,StrToFloat(etGRelPeakGain.Text)/10);
                DdivL:=sqrt(abs(Gmax)/(sqr(pi)*StrToFloat(etGRelEfficiency.Text)));
                Gmax:=StrToFloat(etGRelPeakGain.Text);
                Fim:=max(1,100/DdivL);
                if Fi<Fim then
                    etGRelRelativeGain.Text:=FloatToStr(RoundTo(AP_8(Fi,Gmax)-Gmax,RoundToRange))
                else
                    if Fi<48 then
                        etGRelRelativeGain.Text:=FloatToStr(RoundTo(32-25*log10(Fi)-Gmax,RoundToRange))
                    else
                        if (Fi<=180) then
                            etGRelRelativeGain.Text:=FloatToStr(RoundTo(-10-Gmax,RoundToRange))

{                G1:=min(Gmax,2+15*log10(DdivL));
                Fim:=20*sqrt(Gmax-G1)/DdivL;
                Fir:=15.85*Power(DdivL,-0.6);
                if  (Fi<=Fim) and (Fi>=0) then
                    etGRelRelativeGain.Text:=FloatToStr(RoundTo(-0.0025*sqr(DdivL*Fi),RoundToRange))
                else
                    if Fi<=Fir then
                        etGRelRelativeGain.Text:=FloatToStr(RoundTo(G1-Gmax,RoundToRange))
                    else
                        if Fi<=48 then
                            etGRelRelativeGain.Text:=FloatToStr(RoundTo(32-25*log10(Fi)-Gmax,RoundToRange))
                        else
                            if Fi<=180 then
                                etGRelRelativeGain.Text:=FloatToStr(RoundTo(-10-Gmax,RoundToRange))}
                            else
                                raise EInvalidArgument.Create(SGRelError);
            end;
    end;
end;

procedure TfCalculation.btnGRelOffaxisAngleClick(Sender: TObject);
begin
    case cbGRelPattern.ItemIndex of
        0 : begin
            end;
        1 : begin
            end;
    end;
end;

procedure TfCalculation.btnGRelHalfPowerBWClick(Sender: TObject);
begin
    case cbGRelPattern.ItemIndex of
        0 : begin
            end;
        1 : begin
            end;
    end;
end;

procedure TfCalculation.btnPathLossPathLossClick(Sender: TObject);
var
    f : double;
begin
    f:=StrToFloat(etPathLossFrequency.Text);
    if rbPathLossUnitsMhz.Checked then
        f:=f/Power(10,3)
    else
        if rbPathLossUnitsKHz.Checked then
            f:=f/Power(10,6)
        else
            if rbPathLossUnitsHz.Checked then
                f:=f/Power(10,9);
    etPathLossPathLoss.Text:=FloatToStr(RoundTo(92.45+20*log10(f)+20*log10(StrToFloat(etPathLossDistance.Text)),RoundToRange));
end;

procedure TfCalculation.btnPathLossDistanceClick(Sender: TObject);
var
    f : double;
begin
    f:=StrToFloat(etPathLossFrequency.Text);
    if rbPathLossUnitsMhz.Checked then
        f:=f/Power(10,3)
    else
        if rbPathLossUnitsKHz.Checked then
            f:=f/Power(10,6)
        else
            if rbPathLossUnitsHz.Checked then
                f:=f/Power(10,9);
    etPathLossDistance.Text:=FloatToStr(RoundTo(Power(10,(StrToFloat(etPathLossPathLoss.Text)-92.45-20*log10(f))/20),RoundToRange));
end;

procedure TfCalculation.btnPathLOssFrequencyClick(Sender: TObject);
var
    f : double;
begin
    f:=Power(10,(StrToFloat(etPathLossPathLoss.Text)-92.45-20*log10(StrToFloat(etPathLossDistance.Text)))/20);
    if rbPathLossUnitsMhz.Checked then
        f:=f*Power(10,3)
    else
        if rbPathLossUnitsKHz.Checked then
            f:=f*Power(10,6)
        else
            if rbPathLossUnitsHz.Checked then
                f:=f*Power(10,9);
    etPathLossFrequency.Text:=FloatToStr(RoundTo(f,RoundToRange));
end;

procedure TfCalculation.btnGdivTGdivTClick(Sender: TObject);
begin
    etGdivTGdivT.Text:=FloatToStr(RoundTo(StrToFloat(etGdivTPeakGain.Text)-10*log10(StrToFloat(etGdivTTemperature.Text)),RoundToRange));
end;

procedure TfCalculation.btnGdivTTemperatureClick(Sender: TObject);
begin
    etGdivTTemperature.Text:=FloatToStr(RoundTo(Power(10,(StrToFloat(etGdivTPeakGain.Text)-StrToFloat(etGdivTGdivT.Text))/10),RoundToRange));
end;

procedure TfCalculation.btnGdivTPeakGainClick(Sender: TObject);
begin
    etGdivTPeakGain.Text:=FloatToStr(RoundTo(StrToFloat(etGdivTGdivT.Text)+10*log10(StrToFloat(etGdivTTemperature.Text)),RoundToRange));
end;

procedure TfCalculation.btnNoiseTempThermalNoiseClick(Sender: TObject);
begin
    etNoiseTempThermalNoise.Text:=FloatToStr(RoundTo(k_Boltzmann+10*log10(StrToFloat(etNoiseTempTemperature.Text)*StrToFloat(etNoiseTempBandwidth.Text)),RoundToRange));
end;

procedure TfCalculation.btnNoiseTempTemperatureClick(Sender: TObject);
var
    N,TempB,P : double;
begin
    N:=StrToFloat(etNoiseTempThermalNoise.Text);
    TempB:=StrToFloat(etNoiseTempBandwidth.Text);
    P:=(N-k_Boltzmann)/10;
    etNoiseTempTemperature.Text:=FloatToStr(RoundTo(Power(10,P)/TempB,RoundToRange));
end;

procedure TfCalculation.btnNoiseTempBandwidthClick(Sender: TObject);
begin
    etNoiseTempBandwidth.Text:=FloatToStr(RoundTo(Power(10,(StrToFloat(etNoiseTempThermalNoise.Text)-k_Boltzmann)/10)/StrToFloat(etNoiseTempTemperature.Text),RoundToRange));
end;

procedure TfCalculation.etAnglesSatelliteHeightExit(Sender: TObject);
Var
    EAng,SAng,h,d : double;
begin
    EAng:=StrToFloat(etAnglesElevationAngle.Text);
    SAng:=StrToFloat(etAnglesAngleAtSatellite.Text);
    h:=StrToFloat(etAnglesSatelliteHeight.Text);
    d:=StrToFloat(etAnglesDistanceToEarth.Text);
    if rbAnglesElevationAngle.Checked then
      begin
        etAnglesDistanceToEarth.Text:=FloatToStr(RoundTo(Re*cos(EAng*pi/180+pi/2)+sqrt(sqr(Re*cos(EAng*pi/180+pi/2))+2*Re*h+sqr(h)),RoundToRange));
        etAnglesAngleAtSatellite.Text:=FloatToStr(RoundTo(arcsin(Re*sin(EAng*pi/180+pi/2)/(Re+h))*180/pi,RoundToRange));
      end
    else
        if rbAnglesAngleAtSatellite.Checked then
          begin
            etAnglesDistanceToEarth.Text:=FloatToStr(RoundTo((Re+h)*cos(SAng*pi/180)-sqrt(sqr((Re+h)*cos(SAng*pi/180))-2*Re*h-sqr(h)),RoundToRange));
            etAnglesElevationAngle.Text:=FloatToStr(RoundTo(abs(arcsin((Re+h)*sin(SAng*pi/180)/Re)-pi/2)*180/pi,RoundToRange));
          end
        else
            if rbAnglesDistanceToEarth.Checked then
              begin
                etAnglesElevationAngle.Text:=FloatToStr(RoundTo(abs(arccos((sqr(d)+sqr(Re)-sqr(Re+h))/(2*d*Re))-pi/2)*180/pi,RoundToRange));
                etAnglesAngleAtSatellite.Text:=FloatToStr(RoundTo(abs(arccos((sqr(d)+sqr(Re+h)-sqr(Re))/(2*d*(Re+h))))*180/pi,RoundToRange));
              end;
end;

procedure TfCalculation.etAnglesElevationAngleExit(Sender: TObject);
Var
    EAng,SAng,h,d : double;
begin
    EAng:=StrToFloat(etAnglesElevationAngle.Text);
    SAng:=StrToFloat(etAnglesAngleAtSatellite.Text);
    h:=StrToFloat(etAnglesSatelliteHeight.Text);
    d:=StrToFloat(etAnglesDistanceToEarth.Text);
    if rbAnglesSatelliteHeight.Checked then
      begin
        etAnglesDistanceToEarth.Text:=FloatToStr(RoundTo(Re*cos(EAng*pi/180+pi/2)+sqrt(sqr(Re*cos(EAng*pi/180+pi/2))+2*Re*h+sqr(h)),RoundToRange));
        etAnglesAngleAtSatellite.Text:=FloatToStr(RoundTo(arcsin(Re*sin(EAng*pi/180+pi/2)/(Re+h))*180/pi,RoundToRange));
      end
    else
        if rbAnglesAngleAtSatellite.Checked then
          begin
            etAnglesDistanceToEarth.Text:=FloatToStr(RoundTo(Re*sin(pi/2-SAng*pi/180-EAng*pi/180)/sin(SAng*pi/180),RoundToRange));
            etAnglesSatelliteHeight.Text:=FloatToStr(RoundTo(Re*sin(EAng*pi/180+pi/2)/sin(SAng*pi/180)-Re,RoundToRange));
          end
        else
            if rbAnglesDistanceToEarth.Checked then
              begin
                etAnglesSatelliteHeight.Text:=FloatToStr(RoundTo(sqrt(sqr(d)+sqr(Re)-2*d*Re*cos(EAng*pi/180+pi/2))-Re,RoundToRange));
                etAnglesAngleAtSatellite.Text:=FloatToStr(RoundTo(arcsin(Re*sin(EAng*pi/180+pi/2)/sqrt(sqr(d)+sqr(Re)-2*d*Re*cos(EAng*pi/180+pi/2)))*180/pi,RoundToRange));
              end;
end;

procedure TfCalculation.etAnglesAngleAtSatelliteExit(Sender: TObject);
Var
    EAng,SAng,h,d : double;
begin
    EAng:=StrToFloat(etAnglesElevationAngle.Text);
    SAng:=StrToFloat(etAnglesAngleAtSatellite.Text);
    h:=StrToFloat(etAnglesSatelliteHeight.Text);
    d:=StrToFloat(etAnglesDistanceToEarth.Text);
    if rbAnglesSatelliteHeight.Checked then
      begin
        etAnglesDistanceToEarth.Text:=FloatToStr(RoundTo((Re+h)*cos(SAng*pi/180)-sqrt(sqr((Re+h)*cos(SAng*pi/180))-2*Re*h-sqr(h)),RoundToRange));
        etAnglesElevationAngle.Text:=FloatToStr(RoundTo(abs(arcsin((Re+h)*sin(SAng*pi/180)/Re)-pi/2)*180/pi,RoundToRange));
      end
    else
        if rbAnglesElevationAngle.Checked then
          begin
            etAnglesDistanceToEarth.Text:=FloatToStr(RoundTo(Re*sin(pi/2-SAng*pi/180-EAng*pi/180)/sin(SAng*pi/180),RoundToRange));
            etAnglesSatelliteHeight.Text:=FloatToStr(RoundTo(Re*sin(EAng*pi/180+pi/2)/sin(SAng*pi/180)-Re,RoundToRange));
          end
        else
            if rbAnglesDistanceToEarth.Checked then
              begin
                etAnglesSatelliteHeight.Text:=FloatToStr(RoundTo(d*cos(SAng*pi/180)-Re+sqrt(sqr(Re)+sqr(d*cos(SAng*pi/180))-sqr(d)),RoundToRange));
                etAnglesElevationAngle.Text:=FloatToStr(RoundTo(abs(arcsin(sin(SAng*pi/180)*(d*cos(SAng*pi/180)+sqrt(sqr(Re)-sqr(d)+sqr(d*cos(SAng*pi/180))))/Re)-pi/2)*180/pi,RoundToRange));
              end;
end;

procedure TfCalculation.etAnglesDistanceToEarthExit(Sender: TObject);
Var
    EAng,SAng,h,d : double;
begin
    EAng:=StrToFloat(etAnglesElevationAngle.Text);
    SAng:=StrToFloat(etAnglesAngleAtSatellite.Text);
    h:=StrToFloat(etAnglesSatelliteHeight.Text);
    d:=StrToFloat(etAnglesDistanceToEarth.Text);
    if rbAnglesSatelliteHeight.Checked then
      begin
        etAnglesElevationAngle.Text:=FloatToStr(RoundTo(abs(arccos((sqr(d)+sqr(Re)-sqr(Re+h))/(2*d*Re))-pi/2)*180/pi,RoundToRange));
        etAnglesAngleAtSatellite.Text:=FloatToStr(RoundTo(abs(arccos((sqr(d)+sqr(Re+h)-sqr(Re))/(2*d*(Re+h))))*180/pi,RoundToRange));
      end
    else
        if rbAnglesElevationAngle.Checked then
          begin
            etAnglesSatelliteHeight.Text:=FloatToStr(RoundTo(sqrt(sqr(d)+sqr(Re)-2*d*Re*cos(EAng*pi/180+pi/2))-Re,RoundToRange));
            etAnglesAngleAtSatellite.Text:=FloatToStr(RoundTo(arcsin(Re*sin(EAng*pi/180+pi/2)/sqrt(sqr(d)+sqr(Re)-2*d*Re*cos(EAng*pi/180+pi/2)))*180/pi,RoundToRange));
          end
        else
            if rbAnglesAngleAtSatellite.Checked then
              begin
                etAnglesSatelliteHeight.Text:=FloatToStr(RoundTo(d*cos(SAng*pi/180)-Re+sqrt(sqr(Re)+sqr(d*cos(SAng*pi/180))-sqr(d)),RoundToRange));
                etAnglesElevationAngle.Text:=FloatToStr(RoundTo(abs(arcsin(sin(SAng*pi/180)*(d*cos(SAng*pi/180)+sqrt(sqr(Re)-sqr(d)+sqr(d*cos(SAng*pi/180))))/Re)-pi/2)*180/pi,RoundToRange));
              end;
end;

procedure TfCalculation.etPeriodRadiusOfOrbitExit(Sender: TObject);
begin
    etPeriodPeriodOfCircOrb.Text:=FloatToStr(RoundTo(2*pi/60*sqrt(Power(StrToFloat(etPeriodRadiusOfOrbit.Text),3)/Mju),RoundToRange));
    etPeriodStationHeight.Text:=FloatToStr(RoundTo(StrToFloat(etPeriodRadiusOfOrbit.Text)-Re,RoundToRange));
end;

procedure TfCalculation.etPeriodStationHeightExit(Sender: TObject);
begin
    etPeriodRadiusOfOrbit.Text:=FloatToStr(RoundTo(StrToFloat(etPeriodStationHeight.Text)+Re,RoundToRange));
    etPeriodPeriodOfCircOrb.Text:=FloatToStr(RoundTo(2*pi/60*sqrt(Power(StrToFloat(etPeriodStationHeight.Text)+Re,3)/Mju),RoundToRange));
end;

procedure TfCalculation.etPeriodPeriodOfCircOrbExit(Sender: TObject);
begin
    etPeriodRadiusOfOrbit.Text:=FloatToStr(RoundTo(Power(Mju*sqr(StrToFloat(etPeriodPeriodOfCircOrb.Text)*60)/sqr(2*pi),1/3),RoundToRange));
    etPeriodStationHeight.Text:=FloatToStr(RoundTo(Power(Mju*sqr(StrToFloat(etPeriodPeriodOfCircOrb.Text)*60)/sqr(2*pi),1/3)-Re,RoundToRange));
end;

procedure TfCalculation.OnKeyPress(Sender: TObject; var Key: Char);
begin
    if not (Key in ['0'..'9','-', FormatSettings.DecimalSeparator,chr(8)]) then Key:=chr(27);
end;

procedure TfCalculation.etGmaxEfficiencyExit(Sender: TObject);
Var
    i : double;
begin
    try
        i:=StrToFloat((Sender as TEdit).Text);
        if (i>=1) or (i<=0) then
            raise EConvertError.Create(SGmaxEfficiencyConvertError);
    except
        (Sender as TEdit).SetFocus;
        raise;
    end;
end;

procedure TfCalculation.etTheta3dBEfficiencyExit(Sender: TObject);
Var
    i : double;
begin
    try
        i:=StrToFloat((Sender as TEdit).Text);
        if (i>=1) or (i<=0) then
            raise EConvertError.Create(SGmaxEfficiencyConvertError);
    except
        (Sender as TEdit).SetFocus;
        raise;
    end;
end;

procedure TfCalculation.Help1Click(Sender: TObject);
begin
    Application.HelpFile:=ExtractFilePath(Application.ExeName)+SHelpFile;
    Application.HelpJump('');
end;

procedure TfCalculation.cbGRelPatternChange(Sender: TObject);
begin
(*    if cbGRelPattern.ItemIndex=0 then
      begin
        etGRelHalfPowerBW.Enabled:=true;
        btnGRelHalfPowerBW.Enabled:=true;
        btnGRelOffaxisAngle.Enabled:=true;
      end
    else
      begin
        etGRelHalfPowerBW.Enabled:=false;
        btnGRelHalfPowerBW.Enabled:=false;
        btnGRelOffaxisAngle.Enabled:=false;
      end;*)

end;

end.
