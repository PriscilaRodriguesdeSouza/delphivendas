object frm_funcionarios: Tfrm_funcionarios
  Left = 0
  Top = 0
  Caption = 'Funcion'#225'rios'
  ClientHeight = 314
  ClientWidth = 452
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
    Width = 452
    Height = 314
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
      Width = 244
      Height = 23
      Caption = 'Cadastro de Funcionarios'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -19
      Font.Name = 'Rockwell'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 8
      Top = 56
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
      Left = 152
      Top = 56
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
    object edt_id: TDBEdit
      Left = 8
      Top = 77
      Width = 121
      Height = 23
      DataField = 'id'
      DataSource = dm.ds_funcionarios
      TabOrder = 0
    end
    object edt_nome: TDBEdit
      Left = 152
      Top = 77
      Width = 289
      Height = 23
      DataField = 'nome'
      DataSource = dm.ds_funcionarios
      TabOrder = 1
    end
    object grid_funcionarios: TDBGrid
      Left = 8
      Top = 112
      Width = 433
      Height = 120
      DataSource = dm.ds_funcionarios
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      TitleFont.Charset = ANSI_CHARSET
      TitleFont.Color = clMaroon
      TitleFont.Height = -13
      TitleFont.Name = 'Rockwell'
      TitleFont.Style = [fsBold]
      Columns = <
        item
          Expanded = False
          FieldName = 'id'
          Title.Caption = 'ID'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'nome'
          Title.Caption = 'Nome'
          Visible = True
        end>
    end
    object DBNavigator1: TDBNavigator
      Left = 8
      Top = 238
      Width = 430
      Height = 59
      DataSource = dm.ds_funcionarios
      TabOrder = 3
    end
  end
end
