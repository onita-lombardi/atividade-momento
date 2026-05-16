[Voltar README](../README.md)

## Nível 10: Casos Práticos e Simulações

### Cenário 1: Expansão Internacional
A Momento quer abrir um novo escritório no Brasil.

**10.1** Crie o novo escritório "Momento Brasil" em São Paulo com suprimentos iniciais de sua escolha.

```sql
-- novo escritório
INSERT INTO escritorios(escritorio_id, escritorio_nome, endereco, cep, cidade, estado_provincia, pais_id)
VALUES(4000, 'Momento Brasil', 'Rua dos bobos, 0', '00000-000', 'São Paulo', 'São Paulo', 'BR');

-- novo suprimento
INSERT INTO suprimentos(suprimento_nome, quantidade_comprada, custo, escritorio_id)
VALUES ('Cadeiras', 10, 300, 4000);
```

**10.2** Crie um novo departamento "Operações LATAM" vinculado a este escritório.

```sql
INSERT INTO departamentos(departamento_nome, escritorio_id)
VALUES ('Operações LATAM', 4000);
```

**10.3** Contrate 5 novos funcionários para este departamento (você e 4 colegas de turma).

```sql
INSERT INTO funcionarios(primeiro_nome, sobrenome, email, senha, telefone, data_contratacao, cargo_id, salario, gerente_id, departamento_id)
VALUES ('Onita', 'Nita', 'nitaprofissional@momento.org', 'senha1234', '1140028922', CURDATE(), 9, 50000, 209, 15),
	   ('Alice', 'Lice', 'liceprofissional@momento.org', 'senha1234', '1140028923', CURDATE(),  9, 50000, 209, 15),
       ('Laryssa', 'Lary', 'laryprofissional@momento.org', 'senha1234', '1140028924', CURDATE(),  9, 50000, 209, 15),
       ('Kauan', 'KK', 'kkprofissional@momento.org', 'senha1234', '1140028925', CURDATE(),  9, 50000, 209, 15),
       ('Arthur', 'Meida', 'meidaprofissional@momento.org', 'senha1234', '1140028926', CURDATE(), 9, 50000, 209, 15);
```

### Cenário 2: Crise Financeira

A empresa precisa reduzir custos!

**10.4** Identifique os 3 escritórios com maiores custos de suprimentos.

```sql
SELECT e.escritorio_nome AS "Escritório", SUM(s.custo * s.quantidade_comprada) AS "Custo total suprimentos"
FROM escritorios e
INNER JOIN suprimentos s
ON e.escritorio_id = s.escritorio_id
GROUP BY s.escritorio_id
ORDER BY `Custo total suprimentos` DESC
LIMIT 3;
```

**10.5** Sugira onde cortar custos: liste suprimentos com quantidade acima de 50 unidades.

```sql
SELECT s.suprimento_nome  "Suprimento", s.quantidade_comprada AS "Quantidade", e.escritorio_nome AS "Escritório"
FROM suprimentos s
INNER JOIN escritorios e
ON s.escritorio_id = e.escritorio_id
WHERE s.quantidade_comprada > 50
ORDER BY `Quantidade` DESC;
```

**10.6** Calcule quanto a empresa economizaria se reduzisse 20% dos salários acima de $15.000 (apenas calcule, não execute).

```sql
SELECT SUM(salario) AS custo_atual,  (SUM(salario) - SUM(salario * 0.20)) AS  custo_reduzido, SUM(salario * 0.20) AS economia
FROM funcionarios
WHERE salario > 15000;
```

### Cenário 3: Auditoria de Vendas

O departamento financeiro suspeita de irregularidades.

**10.7** Encontre vendas que não possuem vendedor associado.

```sql
SELECT *
FROM vendas
WHERE funcionario_id IS NULL;
```

**10.8** Verifique se há vendedores registrados nas vendas que não existem na coleção de funcionários.

```sql
SELECT v.*
FROM vendas v
LEFT JOIN funcionarios f
ON v.funcionario_id = f.funcionario_id
WHERE v.funcionario_id IS NOT NULL
AND f.funcionario_id IS NULL;
```

**10.9** Identifique produtos que aparecem nas vendas mas com preços unitários muito diferentes entre transações (variação > 10%).

R: Não é possível verificar variações de preço entre transações, pois o preço do produto está armazenado apenas na tabela produtos, enquanto a tabela vendas não possui uma coluna para o valor do preço unitário que foi vendido aquele produto.

### Cenário 4: Relatório Executivo

O CEO pediu um dashboard completo.

**10.10** Crie UMA ÚNICA query de agregação que retorne:
   - Total de funcionários
   - Custo total com salários
   - Número de departamentos
   - Número de escritórios
   - Receita total de vendas
   - Produto mais vendido


```sql
SELECT COUNT(f.funcionario_id) AS total_funcionarios, SUM(f.salario) AS custo_total_salarios, 
COUNT(DISTINCT d.departamento_id) AS num_departamentos, COUNT(DISTINCT e.escritorio_id) AS num_escritorios,
	(SELECT SUM(p.produto_price * v.quantidade_vendida)
     FROM vendas v
     INNER JOIN produtos p
     ON v.produto_id = p.produto_id) AS total_vendas,
    (SELECT p.produto_nome
     FROM produtos p
     INNER JOIN vendas v
     ON p.produto_id = v.produto_id
     GROUP BY v.produto_id
     ORDER BY SUM(v.quantidade_vendida) DESC
     LIMIT 1) AS produto_mais_vendido
FROM funcionarios f
RIGHT JOIN departamentos d
ON f.departamento_id = d.departamento_id
RIGHT JOIN escritorios e
ON d.escritorio_id = e.escritorio_id;
```
