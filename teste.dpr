program teste;

uses
  Vcl.Forms,
  U_principal in 'U_principal.pas' {frm_principal},
  U_dm in 'U_dm.pas' {dm: TDataModule},
  U_clientes in 'U_clientes.pas' {frm_clientes},
  U_produtos in 'U_produtos.pas' {frm_produtos},
  U_funcionarios in 'U_funcionarios.pas' {frm_funcionarios},
  U_pedidos in 'U_pedidos.pas' {frm_pedidos};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(Tfrm_principal, frm_principal);
  Application.CreateForm(Tdm, dm);
  Application.CreateForm(Tfrm_clientes, frm_clientes);
  Application.CreateForm(Tfrm_produtos, frm_produtos);
  Application.CreateForm(Tfrm_funcionarios, frm_funcionarios);
  Application.CreateForm(Tfrm_pedidos, frm_pedidos);
  Application.Run;
end.
