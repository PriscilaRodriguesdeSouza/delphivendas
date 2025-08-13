object frm_clientes: Tfrm_clientes
  Left = 0
  Top = 0
  Caption = 'Clientes'
  ClientHeight = 366
  ClientWidth = 465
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
    Width = 465
    Height = 366
    Align = alClient
    Color = clBtnShadow
    ParentBackground = False
    TabOrder = 0
    ExplicitLeft = 232
    ExplicitTop = 224
    ExplicitWidth = 185
    ExplicitHeight = 41
    object Label1: TLabel
      Left = 16
      Top = 16
      Width = 199
      Height = 23
      Caption = 'Cadastro de Clientes'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -19
      Font.Name = 'Rockwell'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 16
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
      Left = 104
      Top = 45
      Width = 37
      Height = 15
      Caption = 'Nome'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Rockwell'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label4: TLabel
      Left = 16
      Top = 87
      Width = 59
      Height = 15
      Caption = 'Endere'#231'o'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Rockwell'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object grid_clientes: TDBGrid
      Left = 16
      Top = 143
      Width = 433
      Height = 137
      DataSource = dm.ds_clientes
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = 'Segoe UI'
      TitleFont.Style = []
    end
    object DBNavigator1: TDBNavigator
      Left = 16
      Top = 286
      Width = 430
      Height = 67
      DataSource = dm.ds_clientes
      TabOrder = 1
    end
    object edt_nome: TDBEdit
      Left = 104
      Top = 58
      Width = 345
      Height = 23
      DataField = 'nome_cliente'
      DataSource = dm.ds_clientes
      TabOrder = 2
    end
    object edt_endereco: TDBEdit
      Left = 16
      Top = 108
      Width = 433
      Height = 23
      DataField = 'end_cliente'
      DataSource = dm.ds_clientes
      TabOrder = 3
    end
    object edt_id: TDBEdit
      Left = 16
      Top = 58
      Width = 82
      Height = 23
      DataField = 'id'
      DataSource = dm.ds_clientes
      TabOrder = 4
    end
  end
end
