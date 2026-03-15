program BancoAthens;

uses
  Vcl.Forms,
  TelaLogin in 'TelaLogin.pas' {TelaDeLogin};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;

  Application.CreateForm(TTelaDeLogin, TelaDeLogin);
  Application.Run;
end.

