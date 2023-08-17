unit CdivNplusI;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, STButton;

type
  TfCdivNplusI = class(TForm)
    gbCdivNplusI: TGroupBox;
    Label80: TLabel;
    Label81: TLabel;
    Label82: TLabel;
    Label83: TLabel;
    Label84: TLabel;
    Label85: TLabel;
    Label87: TLabel;
    Label88: TLabel;
    Label86: TLabel;
    etCdivNplusIIdivN: TEdit;
    etCdivNplusICdivI: TEdit;
    etCdivNplusICdivNplusI: TEdit;
    BitBtn33: TBitBtn;
    etCdivNplusICdivN: TEdit;
    rbCdivNplusICdivN: TRadioButton;
    rbCdivNplusIIdivN: TRadioButton;
    STButton5: TSTButton;
    procedure BitBtn28Click(Sender: TObject);
    procedure BitBtn33Click(Sender: TObject);
    procedure etCdivNplusIIdivNExit(Sender: TObject);
    procedure etCdivNplusICdivNExit(Sender: TObject);
    procedure etCdivNplusICdivIExit(Sender: TObject);
    procedure etCdivNplusICdivNplusIExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fCdivNplusI: TfCdivNplusI;

implementation

uses CdivN,Math, Constants;

{$R *.dfm}

procedure TfCdivNplusI.BitBtn28Click(Sender: TObject);
begin
    fCdivN.etCdivNCdivN.Text:=etCdivNplusICdivN.Text;
    fCdivN.etCdivNCdivNExit(Sender);
    fCdivN.ShowModal;
end;

procedure TfCdivNplusI.BitBtn33Click(Sender: TObject);
begin
    fCdivN.ShowModal;
end;

procedure TfCdivNplusI.etCdivNplusIIdivNExit(Sender: TObject);
begin
    if  rbCdivNplusICdivN.Checked then
      begin
        etCdivNplusICdivI.Text:=FloatToStr(RoundTo(10*log10(Power(10,StrToFloat(etCdivNplusICdivN.Text)/10)/Power(10,StrToFloat(etCdivNplusIIdivN.Text)/10)),RoundToRange));
        etCdivNplusICdivNplusI.Text:=FloatToStr(RoundTo(10*log10(Power(10,StrToFloat(etCdivNplusICdivN.Text)/10)/(1+Power(10,StrToFloat(etCdivNplusIIdivN.Text)/10))),RoundToRange));
      end;
end;

procedure TfCdivNplusI.etCdivNplusICdivNExit(Sender: TObject);
begin
    if  rbCdivNplusIIdivN.Checked then
      begin
        etCdivNplusICdivI.Text:=FloatToStr(RoundTo(10*log10(Power(10,StrToFloat(etCdivNplusICdivN.Text)/10)/Power(10,StrToFloat(etCdivNplusIIdivN.Text)/10)),RoundToRange));
        etCdivNplusICdivNplusI.Text:=FloatToStr(RoundTo(10*log10(Power(10,StrToFloat(etCdivNplusICdivN.Text)/10)/(1+Power(10,StrToFloat(etCdivNplusIIdivN.Text)/10))),RoundToRange));
      end;
end;

procedure TfCdivNplusI.etCdivNplusICdivIExit(Sender: TObject);
begin
    if  rbCdivNplusICdivN.Checked then
      begin
        etCdivNplusIIdivN.Text:=FloatToStr(RoundTo(10*log10(Power(10,StrToFloat(etCdivNplusICdivN.Text)/10)/Power(10,StrToFloat(etCdivNplusICdivI.Text)/10)),RoundToRange));
        etCdivNplusICdivNplusI.Text:=FloatToStr(RoundTo(10*log10(Power(10,StrToFloat(etCdivNplusICdivN.Text)/10)/(1+Power(10,StrToFloat(etCdivNplusIIdivN.Text)/10))),RoundToRange));
      end
    else
        if  rbCdivNplusIIdivN.Checked then
          begin
            etCdivNplusICdivN.Text:=FloatToStr(RoundTo(10*log10(Power(10,StrToFloat(etCdivNplusICdivI.Text)/10)*Power(10,StrToFloat(etCdivNplusIIdivN.Text)/10)),RoundToRange));
            etCdivNplusICdivNplusI.Text:=FloatToStr(RoundTo(10*log10(Power(10,StrToFloat(etCdivNplusICdivN.Text)/10)/(1+Power(10,StrToFloat(etCdivNplusIIdivN.Text)/10))),RoundToRange));
          end;
end;

procedure TfCdivNplusI.etCdivNplusICdivNplusIExit(Sender: TObject);
begin
    if  rbCdivNplusICdivN.Checked then
      begin
        etCdivNplusIIdivN.Text:=FloatToStr(RoundTo(10*log10(Power(10,StrToFloat(etCdivNplusICdivN.Text)/10)/Power(10,StrToFloat(etCdivNplusICdivNplusI.Text)/10)-1),RoundToRange));
        etCdivNplusICdivI.Text:=FloatToStr(RoundTo(10*log10(Power(10,StrToFloat(etCdivNplusICdivN.Text)/10)/Power(10,StrToFloat(etCdivNplusIIdivN.Text)/10)),RoundToRange));
      end
    else
        if  rbCdivNplusIIdivN.Checked then
          begin
            etCdivNplusICdivN.Text:=FloatToStr(RoundTo(10*log10(Power(10,StrToFloat(etCdivNplusICdivNplusI.Text)/10)*(1+Power(10,StrToFloat(etCdivNplusIIdivN.Text)/10))),RoundToRange));
            etCdivNplusICdivI.Text:=FloatToStr(RoundTo(10*log10(Power(10,StrToFloat(etCdivNplusICdivN.Text)/10)/Power(10,StrToFloat(etCdivNplusIIdivN.Text)/10)),RoundToRange));
          end;
end;

procedure TfCdivNplusI.FormShow(Sender: TObject);
begin
    etCdivNplusIIdivNExit(Sender);
end;

end.
