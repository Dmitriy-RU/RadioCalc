unit Main;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, Menus, ExtCtrls;

type
  TfMain = class(TForm)
    btnOffAxisGain: TBitBtn;
    btnArt22: TBitBtn;
    btnAzimuthElevAngle: TBitBtn;
    btnCalculator: TBitBtn;
    btnArcOfVisiblity: TBitBtn;
    btnArticle21: TBitBtn;
    BitBtn1: TBitBtn;
    MainMenu1: TMainMenu;
    N1: TMenuItem;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Bevel1: TBevel;
    Bevel2: TBevel;
    Bevel3: TBevel;
    Bevel4: TBevel;
    N2: TMenuItem;
    N3: TMenuItem;
    procedure btnOffAxisGainClick(Sender: TObject);
    procedure btnArt22Click(Sender: TObject);
    procedure btnCalculatorClick(Sender: TObject);
    procedure btnArcOfVisiblityClick(Sender: TObject);
    procedure btnArticle21Click(Sender: TObject);
    procedure btnAzimuthElevAngleClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure N2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fMain: TfMain;

implementation

uses Constants, UMain, Article22, Calculator, ArcOfVisibility, Article21,
  AzimuthElevationAngle, Rec524_9;

{$R *.dfm}

procedure TfMain.btnOffAxisGainClick(Sender: TObject);
begin
    fOffAxis.ShowModal;
end;

procedure TfMain.btnArt22Click(Sender: TObject);
begin
    fArticle22.ShowModal;    
end;

procedure TfMain.btnCalculatorClick(Sender: TObject);
begin
    fCalculator.ShowModal;
end;

procedure TfMain.btnArcOfVisiblityClick(Sender: TObject);
begin
    fArcOfVisibility.ShowModal;
end;

procedure TfMain.btnArticle21Click(Sender: TObject);
begin
    fArticle21.ShowModal;
end;

procedure TfMain.btnAzimuthElevAngleClick(Sender: TObject);
begin
    fAzimuthElevationAngle.ShowModal;
end;

procedure TfMain.BitBtn1Click(Sender: TObject);
begin
    fRec524_9.ShowModal;
end;

procedure TfMain.N2Click(Sender: TObject);
begin
    Close();
end;

end.
