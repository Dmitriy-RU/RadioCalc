program RadioCalculations;

uses
  Forms,
  Main in 'Main.pas' {fMain},
  Calculation in 'Calculation.pas' {fCalculation},
  Constants in 'Constants.pas',
  CdivN in 'CdivN.pas' {fCdivN},
  CdivNplusI in 'CdivNplusI.pas' {fCdivNplusI},
  PFD in 'PFD.pas' {fPFD},
  UResult in 'UResult.pas' {FResultForm},
  UMain in 'UMain.pas' {fOffaxis},
  Article22 in 'Article22.pas' {fArticle22},
  Calculator in 'Calculator.pas' {fCalculator},
  ArcOfVisibility in 'ArcOfVisibility.pas' {fArcOfVisibility},
  AzimuthElevationAngle in 'AzimuthElevationAngle.pas' {fAzimuthElevationAngle},
  Article21 in 'Article21.pas' {fArticle21},
  Rec524_9 in 'Rec524_9.pas' {fRec524_9},
  STButton in 'STButton.pas',
  AntennaPatternsCollection in '..\EmcTools\AntennaPatternsCollection.pas',
  MainMath in '..\..\units\MainMath.pas',
  VirtualKeys in '..\..\units\VirtualKeys.pas',
  uAntennaPatternEdit in '..\EmcTools\uAntennaPatternEdit.pas' {AntennaPatternEdit},
  AntennaPatterns in '..\EmcTools\AntennaPatterns.pas',
  AboutForm in '..\..\forms\AboutForm.pas' {fAboutBox},
  GlobalApplicationId in 'GlobalApplicationId.pas',
  LicenseClasses in '..\..\units\LicenseClasses.pas',
  HWID in '..\..\units\HWID.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TfMain, fMain);
  Application.CreateForm(TfCalculation, fCalculation);
  Application.CreateForm(TfCdivN, fCdivN);
  Application.CreateForm(TfCdivNplusI, fCdivNplusI);
  Application.CreateForm(TfPFD, fPFD);
  Application.CreateForm(TFResultForm, FResultForm);
  Application.CreateForm(TfOffaxis, fOffaxis);
  Application.CreateForm(TfArticle22, fArticle22);
  Application.CreateForm(TfCalculator, fCalculator);
  Application.CreateForm(TfArcOfVisibility, fArcOfVisibility);
  Application.CreateForm(TfAzimuthElevationAngle, fAzimuthElevationAngle);
  Application.CreateForm(TfArticle21, fArticle21);
  Application.CreateForm(TfRec524_9, fRec524_9);
  Application.CreateForm(TAntennaPatternEdit, AntennaPatternEdit);
  Application.CreateForm(TfAboutBox, fAboutBox);
  Application.Run;
end.
