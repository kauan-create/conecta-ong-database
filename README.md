# 🤝 Projeto de Banco de Dados: Conecta ONG

Seja bem-vindo(a) ao repositório do meu projeto prático de **Modelagem e Implementação de Banco de Dados**.

Este projeto nasceu da necessidade de resolver a desorganização administrativa em ONGs fictícias, centralizando a gestão de doações, projetos e voluntários. [cite_start]O objetivo principal foi criar uma estrutura sólida e confiável para garantir transparência no uso de recursos[cite: 5, 7].

---

## 🎯 Sobre o Projeto
O **Conecta ONG** é uma plataforma pensada para conectar doadores e voluntários a projetos sociais que realmente precisam de apoio.

Durante o desenvolvimento, apliquei conceitos fundamentais de modelagem relacional:
* [cite_start]**Normalização:** Todas as tabelas foram revisadas para atender até a **3ª Forma Normal (3FN)**, garantindo que não existam dependências transitivas ou redundâncias desnecessárias[cite: 64].
* **Integridade Referencial:** Os relacionamentos entre *Projetos*, *Doadores* e *Voluntários* foram protegidos por chaves estrangeiras.

### 🗂 Estrutura do Repositório
Organizei os scripts SQL em uma ordem lógica de execução para facilitar a correção e os testes:

* **`01_ddl_estrutura.sql`**: O alicerce do projeto. Aqui estão os comandos `CREATE TABLE` que definem as entidades (como `PROJETO`, `DOACAO_FINANCEIRA` e `VINCULO_VOLUNTARIO`) e seus relacionamentos.
* **`02_dml_inserts.sql`**: Script de povoamento. Insere dados fictícios (mas realistas) para que possamos testar as funcionalidades.
* **`03_dml_selects.sql`**: Onde a mágica acontece. Contém consultas variadas (usando `JOIN`, `GROUP BY`, `ORDER BY`) para extrair relatórios úteis, como o total arrecadado por projeto.
* **`04_dml_manipulacao.sql`**: Simula o dia a dia do sistema, com comandos de atualização (`UPDATE`) de status e correções, além de exclusões (`DELETE`) controladas.

---

## 🚀 Como Executar (Passo a Passo)
Para validar o projeto em sua máquina (MySQL Workbench, PgAdmin ou DBeaver), siga esta sequência:

1.  **Crie o Banco:** Execute o arquivo `01_ddl_estrutura.sql` para montar a estrutura.
2.  **Popule os Dados:** Rode o arquivo `02_dml_inserts.sql`. Sem ele, as consultas não retornarão resultados.
3.  **Teste as Consultas:** Execute os comandos do arquivo `03_dml_selects.sql` e veja os relatórios gerados.
4.  **Simule Alterações:** Por fim, rode o `04_dml_manipulacao.sql` para ver como o banco se comporta com alterações de dados.

---

## 💡 Aprendizados
Este projeto foi fundamental para sair da teoria e colocar a mão na massa (DML). Alguns dos desafios superados incluíram:
* Entender a ordem correta de inserção de dados para respeitar as chaves estrangeiras.
* Criar consultas que cruzassem três tabelas diferentes para gerar relatórios completos de voluntariado.

---

### 👨‍💻 Autor
**[Seu Nome Completo Aqui]**
*Estudante de Análise e Desenvolvimento de Sistemas*