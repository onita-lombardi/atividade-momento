[Voltar README](../README.md)

# Nível 3: Recursos Humanos

O RH está fazendo uma análise demográfica da empresa.

## Respostas

**3.1** Quantos funcionários da empresa Momento possuem cônjuges?

R: 4 funcionários.

```sql
SELECT COUNT(DISTINCT funcionario_id) as "Quantidade de funcionários com cônjuges"
FROM dependentes
WHERE relacionamento = 'Cônjuge';
```

**3.2** Quantos funcionários possuem filhos registrados?

R: 30 funcionários.

```sql
SELECT COUNT(DISTINCT funcionario_id) as "Quantidade de funcionários com filhos"
FROM dependentes
WHERE relacionamento = 'Filha(o)';
```

**3.3** Qual funcionário foi contratado há mais tempo na empresa?

R: Steven Wayne	em 1987-06-17.

```sql
SELECT primeiro_nome, sobrenome, data_contratacao
FROM funcionarios
ORDER BY data_contratacao ASC
LIMIT 1;
```

**3.4** Qual funcionário foi contratado há menos tempo na empresa?

R: Onita Lombardi em 2026-05-06.

```sql
SELECT primeiro_nome, sobrenome, data_contratacao
FROM funcionarios
ORDER BY data_contratacao DESC
LIMIT 1;
```

**3.5** Liste os 5 funcionários com mais tempo de casa, ordenados pela data de contratação.

<details>
<summary>Lista funcionários</summary>

|primeiro_nome|sobrenome|data_contratacao|
|-------------|---------|----------------|
|Steven	|Wayne	|1987-06-17|
|Jennifer	|Whalen	|1987-09-17|
|Neena	|Kochhar	|1989-09-21|
|Alexander	|Hunold	|1990-01-03|
|Bruce	|Ernst	|1991-05-21|

</details>

<br>

```sql
SELECT primeiro_nome, sobrenome, data_contratacao
FROM funcionarios
ORDER BY data_contratacao ASC
LIMIT 5;
```

**3.6** Quantos funcionários foram contratados na década de 1990 (entre 1990-1999)?

R: 37 funcionários.

```sql
SELECT COUNT(*) AS "Funcionário contratados entre 1990-1999"
FROM funcionarios
WHERE data_contratacao BETWEEN '1990-01-01' AND '1999-12-31';
```

**3.7** Como a média salarial da Momento evoluiu ao longo dos anos? Agrupe por ano de contratação e calcule a média salarial.

<details>
<summary>Média salarial</summary>

|ano_contratacao|media_salarial|
|---------------|--------------|
|1987	|14200.000000|
|1989	|17000.000000|
|1990	|9000.000000|
|1991	|6000.000000|
|1993	|17000.000000|
|1994	|12847.500000|
|1995	|5500.000000|
|1996	|9750.000000
|1997	|6450.000000|
|1998	|5816.666667|
|1999	|5150.000000|
|2000	|19650.000000|
|2024	|8000.010000|
|2026	|4000.000000|

</details>

<br>

```sql
SELECT YEAR(data_contratacao) AS ano_contratacao, AVG(salario) AS media_salarial
FROM funcionarios
GROUP BY YEAR(data_contratacao)
ORDER BY ano_contratacao;
```