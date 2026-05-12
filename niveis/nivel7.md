[Voltar README](../README.md)

# Nível 7: Análise Avançada com Agregações

## Respostas

**7.1** Crie um relatório mostrando cada departamento com: nome do departamento, número de funcionários, salário total e média salarial.

```sql
SELECT d.departamento_nome AS "Departamento", COUNT(f.funcionario_id) AS "N° de funcionários", 
SUM(f.salario) AS "Salário total", AVG(f.salario) AS "Média salarial"
FROM departamentos d
INNER JOIN funcionarios f
ON d.departamento_id = f.departamento_id
GROUP BY d.departamento_nome
ORDER BY d.departamento_nome ASC;
```

**7.2** Liste os 3 cargos mais comuns na empresa e quantos funcionários ocupam cada cargo.
|Cargo |N° de funcionários|
|------|------------------|
|Web Developer	|6|
|Purchasing Clerk	|5|
|Contabilidade	|5|

```sql
SELECT c.cargo_nome AS "Cargo", COUNT(f.funcionario_id) AS "N° de funcionários"
FROM cargos c
INNER JOIN funcionarios f
ON c.cargo_id = f.cargo_id
GROUP BY c.cargo_nome
ORDER BY COUNT(f.funcionario_id) DESC
LIMIT 3;
```

**7.3** Encontre todos os funcionários que ganham acima da média salarial de seus respectivos departamentos.

```sql
SELECT f.funcionario_id AS "ID", CONCAT(f.primeiro_nome,' ',f.sobrenome) AS "Nome completo", 
f.salario AS "Salário", d.departamento_nome AS "Departamento" 
FROM funcionarios f
INNER JOIN departamentos d
ON d.departamento_id = f.departamento_id
WHERE f.salario > (SELECT AVG(ff.salario) 
				   FROM funcionarios ff
                   WHERE ff.departamento_id = f.departamento_id)
ORDER BY f.salario DESC;
```

**7.4** Calcule a taxa de crescimento da empresa por ano (quantos funcionários foram contratados a cada ano).

```sql
SELECT YEAR(data_contratacao) AS ano, COUNT(*)
FROM funcionarios
GROUP BY ano 
ORDER BY ano ASC;
```

**7.5** Crie um ranking dos vendedores, mostrando: nome do vendedor, número de vendas realizadas e receita total gerada.

```sql
SELECT CONCAT(f.primeiro_nome,' ',f.sobrenome) AS "Nome do vendedor", COUNT(*) AS "N° de vendas", 
SUM(v.quantidade_vendida * p.produto_price) AS "Receita total"
FROM funcionarios f
INNER JOIN vendas v
ON f.funcionario_id = v.funcionario_id
INNER JOIN produtos p
ON v.produto_id = p.produto_id
GROUP BY v.funcionario_id
ORDER BY `Receita total` DESC;
```

**7.6** Encontre os produtos que foram vendidos por apenas um vendedor.

```sql
SELECT p.produto_nome
FROM produtos p
INNER JOIN vendas v
ON p.produto_id = v.produto_id
GROUP BY p.produto_id, p.produto_nome
HAVING COUNT(DISTINCT v.funcionario_id) = 1
ORDER BY p.produto_nome;
```
