[Voltar README](../README.md)

# Nível 5: Produtos e Vendas

## Respostas

**5.1** Quais produtos foram vendidos pela Momento? Liste todos os produtos únicos.

<details>
<summary>Ver resposta</summary>

```
Batarangs Oficiais
Capacete do Homem-Formiga
Fake Batarang
Laço da Honestidade
Laço da Verdade
Lança-Teias
Nulificador Total
Sabre de Luz (Mace Windu)
Sentinelas do Bolivar Trask
Uniforme de Moléculas Instáveis
Uniforme do Superman
```
</details>


```sql
SELECT DISTINCT p.produto_nome
FROM produtos p
INNER JOIN vendas v
ON p.produto_id = v.produto_id
ORDER BY p.produto_nome ASC;
```

**5.2** Qual é o produto mais vendido (maior quantidade total)?

R: Uniforme do Superman	com 177 unidades vendidas.

```sql
SELECT p.produto_nome, 	SUM(v.quantidade_vendida) AS quantidade_total_vendida
FROM produtos p
INNER JOIN vendas v
ON p.produto_id = v.produto_id
GROUP BY v.produto_id
ORDER BY quantidade_total_vendida DESC
LIMIT 1;
```

**5.3** Qual é o produto menos vendido?

R: Batarangs Oficiais com 3 unidades vendidas.

```sql
SELECT p.produto_nome, 	SUM(v.quantidade_vendida) AS quantidade_total_vendida
FROM produtos p
INNER JOIN vendas v
ON p.produto_id = v.produto_id
GROUP BY v.produto_id
ORDER BY quantidade_total_vendida ASC
LIMIT 1;
```

**5.4** Pensando na relação quantidade × valor unitário, qual produto gerou mais receita para a empresa?

R: Uniforme do Superman	com 177 unidades vendidas com a receita total de 53123,01.

```sql
SELECT p.produto_nome, 	SUM(v.quantidade_vendida) AS quantidade_total_vendida, SUM(v.quantidade_vendida * p.produto_price) AS receita_total
FROM produtos p
INNER JOIN vendas v
ON p.produto_id = v.produto_id
GROUP BY v.produto_id
ORDER BY receita_total DESC
LIMIT 1;
```

**5.5** Qual é o produto mais caro (maior preço unitário) no catálogo?

R: Sabre de Luz (Mace Windu) que custa 990.29.

```sql
SELECT produto_nome, produto_price
FROM produtos
ORDER BY produto_price DESC
LIMIT 1;
```

**5.6** Qual foi o faturamento total da empresa em vendas?

R: 159186.47999999998

```sql
SELECT SUM(v.quantidade_vendida * p.produto_price) AS "Faturamento total vendas"
FROM produtos p
INNER JOIN vendas v
ON p.produto_id = v.produto_id;
```

**5.7** Quantas vendas foram realizadas no mês de junho de 2023?

R: 9 vendas.

```sql
SELECT COUNT(*) AS "Quantidade de vendas em junho de 2023"
FROM vendas
WHERE venda_data BETWEEN '2023-06-01' AND '2023-06-30';
```

**5.8** Qual vendedor realizou mais vendas (em quantidade de transações)?

R: John Russell	com 4 vendas.

```sql
SELECT CONCAT(f.primeiro_nome, ' ', f.sobrenome) AS nome_vendedor, COUNT(*) AS quantidade_vendas
FROM vendas v
INNER JOIN funcionarios f
ON v.funcionario_id = f.funcionario_id
GROUP BY v.funcionario_id
ORDER BY quantidade_vendas DESC
LIMIT 1;
```

**5.9** Qual vendedor gerou mais receita para a empresa?

R: Jonathon Taylor com 71582.79999999999 de receita.

```sql
SELECT CONCAT(f.primeiro_nome, ' ', f.sobrenome) AS nome_vendedor, SUM(v.quantidade_vendida * p.produto_price) AS receita_total
FROM vendas v
INNER JOIN funcionarios f
ON v.funcionario_id = f.funcionario_id
INNER JOIN produtos P
ON v.produto_id = p.produto_id 
GROUP BY v.funcionario_id
ORDER BY receita_total DESC
LIMIT 1;
```
