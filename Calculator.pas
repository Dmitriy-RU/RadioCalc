unit Calculator;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, Menus, ExtCtrls, STButton;

type
  TfCalculator = class(TForm)
    btngrel: TBitBtn;
    MainMenu1: TMainMenu;
    N1: TMenuItem;
    STButton1: TSTButton;
    STButton2: TSTButton;
    STButton3: TSTButton;
    STButton4: TSTButton;
    STButton5: TSTButton;
    STButton6: TSTButton;
    STButton7: TSTButton;
    STButton8: TSTButton;
    STButton9: TSTButton;
    STButton10: TSTButton;
    STButton11: TSTButton;
    STButton12: TSTButton;
    STButton13: TSTButton;
    stHint: TStaticText;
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
    procedure N1Click(Sender: TObject);
    procedure STButton1MouseEnter(Sender: TObject);
    procedure STButton2MouseEnter(Sender: TObject);
    procedure STButton3MouseEnter(Sender: TObject);
    procedure STButton7MouseEnter(Sender: TObject);
    procedure STButton4MouseEnter(Sender: TObject);
    procedure STButton6MouseEnter(Sender: TObject);
    procedure STButton8MouseEnter(Sender: TObject);
    procedure STButton9MouseEnter(Sender: TObject);
    procedure STButton10MouseEnter(Sender: TObject);
    procedure STButton5MouseEnter(Sender: TObject);
    procedure STButton11MouseEnter(Sender: TObject);
    procedure STButton12MouseEnter(Sender: TObject);
    procedure STButton13MouseEnter(Sender: TObject);
    procedure STButton1MouseLeave(Sender: TObject);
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

procedure TfCalculator.N1Click(Sender: TObject);
begin
    Application.HelpFile:=ExtractFilePath(Application.ExeName)+SHelpFile;
    Application.HelpJump('');
end;

procedure TfCalculator.STButton1MouseEnter(Sender: TObject);
begin
    stHint.Caption:='Перевод абсолютных величин в относительные';
end;

procedure TfCalculator.STButton2MouseEnter(Sender: TObject);
begin
    stHint.Caption:='Перевод длины волны в частоту и обратно';
end;

procedure TfCalculator.STButton3MouseEnter(Sender: TObject);
begin
    stHint.Caption:='Расчет коэффициента усиления антенны';
end;

procedure TfCalculator.STButton7MouseEnter(Sender: TObject);
begin
    stHint.Caption:='Расчет шумовой температуры';
end;

procedure TfCalculator.STButton4MouseEnter(Sender: TObject);
begin
    stHint.Caption:='Расчет потерь распространения в свободном пространстве';
end;

procedure TfCalculator.STButton6MouseEnter(Sender: TObject);
begin
    stHint.Caption:='Расчет ширины диаграммы направленности по уровню половинной мощности';
end;

procedure TfCalculator.STButton8MouseEnter(Sender: TObject);
begin
    stHint.Caption:='Расчет потерь распространения';
end;

procedure TfCalculator.STButton9MouseEnter(Sender: TObject);
begin
    stHint.Caption:='Расчет периода обращения спутника';
end;

procedure TfCalculator.STButton10MouseEnter(Sender: TObject);
begin
    stHint.Caption:='Расчет угла видимости';
end;

procedure TfCalculator.STButton5MouseEnter(Sender: TObject);
begin
    stHint.Caption:='Расчет добротности на прием';
end;

procedure TfCalculator.STButton11MouseEnter(Sender: TObject);
begin
    stHint.Caption:='Бюджет радиолинии';
end;

procedure TfCalculator.STButton12MouseEnter(Sender: TObject);
begin
    stHint.Caption:='Расчет отношения сигнал/(шум+помеха) C/(N+I)';
end;

procedure TfCalculator.STButton13MouseEnter(Sender: TObject);
begin
    stHint.Caption:='Расчет плотности потока мощности';
end;

procedure TfCalculator.STButton1MouseLeave(Sender: TObject);
begin
    stHint.Caption:='';
end;

end.
