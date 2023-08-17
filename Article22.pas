unit Article22;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, STButton;

type
  TfArticle22 = class(TForm)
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
    cbRanges: TComboBox;
    Label5: TLabel;
    cbType1: TComboBox;
    Label6: TLabel;
    cbType2: TComboBox;
    Label7: TLabel;
    Label8: TLabel;
    lbConstraints: TListBox;
    memoAngles: TMemo;
    STButton1: TSTButton;
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure cbRangesSelect(Sender: TObject);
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

const
    dBWto4KHz=' äÁ (Âò/4 ÊÃö)';
    dBWto40KHz=' äÁ (Âò/40 ÊÃö)';
    dBW=' äÁÂò';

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

procedure TfArticle22.BitBtn3Click(Sender: TObject);
var
    i : integer;
begin
    lbConstraints.Items.Clear;
    for i:=1 to memoAngles.Lines.Count do
        case cbRanges.ItemIndex of
            0 : case cbType1.ItemIndex of
                    0 : if StrToFloat(memoAngles.Lines[i-1])<3 then
                            lbConstraints.Items.Add(SArticle22Unknown)
                        else
                            if StrToFloat(memoAngles.Lines[i-1])<=7 then
                                lbConstraints.Items.Add(FloatToStr(RoundTo(56-25*log10(StrToFloat(memoAngles.Lines[i-1])),-2))+dBW)
                            else
                                if StrToFloat(memoAngles.Lines[i-1])<=9.2 then
                                    lbConstraints.Items.Add(FloatToStr(35)+dBW)
                                else
                                    if StrToFloat(memoAngles.Lines[i-1])<=48 then
                                        lbConstraints.Items.Add(FloatToStr(RoundTo(59-25*log10(StrToFloat(memoAngles.Lines[i-1])),-2))+dBW)
                                    else
                                        if StrToFloat(memoAngles.Lines[i-1])<=180 then
                                            lbConstraints.Items.Add(FloatToStr(17)+dBW)
                                        else
                                            lbConstraints.Items.Add(SArticle22Unknown);
                    1 : if StrToFloat(memoAngles.Lines[i-1])<3 then
                            lbConstraints.Items.Add(SArticle22Unknown)
                        else
                            if StrToFloat(memoAngles.Lines[i-1])<=7 then
                                lbConstraints.Items.Add(FloatToStr(RoundTo(56-25*log10(StrToFloat(memoAngles.Lines[i-1])),-2))+dBW)
                            else
                                if StrToFloat(memoAngles.Lines[i-1])<=9.2 then
                                    lbConstraints.Items.Add(FloatToStr(35)+dBW)
                                else
                                    if StrToFloat(memoAngles.Lines[i-1])<=48 then
                                        lbConstraints.Items.Add(FloatToStr(RoundTo(59-25*log10(StrToFloat(memoAngles.Lines[i-1])),-2))+dBW)
                                    else
                                        if StrToFloat(memoAngles.Lines[i-1])<=180 then
                                            lbConstraints.Items.Add(FloatToStr(17)+dBW)
                                        else
                                            lbConstraints.Items.Add(SArticle22Unknown);
                    2 : if StrToFloat(memoAngles.Lines[i-1])<3 then
                            lbConstraints.Items.Add(SArticle22Unknown)
                        else
                            if StrToFloat(memoAngles.Lines[i-1])<=7 then
                                lbConstraints.Items.Add(FloatToStr(RoundTo(42-25*log10(StrToFloat(memoAngles.Lines[i-1])),-2))+dBWto40KHz)
                            else
                                if StrToFloat(memoAngles.Lines[i-1])<=9.2 then
                                    lbConstraints.Items.Add(FloatToStr(21)+dBWto40KHz)
                                else
                                    if StrToFloat(memoAngles.Lines[i-1])<=48 then
                                        lbConstraints.Items.Add(FloatToStr(RoundTo(45-25*log10(StrToFloat(memoAngles.Lines[i-1])),-2))+dBWto40KHz)
                                    else
                                        if StrToFloat(memoAngles.Lines[i-1])<=180 then
                                            lbConstraints.Items.Add(FloatToStr(3)+dBWto40KHz)
                                        else
                                            lbConstraints.Items.Add(SArticle22Unknown);
                end;
            1 : case cbType1.ItemIndex of
                    0 : if StrToFloat(memoAngles.Lines[i-1])<3 then
                            lbConstraints.Items.Add(SArticle22Unknown)
                        else
                            if StrToFloat(memoAngles.Lines[i-1])<=7 then
                                lbConstraints.Items.Add(FloatToStr(RoundTo(28-25*log10(StrToFloat(memoAngles.Lines[i-1])),-2))+dBWto40KHz)
                            else
                                if StrToFloat(memoAngles.Lines[i-1])<=9.2 then
                                    lbConstraints.Items.Add(FloatToStr(7)+dBWto40KHz)
                                else
                                    if StrToFloat(memoAngles.Lines[i-1])<=48 then
                                        lbConstraints.Items.Add(FloatToStr(RoundTo(31-25*log10(StrToFloat(memoAngles.Lines[i-1])),-2))+dBWto40KHz)
                                    else
                                        if StrToFloat(memoAngles.Lines[i-1])<=180 then
                                            lbConstraints.Items.Add(FloatToStr(-1)+dBWto40KHz)
                                        else
                                            lbConstraints.Items.Add(SArticle22Unknown);
                end;
        end;
end;

procedure TfArticle22.cbRangesSelect(Sender: TObject);
begin
    cbType1.Visible:=false;
    cbType2.Visible:=false;
    case cbRanges.ItemIndex of
        0 : cbType1.Visible:=true;
        1 : cbType2.Visible:=true;
    end;
end;

end.
