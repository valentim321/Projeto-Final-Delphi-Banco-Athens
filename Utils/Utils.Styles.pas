unit Utils.Styles;

interface

uses
  System.UITypes, Vcl.Graphics, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.Controls, Vcl.Forms, Winapi.Windows;

type
  TAthensStyles = class
  public
    // Definição de Cores Padrão (VCL usa TColor em formato BGR)
    const
      COLOR_PRIMARY   = TColor($ED622D); // Azul Athens
      COLOR_BG_LIGHT  = TColor($FAF7F5); // Cinza Fundo
      COLOR_TEXT_SEC  = TColor($A6948A);
      COLOR_WHITE     = clWhite;

    // Métodos de Estilização Adaptados para VCL
    class procedure ApplyFormBackground(AForm: TForm);
    class procedure ApplyCardStyle(APanel: TPanel);
    class procedure ApplyPrimaryButtonStyle(AButton: TButton);
    class procedure ApplyEditStyle(AEdit: TEdit; const APlaceholder: string; IsPassword: Boolean = False);
    class procedure ApplyLabelStyle(ALabel: TLabel; IsBold: Boolean = False);
    class procedure MakeRounded(AControl: TWinControl; ARadius: Integer);
  end;

implementation

class procedure TAthensStyles.ApplyFormBackground(AForm: TForm);
begin
  AForm.Color := COLOR_BG_LIGHT;
end;

class procedure TAthensStyles.ApplyCardStyle(APanel: TPanel);
begin
  APanel.ParentBackground := False;
  APanel.Color := COLOR_WHITE;
  APanel.BevelOuter := bvNone;
  APanel.BorderStyle := bsNone;

  // Aplica bordas arredondadas ao painel central
  MakeRounded(APanel, 20);
end;

class procedure TAthensStyles.ApplyPrimaryButtonStyle(AButton: TButton);
begin
  // Para um botão azul como o da imagem em VCL, o ideal seria um TPanel ou um componente de terceiros.
  AButton.Font.Style := [fsBold];
end;

class procedure TAthensStyles.ApplyEditStyle(AEdit: TEdit; const APlaceholder: string; IsPassword: Boolean = False);
begin
  // Em VCL (Delphi moderno), usamos TextHint para o efeito de placeholder
  AEdit.TextHint := APlaceholder;
  if IsPassword then
    AEdit.PasswordChar := '*'
  else
    AEdit.PasswordChar := #0;
end;

class procedure TAthensStyles.ApplyLabelStyle(ALabel: TLabel; IsBold: Boolean = False);
begin
  ALabel.Font.Name := 'Segoe UI';
  if IsBold then
  begin
    ALabel.Font.Style := [fsBold];
    ALabel.Font.Size := 10;
  end
  else
  begin
    ALabel.Font.Style := [];
    ALabel.Font.Size := 9;
  end;
end;

class procedure TAthensStyles.MakeRounded(AControl: TWinControl; ARadius: Integer);
var
  R: HRGN;
begin
  // Função que utiliza a API do Windows para criar a região arredondada
  R := CreateRoundRectRgn(0, 0, AControl.Width, AControl.Height, ARadius, ARadius);
  SetWindowRgn(AControl.Handle, R, True);
end;

end.
