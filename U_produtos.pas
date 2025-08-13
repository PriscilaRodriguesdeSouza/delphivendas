unit U_produtos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.Buttons, Vcl.DBCtrls,
  Vcl.Grids, Vcl.DBGrids, Vcl.StdCtrls, Vcl.Mask, Vcl.ExtCtrls,U_dm;

type
  Tfrm_produtos = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    edt_id: TDBEdit;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    edt_descricao: TDBEdit;
    edt_preco: TDBEdit;
    edt_estoque: TDBEdit;
    grid_produtos: TDBGrid;
    DBNavigator1: TDBNavigator;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frm_produtos: Tfrm_produtos;

implementation

{$R *.dfm}

end.
