[Voltar README](../README.md)

# Nível 2: Análise Financeira Básica

O CFO precisa de relatórios urgentes sobre os custos da empresa.

## Respostas

**2.1** Quantos funcionários trabalham no Departamento de Vendas?

R: 5 funcionários.

```sql
SELECT COUNT(*) AS "Quantidade de Funcionários Vendas"
FROM funcionarios f
JOIN departamentos d
ON f.departamento_id = d.departamento_id
WHERE d.departamento_nome = 'Vendas';
```


**2.2** Qual é o custo total com salários do Departamento de Vendas?

R: 51500,00

```sql
SELECT SUM(f.salario) AS "Custo Total Salários do Departamento de Vendas"
FROM funcionarios f
JOIN departamentos d
ON f.departamento_id = d.departamento_id
WHERE d.departamento_nome = 'Vendas';
```

**2.3** Qual é a média salarial da empresa, excluindo os cargos de CEO, CMO e CFO?

R: 8320,750250

```sql
SELECT AVG(f.salario) AS "Média Salarial"
FROM funcionarios f
JOIN cargos c
ON f.cargo_id = c.cargo_id
WHERE c.cargo_nome NOT IN ('CEO', 'CMO', 'CFO');
```

**2.4** Qual é a média salarial do Departamento de Tecnologia?

R: 5466,666667

```sql
SELECT AVG(f.salario) AS "Média Salarial Departamento Tecnologia"
FROM funcionarios f
JOIN departamentos d
ON f.departamento_id = d.departamento_id
WHERE d.departamento_nome = 'Tecnologia';
```

**2.5** Qual departamento possui a maior média salarial?

R: Tecnologias Avançadas com 21815,00.

```sql
SELECT d.departamento_nome AS "Departamento", AVG(f.salario) AS "Média Salarial"
FROM funcionarios f
JOIN departamentos d
ON f.departamento_id = d.departamento_id
GROUP BY d.departamento_nome
ORDER BY AVG(f.salario) DESC
LIMIT 1;
```

**2.6** Qual departamento possui o menor número de funcionários?

R: Administração com 1 funcionário.

```sql
SELECT d.departamento_nome AS "Departamento", COUNT(f.funcionario_id) AS "Número de funcionários"
FROM funcionarios f
JOIN departamentos d
ON f.departamento_id = d.departamento_id
GROUP BY d.departamento_nome
ORDER BY COUNT(f.funcionario_id) ASC
LIMIT 1;
```
