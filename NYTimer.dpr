program NYTimer;

uses
  Forms,
  Unit1 in 'Unit1.pas' {frmWidget};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TfrmWidget, frmWidget);
  Application.Run;
end.
