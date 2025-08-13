unit U_pedidos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.Buttons, Vcl.DBCtrls,
  Vcl.StdCtrls, Vcl.Mask, Data.DB, Vcl.Grids, Vcl.DBGrids,U_dm;

type
  Tfrm_pedidos = class(TForm)

    DBLookupComboBox1: TDBLookupComboBox;
    DBEdit1: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    DBLookupComboBox2: TDBLookupComboBox;
    DBNavigator1: TDBNavigator;
    cmb_produto: TDBLookupComboBox;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    edt_preco: TDBEdit;
    edt_total: TDBEdit;
    Label7: TLabel;
    grid_itens: TDBGrid;
    DBNavigator2: TDBNavigator;
    edt_qtde: TDBEdit;
    DBEdit2: TDBEdit;
    procedure edt_qtdeChange(Sender: TObject);
    procedure Edit1Change(Sender: TObject);
    procedure btn_additemClick(Sender: TObject);
    procedure DBEdit2Change(Sender: TObject);
    procedure AtualizaTotalPedido;
    procedure AtualizarTotalItens;



  private
    { Private declarations }


  public
    { Public declarations }
  end;

var
  frm_pedidos: Tfrm_pedidos;

implementation

{$R *.dfm}

procedure Tfrm_pedidos.btn_additemClick(Sender: TObject);
var
  preco, quantidade, total: Double;
begin
  // Garante que o pedido está salvo
  if dm.query_pedidos.State in [dsInsert, dsEdit] then
  begin
    dm.query_pedidos.Post;
    dm.query_pedidos.Refresh;
  end;

  if dm.query_pedidos.FieldByName('id').IsNull then
  begin
    ShowMessage('Erro: pedido não foi salvo corretamente.');
    Exit;
  end;

  // Validação dos campos
  if cmb_produto.KeyValue = null then
  begin
    ShowMessage('Selecione o produto.');
    Exit;
  end;

  if edt_qtde.Text = '' then
  begin
    ShowMessage('Informe a quantidade.');
    Exit;
  end;

  preco := StrToFloatDef(edt_preco.Text, 0);
  quantidade := StrToFloatDef(edt_qtde.Text, 0);
  total := preco * quantidade;

  // Adiciona item
  dm.query_pedidos_itens.Append;
  dm.query_pedidos_itens.FieldByName('pedido_id').AsInteger := dm.query_pedidos.FieldByName('id').AsInteger;
  dm.query_pedidos_itens.FieldByName('produto_id').AsInteger := cmb_produto.KeyValue;
  dm.query_pedidos_itens.FieldByName('quantidade').AsFloat := quantidade;
  dm.query_pedidos_itens.FieldByName('preco_unitario').AsFloat := preco;
  dm.query_pedidos_itens.FieldByName('total').AsFloat := total;
  dm.query_pedidos_itens.Post;

  // Filtro para mostrar só os itens do pedido atual
  dm.query_pedidos_itens.Filtered := False;
  dm.query_pedidos_itens.Filter := 'pedido_id = ' + dm.query_pedidos.FieldByName('id').AsString;
  dm.query_pedidos_itens.Filtered := True;

  // Limpa os campos
  edt_qtde.Clear;
  edt_preco.Clear;
  edt_total.Clear;
  cmb_produto.KeyValue := null;
end;


procedure Tfrm_pedidos.DBEdit2Change(Sender: TObject);
           var
  preco, quantidade, total: Double;
begin
  // Converte os textos para número
  if TryStrToFloat(edt_preco.Text, preco) and TryStrToFloat(edt_qtde.Text, quantidade) then
  begin
    total := preco * quantidade;
    edt_total.Text := FormatFloat('0.00', total);
  end
  else
    edt_total.Clear;
end;

procedure Tfrm_pedidos.Edit1Change(Sender: TObject);
      var
  preco, quantidade, total: Double;
begin
  // Converte os textos para número
  if TryStrToFloat(edt_preco.Text, preco) and TryStrToFloat(edt_qtde.Text, quantidade) then
  begin
    total := preco * quantidade;
    edt_total.Text := FormatFloat('0.00', total);
  end
  else
    edt_total.Clear;
end;

procedure Tfrm_pedidos.edt_qtdeChange(Sender: TObject);
var
  preco, quantidade, total: Double;
begin
  // Converte os textos para número
  if TryStrToFloat(edt_preco.Text, preco) and TryStrToFloat(edt_qtde.Text, quantidade) then
  begin
    total := preco * quantidade;
    edt_total.Text := FormatFloat('0.00', total);
  end
  else
    edt_total.Clear;
end;

procedure Tfrm_pedidos.AtualizaTotalPedido;
var
  total: Double;
begin
  total := 0;

  // Evita piscar na tela
  dm.query_pedidos_itens.DisableControls;
  try
    dm.query_pedidos_itens.First;
    while not dm.query_pedidos_itens.Eof do
    begin
      total := total + dm.query_pedidos_itens.FieldByName('total').AsFloat;
      dm.query_pedidos_itens.Next;
    end;
  finally
    dm.query_pedidos_itens.EnableControls;
  end;

  // Mostra o total no DBEdit
  edt_total.Text := FormatFloat('0.00', total);  // ou 'R$ #,##0.00' se quiser com símbolo
end;


procedure Tfrm_pedidos.AtualizarTotalItens;
var
  Total: Currency;
begin
  Total := 0;
  dm.query_pedidos_itens.DisableControls;
  try
    dm.query_pedidos_itens.First;
    while not dm.query_pedidos_itens.Eof do
    begin
      Total := Total + dm.query_pedidos_itens.FieldByName('total_item').AsCurrency;
      dm.query_pedidos_itens.Next;
    end;
  finally
    dm.query_pedidos_itens.EnableControls;
  end;

  edt_total.Text := FormatFloat('#,##0.00', Total);  // mostra o total no edt_total
end;



end.
