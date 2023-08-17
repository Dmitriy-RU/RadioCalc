unit STButton;

interface
uses
  Windows, Messages, SysUtils,  Classes, Graphics, Controls,
   StdCtrls;
type
    TSTButton = class(TStaticText)
    private
        FOnMouseEnter : TNotifyEvent;
        FOnMouseLeave : TNotifyEvent;
        procedure CMMouseEnter(var AMsg: TMessage); message CM_MOUSEENTER;
        procedure CMMouseLeave(var AMsg: TMessage); message CM_MOUSELEAVE;
    published
        property OnMouseEnter : TNotifyEvent read FOnMouseEnter write FOnMouseEnter;
        property OnMouseLeave : TNotifyEvent read FOnMouseLeave write FOnMouseLeave;
    end;

procedure Register;

implementation

procedure TSTButton.CMMouseEnter(var AMsg: TMessage);
begin
    Color:=clActiveCaption;
    Font.Color:=clInactiveCaption;
    if Assigned(FOnMouseEnter) then
        FOnMouseEnter(Self);
end;

procedure TSTButton.CMMouseLeave(var AMsg: TMessage);
begin
    Color:=clBtnFace;
    Font.Color:=clWindowText;
    if Assigned(FOnMouseLeave) then
        FOnMouseLeave(Self);
end;

procedure Register;
begin
        RegisterComponents('Samples', [TSTButton]);
end;

end.
