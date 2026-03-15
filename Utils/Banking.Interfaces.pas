unit Banking.Interfaces;

interface

type
  { Interface centralizada para evitar referências circulares entre View.Main e as sub-views. }
  IBankingView = interface
    ['{A1B2C3D4-E5F6-7890-1234-567890ABCDEF}']
    procedure AtualizarDados;
  end;

implementation

end.
