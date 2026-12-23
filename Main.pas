unit Main;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  uAntennaPatternEdit,
  Dialogs, StdCtrls, Buttons, Menus, ExtCtrls, ImgList, STButton, RxCombos,
  AboutForm,
  Mask, RXSpin,Math;

type
  TfMain = class(TForm)
    MainMenu1: TMainMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    StaticText1: TSTButton;
    StaticText2: TSTButton;
    StaticText3: TSTButton;
    StaticText4: TSTButton;
    StaticText5: TSTButton;
    StaticText6: TSTButton;
    StaticText7: TSTButton;
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    Panel4: TPanel;
    Image1: TImage;
    Image2: TImage;
    Image3: TImage;
    Image4: TImage;
    Panel5: TPanel;
    Panel6: TPanel;
    Panel7: TPanel;
    Panel8: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    BitBtn4: TBitBtn;
    BitBtn5: TBitBtn;
    BitBtn6: TBitBtn;
    BitBtn7: TBitBtn;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label1: TLabel;
    BitBtn8: TBitBtn;
    Label8: TLabel;
    N4: TMenuItem;
    N5: TMenuItem;
    procedure btnOffAxisGainClick(Sender: TObject);
    procedure btnArt22Click(Sender: TObject);
    procedure btnCalculatorClick(Sender: TObject);
    procedure btnArcOfVisiblityClick(Sender: TObject);
    procedure btnArticle21Click(Sender: TObject);
    procedure btnAzimuthElevAngleClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure N2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure BitBtn8Click(Sender: TObject);
    procedure N4Click(Sender: TObject);
    procedure N5Click(Sender: TObject);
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

procedure TfMain.FormCreate(Sender: TObject);
begin
    Application.HelpFile:=ExtractFilePath(Application.ExeName)+SHelpFile;
end;

procedure TfMain.btnArt22Click(Sender: TObject);
begin
    fArticle22.ShowModal;    
end;

procedure TfMain.btnCalculatorClick(Sender: TObject);
begin
    fCalculator.ShowModal;
end;

procedure TfMain.BitBtn8Click(Sender: TObject);
begin
//    AntennaPatternEdit.ShowModal;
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

procedure TfMain.N4Click(Sender: TObject);
begin
	Application.HelpSystem.ShowContextHelp(2, ExtractFilePath(Application.ExeName)+SHelpFile);
end;

procedure TfMain.N5Click(Sender: TObject);
begin
	fAboutBox.ShowModal;
end;

end.
