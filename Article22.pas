unit Article22;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons;

type
  TfArticle22 = class(TForm)
    BitBtn2: TBitBtn;
    gbArticle22: TGroupBox;
    etArticle22Gmax: TEdit;
    etArticle22Phi: TEdit;
    etArticle22Gain: TEdit;
    BitBtn1: TBitBtn;
    cbArticle22Pattern: TComboBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fArticle22: TfArticle22;

implementation

{$R *.dfm}
Uses Math, Constants;

procedure TfArticle22.BitBtn1Click(Sender: TObject);
var
    DdivL,Gmax,Gphi : double;
    G1,Phi,Phim,Phir : double;
begin
    Gmax:=StrToFloat(etArticle22Gmax.Text);
    Phi:=StrToFloat(etArticle22Phi.Text);
    DdivL:=Power(10,(Gmax-7.7)/20);
    G1:=2+15*log10(DdivL);
    Phim:=20*sqrt(Gmax-G1)/DdivL;
    Phir:=15.85*Power(DdivL,-0.6);
    if DdivL>=100 then
        if (Phi>=0) and (Phi<Phim) then
            Gphi:=Gmax-0.0025*sqr(DdivL*Phi)
        else
            if Phi<Phir then
                Gphi:=G1
            else
                if Phi<20 then
                    Gphi:=29-25*log10(Phi)
                else
                    if Phi<26.3 then
                        Gphi:=-3.5
                    else
                        if Phi<48 then
                            Gphi:=32-25*log10(Phi)
                        else
                            if Phi<=180 then
                                Gphi:=-10
                            else
                                raise EInvalidArgument.Create(SArticle22Error)
    else
        if DdivL>=42 then
            if (Phi>=0) and (Phi<Phim) then
                Gphi:=Gmax-0.0025*sqr(DdivL*Phi)
            else
                if Phi<(100/DdivL) then
                    Gphi:=G1
                else
                    if Phi<20 then
                        Gphi:=29-25*log10(Phi)
                    else
                        if Phi<26.3 then
                            Gphi:=-3.5
                        else
                            if Phi<48 then
                                Gphi:=32-25*log10(Phi)
                            else
                                if Phi<=180 then
                                    Gphi:=-10
                                else
                                    raise EInvalidArgument.Create(SArticle22Error)
        else
            if (Phi>=0) and (Phi<Phim) then
                Gphi:=Gmax-0.0025*sqr(DdivL*Phi)
            else
                if Phi<100/DdivL then
                    Gphi:=G1
                else
                    if Phi<48 then
                        Gphi:=32-25*log10(Phi)
                    else
                        if Phi<=180 then
                            Gphi:=-10
                        else
                            raise EInvalidArgument.Create(SArticle22Error);
    etArticle22Gain.Text:=FloatToStr(Gphi);
end;

end.
