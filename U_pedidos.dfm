object frm_pedidos: Tfrm_pedidos
  Left = 0
  Top = 0
  Caption = 'Pedidos'
  ClientHeight = 517
  ClientWidth = 736
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object Label1: TLabel
    Left = 24
    Top = 51
    Width = 11
    Height = 15
    Caption = 'ID'
  end
  object Label2: TLabel
    Left = 24
    Top = 80
    Width = 63
    Height = 15
    Caption = 'Funcion'#225'rio'
  end
  object Label3: TLabel
    Left = 27
    Top = 109
    Width = 37
    Height = 15
    Caption = 'Cliente'
  end
  object Label4: TLabel
    Left = 27
    Top = 221
    Width = 43
    Height = 15
    Caption = 'Produto'
  end
  object Label5: TLabel
    Left = 451
    Top = 221
    Width = 26
    Height = 15
    Caption = 'Qtde'
  end
  object Label6: TLabel
    Left = 96
    Top = 250
    Width = 51
    Height = 15
    Caption = 'Valor Unt.'
  end
  object Label7: TLabel
    Left = 452
    Top = 250
    Width = 25
    Height = 15
    Caption = 'Total'
  end
  object DBLookupComboBox1: TDBLookupComboBox
    Left = 96
    Top = 72
    Width = 305
    Height = 23
    DataField = 'id'
    DataSource = dm.ds_pedidos
    KeyField = 'id'
    ListField = 'nome'
    ListSource = dm.ds_funcionarios
    TabOrder = 0
  end
  object DBEdit1: TDBEdit
    Left = 96
    Top = 43
    Width = 81
    Height = 23
    DataSource = dm.ds_pedidos
    TabOrder = 1
  end
  object DBLookupComboBox2: TDBLookupComboBox
    Left = 96
    Top = 101
    Width = 305
    Height = 23
    DataField = 'id'
    DataSource = dm.ds_pedidos
    KeyField = 'id'
    ListField = 'nome_cliente'
    ListSource = dm.ds_clientes
    TabOrder = 2
  end
  object DBNavigator1: TDBNavigator
    Left = 24
    Top = 144
    Width = 540
    Height = 49
    DataSource = dm.ds_pedidos
    TabOrder = 3
  end
  object cmb_produto: TDBLookupComboBox
    Left = 96
    Top = 213
    Width = 305
    Height = 23
    DataField = 'produto_id'
    DataSource = dm.ds_pedidos_itens
    KeyField = 'id'
    ListField = 'descricao'
    ListSource = dm.ds_produtos
    TabOrder = 4
  end
  object edt_preco: TDBEdit
    Left = 163
    Top = 242
    Width = 81
    Height = 23
    DataField = 'preco'
    DataSource = dm.ds_produtos
    TabOrder = 5
  end
  object edt_total: TDBEdit
    Left = 570
    Top = 279
    Width = 81
    Height = 23
    DataField = 'total_item'
    DataSource = dm.ds_pedidos_itens
    ReadOnly = True
    TabOrder = 6
  end
  object grid_itens: TDBGrid
    Left = 24
    Top = 279
    Width = 540
    Height = 145
    DataSource = dm.ds_pedidos_itens
    TabOrder = 7
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'id'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'pedido_id'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'produto_id'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'quantidade'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'total_item'
        Visible = True
      end>
  end
  object DBNavigator2: TDBNavigator
    Left = 24
    Top = 439
    Width = 540
    Height = 71
    DataSource = dm.ds_pedidos_itens
    TabOrder = 8
  end
  object edt_qtde: TDBEdit
    Left = 483
    Top = 213
    Width = 81
    Height = 23
    DataField = 'quantidade'
    DataSource = dm.ds_pedidos_itens
    TabOrder = 9
    OnChange = DBEdit2Change
  end
  object DBEdit2: TDBEdit
    Left = 483
    Top = 250
    Width = 81
    Height = 23
    DataField = 'total_item'
    DataSource = dm.ds_pedidos_itens
    TabOrder = 10
  end
end
