create table if not exists CATEGORIA (
    ID SERIAL primary key,
    NOME VARCHAR(255)
);

create table if not exists FORNECEDORES(
    ID SERIAL primary key,
    NOME VARCHAR(255),
    RUA VARCHAR(255),
    CIDADE VARCHAR(255),
    ESTADO CHAR(2)
);

CREATE TABLE IF NOT EXISTS PRODUTOS (
    ID SERIAL PRIMARY KEY,
    NOME VARCHAR(255) NOT NULL,
    QUANTIDADE INTEGER NOT NULL,
    PRECO NUMERIC(10,2) NOT NULL,

    FK_FORNECEDORES INTEGER,
    FK_CATEGORIA INTEGER,

    CONSTRAINT fk_fornecedores FOREIGN KEY (FK_FORNECEDORES)
        REFERENCES FORNECEDORES(ID),

    CONSTRAINT fk_categoria FOREIGN KEY (FK_CATEGORIA)
        REFERENCES CATEGORIA(ID)
);


insert into categoria (nome)
values ('Super Luxo'), ('Importado'), ('Tecnologia'), ('Vintage'), ('Supremo');

insert into fornecedores (nome, rua, cidade, estado)
values ('Ajax SA', 'Rua Presidente Castelo Branco', 'Porto Alegre', 'RS'), ('Sansul SA', 'Av Brasil', 'Rio de Janeiro', 'RJ'), ('South Chairs', 'Rua do Moinho', 'Santa Catarina', 'RS'), (' Elon Electro', 'Rua Apolo', 'São Paulo', 'SP'), ('Mike Electro', 'Rua Pedro da Cunha', 'Curitiba', 'PR');

insert into produtos (nome, quantidade, preco, fk_fornecedores, fk_categoria)
values ('Cadeira Azul', 30, 300.00, 5, 5), ('Cadeira Vermelha', 50, 2150.00, 2, 1), ('Guarda-Roupa Disney', 400, 829.50, 4, 1), ('Torradeira Azul', 20, 9.90, 3, 1), ('TV', 30, 3000.25, 2, 2);

-- 1) Crie uma regra para garantir que o nome de um produto seja único na tabela produtos

	alter table produtos 
	add constraint unique_nome_produtos unique (nome);
	
-- 2) Defina uma constraint para garantir que o preço dos produtos nunca seja menor que zero.
	
	alter table produtos 
	add constraint menor_zero check (preco > 0)
	
-- 3) Implemente uma constraint que assegure que a coluna quantidade na tabela produtos nunca seja nula.

	alter table produtos
	alter column quantidade set not null;

-- 4) Adicione uma constraint para garatir que o estado dos fornecedores sempre siga o padão de duas letras, como "SP" ou "RJ".
	
	alter table fornecedores 
	add constraint sigla check (estado ~ '^[A-Z]{2}$');
	
-- 5) Crie uma constraint para que o nome das categorias na tabela categorias seja unico.

	alter table categoria 
	add constraint unique_nome unique (nome);
	
-- 6) Inserir dados de 2 produtos de categoria 3 e qualquer fornecedor
	
	insert into produtos (nome, quantidade, preco, fk_fornecedores, fk_categoria)
	values ('Mesa de Escritório', 15, 450.00, 3, 2), ('Monitor Gamer 24"', 20, 899.90, 3, 4);

-- 7) Inserir dados de 2 fornecedores distintos, sendo do Estado do RN e outro do estado do PB.
	
	insert into fornecedores (nome, rua, cidade, estado)
	values ('Casa do Sabor', 'Avenida Engenheiro Roberto Freire', 'Natal', 'RN'), ('Tech Soluções', 'Rua Monsenhor Walfredo Leal', 'João Pessoa', 'PB');

-- 8) Inserir dados de mais 1 categoria de nome Nacional

insert into categoria (nome)
values ('Nacional');

-- 9) Atualize a tabela produtos, aumentando o preço do produtos cujo id é 4, para R$ 298.00.

	update produtos 
	set preco = 298
	where id = 4;
	
-- 10) Recupere da tabela produtos, todos os produtos do fornecedor localizado no RS.

	select * from produtos
	where fk_fornecedores = 1 or fk_fornecedores = 3;

-- 11) Recupere da tabela produtos, todos os produtos localizados em SP.

	select * from produtos
	where fk_fornecedores = 4;
	
-- 12) Recupere da tabela produtos e fornecedores o nome do produto mais caro e o nome do fornecedores deste produto.
	
	select p.preco as preco_p, f.nome as nome_f from produtos p, fornecedores f
	where fk_fornecedores = f.id
	order by preco desc 
	limit 1;
	
-- 13) Atualize a tabela fornecedores, alterando a cidade para Parnamirim, o estado para RN e a Rua para Abel Cabral, do fornecedor cujo o nome é Elon Electro.
	
	update fornecedores
	set cidade = 'Parnamirim', estado = 'RN', rua = 'Abel Cabral'
	where id = 4
	
-- 14) Atualize a tabela produtos, alterando o preço dos produtos em 10% aumento, cujo seja SansulSA

	update produtos
	set preco = preco * 1.10
	where fk_fornecedores = 2;
	
-- 15) Atualize a tabela produtos, alterando o preço dos produtos em 10% de diminuição, cujo fornecedor seja Mike electro e a categoria seja supremo.
	
	update produtos
	set preco = preco * 0.90
	where fk_fornecedores = 5 and fk_categoria = 5
	
-- 16) Recupere da tabela produtos, todos os produtos que tenham o preço entre 8 e 2.000, ordenados a partir do maior preço.
	
	select * from produtos
	where preco > 8 and preco < 2000
	order by preco desc ;
	
-- 17) Recupere da tabela produtos, todos os produtos que tenham o preço maior que 2000, ordenados a partir do menor preço.
	
	select * from produtos
	where preco > 2000
	order by preco
	
-- 18) Recupere da tabela fornecedor, o nome de todos os fornecedores que iniciam com a letra A.
	
	select * from fornecedores 
	where UPPER(nome)  like 'A%'
	
-- 19) Recupere da tabela fornecedor, o nome de todos os fornecedores que contenham a letra S.

select nome from fornecedores
where UPPER(nome) like '%S%';

-- 20) Atualizae a tabela produtos, aumentando em 15% a quantidade de produtos que tenham o preço inferior a 300.

	update produtos
	set quantidade = quantidade * 1.15
	where preco < 300;
	
-- 21) Apague da tabela produtos todas os produtos da categoria 5.
	
	delete from produtos 
	where fk_categoria = 5;
	
-- 22) Recupere da tabela fornecedores, todos os registros cadastrados
	
	select * from fornecedores
	
-- 23) Recupere da tabela produtos, o nome dos produtos que iniciam com a letra T e tenham o preço acima de 400.
	
	select * from produtos
	where UPPER(nome) like 'T%' and preco > 400;
	
-- 24) Apague a tabela produto
	
	drop table produtos

-- 25) Liste cada catgoria e a quantidade total de produtos cadastrados nela.

	select c.nome, count(*) as total_produtos from categoria c , produtos p  
	where p.fk_categoria  = c.id
	group by c.nome;
	
-- 26) Liste cada fornecedor e a soma total dos estoques (quantidade) dos produtos fornecidos por ele.
	
	select f.nome, SUM(p.quantidade) as total_produtos from fornecedores f  , produtos p  
	where p.fk_fornecedores = f.id
	group by f.nome order by total_produtos;
	
-- 27) Para cada categoria mostre o preço médio dos produtos.
	
	select c.nome, AVG(preco) as preco_medio from categoria c, produtos p 
	where p.fk_categoria = c.id
	group by c.nome
	
-- 28) Para cada fornecedor, mostre o menor preço encontrado entre os produtos que ele fornece.
	
SELECT 
    f.nome AS fornecedor,
    p.nome AS produto,
    p.preco AS preco_menor
FROM fornecedores f
JOIN produtos p ON p.fk_fornecedores = f.id
WHERE p.preco = (
    SELECT MIN(p2.preco)
    FROM produtos p2
    WHERE p2.fk_fornecedores = f.id
)

-- 29) Mostre para cada categoria o maior preço encontrado e a quantidade de produtos cadastrados nela.

	select c.nome, MAX(p.preco) as maior_preco, count(*) as total produtos
	from produtos p, categoria c
	
-- 30)
	