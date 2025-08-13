unit U_principal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Menus,U_clientes,U_produtos,U_funcionarios,U_pedidos;

type
  Tfrm_principal = class(TForm)
    MainMenu1: TMainMenu;
    Cadastros1: TMenuItem;
    Clientes1: TMenuItem;
    Produtos1: TMenuItem;
    Funcionrios1: TMenuItem;
    Pedidos1: TMenuItem;
    procedure Clientes1Click(Sender: TObject);
    procedure Produtos1Click(Sender: TObject);
    procedure Funcionrios1Click(Sender: TObject);
    procedure Pedidos1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frm_principal: Tfrm_principal;

implementation

{$R *.dfm}

procedure Tfrm_principal.Clientes1Click(Sender: TObject);
begin
        frm_clientes.Show;
end;

procedure Tfrm_principal.Funcionrios1Click(Sender: TObject);
begin
      frm_funcionarios.Show;
end;

procedure Tfrm_principal.Pedidos1Click(Sender: TObject);
begin
      frm_pedidos.Show;
end;

procedure Tfrm_principal.Produtos1Click(Sender: TObject);
begin
      frm_produtos.Show;
end;

end.
