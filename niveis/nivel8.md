[Voltar README](../README.md)

# Nível 8: Desafios e Otimização

**8.1** **Desafio de Performance**: Encontre todos os funcionários do departamento de Vendas que possuem dependentes (cônjuge OU filhos). Quantas formas diferentes você consegue resolver isso?

```sql
SELECT f.funcionario_id, CONCAT(f.primeiro_nome, ' ', f.sobrenome) AS nome_funcionario, depar.departamento_nome, COUNT(depen.funcionario_id) AS quantidade_dependentes
FROM funcionarios f
INNER JOIN dependentes depen
ON f.funcionario_id = depen.funcionario_id
INNER JOIN departamentos depar
ON f.departamento_id = depar.departamento_id
WHERE depar.departamento_nome = 'Vendas' AND depen.relacionamento IN ('Filha(o)', 'Cônjuge')
GROUP BY depen.funcionario_id
ORDER BY quantidade_dependentes DESC;
```

**8.2** **Desafio de Lógica**: Encontre funcionários que trabalham em escritórios diferentes do escritório associado ao seu departamento (se houver alguma inconsistência).

R: Não tem como encontrar pelo banco funcionários que trabalham em escritórios diferentes do escritório associado ao seu departamento, pois na tabela funcionarios só existe a associação com o departamento_id, e apenas na tabela departamentos possui o escritorio_id. Assim, nesse banco, o funcionário sempre estará associado ao escritório do seu departamento.

**8.3** **Consulta Complexa**: Crie um relatório completo de um escritório mostrando:
   - Nome do escritório
   - País
   - Número de departamentos naquele escritório
   - Número total de funcionários
   - Custo total com salários
   - Custo total com suprimentos


```sql
SELECT e.escritorio_nome AS "Escritório", p.pais_nome AS "País",
	(SELECT COUNT(*)
	 FROM departamentos d
     WHERE d.escritorio_id = e.escritorio_id) AS "Quant. departamentos",
	(SELECT COUNT(*)
     FROM funcionarios f
     INNER JOIN departamentos d
     ON f.departamento_id = d.departamento_id
     WHERE d.escritorio_id = e.escritorio_id) AS "N° funcionários",
	(SELECT SUM(f.salario)
     FROM funcionarios f
     INNER JOIN departamentos d
     ON f.departamento_id = d.departamento_id
     WHERE d.escritorio_id = e.escritorio_id) AS "Custo salários",
	(SELECT SUM(s.custo * s.quantidade_comprada)
	 FROM suprimentos s
	 WHERE s.escritorio_id = e.escritorio_id) AS "Custo suprimentos"
FROM escritorios e
INNER JOIN paises p
ON e.pais_id = p.pais_id
ORDER BY e.escritorio_nome ASC;
```

**8.4** **Desafio de Agregação**: Encontre o "departamento mais equilibrado" - aquele com a menor diferença entre o maior e menor salário.


```sql
SELECT d.departamento_nome, (MAX(f.salario) - MIN(f.salario)) AS diferenca_salarial, COUNT(f.funcionario_id) AS quant_funcionarios
FROM funcionarios f 
INNER JOIN departamentos d
ON f.departamento_id = d.departamento_id
GROUP BY d.departamento_id
HAVING COUNT(f.funcionario_id) > 1
ORDER BY diferenca_salarial ASC
LIMIT 1;
```

**8.5** **Text Search**: Encontre todos os produtos que contêm a palavra "Uniforme" no nome.

```sql
SELECT produto_nome
FROM produtos
WHERE produto_nome LIKE '%Uniforme%';
```

**8.6** **Date Range**: Encontre todas as vendas que ocorreram no segundo trimestre de 2023 (abril-junho).

```sql
SELECT *
FROM vendas
WHERE venda_data BETWEEN '2023-04-01' AND '2023-06-30'
```