unit Calculator;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, Menus, ExtCtrls;

type
  TfCalculator = class(TForm)
    btndbabs: TBitBtn;
    btngmax: TBitBtn;
    btnfreqwave: TBitBtn;
    btntheta3db: TBitBtn;
    btnspreadloss: TBitBtn;
    btngrel: TBitBtn;
    btnpathloss: TBitBtn;
    btnGdivT: TBitBtn;
    btnnoisetemp: TBitBtn;
    btncdivn: TBitBtn;
    btncdivnplusi: TBitBtn;
    btnpfd: TBitBtn;
    btnperiod: TBitBtn;
    btnangles: TBitBtn;
    BitBtn1: TBitBtn;
    MainMenu1: TMainMenu;
    N1: TMenuItem;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Bevel1: TBevel;
    Bevel2: TBevel;
    Bevel3: TBevel;
    procedure btndbabsClick(Sender: TObject);
    procedure btngmaxClick(Sender: TObject);
    procedure btnfreqwaveClick(Sender: TObject);
    procedure btntheta3dbClick(Sender: TObject);
    procedure btnspreadlossClick(Sender: TObject);
    procedure btngrelClick(Sender: TObject);
    procedure btnpathlossClick(Sender: TObject);
    procedure btnGdivTClick(Sender: TObject);
    procedure btnnoisetempClick(Sender: TObject);
    procedure btncdivnClick(Sender: TObject);
    procedure btncdivnplusiClick(Sender: TObject);
    procedure btnpfdClick(Sender: TObject);
    procedure btnperiodClick(Sender: TObject);
    procedure btnanglesClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fCalculator: TfCalculator;

implementation

uses Calculation, CdivN, CdivNplusI, Constants, PFD;

{$R *.dfm}

procedure TfCalculator.btndbabsClick(Sender: TObject);
begin
    fCalculation.Caption:=SdBAbsTitle;
    fCalculation.pcCalculation.ActivePage:=fCalculation.tsdBAbs;
    fCalculation.ShowModal;
end;

procedure TfCalculator.btngmaxClick(Sender: TObject);
begin
    fCalculation.Caption:=SGMaxTitle;
    fCalculation.pcCalculation.ActivePage:=fCalculation.tsGmax;
    fCalculation.ShowModal;
end;

procedure TfCalculator.btnfreqwaveClick(Sender: TObject);
begin
    fCalculation.Caption:=SFreqWaveTitle;
    fCalculation.pcCalculation.ActivePage:=fCalculation.tsFreqWave;
    fCalculation.ShowModal;
end;

procedure TfCalculator.btntheta3dbClick(Sender: TObject);
begin
    fCalculation.Caption:=STheta3dBTitle;
    fCalculation.pcCalculation.ActivePage:=fCalculation.tsTheta3dB;
    fCalculation.ShowModal;
end;

procedure TfCalculator.btnspreadlossClick(Sender: TObject);
begin
    fCalculation.Caption:=SSpreadLossTitle;
    fCalculation.pcCalculation.ActivePage:=fCalculation.tsSpreadLoss;
    fCalculation.ShowModal;
end;

procedure TfCalculator.btngrelClick(Sender: TObject);
begin
    fCalculation.etGRelPeakGain.Text:=fCalculation.etGmaxPeakGain.Text;
    fCalculation.etGRelEfficiency.Text:=fCalculation.etGmaxEfficiency.Text;
    fCalculation.Caption:=SGRelTitle;
    fCalculation.pcCalculation.ActivePage:=fCalculation.tsGRel;
    fCalculation.ShowModal;
end;

procedure TfCalculator.btnpathlossClick(Sender: TObject);
begin
    fCalculation.Caption:=SPathLossTitle;
    fCalculation.pcCalculation.ActivePage:=fCalculation.tsPathLoss;
    fCalculation.ShowModal;
end;

procedure TfCalculator.btnGdivTClick(Sender: TObject);
begin
    fCalculation.Caption:=SGdivTTitle;
    fCalculation.pcCalculation.ActivePage:=fCalculation.tsGdivT;
    fCalculation.ShowModal;
end;

procedure TfCalculator.btnnoisetempClick(Sender: TObject);
begin
    fCalculation.Caption:=SNoiseTempTitle;
    fCalculation.pcCalculation.ActivePage:=fCalculation.tsNoiseTemp;
    fCalculation.ShowModal;
end;

procedure TfCalculator.btncdivnClick(Sender: TObject);
begin
    fCdivN.ShowModal;
end;

procedure TfCalculator.btncdivnplusiClick(Sender: TObject);
begin
    fCdivNplusI.ShowModal;
end;

procedure TfCalculator.btnpfdClick(Sender: TObject);
begin
    fPFD.ShowModal;
end;

procedure TfCalculator.btnperiodClick(Sender: TObject);
begin
    fCalculation.Caption:=SPeriodTitle;
    fCalculation.pcCalculation.ActivePage:=fCalculation.tsPeriod;
    fCalculation.ShowModal;
end;

procedure TfCalculator.btnanglesClick(Sender: TObject);
begin
    fCalculation.Caption:=SAnglesTitle;
    fCalculation.pcCalculation.ActivePage:=fCalculation.tsAngles;
    fCalculation.ShowModal;
end;

end.
