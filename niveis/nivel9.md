[Voltar README](../README.md)

# Nível 9: Desafios Ninja

**9.1** **Múltiplas Soluções**: Encontre todos os funcionários cujo salário está entre $6.000 e $10.000. Resolva de 3 formas diferentes.

```sql
-- 1° FORMA
SELECT CONCAT(primeiro_nome, ' ', sobrenome) AS nome_funcionario, salario
FROM funcionarios
WHERE salario BETWEEN 6000 AND 10000
ORDER BY salario DESC;
 
-- 2° FORMA
SELECT CONCAT(primeiro_nome, ' ', sobrenome) AS nome_funcionario, salario
FROM funcionarios
WHERE salario >= 6000 AND salario <= 10000
ORDER BY salario DESC;
 
-- 3° FORMA
-- quantos funcionarios no total
SELECT COUNT(*) AS total_funcionarios
FROM funcionarios; -- 40
 
-- quantos funcionarios tem salario > 10000
SELECT COUNT(*) AS quant_funcionarios_salario_maior_10000
FROM funcionarios
WHERE salario > 10000; -- 10
 
-- quantos funcionarios < 60000
SELECT COUNT(*) AS quant_funcionarios_salario_menor_6000
FROM funcionarios
WHERE salario < 6000; -- 13
 
-- coloca no limit (quant_funcionarios_salario_maior_10000), (total_funcionarios - quant_funcionarios_salario_maior_10000 - quant_funcionarios_salario_menor_6000 )
SELECT CONCAT(primeiro_nome, ' ', sobrenome) AS nome_funcionario, salario
FROM funcionarios
ORDER BY salario DESC
LIMIT 10, 17; -- 17 = 40 - 10 - 13
```

**9.2** **Data Quality**: Encontre todos os funcionários que NÃO possuem email ou telefone cadastrado.

```sql
SELECT *
FROM funcionarios
WHERE telefone IS NULL OR email IS NULL;
```

**9.3** **Desafio de Lógica Avançada**: Crie uma query que encontre "funcionários solitários" - aqueles que são os únicos em seu cargo dentro de seu departamento.

```sql
SELECT CONCAT(f.primeiro_nome, ' ', f.sobrenome) AS nome_funcionario, c.cargo_nome, d.departamento_nome
FROM funcionarios f
INNER JOIN cargos c
ON f.cargo_id = c.cargo_id
INNER JOIN departamentos d
ON f.departamento_id = d.departamento_id
WHERE (f.departamento_id, f.cargo_id) IN (
    SELECT departamento_id, cargo_id
    FROM funcionarios
    GROUP BY departamento_id, cargo_id
    HAVING COUNT(*) = 1);
```

**9.4** **Pipeline Complexo**: Crie um relatório que mostre, para cada país:
   - Nome do país
   - Número de escritórios
   - Número de departamentos
   - Número de funcionários
   - Receita total (soma dos salários + custo de suprimentos)

```sql
SELECT p.pais_nome AS "País",
	(SELECT COUNT(*)
     FROM escritorios e
     WHERE e.pais_id = p.pais_id) AS quant_escritorios,
	(SELECT COUNT(*)
     FROM departamentos d
     INNER JOIN escritorios e
     ON e.escritorio_id = d.escritorio_id
     WHERE e.pais_id = p.pais_id) AS quant_departamentos,
	(SELECT COUNT(*)
     FROM funcionarios f
     INNER JOIN departamentos d
     ON d.departamento_id = f.departamento_id
     INNER JOIN escritorios e
     ON e.escritorio_id = d.escritorio_id
     WHERE e.pais_id = p.pais_id) AS quant_funcionarios,
	(SELECT COALESCE(SUM(f.salario), 0)
     FROM funcionarios f
     INNER JOIN departamentos d
     ON d.departamento_id = f.departamento_id
     INNER JOIN escritorios e
     ON e.escritorio_id = d.escritorio_id
     WHERE e.pais_id = p.pais_id) +
	(SELECT COALESCE(SUM(s.custo * s.quantidade_comprada), 0)
     FROM suprimentos s
     INNER JOIN escritorios e
     ON e.escritorio_id = s.escritorio_id
     WHERE e.pais_id = p.pais_id) AS receita_total
FROM paises p
ORDER BY quant_escritorios DESC, `País` ASC;
```
