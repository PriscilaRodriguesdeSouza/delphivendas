object frm_produtos: Tfrm_produtos
  Left = 0
  Top = 0
  Caption = 'Produtos'
  ClientHeight = 441
  ClientWidth = 516
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 516
    Height = 441
    Align = alClient
    Color = clBtnShadow
    ParentBackground = False
    TabOrder = 0
    ExplicitLeft = 232
    ExplicitTop = 224
    ExplicitWidth = 185
    ExplicitHeight = 41
    object Label1: TLabel
      Left = 8
      Top = 16
      Width = 204
      Height = 23
      Caption = 'Cadastro de Produtos'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -19
      Font.Name = 'Rockwell'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 8
      Top = 45
      Width = 15
      Height = 15
      Caption = 'ID'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Rockwell'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label3: TLabel
      Left = 120
      Top = 45
      Width = 67
      Height = 15
      Caption = 'Descri'#231#227'o '
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Rockwell'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label4: TLabel
      Left = 8
      Top = 117
      Width = 92
      Height = 15
      Caption = 'Pre'#231'o Unit'#225'rio'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Rockwell'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label5: TLabel
      Left = 120
      Top = 117
      Width = 51
      Height = 15
      Caption = 'Estoque'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Rockwell'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object edt_id: TDBEdit
      Left = 8
      Top = 66
      Width = 97
      Height = 23
      DataField = 'id'
      DataSource = dm.ds_produtos
      TabOrder = 0
    end
    object edt_descricao: TDBEdit
      Left = 120
      Top = 66
      Width = 385
      Height = 23
      DataField = 'descricao'
      DataSource = dm.ds_produtos
      TabOrder = 1
    end
    object edt_preco: TDBEdit
      Left = 8
      Top = 138
      Width = 97
      Height = 23
      DataField = 'preco'
      DataSource = dm.ds_produtos
      TabOrder = 2
    end
    object edt_estoque: TDBEdit
      Left = 120
      Top = 138
      Width = 97
      Height = 23
      DataField = 'estoque'
      DataSource = dm.ds_produtos
      TabOrder = 3
    end
    object grid_produtos: TDBGrid
      Left = 8
      Top = 167
      Width = 497
      Height = 155
      DataSource = dm.ds_produtos
      TabOrder = 4
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = 'Segoe UI'
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'id'
          Title.Caption = 'ID'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'descricao'
          Title.Caption = 'Descri'#231#227'o'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'preco'
          Title.Caption = 'Pre'#231'o Unit'#225'rio'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'estoque'
          Font.Charset = ANSI_CHARSET
          Font.Color = clMaroon
          Font.Height = -13
          Font.Name = 'Rockwell Condensed'
          Font.Style = [fsBold]
          Title.Caption = 'Estoque'
          Visible = True
        end>
    end
    object DBNavigator1: TDBNavigator
      Left = 8
      Top = 328
      Width = 490
      Height = 57
      DataSource = dm.ds_produtos
      TabOrder = 5
    end
  end
end
