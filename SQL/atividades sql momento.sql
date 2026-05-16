use momento;

-- Nível 1: Conhecendo a Empresa
-- Seu Primeiro Dia na Momento

-- **1.1** Você acabou de ser contratado pela Momento! Vamos começar incluindo você no sistema.
INSERT INTO funcionarios(primeiro_nome, sobrenome, email, senha, telefone, data_contratacao, cargo_id, salario, gerente_id, departamento_id)
VALUES ('Onita', 'Lombardi', 'onitaprofissional@momento.org', 'senha123', '1140028922', CURDATE(), 9, 4000, 102, 6);

-- **1.2** Agora que você faz parte da equipe, quantos funcionários temos ao total na empresa?
SELECT COUNT(*) AS "Quantidade de funcionários"
FROM funcionarios;

-- **1.3** Quantos funcionários trabalham especificamente no Departamento de Tecnologia?
SELECT COUNT(*) AS "Quantidade de Funcionários Tecnologia"
FROM funcionarios f
JOIN departamentos d
ON f.departamento_id = d.departamento_id
WHERE d.departamento_nome = 'Tecnologia';

-- **1.4** Liste todos os departamentos que existem na empresa. Quantos são?
-- Lista todos os departamentos
SELECT departamento_nome
FROM departamentos
ORDER BY departamento_nome ASC;

-- Conta quantidade de departamentos
SELECT COUNT(*) AS "Quantidade de departamentos"
FROM departamentos;

-- **1.5** Quantos escritórios a Momento possui? Em quais países?
-- Quantidade de escritórios
SELECT COUNT(*) AS "Quantidade de escritórios"
FROM escritorios;

-- Paises que possuem escritórios da Momento
SELECT DISTINCT p.pais_nome
FROM escritorios e
JOIN paises p
ON e.pais_id = p.pais_id;

-- # Nível 2: Análise Financeira Básica
-- O CFO precisa de relatórios urgentes sobre os custos da empresa.

-- **2.1** Quantos funcionários trabalham no Departamento de Vendas?
SELECT COUNT(*) AS "Quantidade de Funcionários Vendas"
FROM funcionarios f
JOIN departamentos d
ON f.departamento_id = d.departamento_id
WHERE d.departamento_nome = 'Vendas';

-- **2.2** Qual é o custo total com salários do Departamento de Vendas?
SELECT SUM(f.salario) AS "Custo Total Salários do Departamento de Vendas"
FROM funcionarios f
JOIN departamentos d
ON f.departamento_id = d.departamento_id
WHERE d.departamento_nome = 'Vendas';

-- **2.3** Qual é a média salarial da empresa, excluindo os cargos de CEO, CMO e CFO?
SELECT AVG(f.salario) AS "Média Salarial"
FROM funcionarios f
JOIN cargos c
ON f.cargo_id = c.cargo_id
WHERE c.cargo_nome NOT IN ('CEO', 'CMO', 'CFO');

-- **2.4** Qual é a média salarial do Departamento de Tecnologia?
SELECT AVG(f.salario) AS "Média Salarial Departamento Tecnologia"
FROM funcionarios f
JOIN departamentos d
ON f.departamento_id = d.departamento_id
WHERE d.departamento_nome = 'Tecnologia';

-- **2.5** Qual departamento possui a maior média salarial?
SELECT d.departamento_nome AS "Departamento", AVG(f.salario) AS "Média Salarial"
FROM funcionarios f
JOIN departamentos d
ON f.departamento_id = d.departamento_id
GROUP BY d.departamento_nome
ORDER BY AVG(f.salario) DESC
LIMIT 1;

-- **2.6** Qual departamento possui o menor número de funcionários?
SELECT d.departamento_nome AS "Departamento", COUNT(f.funcionario_id) AS "Número de funcionários"
FROM funcionarios f
JOIN departamentos d
ON f.departamento_id = d.departamento_id
GROUP BY d.departamento_nome
ORDER BY COUNT(f.funcionario_id) 
LIMIT 1;

-- Nível 3: Recursos Humanos
-- O RH está fazendo uma análise demográfica da empresa.

-- 3.1 Quantos funcionários da empresa Momento possuem cônjuges?
SELECT COUNT(DISTINCT funcionario_id) as "Quantidade de funcionários com cônjuges"
FROM dependentes
WHERE relacionamento = 'Cônjuge';

-- 3.2 Quantos funcionários possuem filhos registrados?
SELECT COUNT(DISTINCT funcionario_id) as "Quantidade de funcionários com filhos"
FROM dependentes
WHERE relacionamento = 'Filha(o)';

-- 3.3 Qual funcionário foi contratado há mais tempo na empresa?
SELECT primeiro_nome, sobrenome, DATE_FORMAT(data_contratacao, '%d-%m-%Y') AS "Data de contratacao"
FROM funcionarios
ORDER BY data_contratacao ASC
LIMIT 1;

-- 3.4 Qual funcionário foi contratado há menos tempo na empresa?
SELECT primeiro_nome, sobrenome, data_contratacao
FROM funcionarios
ORDER BY data_contratacao DESC
LIMIT 1;

-- 3.5 Liste os 5 funcionários com mais tempo de casa, ordenados pela data de contratação.
SELECT primeiro_nome, sobrenome, data_contratacao
FROM funcionarios
ORDER BY data_contratacao ASC
LIMIT 5;

-- 3.6 Quantos funcionários foram contratados na década de 1990 (entre 1990-1999)?
SELECT COUNT(*) AS "Funcionário contratados entre 1990-1999"
FROM funcionarios
WHERE data_contratacao BETWEEN '1990-01-01' AND '1999-12-31';

-- 3.7 Como a média salarial da Momento evoluiu ao longo dos anos? Agrupe por ano de contratação e calcule a média salarial.
SELECT YEAR(data_contratacao) AS ano_contratacao, AVG(salario) AS media_salarial
FROM funcionarios
GROUP BY YEAR(data_contratacao)
ORDER BY ano_contratacao;

-- Nível 4: Operações e Escritórios

-- **4.1** Qual é o custo total de suprimentos em cada escritório? Ordene do mais caro ao mais barato.
SELECT e.escritorio_nome, SUM(s.quantidade_comprada * s.custo) AS custo_total
FROM suprimentos s
INNER JOIN escritorios e
ON s.escritorio_id = e.escritorio_id
GROUP BY s.escritorio_id
ORDER BY custo_total DESC;

-- **4.2** Qual escritório possui a maior quantidade de diferentes tipos de suprimentos?
SELECT e.escritorio_nome, COUNT(DISTINCT s.suprimento_nome) AS quantidade_tipos_suprimentos
FROM suprimentos s
INNER JOIN escritorios e
ON s.escritorio_id = e.escritorio_id
GROUP BY s.escritorio_id
ORDER BY quantidade_tipos_suprimentos DESC
LIMIT 1;

-- **4.3** Qual é o suprimento mais caro (considerando preço unitário) em toda a empresa?
SELECT suprimento_id, suprimento_nome, custo
FROM suprimentos
ORDER BY custo DESC
LIMIT 1;

-- **4.4** Calcule o valor total do inventário de suprimentos da empresa (quantidade × preço unitário de todos os itens em todos os escritórios).
SELECT SUM(custo * quantidade_comprada) AS custo_total_suprimentos
FROM suprimentos;

-- Nível 5: Produtos e Vendas
-- **5.1** Quais produtos foram vendidos pela Momento? Liste todos os produtos únicos.
SELECT DISTINCT p.produto_nome
FROM produtos p
INNER JOIN vendas v
ON p.produto_id = v.produto_id
ORDER BY p.produto_nome ASC;

-- **5.2** Qual é o produto mais vendido (maior quantidade total)?
SELECT p.produto_nome, 	SUM(v.quantidade_vendida) AS quantidade_total_vendida
FROM produtos p
INNER JOIN vendas v
ON p.produto_id = v.produto_id
GROUP BY v.produto_id
ORDER BY quantidade_total_vendida DESC
LIMIT 1;

-- **5.3** Qual é o produto menos vendido?
SELECT p.produto_nome, 	SUM(v.quantidade_vendida) AS quantidade_total_vendida
FROM produtos p
INNER JOIN vendas v
ON p.produto_id = v.produto_id
GROUP BY v.produto_id
ORDER BY quantidade_total_vendida ASC
LIMIT 1;

-- **5.4** Pensando na relação quantidade × valor unitário, qual produto gerou mais receita para a empresa?
SELECT p.produto_nome, 	SUM(v.quantidade_vendida) AS quantidade_total_vendida, SUM(v.quantidade_vendida * p.produto_price) AS receita_total
FROM produtos p
INNER JOIN vendas v
ON p.produto_id = v.produto_id
GROUP BY v.produto_id
ORDER BY receita_total DESC
LIMIT 1;

-- **5.5** Qual é o produto mais caro (maior preço unitário) no catálogo?
SELECT produto_nome, produto_price
FROM produtos
ORDER BY produto_price DESC
LIMIT 1;

-- **5.6** Qual foi o faturamento total da empresa em vendas?
SELECT SUM(v.quantidade_vendida * p.produto_price) AS "Faturamento total vendas"
FROM produtos p
INNER JOIN vendas v
ON p.produto_id = v.produto_id;

-- **5.7** Quantas vendas foram realizadas no mês de junho de 2023?
SELECT COUNT(*) AS "Quantidade de vendas em junho de 2023"
FROM vendas
WHERE venda_data BETWEEN '2023-06-01' AND '2023-06-30';

-- **5.8** Qual vendedor realizou mais vendas (em quantidade de transações)?
SELECT CONCAT(f.primeiro_nome, ' ', f.sobrenome) AS nome_vendedor, COUNT(*) AS quantidade_vendas
FROM vendas v
INNER JOIN funcionarios f
ON v.funcionario_id = f.funcionario_id
GROUP BY v.funcionario_id
ORDER BY quantidade_vendas DESC
LIMIT 1;

-- **5.9** Qual vendedor gerou mais receita para a empresa?
SELECT CONCAT(f.primeiro_nome, ' ', f.sobrenome) AS nome_vendedor, SUM(v.quantidade_vendida * p.produto_price) AS receita_total
FROM vendas v
INNER JOIN funcionarios f
ON v.funcionario_id = f.funcionario_id
INNER JOIN produtos P
ON v.produto_id = p.produto_id 
GROUP BY v.funcionario_id
ORDER BY receita_total DESC
LIMIT 1;

-- Nível 6: Operações de Atualização
-- A empresa está crescendo e mudanças precisam acontecer!
-- **6.1** Um novo departamento foi criado: **Inovações**. Ele será alocado no escritório "Wayne Offices". Adicione-o ao banco de dados.
INSERT INTO departamentos(departamento_nome, escritorio_id)
VALUES('Inovações', (SELECT escritorio_id FROM escritorios WHERE escritorio_nome = 'Wayne Offices'));

-- **6.2** O departamento de Inovações está sem funcionários. Transfira 2 funcionários do departamento de Tecnologia para Inovações.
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

-- **6.3** A empresa decidiu dar um aumento de 10% para todos os funcionários do departamento de Tecnologia. Atualize os salários.
UPDATE funcionarios
SET salario = salario * 1.1
WHERE departamento_id = (SELECT departamento_id FROM departamentos WHERE departamento_nome = 'Tecnologia');

SELECT f.funcionario_id, CONCAT(f.primeiro_nome, ' ', f.sobrenome) AS nome_completo, c.cargo_nome, f.salario
FROM funcionarios f
INNER JOIN departamentos d
ON f.departamento_id = d.departamento_id
INNER JOIN cargos c
ON f.cargo_id = c.cargo_id
WHERE d.departamento_nome = 'Tecnologia';

-- **6.4** O funcionário "Bruce Ernst" foi promovido a "Senior Web Developer" e recebeu um aumento para $5.000. Atualize suas informações.
INSERT INTO cargos(cargo_nome, min_salario, max_salario)
VALUES ('Senior Web Developer', 5000, 15000);

UPDATE funcionarios
SET cargo_id = (SELECT cargo_id FROM cargos WHERE cargo_nome = 'Senior Web Developer'), salario = 5000
WHERE funcionario_id = 104;

-- **6.5** Adicione um novo suprimento ao escritório "Wayne Offices": 15 unidades de "Headsets" com preço unitário de $150 cada.
INSERT INTO suprimentos(suprimento_nome, quantidade_comprada, custo, escritorio_id)
VALUES('Headsets', 15, 150, (SELECT escritorio_id FROM escritorios WHERE escritorio_nome = 'Wayne Offices'));


-- **6.6** Todos os funcionários contratados antes de 1990 estão aposentando. Remova-os do banco de dados (CUIDADO: execute um **SELECT** 
-- antes para ver quantos serão afetados!).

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

-- Nível 7: Análise Avançada com Agregações
-- 7.1 Crie um relatório mostrando cada departamento com: nome do departamento, número de funcionários, 
-- salário total e média salarial.
SELECT d.departamento_nome AS "Departamento", COUNT(f.funcionario_id) AS "N° de funcionários", 
SUM(f.salario) AS "Salário total", AVG(f.salario) AS "Média salarial"
FROM departamentos d
INNER JOIN funcionarios f
ON d.departamento_id = f.departamento_id
GROUP BY d.departamento_nome
ORDER BY d.departamento_nome ASC;

-- 7.2 Liste os 3 cargos mais comuns na empresa e quantos funcionários ocupam cada cargo.

SELECT c.cargo_nome AS "Cargo", COUNT(f.funcionario_id) AS "N° de funcionários"
FROM cargos c
INNER JOIN funcionarios f
ON c.cargo_id = f.cargo_id
GROUP BY c.cargo_nome
ORDER BY COUNT(f.funcionario_id) DESC
LIMIT 3;

-- 7.3 Encontre todos os funcionários que ganham acima da média salarial de seus respectivos departamentos.
SELECT f.funcionario_id AS "ID", CONCAT(f.primeiro_nome,' ',f.sobrenome) AS "Nome completo", 
f.salario AS "Salário", d.departamento_nome AS "Departamento" 
FROM funcionarios f
INNER JOIN departamentos d
ON d.departamento_id = f.departamento_id
WHERE f.salario > (SELECT AVG(ff.salario) 
				   FROM funcionarios ff
                   WHERE ff.departamento_id = f.departamento_id)
ORDER BY f.salario DESC;

-- 7.4 Calcule a taxa de crescimento da empresa por ano (quantos funcionários foram contratados a cada ano).
SELECT YEAR(data_contratacao) AS ano, COUNT(*)
FROM funcionarios
GROUP BY ano 
ORDER BY ano ASC;

-- 7.5 Crie um ranking dos vendedores, mostrando: nome do vendedor, número de vendas realizadas e receita total gerada.
SELECT CONCAT(f.primeiro_nome,' ',f.sobrenome) AS "Nome do vendedor", COUNT(*) AS "N° de vendas", 
SUM(v.quantidade_vendida * p.produto_price) AS "Receita total"
FROM funcionarios f
INNER JOIN vendas v
ON f.funcionario_id = v.funcionario_id
INNER JOIN produtos p
ON v.produto_id = p.produto_id
GROUP BY v.funcionario_id
ORDER BY `Receita total` DESC;

-- 7.6 Encontre os produtos que foram vendidos por apenas um vendedor.
SELECT p.produto_nome
FROM produtos p
INNER JOIN vendas v
ON p.produto_id = v.produto_id
GROUP BY p.produto_id, p.produto_nome
HAVING COUNT(DISTINCT v.funcionario_id) = 1
ORDER BY p.produto_nome;

-- Nível 8: Desafios e Otimização
-- 8.1 Desafio de Performance: Encontre todos os funcionários do departamento de Vendas que possuem dependentes (cônjuge OU filhos). 
-- Quantas formas diferentes você consegue resolver isso?
SELECT f.funcionario_id, CONCAT(f.primeiro_nome, ' ', f.sobrenome) AS nome_funcionario, depar.departamento_nome, COUNT(depen.funcionario_id) AS quantidade_dependentes
FROM funcionarios f
INNER JOIN dependentes depen
ON f.funcionario_id = depen.funcionario_id
INNER JOIN departamentos depar
ON f.departamento_id = depar.departamento_id
WHERE depar.departamento_nome = 'Vendas' AND depen.relacionamento IN ('Filha(o)', 'Cônjuge')
GROUP BY depen.funcionario_id
ORDER BY quantidade_dependentes DESC;

-- 8.2 Desafio de Lógica: Encontre funcionários que trabalham em escritórios diferentes do escritório associado ao seu departamento 
-- (se houver alguma inconsistência).
-- Não tem como encontrar pelo banco funcionários que trabalham em escritórios diferentes do escritório associado ao seu departamento, 
-- pois na tabela funcionarios só existe a associação com o departamento_id, e apenas na tabela departamentos possui o escritorio_id. 
-- Assim, nesse banco, o funcionário sempre estará associado ao escritório do seu departamento.

-- 8.3 Consulta Complexa: Crie um relatório completo de um escritório mostrando:
-- Nome do escritório
-- País
-- Número de departamentos naquele escritório
-- Número total de funcionários
-- Custo total com salários
-- Custo total com suprimentos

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

-- 8.4 Desafio de Agregação: Encontre o "departamento mais equilibrado" - aquele com a menor diferença entre o maior e menor salário.
SELECT d.departamento_nome, (MAX(f.salario) - MIN(f.salario)) AS diferenca_salarial, COUNT(f.funcionario_id) AS quant_funcionarios
FROM funcionarios f 
INNER JOIN departamentos d
ON f.departamento_id = d.departamento_id
GROUP BY d.departamento_id
HAVING COUNT(f.funcionario_id) > 1
ORDER BY diferenca_salarial ASC
LIMIT 1;

-- 8.5 Text Search: Encontre todos os produtos que contêm a palavra "Uniforme" no nome.
SELECT produto_nome
FROM produtos
WHERE produto_nome LIKE '%Uniforme%';

-- 8.6 Date Range: Encontre todas as vendas que ocorreram no segundo trimestre de 2023 (abril-junho).
SELECT *
FROM vendas
WHERE venda_data BETWEEN '2023-04-01' AND '2023-06-30'

-- Nível 9: Desafios Ninja
-- 9.1 Múltiplas Soluções: Encontre todos os funcionários cujo salário está entre $6.000 e $10.000. Resolva de 3 formas diferentes.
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
 
-- 9.2 Data Quality: Encontre todos os funcionários que NÃO possuem email ou telefone cadastrado.
SELECT *
FROM funcionarios
WHERE telefone IS NULL OR email IS NULL;

-- 9.3 Desafio de Lógica Avançada : Crie uma query que encontre "funcionários solitários" - aqueles que são os únicos em seu cargo dentro de seu departamento.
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

-- 9.4 Pipeline Complexo : Crie um relatório que mostre, para cada país:
   -- Nome do país
   -- Número de escritórios
   -- Número de departamentos
   -- Número de funcionários
   -- Receita total (soma dos salários + custo de suprimentos)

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

-- Nível 10: Casos Práticos e Simulações
-- Cenário 1: Expansão Internacional
-- A Momento quer abrir um novo escritório no Brasil.

-- 10.1 Crie o novo escritório "Momento Brasil" em São Paulo com suprimentos iniciais de sua escolha.

-- novo escritório
INSERT INTO escritorios(escritorio_id, escritorio_nome, endereco, cep, cidade, estado_provincia, pais_id)
VALUES(4000, 'Momento Brasil', 'Rua dos bobos, 0', '00000-000', 'São Paulo', 'São Paulo', 'BR');

-- novo suprimento
INSERT INTO suprimentos(suprimento_nome, quantidade_comprada, custo, escritorio_id)
VALUES ('Cadeiras', 10, 300, 4000);

-- 10.2 Crie um novo departamento "Operações LATAM" vinculado a este escritório.
INSERT INTO departamentos(departamento_nome, escritorio_id)
VALUES ('Operações LATAM', 4000);

-- 10.3 Contrate 5 novos funcionários para este departamento (você e 4 colegas de turma).
INSERT INTO funcionarios(primeiro_nome, sobrenome, email, senha, telefone, data_contratacao, cargo_id, salario, gerente_id, departamento_id)
VALUES ('Onita', 'Nita', 'nitaprofissional@momento.org', 'senha1234', '1140028922', CURDATE(), 9, 50000, 209, 15),
	   ('Alice', 'Lice', 'liceprofissional@momento.org', 'senha1234', '1140028923', CURDATE(),  9, 50000, 209, 15),
       ('Laryssa', 'Lary', 'laryprofissional@momento.org', 'senha1234', '1140028924', CURDATE(),  9, 50000, 209, 15),
       ('Kauan', 'KK', 'kkprofissional@momento.org', 'senha1234', '1140028925', CURDATE(),  9, 50000, 209, 15),
       ('Arthur', 'Meida', 'meidaprofissional@momento.org', 'senha1234', '1140028926', CURDATE(), 9, 50000, 209, 15);


-- Cenário 2: Crise Financeira
-- A empresa precisa reduzir custos!
-- 10.4** Identifique os 3 escritórios com maiores custos de suprimentos.
SELECT e.escritorio_nome AS "Escritório", SUM(s.custo * s.quantidade_comprada) AS "Custo total suprimentos"
FROM escritorios e
INNER JOIN suprimentos s
ON e.escritorio_id = s.escritorio_id
GROUP BY s.escritorio_id
ORDER BY `Custo total suprimentos` DESC
LIMIT 3;

-- 10.5** Sugira onde cortar custos: liste suprimentos com quantidade acima de 50 unidades.
SELECT s.suprimento_nome  "Suprimento", s.quantidade_comprada AS "Quantidade", e.escritorio_nome AS "Escritório"
FROM suprimentos s
INNER JOIN escritorios e
ON s.escritorio_id = e.escritorio_id
WHERE s.quantidade_comprada > 50
ORDER BY `Quantidade` DESC;

-- 10.6** Calcule quanto a empresa economizaria se reduzisse 20% dos salários acima de $15.000 (apenas calcule, não execute).
SELECT SUM(salario) AS custo_atual,  (SUM(salario) - SUM(salario * 0.20)) AS  custo_reduzido, SUM(salario * 0.20) AS economia
FROM funcionarios
WHERE salario > 15000;

-- Cenário 3: Auditoria de Vendas
-- O departamento financeiro suspeita de irregularidades.

-- 10.7 Encontre vendas que não possuem vendedor associado.
SELECT *
FROM vendas
WHERE funcionario_id IS NULL;

-- 10.8 Verifique se há vendedores registrados nas vendas que não existem na coleção de funcionários.
SELECT v.*
FROM vendas v
LEFT JOIN funcionarios f
ON v.funcionario_id = f.funcionario_id
WHERE v.funcionario_id IS NOT NULL
AND f.funcionario_id IS NULL;

-- 10.9 Identifique produtos que aparecem nas vendas mas com preços unitários muito diferentes entre transações (variação > 10%).
-- Não é possível verificar variações entre transações, pois o preço do produto está apenas na tabela produtos, e a tabela vendas 
-- não possui uma coluna para o valor do preço unitário utilizado para aquele produto.

-- Cenário 4: Relatório Executivo
-- O CEO pediu um dashboard completo.

-- 10.10 Crie UMA ÚNICA query de agregação que retorne:
--    - Total de funcionários
--    - Custo total com salários
--    - Número de departamentos
--    - Número de escritórios
--    - Receita total de vendas
--    - Produto mais vendido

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
