unit U_dm;

interface

uses
  System.SysUtils, System.Classes, Data.DB, FireDAC.Comp.Client, FireDAC.Stan.Param,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf,
  FireDAC.Phys.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async,
  FireDAC.Phys, FireDAC.Phys.MySQL, FireDAC.Phys.MySQLDef, FireDAC.VCLUI.Wait,
  FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt, FireDAC.Comp.DataSet;

type
  Tdm = class(TDataModule)
    conexao: TFDConnection;
    query_clientes: TFDQuery;
    ds_clientes: TDataSource;
    query_produtos: TFDQuery;
    ds_produtos: TDataSource;
    query_funcionarios: TFDQuery;
    ds_funcionarios: TDataSource;
    query_pedidos: TFDQuery;
    ds_pedidos: TDataSource;
    query_pedidos_itens: TFDQuery;
    ds_pedidos_itens: TDataSource;
    cmdAtualizaTotal: TFDCommand;
    query_pedidos_itensid: TFDAutoIncField;
    query_pedidos_itenspedido_id: TIntegerField;
    query_pedidos_itensproduto_id: TIntegerField;
    query_pedidos_itensquantidade: TIntegerField;
    query_pedidos_itenspreco_unitario: TBCDField;
    query_pedidos_itenstotal_item: TBCDField;
    query_pedidos_itenstotal: TFloatField;
    procedure query_pedidosAfterScroll(DataSet: TDataSet);
    procedure query_pedidos_itensAfterPost(DataSet: TDataSet);
    procedure query_pedidos_itensAfterDelete(DataSet: TDataSet);
    procedure query_pedidos_itensAfterOpen(DataSet: TDataSet);
    procedure AtualizaTotal;

  private
  public
  end;

var
  dm: Tdm;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses U_pedidos;

{$R *.dfm}


procedure Tdm.query_pedidosAfterScroll(DataSet: TDataSet);
begin
  query_pedidos_itens.Close;
  query_pedidos_itens.ParamByName('pedido_id').AsInteger := query_pedidos.FieldByName('id').AsInteger;
  query_pedidos_itens.Open;
end;


procedure Tdm.query_pedidos_itensAfterDelete(DataSet: TDataSet);
begin
      AtualizaTotal;
end;

procedure Tdm.query_pedidos_itensAfterOpen(DataSet: TDataSet);
begin
      AtualizaTotal;
end;

procedure Tdm.query_pedidos_itensAfterPost(DataSet: TDataSet);
begin
      AtualizaTotal;
end;


procedure Tdm.AtualizaTotal;
var
  Total: Double;
begin
  Total := 0;

  // Salva a posição atual da query
  query_pedidos_itens.DisableControls;
  query_pedidos_itens.First;
  while not query_pedidos_itens.Eof do
  begin
    Total := Total + query_pedidos_itens.FieldByName('total_item').AsFloat;
    query_pedidos_itens.Next;
  end;
  query_pedidos_itens.First;
  query_pedidos_itens.EnableControls;

  // Atualiza o DBEdit (que deve estar ligado a um campo do dataset)
  // ou, se quiser acessar direto o edt_total (se for um TEdit), use:
  //U_pedidos.frm_pedidos.edt_total.Text := FormatFloat('#,##0.00', Total);
end;


end.

