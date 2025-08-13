object dm: Tdm
  Height = 480
  Width = 640
  object conexao: TFDConnection
    Params.Strings = (
      'Database=testedelphi'
      'User_Name=root'
      'Password=root'
      'DriverID=MySQL')
    Connected = True
    Left = 32
    Top = 16
  end
  object query_clientes: TFDQuery
    Active = True
    Connection = conexao
    SQL.Strings = (
      'SELECT * FROM clientes')
    Left = 32
    Top = 80
  end
  object ds_clientes: TDataSource
    DataSet = query_clientes
    Left = 32
    Top = 136
  end
  object query_produtos: TFDQuery
    Active = True
    Connection = conexao
    SQL.Strings = (
      'SELECT * FROM produtos')
    Left = 112
    Top = 80
  end
  object ds_produtos: TDataSource
    DataSet = query_produtos
    Left = 112
    Top = 136
  end
  object query_funcionarios: TFDQuery
    Active = True
    Connection = conexao
    SQL.Strings = (
      'SELECT * FROM funcionarios')
    Left = 200
    Top = 80
  end
  object ds_funcionarios: TDataSource
    DataSet = query_funcionarios
    Left = 200
    Top = 136
  end
  object query_pedidos: TFDQuery
    Active = True
    AfterScroll = query_pedidosAfterScroll
    Connection = conexao
    SQL.Strings = (
      'SELECT * FROM pedidos ORDER BY id')
    Left = 304
    Top = 80
  end
  object ds_pedidos: TDataSource
    DataSet = query_pedidos
    Left = 304
    Top = 144
  end
  object query_pedidos_itens: TFDQuery
    Active = True
    AfterOpen = query_pedidos_itensAfterOpen
    AfterPost = query_pedidos_itensAfterPost
    AfterDelete = query_pedidos_itensAfterDelete
    Connection = conexao
    SQL.Strings = (
      'SELECT * FROM pedidos_itens WHERE pedido_id = :pedido_id')
    Left = 408
    Top = 80
    ParamData = <
      item
        Name = 'PEDIDO_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object query_pedidos_itensid: TFDAutoIncField
      FieldName = 'id'
      Origin = 'id'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = False
    end
    object query_pedidos_itenspedido_id: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'pedido_id'
      Origin = 'pedido_id'
    end
    object query_pedidos_itensproduto_id: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'produto_id'
      Origin = 'produto_id'
    end
    object query_pedidos_itensquantidade: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'quantidade'
      Origin = 'quantidade'
    end
    object query_pedidos_itenspreco_unitario: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'preco_unitario'
      Origin = 'preco_unitario'
      Precision = 10
      Size = 2
    end
    object query_pedidos_itenstotal_item: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'total_item'
      Origin = 'total_item'
      Precision = 10
      Size = 2
    end
    object query_pedidos_itenstotal: TFloatField
      FieldKind = fkCalculated
      FieldName = 'total'
      Calculated = True
    end
  end
  object ds_pedidos_itens: TDataSource
    DataSet = query_pedidos_itens
    Left = 408
    Top = 144
  end
  object cmdAtualizaTotal: TFDCommand
    Connection = conexao
    CommandText.Strings = (
      'UPDATE pedidos p'
      'JOIN ('
      '  SELECT pedido_id, SUM(total_item) AS total'
      '  FROM pedidos_itens'
      '  WHERE pedido_id = :id'
      '  GROUP BY pedido_id'
      ') x ON x.pedido_id = p.id'
      'SET p.total = x.total'
      'WHERE p.id = :id;')
    ParamData = <
      item
        Name = 'ID'
        ParamType = ptInput
      end>
    Left = 304
    Top = 224
  end
end
