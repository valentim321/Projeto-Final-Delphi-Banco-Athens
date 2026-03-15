object DMConexao: TDMConexao
  OnCreate = DataModuleCreate
  OnDestroy = DataModuleDestroy
  Height = 500
  Width = 750
  PixelsPerInch = 120
  object FDConnection: TFDConnection
    Params.Strings = (
      'Database=banco_athens'
      'User_Name=postgres'
      'Password=senha'
      'Server=localhost'
      'CharacterSet=UTF8'
      'DriverID=PG')
    Connected = True
    LoginPrompt = False
    Left = 60
    Top = 30
  end
  object FDPhysPgDriverLink: TFDPhysPgDriverLink
    VendorLib = 'C:\Program Files (x86)\PostgreSQL\psqlODBC\bin\libpq.dll'
    Left = 60
    Top = 110
  end
  object qryUsuarios: TFDQuery
    Connection = FDConnection
    SQL.Strings = (
      'SELECT * FROM usuarios')
    Left = 200
    Top = 30
    object qryUsuariosid: TIntegerField
      FieldName = 'id'
      Origin = 'id'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object qryUsuariosnome: TStringField
      FieldName = 'nome'
      Origin = 'nome'
      Required = True
      Size = 100
    end
    object qryUsuariosemail: TStringField
      FieldName = 'email'
      Origin = 'email'
      Required = True
      Size = 100
    end
    object qryUsuariossenha: TStringField
      FieldName = 'senha'
      Origin = 'senha'
      Required = True
      Size = 255
    end
    object qryUsuariosagencia: TStringField
      FieldName = 'agencia'
      Origin = 'agencia'
      Required = True
      Size = 10
    end
    object qryUsuariosconta: TStringField
      FieldName = 'conta'
      Origin = 'conta'
      Required = True
    end
    object qryUsuariosativo: TBooleanField
      FieldName = 'ativo'
      Origin = 'ativo'
    end
    object qryUsuariosdata_criacao: TDateTimeField
      FieldName = 'data_criacao'
      Origin = 'data_criacao'
    end
    object qryUsuariosultimo_acesso: TDateTimeField
      FieldName = 'ultimo_acesso'
      Origin = 'ultimo_acesso'
    end
  end
  object qryContas: TFDQuery
    Connection = FDConnection
    SQL.Strings = (
      'SELECT * FROM contas WHERE usuario_id = :usuario_id')
    Left = 340
    Top = 30
    ParamData = <
      item
        Name = 'USUARIO_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object qryContasid: TIntegerField
      FieldName = 'id'
      Origin = 'id'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object qryContasusuario_id: TIntegerField
      FieldName = 'usuario_id'
      Origin = 'usuario_id'
      Required = True
    end
    object qryContasagencia: TStringField
      FieldName = 'agencia'
      Origin = 'agencia'
      Required = True
      Size = 10
    end
    object qryContasnumero_conta: TStringField
      FieldName = 'numero_conta'
      Origin = 'numero_conta'
      Required = True
    end
    object qryContasdigito: TStringField
      FieldName = 'digito'
      Origin = 'digito'
      Required = True
      Size = 2
    end
    object qryContassaldo: TBCDField
      FieldName = 'saldo'
      Origin = 'saldo'
      Precision = 15
      Size = 2
    end
    object qryContaslimite: TBCDField
      FieldName = 'limite'
      Origin = 'limite'
      Precision = 15
      Size = 2
    end
    object qryContastipo_conta: TStringField
      FieldName = 'tipo_conta'
      Origin = 'tipo_conta'
    end
    object qryContasativa: TBooleanField
      FieldName = 'ativa'
      Origin = 'ativa'
    end
    object qryContasdata_abertura: TDateTimeField
      FieldName = 'data_abertura'
      Origin = 'data_abertura'
    end
  end
  object qryTransacoes: TFDQuery
    IndexFieldNames = 'conta_id'
    MasterSource = dsContas
    MasterFields = 'id'
    Connection = FDConnection
    SQL.Strings = (
      
        'SELECT * FROM transacoes WHERE conta_id = :conta_id ORDER BY dat' +
        'a_transacao DESC')
    Left = 480
    Top = 30
    ParamData = <
      item
        Name = 'CONTA_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsUsuarios: TDataSource
    DataSet = qryUsuarios
    Left = 200
    Top = 110
  end
  object dsContas: TDataSource
    DataSet = qryContas
    Left = 340
    Top = 110
  end
  object dsTransacoes: TDataSource
    DataSet = qryTransacoes
    Left = 480
    Top = 110
  end
end
