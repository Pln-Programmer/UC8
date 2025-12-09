create database videoLocadora;

-- Criação das tabelas
create table if not exists GENERO(
	ID SERIAL primary key,
	NOME VARCHAR(50) not null unique
);
create table if not exists FILME(
	ID SERIAL primary key,
	NOME VARCHAR(160) not null,
	FK_GENERO INT not null,
	constraint fr_genero foreign key(FK_GENERO) references GENERO(ID)
);


-- 1) Criar o banco de dados e os registros que existem na tabela.
--Genero

insert into genero (nome)
values ('Animação'), ('Terror'), ('Ação'), ('Drama'), ('Comédia');

--Filme
insert into filme (nome, fk_genero)
values ('Batman', 3), ('The Battle of Dark River', 3), ('White Duck', 1), ('Breaking Barriers', 4), ('The Two Hours', 2);

-- 2) Ja foi feita.

-- 3) Criar mais 5 registros na tabela filme

insert into filme (nome, fk_genero)
values ('A Origem (Inception)', 3), ('O Regresso (The Revenant)', 4), ('Coringa (Joker)', 4), ('Interestelar (Interstellar)', 4), ('Toy Story', 1);

insert into filme (nome, fk_genero)
values ('Dark)', 3);

-- 4) Criar mais dois registros na tabela genero

insert into genero (nome)
values ('Ficção científica'), ('Aventura');

-- 5) Criar uma consulta que retorne todos os filmes do gênero Horror

select nome from filme 
where fk_genero = 2;

-- 6) Criar uma consulta que retorna todos os filmes do genero horror ou drama

select nome from filme 
where fk_genero = 2 or fk_genero = 4;

-- 7) Criar uma consulta que retorne todos os filmes

select * from filme;

-- 8) Criar uma consulta que retorne todos os gêneros

select nome from genero;

-- 9) Criar uma consulta que retorne todos od filmes que começam com a letra T

select nome from filme where UPPER(nome) like 'T%';

-- 10) Atualizar todos os filmes do gênero Ação para Drama

update filme
set fk_genero = 4
where fk_genero = 3;

-- 11) Criar uma consulta que retorna o nome de todos os filmes e o nome do gênero

select f.nome as Filmes, g.nome as Genero from filme f, genero g where f.fk_genero = g.id 

-- 12) Crie uma consulta que retorne todos os filmes ordenados alfabeticamente pelo nome.

select f.nome as Filmes, g.nome as Genero 
from filme f, genero g 
where f.fk_genero = g.id 
order by  f.nome asc

-- 13) Crie uma consulta que retorne todos os filmes sujo nome contenha a palavra "Dark"

select nome from filme where UPPER(nome) like '%THE%';
