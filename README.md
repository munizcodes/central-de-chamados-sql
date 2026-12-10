# Central de Chamados de TI — Banco de Dados SQL

Banco de dados de um **help desk**: usuários de vários setores abrem chamados, técnicos assumem e resolvem. O projeto inclui a modelagem das tabelas, dados de exemplo e 10 consultas que respondem perguntas reais de uma equipe de suporte.

A ideia veio da minha experiência como estagiário de TI na prefeitura, onde controlávamos as solicitações de suporte em planilha.

## Modelo de dados

```mermaid
erDiagram
    SETORES   ||--o{ USUARIOS  : possui
    USUARIOS  ||--o{ CHAMADOS  : abre
    TECNICOS  |o--o{ CHAMADOS  : atende
    CATEGORIAS ||--o{ CHAMADOS : classifica

    SETORES {
        int id PK
        text nome
    }
    USUARIOS {
        int id PK
        text nome
        text email
        int setor_id FK
    }
    TECNICOS {
        int id PK
        text nome
        text nivel
    }
    CATEGORIAS {
        int id PK
        text nome
    }
    CHAMADOS {
        int id PK
        int usuario_id FK
        int tecnico_id FK
        int categoria_id FK
        text titulo
        text prioridade
        text status
        text aberto_em
        text fechado_em
    }
```

## Arquivos

| Arquivo | Conteúdo |
|---|---|
| `schema.sql` | Criação das tabelas, restrições (`CHECK`, chaves estrangeiras), índices e 2 views |
| `dados.sql` | Dados fictícios: 5 setores, 10 usuários, 3 técnicos, 22 chamados |
| `consultas.sql` | 10 consultas comentadas |

## Perguntas que as consultas respondem

1. Qual é a fila de atendimento, por ordem de prioridade?
2. Quais chamados ainda não têm técnico?
3. Quantos chamados há em cada status?
4. Quais setores mais abrem chamados?
5. Quantos chamados cada técnico fechou e em quanto tempo, em média?
6. Qual categoria demora mais para ser resolvida?
7. Quais chamados foram resolvidos em até 1 hora?
8. Quais usuários abrem mais chamados do que a média?
9. Quais chamados estão abertos há mais de 24 horas?
10. Quantos chamados por mês e categoria? (base para um dashboard no Power BI)

## Conceitos de SQL usados

`CREATE TABLE` · `PRIMARY KEY` / `FOREIGN KEY` · `CHECK` · `INDEX` · `VIEW` · `INNER JOIN` / `LEFT JOIN` · `GROUP BY` / `HAVING` · subconsultas · `CASE` · funções de data (`julianday`, `strftime`) · `COALESCE`

## Como executar

O banco usa **SQLite**, que não precisa de instalação de servidor.

**Opção 1: DB Browser for SQLite (com interface)**
1. Instale o [DB Browser for SQLite](https://sqlitebrowser.org/).
2. Crie um banco novo, vá em *Executar SQL* e rode `schema.sql` e depois `dados.sql`.
3. Rode as consultas de `consultas.sql`, uma de cada vez.

**Opção 2: linha de comando**
```bash
sqlite3 chamados.db < schema.sql
sqlite3 chamados.db < dados.sql
sqlite3 -header -column chamados.db < consultas.sql
```

## Próximos passos

- Conectar o banco ao Power BI e montar um dashboard com os indicadores
- Versão em MySQL / SQL Server
- Sistema para abrir e fechar chamados: veja [sistema-chamados-python](https://github.com/munizcodes/sistema-chamados-python)
