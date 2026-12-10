program Zalgo4Delphi;

uses
  System.StartUpCopy,
  FMX.Forms,
  ZalgoMain in 'ZalgoMain.pas' {frmZalgo},
  Zalgo in 'Zalgo.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TfrmZalgo, frmZalgo);
  Application.Run;
end.
