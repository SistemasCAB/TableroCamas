unit ModuloDatos;

interface

uses
  System.SysUtils, System.Classes, Data.DB, Data.Win.ADODB;

type
  Tdatos = class(TDataModule)
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  datos: Tdatos;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
