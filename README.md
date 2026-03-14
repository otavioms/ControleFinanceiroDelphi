# Controle Financeiro Desktop

Aplicação desktop desenvolvida em **Delphi (VCL)** integrada ao **PostgreSQL** via FireDAC. Permite gerenciar contas bancárias e seus lançamentos financeiros, com visualização de saldos, filtros por período e consulta de cotação de moedas em tempo real.

---

## Tecnologias

- Delphi (VCL)
- PostgreSQL
- FireDAC
- REST Client (integração com API de cotações)

---

## Funcionalidades

- Cadastro, edição e exclusão de contas
- Cadastro, edição e exclusão de lançamentos vinculados à conta selecionada
- Visualização de receitas, despesas e saldo por conta
- Filtro de lançamentos por período (data de/até)
- Indicador visual de conta inativa
- Consulta de cotação de moedas via API (AwesomeAPI)
- Associação master–detail entre conta e lançamentos

---

## Pré-requisitos

- Delphi (RAD Studio) com suporte a VCL e FireDAC
- PostgreSQL instalado e em execução
- Driver ODBC do PostgreSQL: `libpq.dll`  
  Caminho padrão: `C:\Program Files (x86)\PostgreSQL\psqlODBC\bin\libpq.dll`

---

## Configuração do banco de dados

### 1. Criar o banco

No pgAdmin ou psql, crie o banco de dados:

```sql
CREATE DATABASE controle_financeiro;
```

### 2. Criar as tabelas

Conecte-se ao banco `controle_financeiro` e execute:

```sql
CREATE TABLE conta (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(200) NOT NULL,
    numero_conta VARCHAR(30),
    saldo_inicial NUMERIC(15,2) DEFAULT 0,
    ativo BOOLEAN DEFAULT TRUE,
    criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE lancamento (
    id SERIAL PRIMARY KEY,
    conta_id INTEGER NOT NULL REFERENCES conta(id),
    tipo VARCHAR(10) NOT NULL CHECK (tipo IN ('Receita','Despesa')),
    descricao VARCHAR(255) NOT NULL,
    valor NUMERIC(15,2) NOT NULL,
    data_lancamento DATE NOT NULL,
    criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

---

## Configuração da conexão

Abra o arquivo `DataModule/DataModulePrincipal.dfm` e ajuste os parâmetros de conexão conforme seu ambiente:

```
Database=controle_financeiro
User_Name=postgres
Password=sua_senha
Server=localhost
DriverID=pG
```

Esses parâmetros também podem ser ajustados diretamente pelo componente `fdConnection` no IDE do Delphi.

---

## Como executar

1. Abra o arquivo `ControleFinanceiro.dproj` no Delphi
2. Certifique-se de que o PostgreSQL está em execução com o banco e tabelas criados
3. Verifique se o caminho do `libpq.dll` no componente `fdDriverLink` corresponde ao seu ambiente
4. Compile e execute com **F9**

---

## Estrutura do projeto

```
ControleFinanceiroDelphi/
├── Controller/         Controllers de cada entidade
├── DataModule/         Conexão FireDAC e tabelas
├── Factory/            Fábrica de dependências (TAplicacaoFactory)
├── Model/              Classes de modelo (TContaModel, TLancamentoModel, TCotacaoModel)
├── Repository/         Acesso ao banco de dados
├── Service/            Regras de negócio e integração com API
└── View/               Telas da aplicação (VCL)
```

---

## Integração com API de cotações

A tela de **Cotações** consome a [AwesomeAPI](https://docs.awesomeapi.com.br/api-de-moedas) para consultar a taxa de câmbio entre duas moedas selecionadas. Não é necessário cadastro ou chave de API. É necessário que a máquina tenha acesso à internet no momento da consulta.

---

## Observações

- Não é possível excluir uma conta que possua lançamentos vinculados
- Não é possível adicionar ou editar lançamentos em contas inativas
- O filtro de data na tela principal filtra os lançamentos exibidos no grid e recalcula os totais do rodapé
