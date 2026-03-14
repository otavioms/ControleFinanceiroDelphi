object dtmPrincipal: TdtmPrincipal
  Height = 480
  Width = 640
  object fdConnection: TFDConnection
    Params.Strings = (
      'Database=controle_financeiro'
      'User_Name=postgres'
      'Password=#abc123#'
      'Server=localhost'
      'DriverID=pG')
    Connected = True
    Left = 56
    Top = 56
  end
  object fdDriverLink: TFDPhysPgDriverLink
    VendorLib = 'C:\Program Files (x86)\PostgreSQL\psqlODBC\bin\libpq.dll'
    Left = 176
    Top = 56
  end
  object fdTableConta: TFDTable
    Active = True
    IndexFieldNames = 'id'
    Connection = fdConnection
    ResourceOptions.AssignedValues = [rvEscapeExpand]
    TableName = 'conta'
    Left = 56
    Top = 136
    object fdTableContaid: TIntegerField
      AutoGenerateValue = arAutoInc
      FieldName = 'id'
      Origin = 'id'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object fdTableContanome: TWideStringField
      FieldName = 'nome'
      Origin = 'nome'
      Size = 200
    end
    object fdTableContanumero_conta: TWideStringField
      FieldName = 'numero_conta'
      Origin = 'numero_conta'
      Size = 30
    end
    object fdTableContasaldo_inicial: TBCDField
      FieldName = 'saldo_inicial'
      Origin = 'saldo_inicial'
      Precision = 15
      Size = 2
    end
    object fdTableContaativo: TBooleanField
      FieldName = 'ativo'
      Origin = 'ativo'
    end
    object fdTableContacriado_em: TSQLTimeStampField
      FieldName = 'criado_em'
      Origin = 'criado_em'
      ProviderFlags = [pfInUpdate]
    end
  end
  object fdTableLancamento: TFDTable
    Active = True
    IndexFieldNames = 'conta_id'
    MasterSource = dtsConta
    MasterFields = 'id'
    DetailFields = 'conta_id'
    Connection = fdConnection
    ResourceOptions.AssignedValues = [rvEscapeExpand]
    TableName = 'lancamento'
    Left = 176
    Top = 136
    object fdTableLancamentoid: TIntegerField
      AutoGenerateValue = arAutoInc
      FieldName = 'id'
      Origin = 'id'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object fdTableLancamentoconta_id: TIntegerField
      FieldName = 'conta_id'
      Origin = 'conta_id'
    end
    object fdTableLancamentotipo: TWideStringField
      FieldName = 'tipo'
      Origin = 'tipo'
      Size = 10
    end
    object fdTableLancamentodescricao: TWideStringField
      FieldName = 'descricao'
      Origin = 'descricao'
      Size = 255
    end
    object fdTableLancamentovalor: TBCDField
      FieldName = 'valor'
      Origin = 'valor'
      Precision = 15
      Size = 2
    end
    object fdTableLancamentodata_lancamento: TDateField
      FieldName = 'data_lancamento'
      Origin = 'data_lancamento'
    end
    object fdTableLancamentocriado_em: TSQLTimeStampField
      FieldName = 'criado_em'
      Origin = 'criado_em'
      ProviderFlags = [pfInUpdate]
    end
  end
  object dtsConta: TDataSource
    DataSet = fdTableConta
    Left = 56
    Top = 224
  end
end
