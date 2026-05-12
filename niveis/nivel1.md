[Voltar README](../README.md)

# Nível 1: Conhecendo a Empresa

## Seu Primeiro Dia na Momento

**1.1** Você acabou de ser contratado pela Momento! Vamos começar incluindo você no sistema.

```sql
INSERT INTO funcionarios(primeiro_nome, sobrenome, email, senha, telefone, data_contratacao, cargo_id, salario, gerente_id, departamento_id)
VALUES ('Onita', 'Lombardi', 'onitaprofissional@momento.org', 'senha123', '1140028922', CURDATE(), 9, 4000, 102, 6);
```

**1.2** Agora que você faz parte da equipe, quantos funcionários temos ao total na empresa?

R: 43 funcionários.

```sql
SELECT COUNT(*) AS "Quantidade de funcionários"
FROM funcionarios;
```

**1.3** Quantos funcionários trabalham especificamente no Departamento de Tecnologia?

R: 6 funcionários.

```sql
SELECT COUNT(*) AS "Quantidade de Funcionários Tecnologia"
FROM funcionarios f
JOIN departamentos d
ON f.departamento_id = d.departamento_id
WHERE d.departamento_nome = 'Tecnologia';
```

**1.4** Liste todos os departamentos que existem na empresa. Quantos são?

R: 13 departamentos.

<details>
<summary>Lista de departamentos</summary>

```
Administração
Biotecnologia
Contabilidade
Executivo
Finanças
Marketing
Recursos Humanos
Relações Públicas
Suprimentos
Tecnologia
Tecnologias Avançadas
Transportes
Vendas
```
</details>

<br>

```sql
-- Lista todos os departamentos
SELECT departamento_nome
FROM departamentos
ORDER BY departamento_nome ASC;

-- Conta quantidade de departamentos
SELECT COUNT(*) AS "Quantidade de departamentos"
FROM departamentos;
```

**1.5** Quantos escritórios a Momento possui? Em quais países?

R: 9 escritórios.

<details>
<summary>Lista de países</summary>

```
Canada
Germany
United Kingdom
United States of America
Wakanda
```
</details>

<br>

```sql
-- Quantidade de escritórios
SELECT COUNT(*) AS "Quantidade de escritórios"
FROM escritorios;

-- Paises que possuem escritórios da Momento
SELECT DISTINCT p.pais_nome
FROM escritorios e
JOIN paises p
ON e.pais_id = p.pais_id;
```
