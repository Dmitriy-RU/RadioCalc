unit CdivN;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, STButton;

type
  TfCdivN = class(TForm)
    gbCdivNFrequency: TGroupBox;
    lCdivNFrequencyUnit: TLabel;
    Label57: TLabel;
    etCdivNFrequency: TEdit;
    gbCdivNTransmitter: TGroupBox;
    Label58: TLabel;
    Label59: TLabel;
    Label66: TLabel;
    Label67: TLabel;
    Label76: TLabel;
    Label77: TLabel;
    Label78: TLabel;
    Label79: TLabel;
    etCdivNTransmitPower: TEdit;
    etCdivNTransmitPeakGain: TEdit;
    etCdivNTransmitRelativeGain: TEdit;
    etCdivNTransmitEIRP: TEdit;
    gbCdivNPath: TGroupBox;
    Label60: TLabel;
    Label61: TLabel;
    Label68: TLabel;
    Label69: TLabel;
    etCdivNFreeSpacePathLoss: TEdit;
    etCdivNOtherLosses: TEdit;
    gbCdivNReceiver: TGroupBox;
    Label62: TLabel;
    Label63: TLabel;
    Label70: TLabel;
    Label71: TLabel;
    etCdivNReceivePeakGain: TEdit;
    etCdivNReceiveRelativeGain: TEdit;
    gbCdivNLink: TGroupBox;
    Label64: TLabel;
    Label65: TLabel;
    Label72: TLabel;
    Label73: TLabel;
    Label74: TLabel;
    Label75: TLabel;
    etCdivNReceivePowerC: TEdit;
    etCdivNNoiseN: TEdit;
    etCdivNCdivN: TEdit;
    lInterferingSignalI: TLabel;
    lCdivI: TLabel;
    etCdivNInterferingSignalI: TEdit;
    etCdivNCdivI: TEdit;
    BitBtn1: TBitBtn;
    STButton1: TSTButton;
    STButton2: TSTButton;
    STButton3: TSTButton;
    STButton4: TSTButton;
    STButton5: TSTButton;
    STButton6: TSTButton;
    STButton7: TSTButton;
    procedure BitBtn27Click(Sender: TObject);
    procedure BitBtn32Click(Sender: TObject);
    procedure BitBtn31Click(Sender: TObject);
    procedure BitBtn29Click(Sender: TObject);
    procedure BitBtn30Click(Sender: TObject);
    procedure BitBtn34Click(Sender: TObject);
    procedure BitBtn35Click(Sender: TObject);
    procedure etCdivNFrequencyExit(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure etCdivNTransmitPeakGainExit(Sender: TObject);
    procedure etCdivNReceivePeakGainExit(Sender: TObject);
    procedure etCdivNTransmitPowerExit(Sender: TObject);
    procedure etCdivNTransmitRelativeGainExit(Sender: TObject);
    procedure etCdivNTransmitEIRPExit(Sender: TObject);
    procedure etCdivNReceivePowerCExit(Sender: TObject);
    procedure etCdivNFreeSpacePathLossExit(Sender: TObject);
    procedure etCdivNOtherLossesExit(Sender: TObject);
    procedure etCdivNReceiveRelativeGainExit(Sender: TObject);
    procedure etCdivNNoiseNExit(Sender: TObject);
    procedure etCdivNCdivNExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    TransmitEfficiency  : double;
    ReceiveEfficiency  : double;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fCdivN: TfCdivN;

implementation

uses Calculation, Constants;

{$R *.dfm}

procedure TfCdivN.BitBtn27Click(Sender: TObject);
begin
    fCalculation.Caption:=SFreqWaveTitle;
    fCalculation.pcCalculation.ActivePage:=fCalculation.tsFreqWave;
    fCalculation.etFreqWaveFrequency.Text:=etCdivNFrequency.Text;
    fCalculation.btnFreqWaveFreqtoWave.OnClick(Self);
    fCalculation.rbFreqWaveUnitsMHz.Checked:=true;
    fCalculation.gbFreqWaveUnits.Enabled:=false;
    fCalculation.ShowModal;
    if CompareStr(fCalculation.etFreqWaveFrequency.Text,etCdivNFrequency.Text)<>0 then
      begin
        etCdivNFrequency.Text:=fCalculation.etFreqWaveFrequency.Text;
        etCdivNFrequencyExit(Sender);
      end;
    fCalculation.gbFreqWaveUnits.Enabled:=true;      
end;

procedure TfCdivN.BitBtn32Click(Sender: TObject);
begin
    fCalculation.etGmaxFrequency.Text:=etCdivNFrequency.Text;
    fCalculation.rbGmaxUnitsMHz.Checked:=true;
    fCalculation.etGmaxPeakGain.Text:=etCdivNTransmitPeakGain.Text;
    fCalculation.etGmaxEfficiency.Text:=FloatToStr(TransmitEfficiency);
    fCalculation.btnGMaxDishSize.OnClick(Self);
    fCalculation.etGMaxFrequency.Enabled:=false;
    fCalculation.gbGMaxUnits.Enabled:=false;
    fCalculation.Caption:=SGMaxTitle;
    fCalculation.pcCalculation.ActivePage:=fCalculation.tsGmax;
    fCalculation.ShowModal;
    if CompareText(fCalculation.etGmaxPeakGain.Text,etCdivNTransmitPeakGain.Text)<>0 then
      begin
        etCdivNTransmitPeakGain.Text:=fCalculation.etGmaxPeakGain.Text;
        etCdivNTransmitPeakGainExit(Sender);
      end;
    TransmitEfficiency:=StrToFloat(fCalculation.etGmaxEfficiency.Text);
    fCalculation.etGMaxFrequency.Enabled:=true;
    fCalculation.gbGMaxUnits.Enabled:=true;
end;

procedure TfCdivN.BitBtn31Click(Sender: TObject);
begin
    fCalculation.etTheta3dBPeakGain.Text:=etCdivNTransmitPeakGain.Text;
    fCalculation.etTheta3dBEfficiency.Text:=FloatToStr(TransmitEfficiency);
    fCalculation.btnTheta3dBHalfPowerBW.OnClick(Self);
    fCalculation.etGRelHalfPowerBW.Text:=fCalculation.etTheta3dBHalfPowerBW.Text;
    fCalculation.etGRelPeakGain.Text:=etCdivNTransmitPeakGain.Text;
    fCalculation.etGRelEfficiency.Text:=FloatToStr(TransmitEfficiency);
    fCalculation.etGRelRelativeGain.Text:=etCdivNTransmitRelativeGain.Text;
    fCalculation.btnGRelOffaxisAngle.OnClick(Self);
//  fCalculation.etGRelHalfPowerBW.Enabled:=false;
    fCalculation.Caption:=SGRelTitle;
    fCalculation.pcCalculation.ActivePage:=fCalculation.tsGRel;
    fCalculation.ShowModal;
    if CompareText(fCalculation.etGRelRelativeGain.Text,etCdivNTransmitRelativeGain.Text)<>0 then
      begin
        etCdivNTransmitRelativeGain.Text:=fCalculation.etGRelRelativeGain.Text;
        etCdivNTransmitRelativeGainExit(Sender);
      end;
//  fCalculation.etGRelHalfPowerBW.Enabled:=true;
end;

procedure TfCdivN.BitBtn29Click(Sender: TObject);
begin
    fCalculation.etPathLossFrequency.Text:=etCdivNFrequency.Text;
    fCalculation.rbPathLossUnitsMHz.Checked:=true;
    fCalculation.etPathLossFrequency.Enabled:=false;
    fCalculation.etPathLossPathLoss.Text:=etCdivNFreeSpacePathLoss.Text;
    fCalculation.btnPathLossDistanceClick(Sender);
    fCalculation.gbPathLossUnits.Enabled:=false;
    fCalculation.Caption:=SPathLossTitle;
    fCalculation.pcCalculation.ActivePage:=fCalculation.tsPathLoss;
    fCalculation.ShowModal;
    if CompareStr(fCalculation.etPathLossPathLoss.Text,etCdivNFreeSpacePathLoss.Text)<>0 then
      begin
        etCdivNFreeSpacePathLoss.Text:=fCalculation.etPathLossPathLoss.Text;
        etCdivNFreeSpacePathLossExit(Sender);
      end;
    fCalculation.gbPathLossUnits.Enabled:=true;
    fCalculation.etPathLossFrequency.Enabled:=true;    
end;

procedure TfCdivN.BitBtn30Click(Sender: TObject);
begin
    fCalculation.etGmaxFrequency.Text:=etCdivNFrequency.Text;
    fCalculation.rbGmaxUnitsMHz.Checked:=true;
    fCalculation.etGmaxPeakGain.Text:=etCdivNReceivePeakGain.Text;
    fCalculation.etGmaxEfficiency.Text:=FloatToStr(ReceiveEfficiency);
    fCalculation.btnGMaxDishSize.OnClick(Self);
    fCalculation.etGMaxFrequency.Enabled:=false;
    fCalculation.gbGMaxUnits.Enabled:=false;
    fCalculation.Caption:=SGMaxTitle;
    fCalculation.pcCalculation.ActivePage:=fCalculation.tsGmax;
    fCalculation.ShowModal;
    if CompareText(fCalculation.etGmaxPeakGain.Text,etCdivNReceivePeakGain.Text)<>0 then
      begin
        etCdivNReceivePeakGain.Text:=fCalculation.etGmaxPeakGain.Text;
        etCdivNReceivePeakGainExit(Sender);
      end;
    ReceiveEfficiency:=StrToFloat(fCalculation.etGmaxEfficiency.Text);
    fCalculation.etGMaxFrequency.Enabled:=true;
    fCalculation.gbGMaxUnits.Enabled:=true;
end;

procedure TfCdivN.BitBtn34Click(Sender: TObject);
begin
    fCalculation.etTheta3dBPeakGain.Text:=etCdivNReceivePeakGain.Text;
    fCalculation.etTheta3dBEfficiency.Text:=FloatToStr(ReceiveEfficiency);
    fCalculation.btnTheta3dBHalfPowerBW.OnClick(Self);
    fCalculation.etGRelHalfPowerBW.Text:=fCalculation.etTheta3dBHalfPowerBW.Text;
    fCalculation.etGRelPeakGain.Text:=etCdivNReceivePeakGain.Text;
    fCalculation.etGRelEfficiency.Text:=FloatToStr(ReceiveEfficiency);
    fCalculation.etGRelRelativeGain.Text:=etCdivNReceiveRelativeGain.Text;
    fCalculation.etGRelHalfPowerBW.Enabled:=false;
    fCalculation.btnGRelOffaxisAngle.OnClick(Self);
    fCalculation.Caption:=SGRelTitle;
    fCalculation.pcCalculation.ActivePage:=fCalculation.tsGRel;
    fCalculation.ShowModal;
    if CompareText(fCalculation.etGRelRelativeGain.Text,etCdivNReceiveRelativeGain.Text)<>0 then
      begin
        etCdivNReceiveRelativeGain.Text:=fCalculation.etGRelRelativeGain.Text;
        etCdivNReceiveRelativeGainExit(Sender);
      end;
    fCalculation.etGRelHalfPowerBW.Enabled:=true;
end;

procedure TfCdivN.BitBtn35Click(Sender: TObject);
begin
    fCalculation.etNoiseTempThermalNoise.Text:=etCdivNNoiseN.Text;
    fCalculation.btnNoiseTempTemperatureClick(Sender);
    fCalculation.Caption:=SNoiseTempTitle;
    fCalculation.pcCalculation.ActivePage:=fCalculation.tsNoiseTemp;
    fCalculation.ShowModal;
    if CompareStr(etCdivNNoiseN.Text,fCalculation.etNoiseTempThermalNoise.Text)<>0 then
      begin
        etCdivNNoiseN.Text:=fCalculation.etNoiseTempThermalNoise.Text;
        etCdivNNoiseNExit(Sender);
      end;
end;

procedure TfCdivN.etCdivNFrequencyExit(Sender: TObject);
begin
    fCalculation.etGMaxFrequency.Text:=etCdivNFrequency.Text;

    fCalculation.etFreqWaveFrequency.Text:=etCdivNFrequency.Text;
    fCalculation.btnFreqWaveFreqtoWave.OnClick(Self);

    fCalculation.etGmaxEfficiency.Text:=FloatToStr(TransmitEfficiency);
    fCalculation.btnGmaxPeakGainClick(Sender);
    etCdivNTransmitPeakGain.Text:=fCalculation.etGmaxPeakGain.Text;
    etCdivNTransmitPeakGainExit(Sender);

    fCalculation.etGmaxEfficiency.Text:=FloatToStr(ReceiveEfficiency);
    fCalculation.btnGmaxPeakGainClick(Sender);
    etCdivNReceivePeakGain.Text:=fCalculation.etGmaxPeakGain.Text;
    etCdivNReceivePeakGainExit(Sender);

    fCalculation.etPathLossFrequency.Text:=etCdivNFrequency.Text;
    fCalculation.btnPathLossPathLossClick(Sender);
    etCdivNFreeSpacePathLoss.Text:=fCalculation.etPathLossPathLoss.Text;
    etCdivNFreeSpacePathLossExit(Sender);    
end;

procedure TfCdivN.FormCreate(Sender: TObject);
begin
    TransmitEfficiency:=TxEfficiency;
    ReceiveEfficiency:=RxEfficiency;
end;

procedure TfCdivN.etCdivNTransmitPeakGainExit(Sender: TObject);
begin
    etCdivNTransmitEIRP.Text:=FloatToStr(StrToFloat(etCdivNTransmitPower.Text)+StrToFloat(etCdivNTransmitPeakGain.Text)+StrToFloat(etCdivNTransmitRelativeGain.Text));
    etCdivNTransmitEIRPExit(Sender);

    fCalculation.etGmaxFrequency.Text:=etCdivNFrequency.Text;
    fCalculation.rbGmaxUnitsMHz.Checked:=true;
    fCalculation.etGmaxPeakGain.Text:=etCdivNTransmitPeakGain.Text;
    fCalculation.etGmaxEfficiency.Text:=FloatToStr(TransmitEfficiency);
    fCalculation.btnGMaxDishSize.OnClick(Self);
end;

procedure TfCdivN.etCdivNReceivePeakGainExit(Sender: TObject);
begin
    etCdivNReceivePowerC.Text:=FloatToStr(StrToFloat(etCdivNTransmitEIRP.Text)-StrToFloat(etCdivNFreeSpacePathLoss.Text)-StrToFloat(etCdivNOtherLosses.Text)+StrToFloat(etCdivNReceivePeakGain.Text)+StrToFloat(etCdivNReceiveRelativeGain.Text));
    etCdivNReceivePowerCExit(Sender);
    fCalculation.etGmaxFrequency.Text:=etCdivNFrequency.Text;
    fCalculation.rbGmaxUnitsMHz.Checked:=true;
    fCalculation.etGmaxPeakGain.Text:=etCdivNReceivePeakGain.Text;
    fCalculation.etGmaxEfficiency.Text:=FloatToStr(ReceiveEfficiency);
    fCalculation.btnGMaxDishSize.OnClick(Self);
end;

procedure TfCdivN.etCdivNTransmitPowerExit(Sender: TObject);
begin
    etCdivNTransmitEIRP.Text:=FloatToStr(StrToFloat(etCdivNTransmitPower.Text)+StrToFloat(etCdivNTransmitPeakGain.Text)+StrToFloat(etCdivNTransmitRelativeGain.Text));
    etCdivNTransmitEIRPExit(Sender);
end;

procedure TfCdivN.etCdivNTransmitRelativeGainExit(Sender: TObject);
begin
    etCdivNTransmitEIRP.Text:=FloatToStr(StrToFloat(etCdivNTransmitPower.Text)+StrToFloat(etCdivNTransmitPeakGain.Text)+StrToFloat(etCdivNTransmitRelativeGain.Text));
    etCdivNTransmitEIRPExit(Sender);

    fCalculation.etTheta3dBPeakGain.Text:=etCdivNTransmitPeakGain.Text;
    fCalculation.etTheta3dBEfficiency.Text:=FloatToStr(TransmitEfficiency);
    fCalculation.btnTheta3dBHalfPowerBW.OnClick(Self);
    fCalculation.etGRelHalfPowerBW.Text:=fCalculation.etTheta3dBHalfPowerBW.Text;
    fCalculation.etGRelPeakGain.Text:=etCdivNTransmitPeakGain.Text;
    fCalculation.etGRelEfficiency.Text:=FloatToStr(TransmitEfficiency);
    fCalculation.etGRelRelativeGain.Text:=etCdivNTransmitRelativeGain.Text;
    fCalculation.btnGRelOffaxisAngle.OnClick(Self);
end;

procedure TfCdivN.etCdivNTransmitEIRPExit(Sender: TObject);
begin
    etCdivNTransmitPower.Text:=FloatToSTr(StrToFloat(etCdivNTransmitEIRP.Text)-StrToFloat(etCdivNTransmitPeakGain.Text)-StrToFloat(etCdivNTransmitRelativeGain.Text));
    etCdivNReceivePowerC.Text:=FloatToStr(StrToFloat(etCdivNTransmitEIRP.Text)-StrToFloat(etCdivNFreeSpacePathLoss.Text)-StrToFloat(etCdivNOtherLosses.Text)+StrToFloat(etCdivNReceivePeakGain.Text)+StrToFloat(etCdivNReceiveRelativeGain.Text));
    etCdivNReceivePowerCExit(Sender);
end;

procedure TfCdivN.etCdivNReceivePowerCExit(Sender: TObject);
begin
    etCdivNCdivN.Text:=FloatToSTr(StrToFloat(etCdivNReceivePowerC.Text)-StrToFloat(etCdivNNoiseN.Text));
    etCdivNTransmitEIRP.Text:=FloatToStr(StrToFloat(etCdivNReceivePowerC.Text)+StrToFloat(etCdivNFreeSpacePathLoss.Text)+StrToFloat(etCdivNOtherLosses.Text)-StrToFloat(etCdivNReceivePeakGain.Text)-StrToFloat(etCdivNReceiveRelativeGain.Text));
end;

procedure TfCdivN.etCdivNFreeSpacePathLossExit(Sender: TObject);
begin
    etCdivNReceivePowerC.Text:=FloatToStr(StrToFloat(etCdivNTransmitEIRP.Text)-StrToFloat(etCdivNFreeSpacePathLoss.Text)-StrToFloat(etCdivNOtherLosses.Text)+StrToFloat(etCdivNReceivePeakGain.Text)+StrToFloat(etCdivNReceiveRelativeGain.Text));
    etCdivNReceivePowerCExit(Sender);
    fCalculation.etPathLossFrequency.Text:=etCdivNFrequency.Text;
    fCalculation.rbPathLossUnitsMHz.Checked:=true;
    fCalculation.etPathLossFrequency.Enabled:=false;
    fCalculation.etPathLossPathLoss.Text:=etCdivNFreeSpacePathLoss.Text;
    fCalculation.btnPathLossDistanceClick(Sender);
end;

procedure TfCdivN.etCdivNOtherLossesExit(Sender: TObject);
begin
    etCdivNReceivePowerC.Text:=FloatToStr(StrToFloat(etCdivNTransmitEIRP.Text)-StrToFloat(etCdivNFreeSpacePathLoss.Text)-StrToFloat(etCdivNOtherLosses.Text)+StrToFloat(etCdivNReceivePeakGain.Text)+StrToFloat(etCdivNReceiveRelativeGain.Text));
    etCdivNReceivePowerCExit(Sender);
end;

procedure TfCdivN.etCdivNReceiveRelativeGainExit(Sender: TObject);
begin
    etCdivNReceivePowerC.Text:=FloatToStr(StrToFloat(etCdivNTransmitEIRP.Text)-StrToFloat(etCdivNFreeSpacePathLoss.Text)-StrToFloat(etCdivNOtherLosses.Text)+StrToFloat(etCdivNReceivePeakGain.Text)+StrToFloat(etCdivNReceiveRelativeGain.Text));
    etCdivNReceivePowerCExit(Sender);
    fCalculation.etTheta3dBPeakGain.Text:=etCdivNReceivePeakGain.Text;
    fCalculation.etTheta3dBEfficiency.Text:=FloatToStr(ReceiveEfficiency);
    fCalculation.btnTheta3dBHalfPowerBW.OnClick(Self);
    fCalculation.etGRelHalfPowerBW.Text:=fCalculation.etTheta3dBHalfPowerBW.Text;
    fCalculation.etGRelPeakGain.Text:=etCdivNReceivePeakGain.Text;
    fCalculation.etGRelEfficiency.Text:=FloatToStr(ReceiveEfficiency);
    fCalculation.etGRelRelativeGain.Text:=etCdivNReceiveRelativeGain.Text;
    fCalculation.etGRelHalfPowerBW.Enabled:=false;
    fCalculation.btnGRelOffaxisAngle.OnClick(Self);
end;

procedure TfCdivN.etCdivNNoiseNExit(Sender: TObject);
begin
    etCdivNCdivN.Text:=FloatToSTr(StrToFloat(etCdivNReceivePowerC.Text)-StrToFloat(etCdivNNoiseN.Text));
end;

procedure TfCdivN.etCdivNCdivNExit(Sender: TObject);
begin
    etCdivNReceivePowerC.Text:=FloatToStr(StrToFloat(etCdivNCdivN.Text)-StrToFloat(etCdivNNoiseN.Text));
    etCdivNTransmitEIRP.Text:=FloatToStr(StrToFloat(etCdivNReceivePowerC.Text)+StrToFloat(etCdivNFreeSpacePathLoss.Text)+StrToFloat(etCdivNOtherLosses.Text)-StrToFloat(etCdivNReceivePeakGain.Text)-StrToFloat(etCdivNReceiveRelativeGain.Text));
    etCdivNTransmitEIRPExit(Sender);    
end;

procedure TfCdivN.FormShow(Sender: TObject);
begin
    etCdivNFrequencyExit(Sender);
end;

end.
