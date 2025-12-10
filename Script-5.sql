
-- Comando para criar tabela

create table PESSOAS (
	ID INTEGER primary key,
	NOME VARCHAR(100),
	IDADE INTEGER
);

-- INSERÇÂO DE UM DADO NA TABELA

insert into pessoas (id, nome, idade)
values (1, 'Pedro Henrique', 17);

-- INSERÇÂO De VARIOS DADOS DA TABELA

insert into pessoas (id, nome, idade)
values (2, 'Heitor Pita', 20), (3, 'Pedro Lucas', 19), (4, 'Jonata Gabriel', 16);

-- FILTRO GERAL

select * from pessoas;

-- FILTRO ESPECíFICO 

select nome, idade from pessoas;

-- FILTRO COM CONDIÇÃO

select nome, idade from pessoas
where idade >= 17;

insert into pessoas (id, nome, idade)
values (5, 'Joana Labs', 29), (6, 'João Victor', 29), (7, 'Danilo Silva', 25), (8, 'Doris Maria', 65), (9, 'Maria CLara', 30);

-- FILTRO COM CONDIÇÃO DE INTERVALO

select nome, idade from pessoas
where idade between 25 and 35;

-- ORDEM CRECENTE

select nome, idade from pessoas
order by idade asc;

-- ORDEM DECRECENTE

select nome, idade from pessoas
order by idade desc;

-- ORDEM ALFABETICA

select nome, idade from pessoas
order by nome asc;

-- ATUALIZAÇÂO DE DADO

update pessoas set idade = 35 where nome = 'João Victor';
-- SEMPRE UTILIZAR WHERE NO UPDATE, POIS SE NÃO UTILIZAR TODAS AS LINHAS SERÃO ATUALIZADAS!!!

-- VERIFICAR DADO ATUALIZADO

select * from pessoas where nome = 'João Victor';

-- DELETER DADOS

delete from pessoas where id = 3;


-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--01/12/2025

/*
*SMALLINT
*INTEGER
*BIGINT
*SERIAL
*DECIMAL/NUMERIC --> NUMERO PRECISO.
*REAL
*DOUBLE

*/




/*
 * char -> Conta todos os caracteres, ate os espaçamentos.
 * varchar -> Não conta o espaço.
 * text -> Não é muito usado, pois só é usando quando não se sabe da quantidade de caracteres maximo.
 */

/*
 * DATE -> Data da postagem.
 * TIME -> Hora.
 * TIMESTAMP -> Data e Hora.
 * TIMESTAMPTZ -> Data, Hora e Fuso Horario.
 * INTERVAL -> O Intervalo.
 */


/*
 * TRUE
 * FALSE
 * NULL
 */
create table livraria(
    id serial primary key,
    preco decimal(10, 2) not null ,
    titulo varchar(50) not null,
    data_publicacao date,
    disponivel boolean,
    autor varchar (100)
    
);

insert into  livraria (preco, titulo, data_publicacao, disponivel, autor)
values (50.00, 'Harry Potter e a Pedra Filosofal', '2001-05-15', true, 'JK'),


insert into  livraria (preco, titulo, data_publicacao, disponivel, autor)
values (50.00, 'Harry Potter e a Câmara Secreta', '2002-08-20', true, 'JK');

-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--02/12/2025

insert into livraria (preco, titulo, data_publicacao, disponivel, autor)
values (89.85, 'O Pequeno Principe', '1943-04-06', true, 'Antoine de Saint-Exupéry');

select titulo, data_publicacao from livraria
where data_publicacao > '2000-01-01';

insert into livraria (preco, titulo, data_publicacao, disponivel, autor)
values (68.99, 'Guerra dos tronos', '1996-08-06', False, 'George Martin');

insert into livraria (preco, titulo, data_publicacao, disponivel, autor)
values (102.90, 'Solo Leveling', '2016-07-25', false, 'Chugong');

select  * from livraria
where disponivel;

select  * from livraria
where not disponivel;


/*
 * Seção sobre inserção de dados com array
 */

create table Turmas (
	ID SERIAL primary key,
	NOME VARCHAR(50) not null,
	DIAS_SEMANA TEXT[] -- Array
);

insert into turmas (nome, dias_semana)
values ('Turma A', array['Segunda-Feira', 'Terça-Feira', 'Quarta-Feira'])

insert into turmas (nome, dias_semana)
values ('Turma B', array['Quinta-Feira', 'Sexta-Feira'])


create table Pedidos(
	Id Serial primary key,
	CLIENTE_ID INTEGER not null,
	DATA_PEDIDO DATE default current_date,
	STATUS VARCHAR(20) default 'Pendente',
	DESCONTO DECIMAL(5, 2) default 0.00,
	ATIVO boolean default true
);

insert into pedidos (cliente_id)
values (10);
insert into pedidos (cliente_id, status, desconto)
values (35, 'Aprovado', '10.00');


create table PACIENTE(
	ID SERIAL primary key,
	NOME VARCHAR(100),
	CPF CHAR(11) unique,
	EMAIL VARCHAR(30) unique not null
);

insert into paciente(nome, cpf, email)
values ('Douglas Lemos', '12349385709', 'douglas@gmail.com');

insert into paciente(nome, cpf, email)
values ('Alicia Cristina', '10294837483', 'aly@gmail.com');

/*
create table INSCRICOES (
	ID SERIAL primary key,
	ALUNO_ID INTEGER,
	CURSO_ID INTEGER,
	unique (ALUNO_ID, CURSO_ID) -- Evita a inserção do dado 2x
)
*/

create table PESSOAS_NOVAS(
	ID SERIAL primary key,
	NOME VARCHAR(100) not null,
	IDADE INTEGER check (IDADE >= 0 and IDADE <= 150),
	EMAIL VARCHAR(100) check (EMAIL like '%@%'),
	SEXO CHAR(1) check (SEXO in ('M', 'F', 'O')),
	SALARIO DECIMAL(10,2) check (SALARIO >= 1600.00)
);

insert into pessoas_novas(nome, idade, email, sexo, salario)
values ('Fabio de Lima', 52, 'fabio@gmail.com', 'M', 5837.00)




create table PRODUTOS_LOJA(
	ID SERIAL primary key,
	CODIGO_PRODUTO VARCHAR(20) unique not null,
	NOME VARCHAR(100) not null,
	DESCRICAO TEXT,
	PRECO_CUSTO DECIMAL(10,2) not null check (PRECO_CUSTO > 0),
	PRECO_VENDA DECIMAL(10,2) not null check (PRECO_VENDA > PRECO_CUSTO),
	ESTOQUE_ATUAL INTEGER default 0 check (ESTOQUE_ATUAL >= 0),
	ESTOQUE_MINIMO INTEGER default 10 check (ESTOQUE_MINIMO >= 0),
	PESO_KG DECIMAL(8,3) check (PESO_KG > 0),
	CATEGORIA VARCHAR(50),
	ATIVO BOOLEAN default true,
	DATA_CADASTRO TIMESTAMP default current_timestamp
);

insert into produtos_loja(codigo_produto, nome, descricao, preco_custo,preco_venda, estoque_atual, peso_kg, categoria)
values ('9485', 'Violão', 'Violão Giannini Start', 399.99, 500.00, 5, 10.00, 'Instrumento Musical')

-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--03/12/2025

create table VENDA (
	ID SERIAL primary key unique,
	NUMERO_NOTA_FISCAL VARCHAR(30) not null unique,
	DATA_VENDA TIMESTAMP default current_timestamp,
	VALOR_TOTAL DECIMAL(10,2) not null check (VALOR_TOTAL >= 0),
	FORMA_PAGAMENTO VARCHAR(50) check (FORMA_PAGAMENTO in ('Pix', 'Debito', 'Credito', 'Dinheiro')),
	STATUS_PAGAMENTO VARCHAR(20) default 'Pendente' check (STATUS_PAGAMENTO in ('Pendente', 'Pago', 'Indisponível'))
);

create table DEPARTAMENTOS (
	ID SERIAL primary key,
	NOME VARCHAR(50) not null unique,
	SIGLA VARCHAR(5),
	ATIVO BOOLEAN default true
);

create table FUNCIONARIOS (
	ID SERIAL primary key,
	NOME VARCHAR(100) not null,
	CPF CHAR(11) unique not null,
	SALARIO DECIMAL(10,2),
	DEPARTAMENTOS_ID INTEGER not null,
	
	foreign key (DEPARTAMENTOS_ID) references DEPARTAMENTOS(ID)
);

insert into departamentos(nome, sigla)
values ('Tecnologia da Informação', 'TI'), ('Recursos Humanos', 'RH'), ('Financeiro', 'FN');

insert into funcionarios (nome, cpf, salario, departamentos_id)
values ('Jonata', '10020030040', 1600.00, 1), ('Suiane', '20030040050', 2000.00, 2), ('Pedin H', '30040050060', 600.50, 3), ('Dr Pita', '40050060070', 15000.00, 1);

insert into funcionarios (nome, cpf, salario, departamentos_id)
values ('Menino dos 10%', '50060070080', 16500.00, 3);

-- Inline, Constrint, Separada e com o Nome Constraint

create table PEDIDO (
	ID SERIAL primary key,
	CLIENTE_ID references clientes(id), --INLINE
	DATA_PEDIDO DATE
);

create table CLIENTES (
	ID SERIAL primary key,
	NOME VARCHAR(100)
);

create table ITENS_PEDIDO (
	ID SERIAL primary key,
	PEDIDO_ID INTEGER,
	PRODUTO_ID INTEGER,
	QUANTIDADE INTEGER,
	
	foreign key (PEDIDO_ID) references PEDIDO(ID) --constraint separada
);

create table AVALIACOES (
	ID SERIAL primary key,
	PRODUTO_ID INTEGER,
	USUARIO_ID INTEGER,
	
	constraint fk_avaliacoes_produto -- COM O NOME CONTRAINT
		foreign key (PRODUTO_ID) reference PRODUTOS(ID)
);

-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

create table ALUNOS_NOVOS( 
    ID SERIAL PRIMARY KEY,
    MATRICULA VARCHAR(10) UNIQUE NOT NULL,
    NOME VARCHAR(100) NOT NULL
);

create table DISCIPLINAS (
    ID SERIAL PRIMARY KEY,
    CODIGO VARCHAR(10) UNIQUE NOT NULL,
    NOME VARCHAR(100) NOT NULL,
    CARGA_HORARIA INTEGER CHECK (CARGA_HORARIA >= 4)
);

create table MATRICULAS (
    ID SERIAL PRIMARY KEY,
    ALUNOS_NOVOS_ID INTEGER NOT NULL,
    DISCIPLINAS_ID INTEGER NOT NULL,
    DATA_MATRICULA DATE DEFAULT CURRENT_DATE,
    NOTA_FINAL DECIMAL(4,2),

    FOREIGN KEY (ALUNOS_NOVOS_ID) REFERENCES ALUNOS_NOVOS(ID),
    FOREIGN KEY (DISCIPLINAS_ID) REFERENCES DISCIPLINAS(ID),

    UNIQUE (ALUNOS_NOVOS_ID, DISCIPLINAS_ID)
);

insert into alunos_novos(matricula, nome)
values ('202501', 'João da Silva');

insert into disciplinas (codigo, nome, carga_horaria)
values ('INF101', 'Banco de Dados', 5), ('INF102', 'Logica de Programação', 8);

insert into matriculas (alunos_novos_id, disciplinas_id)
values (1, 1);

insert into matriculas (alunos_novos_id, disciplinas_id)
values (1, 2);

insert into alunos_novos(matricula, nome)
values ('202502', 'Joaquim Pinto');

insert into matriculas (alunos_novos_id, disciplinas_id)
values (2, 2);


-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--04/12/2025

create table PACIENTES (
	ID SERIAL primary key,
	NOME VARCHAR(120) not null,
	CPF VARCHAR(11) unique,
	STATUS VARCHAR(20) default 'Ativo'
);

create table CONSULTA(
	ID SERIAL primary key,
	PACIENTES_ID INTEGER not null references PACIENTES(ID) on delete cascade on update cascade,
	DATA_CONSULTA DATE default current_date,
	DESCRICAO TEXT
);

create table PRESCRICOES (
	ID SERIAL primary key,
	CONSULTA_ID INTEGER references CONSULTA(ID) on delete set null,
	MEDICAMENTO VARCHAR(150) not null,
	DOSAGEM VARCHAR(50)
);

create table HISTORICO_INTERNACOES (
	ID SERIAL primary key,
	PACIENTES_ID INTEGER references PACIENTES(ID) on delete restrict,
	DATA_ENTRADA DATE not null default current_date,
	DATA_SAIDA DATE not null default current_date
);

create table ANOTACOES_ADMINISTRATIVAS (
	ID SERIAL primary key,
	PACIENTES_ID INTEGER references PACIENTES(ID) on delete no action
);

insert into pacientes (nome,cpf)
values ('Jonata Souza', '10020030040'), ('Heitor Pita', '20030040050'), ('Pedro Lucas', '30040050060'), ('Suiane', '40050060070');

insert into Consulta (pacientes_id, data_consulta, descricao)
values (1, '2025-12-11', 'Consulta Cardiologia'), (2, '2025-12-08', 'Retorno Oftamologista'), (3, '2025-10-11', 'Consulta Ortopedia'), (4, '2025-12-11', 'Consulta Cardiologia'), (4, '2025-12-11', 'Retorno Cardiologia');

insert into prescricoes (consulta_id, medicamento, dosagem)
values (1, 'Aspirina', '100mg'), (2, 'Aspirina', '100mg'), (3, 'Dipirona', '100mg'),(4, 'Methiolate', '100mg')

insert into historico_internacoes (pacientes_id, data_saida)
values(2, '2025-01-15')

insert into anotacoes_administrativas (pacientes_id)
values(3)

select * from pacientes order by id;
select * from consulta order by id;
select * from prescricoes order by id;
select * from historico_internacoes order by id;
select * from anotacoes_administrativas order by id;

delete from pacientes where id = 1;

alter table pacientes
add column EMAIL VARCHAR(100);

alter table pacientes
add column TELEFONE VARCHAR(100) default '8499999-9999';

alter table pacientes
add column DATA_NASCIMENTO DATE default current_date;

alter table pacientes
drop column telefone

alter table pacientes
drop column email

alter table pacientes
alter column data_nascimento type INTEGER using data_nascimento::integer


-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

create table CLIENTES(
	ID SERIAL primary key,
	NOME VARCHAR(100),
	EMAIL VARCHAR(100) not null unique check (email like '%@%'),
	TELEFONE VARCHAR(20),
	ATIVO BOOLEAN default true,
	criado_em timestamp not null default current_timestamp
);

create table PEDIDO(
	ID SERIAL primary key,
	CLIENTE_ID INTEGER references CLIENTES(ID) on delete restrict not null,
	DATA_PEDIDO DATE default current_date,
	VALOR_TOTAL DECIMAL(12,2) not null default 0 check (VALOR_TOTAL > 0),
	STATUS VARCHAR(50) default 'Pendente' check (STATUS in ('Pendente', 'Disponível', 'Fora de Estoque'))
);

create table PRODUTOS(
	ID SERIAL primary key,
	NOME VARCHAR(100) not null,
	PRECO DECIMAL(10,2) check (PRECO > 0) not null,
	ESTOQUE INTEGER not null default 0
);

create table ITEM_PEDIDO(
	ID SERIAL primary key,
	PEDIDO_ID INTEGER not null references PEDIDO(ID) on delete cascade,
	PRODUTO_ID INTEGER not null references PRODUTOS(ID),
	QUANTIDADE INTEGER default 0,
	PRECO_UNIDADE DECIMAL(10,2) check (PRECO_UNIDADE > 0) not null
);

insert into clientes(NOME, EMAIL, TELEFONE)
values ('João','joao@example.com', '84988887777'),
	('Maria','maria@example.com', '11977776666'),
	('Carlos','carlos@example.com', '21999995555'),
	('Ana','ana@example.com', '31988886666'),
	('Pedro','pedro@example.com', '11944443333');

insert into pedido(CLIENTE_ID, VALOR_TOTAL, STATUS)
values (1, 199.90, 'Pendente'),
	(2, 89.50, 'Disponível'),
	(3, 350.00, 'Fora de Estoque'),
	(4, 49.99, 'Pendente'),
	(5, 129.90, 'Disponível');

insert into produtos(NOME, PRECO, ESTOQUE)
values ('Mouse Gamer RGB', 79.90, 120),
	('Teclado Mecânico Green Switch', 199.90, 60),
	('Monitor 17 Polegadas', 899.99, 30),
	('Headset', 149.50, 80),
	('Cabo HDMI', 29.99, 200);

insert into item_pedido(PEDIDO_ID, PRODUTO_ID, QUANTIDADE, PRECO_UNIDADE)
values (1, 1, 2, 79.90),
	(1, 5, 1, 29.99),
	(2, 2, 1, 199.90),
	(3, 3, 1, 899.99),
	(4, 4, 3, 149.50);

----------------------------------------------------------------------------------------------------------------------------------------------------------------
-- 08/12/2025

insert into clientes(NOME, EMAIL, TELEFONE)
values ('Jonas','jonas@example.com', '849888877987') returning nome, email, telefone;

update produtos set preco = preco * 1.10;

update produtos set preco = case 
when preco > 1000 then 40.00
else preco
end;

select nome, preco, preco * 0.10 as preco from produtos where preco = 1800;

select nome, preco, preco/12 as preco from produtos where preco = 4500;


insert into clientes(nome, email)
values('João', 'j@gmail.com'), ('Joao oliveira', 'po@gmail.com'), ('JOÂO Oliveira', 'jo@gmail.com'), ('JOAO SILVA', 'qwe@gmail.com');

select * from clientes
where nome like '%João%';

-- FILTRO PARA PUXAR SEM RETRIÇÃO DE ACENTUAÇÃO

select * from clientes
where nome ilike '%Joao%'

select * from clientes
where nome ilike '%João%'

select * from produtos
where preco between 1500 and 1800

select * from clientes limit 5

select * from clientes order by nome asc limit 5

select * from clientes offset 1

----------------------------------------------------------------------------------------------------------------------------------------------------------------
-- 09/12/2025


create table LIVRARIA_LEITURA(
	ID SERIAL primary key,
	NOME VARCHAR(150) not null,
	PRECO NUMERIC(10,2) not null check (preco >= 0)
);

create table CLIENTE_LEITURA(
	ID SERIAL primary key,
	NOME VARCHAR(150) not null,
	EMAIL VARCHAR(150) not null check (EMAIL like '%@%'),
	CIDADE VARCHAR(150),
	ESTADO CHAR(2)
);

create table VENDAS_LEITURA(
	ID SERIAL primary key,
	CLIENTE_ID INT references CLIENTE_LEITURA(ID),
	PRODUTO_ID INT references LIVRARIA_LEITURA(ID),
	QUANTIDADE INT not null check (QUANTIDADE > 0),
	DATA_VENDA DATE not null default current_date
);

insert into cliente_leitura(nome, email, cidade, estado)
values ('Ana Paula', 'Ana@gmail.com', 'Natal', 'RN'),
('Carlos Lima', 'Carlos@gmail.com', 'Mossoro', 'RN'),
('Rodrigo Oliveira', 'rodrigo@gmail.com', 'São Paulo', 'SP'),
('Fernanda Silva', 'nanda@gmail.com', 'Rio de Janeiro', 'RJ');

insert into livraria_leitura(nome, preco)
values ('Caderno', 25.55),
('Caneta Azul Bic', 3.20),
('Mochila', 89.90),
('Lapiseira', 15.90);

insert into vendas_leitura(cliente_id, produto_id, quantidade, data_venda)
values (1, 1, 3, '2025-01-01'),
(1,3,1, '2025-01-05'),
(2,2,10, '2025-01-02'),
(2,3,1, '2025-01-02'),
(4,2,1, '2025-03-10');

-- SABER A QUANTIDADE TOTAL DE PRODUTOS VENDIDOS

select sum(quantidade) as total_itens_vendidos from vendas_leitura;

-- SABER A MEDIA DO PRECO DE PRODTUTOS VENDIDOS

select avg(preco) as media_precos from livraria_leitura;

-- SABER QUAL PRODUTO É O MAIS CARO

select max(preco) as maior_preco from livraria_leitura;

-- SABER QUAL PRODUTO É O MAIS BARATO

select min(preco) as maior_preco from livraria_leitura;

-- SABER A QUANTIDADE DE CLIENTES

select count(*) as quantidade_clientes from cliente_leitura;

select cliente_id, sum(quantidade) as total_itens from vendas_leitura group by cliente_id;


-- SUBCONSULTAS

select * from livraria_leitura 
where preco > (select avg(preco) from livraria leitura)












