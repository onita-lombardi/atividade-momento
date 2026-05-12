[Voltar README](../README.md)

# Nível 6: Operações de Atualização

A empresa está crescendo e mudanças precisam acontecer!

## Respostas

**6.1** Um novo departamento foi criado: **Inovações**. Ele será alocado no escritório "Wayne Offices". Adicione-o ao banco de dados.

```sql
INSERT INTO departamentos(departamento_nome, escritorio_id)
VALUES('Inovações', (SELECT escritorio_id FROM escritorios WHERE escritorio_nome = 'Wayne Offices'));
```

**6.2** O departamento de Inovações está sem funcionários. Transfira 2 funcionários do departamento de Tecnologia para Inovações.

R: Funcionários transferidos: David Austin e Valli Stark.

```sql
-- funcionários do departamento de tecnologia
SELECT f.funcionario_id, CONCAT(f.primeiro_nome, ' ', f.sobrenome) AS nome_completo, c.cargo_nome, f.salario
FROM funcionarios f
INNER JOIN departamentos d
ON f.departamento_id = d.departamento_id
INNER JOIN cargos c
ON f.cargo_id = c.cargo_id
WHERE d.departamento_nome = 'Tecnologia';

-- transferir
UPDATE funcionarios 
SET departamento_id = (SELECT departamento_id FROM departamentos WHERE departamento_nome = 'Inovações') 
WHERE funcionario_id IN (105, 106)
AND departamento_id = 6;

-- funcionários do departamento de inovações
SELECT f.funcionario_id, CONCAT(f.primeiro_nome, ' ', f.sobrenome) AS nome_completo, c.cargo_nome, f.salario
FROM funcionarios f
INNER JOIN departamentos d
ON f.departamento_id = d.departamento_id
INNER JOIN cargos c
ON f.cargo_id = c.cargo_id
WHERE d.departamento_nome = 'Inovações';
```

**6.3** A empresa decidiu dar um aumento de 10% para todos os funcionários do departamento de Tecnologia. Atualize os salários.

<details>
<summary>Salários Antigos</summary>

|funcionario_id |nome_completo |cargo_nome |salario|
|---------------|--------------|-----------|-------|
|103	|Alexander Hunold	|Web Developer	|9000.00|
|104	|Bruce Ernst	|Web Developer	|6000.00|
|107	|Diana Lorentz	|Web Developer	|4200.00|
|209	|Onita Lombardi	|Web Developer	|4000.00|

</details>

<br>

```sql
UPDATE funcionarios
SET salario = salario * 1.1
WHERE departamento_id = (SELECT departamento_id FROM departamentos WHERE departamento_nome = 'Tecnologia');
```

<details>
<summary>Salários Novo</summary>

|funcionario_id |nome_completo |cargo_nome |salario|
|---------------|--------------|-----------|-------|
|103	|Alexander Hunold	|Web Developer	|9900.00|
|104	|Bruce Ernst	|Web Developer	|6600.00|
|107	|Diana Lorentz	|Web Developer	|4620.00|
|209	|Onita Lombardi	|Web Developer	|4400.00|

</details>

<br>

**6.4** O funcionário "Bruce Ernst" foi promovido a "Senior Web Developer" e recebeu um aumento para $5.000. Atualize suas informações.

```sql
INSERT INTO cargos(cargo_nome, min_salario, max_salario)
VALUES ('Senior Web Developer', 5000, 15000);

UPDATE funcionarios
SET cargo_id = (SELECT cargo_id FROM cargos WHERE cargo_nome = 'Senior Web Developer'), salario = 5000
WHERE funcionario_id = 104;
```

**6.5** Adicione um novo suprimento ao escritório "Wayne Offices": 15 unidades de "Headsets" com preço unitário de $150 cada.

```sql
INSERT INTO suprimentos(suprimento_nome, quantidade_comprada, custo, escritorio_id)
VALUES('Headsets', 15, 150, (SELECT escritorio_id FROM escritorios WHERE escritorio_nome = 'Wayne Offices'));
```

**6.6** Todos os funcionários contratados antes de 1990 estão aposentando. Remova-os do banco de dados (CUIDADO: execute um **SELECT** antes para ver quantos serão afetados!).

Funcionários aposentados: Steven Wayne, Neena Kochhar, Jennifer Whalen.

```sql
-- funcionarios contratados antes de 1990
SELECT * 
FROM funcionarios
WHERE YEAR(data_contratacao) < 1990;

-- se são gerentes
SELECT *
FROM funcionarios
WHERE gerente_id IN (SELECT funcionario_id 
					 FROM funcionarios 
					 WHERE YEAR(data_contratacao) < 1990);

-- tira os funcionarios aposentados que eram gerentes
UPDATE funcionarios
SET gerente_id = NULL 
WHERE gerente_id IN (100, 101, 200);

-- deleta da tabela
DELETE FROM funcionarios
WHERE funcionario_id IN (100, 101, 200);
```
