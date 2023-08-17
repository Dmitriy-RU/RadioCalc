unit PFD;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, STButton;

type
  TfPFD = class(TForm)
    gbPFDFrequency: TGroupBox;
    Label89: TLabel;
    Label90: TLabel;
    etPFDFrequency: TEdit;
    gbPFDTransmitter: TGroupBox;
    Label91: TLabel;
    Label92: TLabel;
    Label93: TLabel;
    Label94: TLabel;
    Label95: TLabel;
    Label96: TLabel;
    Label97: TLabel;
    Label98: TLabel;
    etPFDTransmitPower: TEdit;
    etPFDTransmitPeakGain: TEdit;
    etPFDTransmitRelativeGain: TEdit;
    etPFDTransmitEIRP: TEdit;
    gbPFDPath: TGroupBox;
    Label99: TLabel;
    Label100: TLabel;
    Label101: TLabel;
    Label102: TLabel;
    etPFDSpreadingFactor: TEdit;
    etPFDOtherLosses: TEdit;
    gbPFDReceiver: TGroupBox;
    Label103: TLabel;
    Label104: TLabel;
    Label105: TLabel;
    Label106: TLabel;
    etPFDReceivePeakGain: TEdit;
    etPFDReceiveRelativeGain: TEdit;
    cbPFDIncludeReceiveGain: TCheckBox;
    gbPFDPFD: TGroupBox;
    Label107: TLabel;
    Label108: TLabel;
    etPFDPFD: TEdit;
    lPFDReceivedEPFD: TLabel;
    STButton1: TSTButton;
    STButton2: TSTButton;
    STButton3: TSTButton;
    STButton4: TSTButton;
    btnPFDReceivePeakGain: TSTButton;
    btnPFDReceiveRelativeGain: TSTButton;
    procedure BitBtn36Click(Sender: TObject);
    procedure BitBtn37Click(Sender: TObject);
    procedure BitBtn38Click(Sender: TObject);
    procedure BitBtn39Click(Sender: TObject);
    procedure btnPFDReceivePeakGainClick(Sender: TObject);
    procedure btnPFDReceiveRelativeGainClick(Sender: TObject);
    procedure etPFDFrequencyExit(Sender: TObject);
    procedure etPFDTransmitPeakGainExit(Sender: TObject);
    procedure etPFDReceivePeakGainExit(Sender: TObject);
    procedure etPFDTransmitEIRPExit(Sender: TObject);
    procedure etPFDTransmitPowerExit(Sender: TObject);
    procedure etPFDTransmitRelativeGainExit(Sender: TObject);
    procedure etPFDSpreadingFactorExit(Sender: TObject);
    procedure etPFDOtherLossesExit(Sender: TObject);
    procedure etPFDReceiveRelativeGainExit(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cbPFDIncludeReceiveGainClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    TransmitEfficiency, ReceiveEfficiency : double;
  end;

var
  fPFD: TfPFD;

implementation

uses Calculation, Constants;

{$R *.dfm}

procedure TfPFD.BitBtn36Click(Sender: TObject);
begin
    fCalculation.Caption:=SFreqWaveTitle;
    fCalculation.pcCalculation.ActivePage:=fCalculation.tsFreqWave;
    fCalculation.etFreqWaveFrequency.Text:=etPFDFrequency.Text;
    fCalculation.btnFreqWaveFreqtoWave.OnClick(Self);
    fCalculation.rbFreqWaveUnitsMHz.Checked:=true;
    fCalculation.gbFreqWaveUnits.Enabled:=false;
    fCalculation.ShowModal;
    if CompareStr(fCalculation.etFreqWaveFrequency.Text,etPFDFrequency.Text)<>0 then
      begin
        etPFDFrequency.Text:=fCalculation.etFreqWaveFrequency.Text;
        etPFDFrequencyExit(Sender);
      end;
    fCalculation.gbFreqWaveUnits.Enabled:=true;
end;

procedure TfPFD.BitBtn37Click(Sender: TObject);
begin
    fCalculation.etGmaxFrequency.Text:=etPFDFrequency.Text;
    fCalculation.rbGmaxUnitsMHz.Checked:=true;
    fCalculation.etGmaxPeakGain.Text:=etPFDTransmitPeakGain.Text;
    fCalculation.etGmaxEfficiency.Text:=FloatToStr(TransmitEfficiency);
    fCalculation.btnGMaxDishSize.OnClick(Self);
    fCalculation.etGMaxFrequency.Enabled:=false;
    fCalculation.gbGMaxUnits.Enabled:=false;
    fCalculation.Caption:=SGMaxTitle;
    fCalculation.pcCalculation.ActivePage:=fCalculation.tsGmax;
    fCalculation.ShowModal;
    if CompareText(fCalculation.etGmaxPeakGain.Text,etPFDTransmitPeakGain.Text)<>0 then
      begin
        etPFDTransmitPeakGain.Text:=fCalculation.etGmaxPeakGain.Text;
        etPFDTransmitPeakGainExit(Sender);
      end;
    TransmitEfficiency:=StrToFloat(fCalculation.etGmaxEfficiency.Text);
    fCalculation.etGMaxFrequency.Enabled:=true;
    fCalculation.gbGMaxUnits.Enabled:=true;
end;

procedure TfPFD.BitBtn38Click(Sender: TObject);
begin
    fCalculation.etTheta3dBPeakGain.Text:=etPFDTransmitPeakGain.Text;
    fCalculation.etTheta3dBEfficiency.Text:=FloatToStr(TransmitEfficiency);
    fCalculation.btnTheta3dBHalfPowerBW.OnClick(Self);
    fCalculation.etGRelHalfPowerBW.Text:=fCalculation.etTheta3dBHalfPowerBW.Text;
    fCalculation.etGRelPeakGain.Text:=etPFDTransmitPeakGain.Text;
    fCalculation.etGRelEfficiency.Text:=FloatToStr(TransmitEfficiency);
    fCalculation.etGRelRelativeGain.Text:=etPFDTransmitRelativeGain.Text;
    fCalculation.btnGRelOffaxisAngle.OnClick(Self);
//    fCalculation.etGRelHalfPowerBW.Enabled:=false;
    fCalculation.Caption:=SGRelTitle;
    fCalculation.pcCalculation.ActivePage:=fCalculation.tsGRel;
    fCalculation.ShowModal;
    if CompareText(fCalculation.etGRelRelativeGain.Text,etPFDTransmitRelativeGain.Text)<>0 then
      begin
        etPFDTransmitRelativeGain.Text:=fCalculation.etGRelRelativeGain.Text;
        etPFDTransmitRelativeGainExit(Sender);
      end;
//    fCalculation.etGRelHalfPowerBW.Enabled:=true;
end;

procedure TfPFD.BitBtn39Click(Sender: TObject);
begin
    fCalculation.etSpreadLossSpreadingLoss.Text:=etPFDSpreadingFactor.Text;
    fCalculation.btnSpreadLossDistanceClick(Sender);
    fCalculation.Caption:=SSpreadLossTitle;
    fCalculation.pcCalculation.ActivePage:=fCalculation.tsSpreadLoss;
    fCalculation.ShowModal;
    if CompareText(fCalculation.etSpreadLossSpreadingLoss.Text,etPFDSpreadingFactor.Text)<>0 then
      begin
        etPFDSpreadingFactor.Text:=fCalculation.etSpreadLossSpreadingLoss.Text;
        etPFDSpreadingFactorExit(Sender);
      end;
end;

procedure TfPFD.btnPFDReceivePeakGainClick(Sender: TObject);
begin
    fCalculation.etGmaxFrequency.Text:=etPFDFrequency.Text;
    fCalculation.rbGmaxUnitsMHz.Checked:=true;
    fCalculation.etGmaxPeakGain.Text:=etPFDReceivePeakGain.Text;
    fCalculation.etGmaxEfficiency.Text:=FloatToStr(ReceiveEfficiency);
    fCalculation.btnGMaxDishSize.OnClick(Self);
    fCalculation.etGMaxFrequency.Enabled:=false;
    fCalculation.gbGMaxUnits.Enabled:=false;
    fCalculation.Caption:=SGMaxTitle;
    fCalculation.pcCalculation.ActivePage:=fCalculation.tsGmax;
    fCalculation.ShowModal;
    if CompareText(fCalculation.etGmaxPeakGain.Text,etPFDReceivePeakGain.Text)<>0 then
      begin
        etPFDReceivePeakGain.Text:=fCalculation.etGmaxPeakGain.Text;
        etPFDReceivePeakGainExit(Sender);
      end;
    ReceiveEfficiency:=StrToFloat(fCalculation.etGmaxEfficiency.Text);
    fCalculation.etGMaxFrequency.Enabled:=true;
    fCalculation.gbGMaxUnits.Enabled:=true;
end;

procedure TfPFD.btnPFDReceiveRelativeGainClick(Sender: TObject);
begin
    fCalculation.etTheta3dBPeakGain.Text:=etPFDReceivePeakGain.Text;
    fCalculation.etTheta3dBEfficiency.Text:=FloatToStr(ReceiveEfficiency);
    fCalculation.btnTheta3dBHalfPowerBW.OnClick(Self);
    fCalculation.etGRelHalfPowerBW.Text:=fCalculation.etTheta3dBHalfPowerBW.Text;
    fCalculation.etGRelPeakGain.Text:=etPFDReceivePeakGain.Text;
    fCalculation.etGRelEfficiency.Text:=FloatToStr(ReceiveEfficiency);
    fCalculation.etGRelRelativeGain.Text:=etPFDReceiveRelativeGain.Text;
    fCalculation.btnGRelOffaxisAngle.OnClick(Self);
//    fCalculation.etGRelHalfPowerBW.Enabled:=false;
    fCalculation.Caption:=SGRelTitle;
    fCalculation.pcCalculation.ActivePage:=fCalculation.tsGRel;
    fCalculation.ShowModal;
    if CompareText(fCalculation.etGRelRelativeGain.Text,etPFDReceiveRelativeGain.Text)<>0 then
      begin
        etPFDReceiveRelativeGain.Text:=fCalculation.etGRelRelativeGain.Text;
        etPFDReceiveRelativeGainExit(Sender);
      end;
//    fCalculation.etGRelHalfPowerBW.Enabled:=true;
end;

procedure TfPFD.etPFDFrequencyExit(Sender: TObject);
begin
    fCalculation.etGMaxFrequency.Text:=etPFDFrequency.Text;

    fCalculation.etFreqWaveFrequency.Text:=etPFDFrequency.Text;
    fCalculation.btnFreqWaveFreqtoWave.OnClick(Self);

    fCalculation.etGmaxEfficiency.Text:=FloatToStr(TransmitEfficiency);
    fCalculation.btnGmaxPeakGainClick(Sender);
    etPFDTransmitPeakGain.Text:=fCalculation.etGmaxPeakGain.Text;
    etPFDTransmitPeakGainExit(Sender);

    fCalculation.etGmaxEfficiency.Text:=FloatToStr(ReceiveEfficiency);
    fCalculation.btnGmaxPeakGainClick(Sender);
    etPFDReceivePeakGain.Text:=fCalculation.etGmaxPeakGain.Text;
    etPFDReceivePeakGainExit(Sender);
end;

procedure TfPFD.etPFDTransmitPeakGainExit(Sender: TObject);
begin
    etPFDTransmitEIRP.Text:=FloatToStr(StrToFloat(etPFDTransmitPower.Text)+StrToFloat(etPFDTransmitPeakGain.Text)+StrToFloat(etPFDTransmitRelativeGain.Text));
    etPFDTransmitEIRPExit(Sender);

    fCalculation.etGmaxFrequency.Text:=etPFDFrequency.Text;
    fCalculation.rbGmaxUnitsMHz.Checked:=true;
    fCalculation.etGmaxPeakGain.Text:=etPFDTransmitPeakGain.Text;
    fCalculation.etGmaxEfficiency.Text:=FloatToStr(TransmitEfficiency);
    fCalculation.btnGMaxDishSize.OnClick(Self);
end;

procedure TfPFD.etPFDReceivePeakGainExit(Sender: TObject);
begin
    //

    fCalculation.etGmaxFrequency.Text:=etPFDFrequency.Text;
    fCalculation.rbGmaxUnitsMHz.Checked:=true;
    fCalculation.etGmaxPeakGain.Text:=etPFDReceivePeakGain.Text;
    fCalculation.etGmaxEfficiency.Text:=FloatToStr(ReceiveEfficiency);
    fCalculation.btnGMaxDishSize.OnClick(Self);
end;

procedure TfPFD.etPFDTransmitEIRPExit(Sender: TObject);
begin
    etPFDTransmitPower.Text:=FloatToSTr(StrToFloat(etPFDTransmitEIRP.Text)-StrToFloat(etPFDTransmitPeakGain.Text)-StrToFloat(etPFDTransmitRelativeGain.Text));
    etPFDPFD.Text:=FloatToStr(StrToFloat(etPFDTransmitEIRP.Text)-StrToFloat(etPFDSpreadingFactor.Text)-StrToFloat(etPFDOtherLosses.Text));
    if cbPFDIncludeReceiveGain.Checked then
        etPFDPFD.Text:=FloatToStr(StrToFloat(etPFDPFD.Text)+StrToFloat(etPFDReceiveRelativeGain.Text));
end;

procedure TfPFD.etPFDTransmitPowerExit(Sender: TObject);
begin
    etPFDTransmitEIRP.Text:=FloatToStr(StrToFloat(etPFDTransmitPower.Text)+StrToFloat(etPFDTransmitPeakGain.Text)+StrToFloat(etPFDTransmitRelativeGain.Text));
    etPFDTransmitEIRPExit(Sender);
end;

procedure TfPFD.etPFDTransmitRelativeGainExit(Sender: TObject);
begin
    etPFDTransmitEIRP.Text:=FloatToStr(StrToFloat(etPFDTransmitPower.Text)+StrToFloat(etPFDTransmitPeakGain.Text)+StrToFloat(etPFDTransmitRelativeGain.Text));
    etPFDTransmitEIRPExit(Sender);

    fCalculation.etTheta3dBPeakGain.Text:=etPFDTransmitPeakGain.Text;
    fCalculation.etTheta3dBEfficiency.Text:=FloatToStr(TransmitEfficiency);
    fCalculation.btnTheta3dBHalfPowerBW.OnClick(Self);
    fCalculation.etGRelHalfPowerBW.Text:=fCalculation.etTheta3dBHalfPowerBW.Text;
    fCalculation.etGRelPeakGain.Text:=etPFDTransmitPeakGain.Text;
    fCalculation.etGRelEfficiency.Text:=FloatToStr(TransmitEfficiency);
    fCalculation.etGRelRelativeGain.Text:=etPFDTransmitRelativeGain.Text;
    fCalculation.btnGRelOffaxisAngle.OnClick(Self);
end;

procedure TfPFD.etPFDSpreadingFactorExit(Sender: TObject);
begin
    etPFDPFD.Text:=FloatToStr(StrToFloat(etPFDTransmitEIRP.Text)-StrToFloat(etPFDSpreadingFactor.Text)-StrToFloat(etPFDOtherLosses.Text));
    if cbPFDIncludeReceiveGain.Checked then
        etPFDPFD.Text:=FloatToStr(StrToFloat(etPFDPFD.Text)+StrToFloat(etPFDReceiveRelativeGain.Text));

    fCalculation.etSpreadLossSpreadingLoss.Text:=etPFDSpreadingFactor.Text;
    fCalculation.btnSpreadLossDistanceClick(Sender);
end;

procedure TfPFD.etPFDOtherLossesExit(Sender: TObject);
begin
    etPFDPFD.Text:=FloatToStr(StrToFloat(etPFDTransmitEIRP.Text)-StrToFloat(etPFDSpreadingFactor.Text)-StrToFloat(etPFDOtherLosses.Text));
    if cbPFDIncludeReceiveGain.Checked then
        etPFDPFD.Text:=FloatToStr(StrToFloat(etPFDPFD.Text)+StrToFloat(etPFDReceiveRelativeGain.Text));
end;

procedure TfPFD.etPFDReceiveRelativeGainExit(Sender: TObject);
begin
    etPFDPFD.Text:=FloatToStr(StrToFloat(etPFDTransmitEIRP.Text)-StrToFloat(etPFDSpreadingFactor.Text)-StrToFloat(etPFDOtherLosses.Text));
    if cbPFDIncludeReceiveGain.Checked then
        etPFDPFD.Text:=FloatToStr(StrToFloat(etPFDPFD.Text)+StrToFloat(etPFDReceiveRelativeGain.Text));

    fCalculation.etTheta3dBPeakGain.Text:=etPFDReceivePeakGain.Text;
    fCalculation.etTheta3dBEfficiency.Text:=FloatToStr(ReceiveEfficiency);
    fCalculation.btnTheta3dBHalfPowerBW.OnClick(Self);
    fCalculation.etGRelHalfPowerBW.Text:=fCalculation.etTheta3dBHalfPowerBW.Text;
    fCalculation.etGRelPeakGain.Text:=etPFDReceivePeakGain.Text;
    fCalculation.etGRelEfficiency.Text:=FloatToStr(ReceiveEfficiency);
    fCalculation.etGRelRelativeGain.Text:=etPFDReceiveRelativeGain.Text;
    fCalculation.btnGRelOffaxisAngle.OnClick(Self);
end;

procedure TfPFD.FormCreate(Sender: TObject);
begin
    TransmitEfficiency:=TxEfficiency;
    ReceiveEfficiency:=RxEfficiency;
end;

procedure TfPFD.cbPFDIncludeReceiveGainClick(Sender: TObject);
begin
    etPFDReceiveRelativeGain.Enabled:=(Sender as TCheckBox).Checked;
    lPFDReceivedEPFD.Visible:=(Sender as TCheckBox).Checked;
    btnPFDReceivePeakGain.Enabled:=(Sender as TCheckBox).Checked;
    btnPFDReceiveRelativeGain.Enabled:=(Sender as TCheckBox).Checked;
    etPFDPFD.Text:=FloatToStr(StrToFloat(etPFDTransmitEIRP.Text)-StrToFloat(etPFDSpreadingFactor.Text)-StrToFloat(etPFDOtherLosses.Text));
    if cbPFDIncludeReceiveGain.Checked then
        etPFDPFD.Text:=FloatToStr(StrToFloat(etPFDPFD.Text)+StrToFloat(etPFDReceiveRelativeGain.Text));
end;

procedure TfPFD.FormShow(Sender: TObject);
begin
    etPFDFrequencyExit(Sender);
end;

end.
