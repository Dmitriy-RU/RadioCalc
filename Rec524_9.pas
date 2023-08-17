unit Rec524_9;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, STButton;

type
  TfRec524_9 = class(TForm)
    cbRanges: TComboBox;
    ComboBox1: TComboBox;
    ComboBox2: TComboBox;
    ComboBox3: TComboBox;
    ComboBox4: TComboBox;
    Label1: TLabel;
    Label2: TLabel;
    lbConstraints: TListBox;
    Label3: TLabel;
    Label4: TLabel;
    memoAngles: TMemo;
    STButton1: TSTButton;
    procedure cbRangesSelect(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fRec524_9: TfRec524_9;

implementation

{$R *.dfm}
Uses Math, Constants;
const
    dBWto4KHz=' ‰¡ (¬Ú/4  √ˆ)';
    dBWto40KHz=' ‰¡ (¬Ú/40  √ˆ)';
    dBW=' ‰¡¬Ú';

procedure TfRec524_9.cbRangesSelect(Sender: TObject);
begin
    ComboBox1.Visible:=false;
    ComboBox2.Visible:=false;
    ComboBox3.Visible:=false;
    ComboBox4.Visible:=false;
    case cbRanges.ItemIndex of
        0 : ComboBox1.Visible:=true;
        1 : ComboBox2.Visible:=true;
        2 : ComboBox3.Visible:=true;
        3 : ComboBox4.Visible:=true;
    end;
end;

procedure TfRec524_9.BitBtn2Click(Sender: TObject);
var
    i : integer;
begin
    lbConstraints.Items.Clear;
    for i:=1 to memoAngles.Lines.Count do
        case cbRanges.ItemIndex of
            0 : case ComboBox1.ItemIndex of
                    0 : if StrToFloat(memoAngles.Lines[i-1])<2.5 then
                            lbConstraints.Items.Add(SRec524_9Unknown)
                        else
                            if StrToFloat(memoAngles.Lines[i-1])<48 then
                                lbConstraints.Items.Add(FloatToStr(RoundTo(42-25*log10(StrToFloat(memoAngles.Lines[i-1])),-2))+dBWto40KHz)
                            else
                                if StrToFloat(memoAngles.Lines[i-1])<=180 then
                                    lbConstraints.Items.Add(FloatToStr(0)+dBWto40KHz)
                                else
                                    lbConstraints.Items.Add(SRec524_9Unknown);
                    1 : if StrToFloat(memoAngles.Lines[i-1])<2.5 then
                            lbConstraints.Items.Add(SRec524_9Unknown)
                        else
                            if StrToFloat(memoAngles.Lines[i-1])<48 then
                                lbConstraints.Items.Add(FloatToStr(RoundTo(45-25*log10(StrToFloat(memoAngles.Lines[i-1])),-2))+dBWto40KHz)
                            else
                                if StrToFloat(memoAngles.Lines[i-1])<=180 then
                                    lbConstraints.Items.Add(FloatToStr(3)+dBWto40KHz)
                                else
                                    lbConstraints.Items.Add(SRec524_9Unknown);
                    2 : if StrToFloat(memoAngles.Lines[i-1])<2.5 then
                            lbConstraints.Items.Add(SRec524_9Unknown)
                        else
                            if StrToFloat(memoAngles.Lines[i-1])<48 then
                                lbConstraints.Items.Add(FloatToStr(RoundTo(35-25*log10(StrToFloat(memoAngles.Lines[i-1])),-2))+dBWto4KHz)
                            else
                                if StrToFloat(memoAngles.Lines[i-1])<=180 then
                                    lbConstraints.Items.Add(FloatToStr(-7)+dBWto4KHz)
                                else
                                    lbConstraints.Items.Add(SRec524_9Unknown);
                end;
            1 : case ComboBox2.ItemIndex of
                    0 : if StrToFloat(memoAngles.Lines[i-1])<2.5 then
                            lbConstraints.Items.Add(SRec524_9Unknown)
                        else
                            if StrToFloat(memoAngles.Lines[i-1])<=7 then
                                lbConstraints.Items.Add(FloatToStr(RoundTo(32-25*log10(StrToFloat(memoAngles.Lines[i-1])),-2))+dBWto4KHz)
                            else
                                if StrToFloat(memoAngles.Lines[i-1])<=9.2 then
                                    lbConstraints.Items.Add(FloatToStr(11)+dBWto4KHz)
                                else
                                    if StrToFloat(memoAngles.Lines[i-1])<=48 then
                                        lbConstraints.Items.Add(FloatToStr(RoundTo(35-25*log10(StrToFloat(memoAngles.Lines[i-1])),-2))+dBWto4KHz)
                                    else
                                        if StrToFloat(memoAngles.Lines[i-1])<=180 then
                                            lbConstraints.Items.Add(FloatToStr(-7)+dBWto4KHz)
                                        else
                                            lbConstraints.Items.Add(SRec524_9Unknown);
                end;
            2 : case ComboBox3.ItemIndex of
                    0 : if StrToFloat(memoAngles.Lines[i-1])<2.5 then
                            lbConstraints.Items.Add(SRec524_9Unknown)
                        else
                            if StrToFloat(memoAngles.Lines[i-1])<=7 then
                                lbConstraints.Items.Add(FloatToStr(RoundTo(53-25*log10(StrToFloat(memoAngles.Lines[i-1])),-2))+dBW)
                            else
                                if StrToFloat(memoAngles.Lines[i-1])<=9.2 then
                                    lbConstraints.Items.Add(FloatToStr(32)+dBW)
                                else
                                    if StrToFloat(memoAngles.Lines[i-1])<=48 then
                                        lbConstraints.Items.Add(FloatToStr(RoundTo(56-25*log10(StrToFloat(memoAngles.Lines[i-1])),-2))+dBW)
                                    else
                                        if StrToFloat(memoAngles.Lines[i-1])<=180 then
                                            lbConstraints.Items.Add(FloatToStr(14)+dBW)
                                        else
                                            lbConstraints.Items.Add(SRec524_9Unknown);
                    1 : if StrToFloat(memoAngles.Lines[i-1])<2.5 then
                            lbConstraints.Items.Add(SRec524_9Unknown)
                        else
                            if StrToFloat(memoAngles.Lines[i-1])<=7 then
                                lbConstraints.Items.Add(FloatToStr(RoundTo(39-25*log10(StrToFloat(memoAngles.Lines[i-1])),-2))+dBWto40KHz)
                            else
                                if StrToFloat(memoAngles.Lines[i-1])<=9.2 then
                                    lbConstraints.Items.Add(FloatToStr(18)+dBWto40KHz)
                                else
                                    if StrToFloat(memoAngles.Lines[i-1])<=48 then
                                        lbConstraints.Items.Add(FloatToStr(RoundTo(42-25*log10(StrToFloat(memoAngles.Lines[i-1])),-2))+dBWto40KHz)
                                    else
                                        if StrToFloat(memoAngles.Lines[i-1])<=180 then
                                            lbConstraints.Items.Add(FloatToStr(0)+dBWto40KHz)
                                        else
                                            lbConstraints.Items.Add(SRec524_9Unknown);
                end;
            3 : case ComboBox4.ItemIndex of
                    0 : if StrToFloat(memoAngles.Lines[i-1])<2 then
                            lbConstraints.Items.Add(SRec524_9Unknown)
                        else
                            if StrToFloat(memoAngles.Lines[i-1])<=7 then
                                lbConstraints.Items.Add(FloatToStr(RoundTo(19-25*log10(StrToFloat(memoAngles.Lines[i-1])),-2))+dBWto40KHz)
                            else
                                if StrToFloat(memoAngles.Lines[i-1])<=9.2 then
                                    lbConstraints.Items.Add(FloatToStr(-2)+dBWto40KHz)
                                else
                                    if StrToFloat(memoAngles.Lines[i-1])<=48 then
                                        lbConstraints.Items.Add(FloatToStr(RoundTo(22-25*log10(StrToFloat(memoAngles.Lines[i-1])),-2))+dBWto40KHz)
                                    else
                                        if StrToFloat(memoAngles.Lines[i-1])<=180 then
                                            lbConstraints.Items.Add(FloatToStr(-10)+dBWto40KHz)
                                        else
                                            lbConstraints.Items.Add(SRec524_9Unknown);
                end;
        end;
end;

end.
