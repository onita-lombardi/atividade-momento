[Voltar README](../README.md)

# Nível 4: Operações e Escritórios

## Respostas

**4.1** Qual é o custo total de suprimentos em cada escritório? Ordene do mais caro ao mais barato.

<details>
<summary>Ver resposta</summary>

|escritorio_nome |custo_total|
|----------------|-----------|
|Baxter Building	|20839750.00|
|Umbrella Corp	|6155000.00|
|Shuri's Palace	|5147785.00|
|Sala Winter	|4443121.00|
|Wayne Offices	|4164500.00|
|House of Mystery escritorios	|140000.00|
|Arkham Base	|100000.00|

</details>

<br>

```sql
SELECT e.escritorio_nome, SUM(s.quantidade_comprada * s.custo) AS custo_total
FROM suprimentos s
INNER JOIN escritorios e
ON s.escritorio_id = e.escritorio_id
GROUP BY s.escritorio_id
ORDER BY custo_total DESC;
```

**4.2** Qual escritório possui a maior quantidade de diferentes tipos de suprimentos?

R: Wayne Offices com 4 tipos de suprimentos diferentes.

```sql
SELECT e.escritorio_nome, COUNT(DISTINCT s.suprimento_nome) AS quantidade_tipos_suprimentos
FROM suprimentos s
INNER JOIN escritorios e
ON s.escritorio_id = e.escritorio_id
GROUP BY s.escritorio_id
ORDER BY quantidade_tipos_suprimentos DESC
LIMIT 1;

```

**4.3** Qual é o suprimento mais caro (considerando preço unitário) em toda a empresa?

R: Computers de ID = 9, com o preço de 200000,00.

```sql
SELECT suprimento_id, suprimento_nome, (custo / quantidade_comprada) AS preco_unitario
FROM suprimentos
ORDER BY preco_unitario DESC
LIMIT 1;
```

**4.4** Calcule o valor total do inventário de suprimentos da empresa (quantidade × preço unitário de todos os itens em todos os escritórios).

R: 40990156.00

```sql
SELECT SUM(custo * quantidade_comprada) AS custo_total_suprimentos
FROM suprimentos;
```
