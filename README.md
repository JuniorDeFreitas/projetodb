# projetodb
Projeto de banco de dados
# 🎬 Banco de Dados Streaming (db_streaming)

Este repositório contém o script completo de modelagem, criação de tabelas, inserção de dados de teste e consultas SQL para o gerenciamento de um serviço de streaming de vídeo.

---

## 📌 1. Objetivo do Projeto

O objetivo principal deste projeto é projetar e implementar uma estrutura de banco de dados relacional voltada para uma plataforma de streaming (semelhante à Netflix ou Max). O projeto engloba:

* **Gerenciamento de Assinantes:** Armazenamento de usuários e gerenciamento de seus planos de assinatura.
* **Catálogo de Mídia:** Cadastro detalhado de filmes (título, sinopse, ano de lançamento e duração).
* **Categorização Flexível:** Mapeamento de relacionamentos N:M (muitos-para-muitos) entre filmes e categorias/gêneros.
* **Análise de Dados:** Elaboração de consultas SQL para extração de dados estratégicos para a tomada de decisão da plataforma.

---

## 🛠️ 2. Tecnologias Utilizadas

* **SGBD:** Microsoft SQL Server (T-SQL)
* **Linguagem:** SQL (DDL, DML, DQL)

---

## 📜 3. Regras de Negócio e Modelagem

Durante a modelagem lógica e física do banco de dados, foram estabelecidas e aplicadas as seguintes regras de negócio:

1. **Autenticação e Registro:**
   * Cada usuário possui uma chave primária única (`id_usuario`) gerada automaticamente (`IDENTITY`).
   * O e-mail do usuário é **único** (`UNIQUE`), impedindo a criação de múltiplas contas com o mesmo endereço de e-mail.
   * A data de cadastro do usuário é atribuída automaticamente pelo sistema (`DEFAULT GETDATE()`).

2. **Assinaturas e Planos:**
   * Cada plano pertence a um usuário cadastrado (`FOREIGN KEY`).
   * Os planos possuem controle de limites de telas simultâneas e valores monetários armazenados com precisão (`DECIMAL(10,2)`).
   * A exclusão de um usuário resulta no cancelamento/remoção em cascata do plano associado (`ON DELETE CASCADE`).

3. **Catálogo de Filmes e Categorias:**
   * Um filme pode pertencer a **várias categorias** (ex: *Inception* pertence a *Ação* e *Ficção Científica*).
   * Uma categoria pode conter **vários filmes**.
   * Essa relação de N:M é resolvida pela tabela intermediária `Pertence`, cuja Chave Primária é composta (`PRIMARY KEY (id_filme, id_categoria)`).
   * Exclusões de filmes ou categorias removem automaticamente os vínculos existentes na tabela `Pertence` (`ON DELETE CASCADE`).

---

## 📊 4. Problemas Resolvidos pelas Consultas SQL

O arquivo `db_streaming_consultas.sql` resolve problemas práticos da operação diária e de inteligência de negócios:

| Nº | Problema Resolvido | Tipo de Consulta |
|---|---|---|
| **1** | **Filtro de Lançamentos:** Filtrar filmes por ano de lançamento para alimentar a seção "Lançamentos/Recentes" na interface do usuário. | `SELECT` com `WHERE` e `ORDER BY` |
| **2** | **Visão de Clientes Ativos:** Cruzar dados de usuários com seus planos para identificar quem assina qual pacote e quanto paga mensalmente. | `INNER JOIN` |
| **3** | **Listagem de Catálogo:** Mapear quais gêneros/categorias estão associados a cada filme do catálogo. | `INNER JOIN` triplo |
| **4** | **Popularidade de Gêneros:** Contar a quantidade de títulos disponíveis por categoria para entender quais gêneros precisam de mais investimento. | `LEFT JOIN` com `GROUP BY` e `COUNT` |
| **5** | **Métricas Financeiras (MRR):** Calcular o total faturado (receita) e o preço médio por tipo de plano contratado. | `GROUP BY` com `SUM` e `AVG` |
| **6** | **Destaques de Longa Duração:** Identificar filmes cuja duração seja superior à média geral de tempo dos filmes da plataforma. | Subconsulta (`Subquery`) |
| **7** | **Visualização Única por Filme:** Consolidar todas as categorias de um filme em um único texto separado por vírgulas para exibição no frontend. | Função de Agregação `STRING_AGG` |

---

## 📁 5. Estrutura dos Arquivos

* `db_streaming_script.sql`: Contém a estrutura DDL (criação das tabelas e relacionamentos) e os comandos DML (inserção de dados fictícios para teste).
* `db_streaming_consultas.sql`: Contém as consultas SQL (DQL) comentadas que resolvem os desafios operacionais e analíticos do projeto.
* `README.md`: Documentação oficial e apresentação do repositório.

---

## 🚀 6. Como Executar o Projeto

1. Abra o **SQL Server Management Studio (SSMS)** ou o **Azure Data Studio**.
2. Conecte-se à sua instância do SQL Server.
3. Abra e execute o arquivo `db_streaming_script.sql` para criar o schema e popular o banco de dados.
4. Abra e execute o arquivo `db_streaming_consultas.sql` para visualizar os resultados das consultas analíticas.
