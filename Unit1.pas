unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, DateUtils, JPEG;

type
  TfrmWidget = class(TForm)
    lblCountDown: TLabel;
    Timer1: TTimer;
    lblTime: TLabel;
    ImgHat: TImage;
    ImgHat2: TImage;
    procedure FormCreate(Sender: TObject);
    procedure FormMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure Timer1Timer(Sender: TObject);
    procedure lblCountDownMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
  private
    { Private declarations }
    procedure UpdateCountdown;
  public
    { Public declarations }
  end;

var
  frmWidget: TfrmWidget;

implementation

{$R *.dfm}

procedure TfrmWidget.FormCreate(Sender: TObject);
var
  ImagePath: string;
begin
  ImagePath := ExtractFilePath(Application.ExeName) + 'nyhat.jpg';

  if FileExists(ImagePath) then
    ImgHat.Picture.LoadFromFile(ImagePath);
  if FileExists(ImagePath) then
    ImgHat2.Picture.LoadFromFile(ImagePath);

  AlphaBlend := True;
  AlphaBlendValue := 220;

  UpdateCountdown;
end;

procedure TfrmWidget.UpdateCountdown;
var
  NowDT, NewYear: TDateTime;
  Remaining: TDateTime;
  Days, Hours, Minutes, Seconds: Integer;
begin
  NowDT := Now;

  //1 января следующего года, 00:00:00
  NewYear := EncodeDateTime(YearOf(NowDT) + 1, 1, 1, 0, 0, 0, 0);

  Remaining := NewYear - NowDT;

  Days := Trunc(Remaining);
  Remaining := Remaining - Days;

  Hours := Trunc(Remaining * 24);
  Remaining := Remaining - Hours / 24;

  Minutes := Trunc(Remaining * 24 * 60);
  Remaining := Remaining - Minutes / (24 * 60);

  Seconds := Trunc(Remaining * 24 * 60 * 60);

  //lblCountDown.Caption := Format('До Нового года'#13#10 + '%d дн. %d ч. %d мин. d% сек.', [Days, Hours, Minutes, Seconds]);
    lblTime.Caption := Format('%d:%.2d:%.2d:%.2d', [Days, Hours, Minutes, Seconds]);
  end;

procedure TfrmWidget.Timer1Timer(Sender: TObject);
begin
  UpdateCountdown;
end;

procedure TfrmWidget.FormMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  if Button = mbLeft then
  begin
    ReleaseCapture;
    Perform(WM_SYSCOMMAND, $F012, 0);
  end;
end;


procedure TfrmWidget.lblCountDownMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if Button = mbLeft then
  begin
    ReleaseCapture;
    Perform(WM_SYSCOMMAND, $F012, 0);
  end;
end;

end.
