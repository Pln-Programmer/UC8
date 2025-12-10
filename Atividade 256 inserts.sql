create table CATEGORIAS(
	ID SERIAL primary key,
	NOME VARCHAR(100) not null,
	DESCRICAO TEXT,
	ATIVO BOOLEAN default true
);

create table PRODUTOS_VENDA(
	ID SERIAL primary key,
	NOME VARCHAR(100) not null,
	DESCRICAO TEXT,
	PRECO DECIMAL(10,2) not null check (PRECO >= 0),
	ESTOQUE INT default 0,
	ATIVO BOOLEAN default true,
	CATEGORIA_ID INT references CATEGORIAS(ID) on delete restrict not null
);

create table CLIENTES_VENDA(
	ID SERIAL primary key,
	NOME VARCHAR(100) not null,
	EMAIL VARCHAR(50) not null unique check (EMAIL like '%@%'),
	CPF VARCHAR(11) not null unique,
	TELEFONE VARCHAR(15) unique,
	DATA_CADASTRO TIMESTAMP default current_timestamp
);

create table ENDERECOS(
	ID SERIAL primary key,
	RUA VARCHAR(50) not null,
	NUMERO DECIMAL not null,
	CIDADE VARCHAR(50) not null,
	ESTADO VARCHAR(2) not null,
	CEP VARCHAR(50) not null,
	COMPLEMENTO TEXT default false,
	CLIENTES_ID INT references CLIENTES_VENDA(ID) on delete cascade not null
);

create table PEDIDOS_VENDA(
	ID SERIAL primary key,
	DATA_PEDIDO TIMESTAMP default current_timestamp,
	STATUS VARCHAR(50) default 'Em Analise' check (STATUS in ('Em Analise', 'Pendente', 'A Caminho')),
	VALOR_TOTAL DECIMAL(10,2) not null check (VALOR_TOTAL >= 0),
	CLIENTES_ID INT references CLIENTES_VENDA(ID) on delete restrict not null
);

create table ITENS_PEDIDO(
	ID SERIAL primary key,
	QUANTIDADE DECIMAL not null,
	PRECO_UNITARIO DECIMAL(10,2) not null check (PRECO_UNITARIO >= 0),
	PEDIDOS_ID INT references PEDIDOS_VENDA(ID) on delete cascade not null, 
	PRODUTOS_ID INT references PRODUTOS_VENDA(ID) on delete restrict not null
);

create table PAGAMENTOS(
	ID SERIAL primary key,
	FORMA_PAGAMENTO VARCHAR(100),
	VALOR DECIMAL(10,2) not null check (VALOR >= 0),
	DATA_PAGAMENTO TIMESTAMP default current_timestamp,
	STATUS VARCHAR(50) default 'Autentificando' check (STATUS in ('Autentificando', 'Recusado', 'Aprovado')),
	PEDIDOS_ID INT references PEDIDOS_VENDA(ID) on delete cascade not null
);

create table AVALIACOES(
	ID SERIAL primary key,
	NOTA DECIMAL check (NOTA >= 1 and NOTA <= 5),
	COMENTARIO TEXT,
	DATA_PUBLICACAO DATE default current_date,
	PRODUTOS_ID INT references PRODUTOS_VENDA(ID) on delete cascade not null, 
	CLIENTES_ID INT references CLIENTES_VENDA(ID) on delete cascade not null
);

insert into categorias (nome, descricao)
values ('Eletrônicos', 'Aparelhos e dispositivos tecnológicos'),
('Roupas', 'Vestuário para uso diário'),
('Alimentos', 'Produtos alimentícios variados'),
('Móveis', 'Itens para casa e escritório'),
('Esportes', 'Equipamentos e acessórios esportivos');

insert into produtos_venda(nome, descricao, preco, estoque, categoria_id)
values ('Smartphone X200', 'Celular moderno com ótima bateria', 1899.90, 15, 1),
('Fone Bluetooth Pro', 'Áudio sem fio de alta qualidade', 199.99, 40, 1),
('Notebook Slim 14', 'Notebook leve para estudos e trabalho', 2999.00, 10, 1),
('Caixa de Som Portátil', 'Som potente e compacto', 149.50, 25, 1),
('Camiseta Básica', 'Camiseta 100% algodão', 39.90, 50, 2),
('Calça Jeans Masculina', 'Jeans resistente e confortável', 129.90, 30, 2),
('Jaqueta Feminina', 'Jaqueta leve para frio moderado', 199.90, 20, 2),
('Tênis Casual', 'Tênis confortável para o dia a dia', 159.90, 35, 2),
('Arroz 5kg', 'Arroz tipo 1 pacote 5kg', 21.90, 60, 3),
('Feijão Preto 1kg', 'Feijão tipo 1 pacote 1kg', 8.90, 70, 3),
('Macarrão Espaguete', 'Macarrão massa longa 500g', 5.50, 80, 3),
('Café Torrado 500g', 'Café tradicional 500g', 12.99, 40, 3),
('Mesa de Escritório', 'Mesa MDF com estrutura metálica', 399.90, 8, 4),
('Cadeira Gamer', 'Cadeira ergonômica reclinável', 899.90, 5, 4),
('Estante 4 Prateleiras', 'Estante MDF para organização', 249.90, 12, 4),
('Guarda-Roupa 6 Portas', 'Guarda-roupa de madeira compacto', 1199.00, 4, 4),
('Bola de Futebol', 'Bola oficial tamanho 5', 79.90, 30, 5),
('Halter 5kg', 'Peso de academia 5kg', 59.90, 20, 5),
('Bicicleta Aro 29', 'Bike para trilha e rua', 1599.00, 6, 5),
('Luva de Boxe', 'Par de luvas para treino', 129.90, 15, 5);

insert into clientes_venda(nome, email, cpf, telefone)
values ('Mariana Costa', 'mariana.costa@email.com', '12345678901', '84988880001'),
('João Henrique', 'joao.henrique@email.com', '23456789012', '84988880002'),
('Ana Beatriz', 'ana.beatriz@email.com', '34567890123', '84988880003'),
('Pedro Almeida', 'pedro.almeida@email.com', '45678901234', '84988880004'),
('Lucas Martins', 'lucas.martins@email.com', '56789012345', '84988880005'),
('Sofia Ribeiro', 'sofia.ribeiro@email.com', '67890123456', '84988880006'),
('Carlos Eduardo', 'carlos.edu@email.com', '78901234567', '84988880007'),
('Fernanda Souza', 'fernanda.souza@email.com', '89012345678', '84988880008'),
('Ricardo Lima', 'ricardo.lima@email.com', '90123456789', '84988880009'),
('Patrícia Mendes', 'patricia.mendes@email.com', '11223344556', '84988880010'),
('Gustavo Rocha', 'gustavo.rocha@email.com', '22334455667', '84988880011'),
('Juliana Freitas', 'juliana.freitas@email.com', '33445566778', '84988880012'),
('Eduarda Nunes', 'eduarda.nunes@email.com', '44556677889', '84988880013'),
('Thiago Oliveira', 'thiago.oliveira@email.com', '55667788990', '84988880014'),
('Camila Pereira', 'camila.pereira@email.com', '66778899001', '84988880015');

insert into enderecos(rua, numero, cidade, estado, cep, clientes_id)
values ('Rua das Flores', 120, 'Natal', 'RN', '59010000', 1),
('Avenida Brasil', 450, 'Parnamirim', 'RN', '59140000', 2),
('Rua São José', 89, 'Mossoró', 'RN', '59600000', 3),
('Rua Bela Vista', 233, 'Natal', 'RN', '59020000', 4),
('Rua dos Ipês', 77, 'Caicó', 'RN', '59300000', 5),
('Avenida Central', 512, 'Natal', 'RN', '59030000', 6),
('Rua Projetada 15', 34, 'Macaíba', 'RN', '59280000', 7),
('Rua do Farol', 98, 'Touros', 'RN', '59584000', 8),
('Avenida Atlântica', 670, 'Natal', 'RN', '59090000', 9),
('Rua das Palmeiras', 101, 'Extremoz', 'RN', '59575000', 10),
('Rua Pedro Velho', 299, 'Natal', 'RN', '59023000', 11),
('Rua Rio Branco', 45, 'Parnamirim', 'RN', '59142000', 12),
('Rua das Gaivotas', 156, 'Tibau do Sul', 'RN', '59178000', 13),
('Rua Santa Luzia', 203, 'Currais Novos', 'RN', '59380000', 14),
('Rua João Câmara', 87, 'João Câmara', 'RN', '59550000', 15),
('Rua Mirassol', 55, 'Natal', 'RN', '59064000', 1),
('Rua Lagoa Nova', 140, 'Natal', 'RN', '59075000', 2),
('Avenida Monte Rei', 302, 'Parnamirim', 'RN', '59156000', 3),
('Rua da Praia', 22, 'Tibau', 'RN', '59678000', 4),
('Rua das Acácias', 189, 'Caicó', 'RN', '59302000', 5);

insert into pedidos_venda(status, valor_total, clientes_id)
values ('Em Analise', 150.90, 1),
('Pendente', 89.50, 2),
('A Caminho', 320.00, 3),
('Em Analise', 45.99, 4),
('Pendente', 560.70, 5),
('A Caminho', 120.00, 6),
('Em Analise', 78.40, 7),
('Pendente', 230.99, 8),
('A Caminho', 980.10, 9),
('Em Analise', 33.50, 10),
('Pendente', 410.75, 11),
('A Caminho', 67.20, 12),
('Em Analise', 255.60, 13),
('Pendente', 1500.00, 14),
('A Caminho', 110.00, 15),
('Em Analise', 88.80, 1),
('Pendente', 190.40, 2),
('A Caminho', 54.99, 3),
('Em Analise', 670.30, 4),
('Pendente', 39.90, 5),
('A Caminho', 410.00, 6),
('Em Analise', 215.75, 7),
('Pendente', 95.99, 8),
('A Caminho', 720.00, 9),
('Em Analise', 55.00, 10),
('Pendente', 340.20, 11),
('A Caminho', 77.80, 12),
('Em Analise', 289.99, 13),
('Pendente', 140.00, 14),
('A Caminho', 999.90, 15);

insert into itens_pedido(quantidade, preco_unitario, pedidos_id, produtos_id)
values (2, 19.90, 1, 1),
(1, 49.90, 1, 5),
(3, 12.50, 2, 3),
(1, 89.90, 2, 7),
(4, 5.99, 3, 2),
(2, 120.00, 3, 10),
(1, 15.00, 4, 4),
(2, 35.90, 5, 6),
(1, 199.90, 6, 8),
(3, 9.99, 7, 9),
(2, 14.50, 8, 11),
(4, 7.99, 9, 12),
(1, 250.00, 10, 13),
(3, 3.50, 11, 14),
(2, 79.90, 12, 15),
(1, 22.90, 13, 16),
(5, 4.99, 14, 17),
(3, 18.50, 15, 18),
(2, 29.90, 16, 19),
(1, 55.00, 17, 20),
(2, 19.90, 18, 1),
(1, 49.90, 19, 5),
(3, 12.50, 20, 3),
(1, 89.90, 21, 7),
(4, 5.99, 22, 2),
(2, 120.00, 23, 10),
(1, 15.00, 24, 4),
(2, 35.90, 25, 6),
(1, 199.90, 26, 8),
(3, 9.99, 27, 9),
(2, 14.50, 28, 11),
(4, 7.99, 29, 12),
(1, 250.00, 30, 13),
(3, 3.50, 1, 14),
(2, 79.90, 2, 15),
(1, 22.90, 3, 16),
(5, 4.99, 4, 17),
(3, 18.50, 5, 18),
(2, 29.90, 6, 19),
(1, 55.00, 7, 20),
(2, 19.90, 8, 1),
(1, 49.90, 9, 5),
(3, 12.50, 10, 3),
(1, 89.90, 11, 7),
(4, 5.99, 12, 2),
(2, 120.00, 13, 10),
(1, 15.00, 14, 4),
(2, 35.90, 15, 6),
(1, 199.90, 16, 8),
(3, 9.99, 17, 9),
(2, 14.50, 18, 11),
(4, 7.99, 19, 12),
(1, 250.00, 20, 13),
(3, 3.50, 21, 14),
(2, 79.90, 22, 15),
(1, 22.90, 23, 16),
(5, 4.99, 24, 17),
(3, 18.50, 25, 18),
(2, 29.90, 26, 19),
(1, 55.00, 27, 20);

insert into pagamentos (forma_pagamento, valor, data_pagamento, status, pedidos_id)
values ('Cartão de Crédito', 150.75, '2025-01-02', 'Aprovado', 1),
('Pix', 89.90, '2025-01-03', 'Autentificando', 2),
('Boleto', 230.00, '2025-01-04', 'Recusado', 3),
('Cartão de Débito', 120.50, '2025-01-05', 'Aprovado', 4),
('Pix', 75.00, '2025-01-06', 'Aprovado', 5),
('Boleto', 98.20, '2025-01-07', 'Autentificando', 6),
('Cartão de Crédito', 310.99, '2025-01-08', 'Recusado', 7),
('Pix', 49.99, '2025-01-09', 'Aprovado', 8),
('Cartão de Débito', 180.40, '2025-01-10', 'Aprovado', 9),
('Boleto', 260.00, '2025-01-11', 'Recusado', 10),
('Pix', 95.10, '2025-01-12', 'Aprovado', 11),
('Cartão de Crédito', 420.00, '2025-01-13', 'Autentificando', 12),
('Cartão de Débito', 130.50, '2025-01-14', 'Aprovado', 13),
('Boleto', 205.75, '2025-01-15', 'Recusado', 14),
('Pix', 150.00, '2025-01-16', 'Aprovado', 15),
('Cartão de Crédito', 310.00, '2025-01-17', 'Autentificando', 16),
('Boleto', 140.90, '2025-01-18', 'Recusado', 17),
('Pix', 87.30, '2025-01-19', 'Aprovado', 18),
('Cartão de Débito', 115.80, '2025-01-20', 'Autentificando', 19),
('Cartão de Crédito', 289.99, '2025-01-21', 'Aprovado', 20),
('Boleto', 175.00, '2025-01-22', 'Recusado', 21),
('Pix', 63.40, '2025-01-23', 'Aprovado', 22),
('Cartão de Débito', 199.99, '2025-01-24', 'Aprovado', 23),
('Cartão de Crédito', 350.80, '2025-01-25', 'Recusado', 24),
('Pix', 72.10, '2025-01-26', 'Autentificando', 25),
('Boleto', 260.40, '2025-01-27', 'Aprovado', 26),
('Cartão de Crédito', 415.99, '2025-01-28', 'Aprovado', 27),
('Pix', 80.50, '2025-01-29', 'Recusado', 28),
('Cartão de Débito', 142.60, '2025-01-30', 'Aprovado', 29),
('Boleto', 190.20, '2025-01-31', 'Autentificando', 30);

insert into avaliacoes (nota, produtos_id, clientes_id)
values (5, 1, 3),
(4, 2, 5),
(3, 3, 7),
(5, 4, 2),
(2, 5, 1),
(4, 6, 4),
(5, 7, 6),
(3, 8, 8),
(4, 9, 9),
(5, 10, 10),
(2, 11, 11),
(4, 12, 12),
(3, 13, 13),
(5, 14, 14),
(4, 15, 15),
(2, 16, 1),
(5, 17, 2),
(3, 18, 3),
(4, 19, 4),
(5, 20, 5),
(3, 1, 6),
(4, 2, 7),
(5, 3, 8),
(2, 4, 9),
(4, 5, 10),
(5, 6, 11),
(3, 7, 12),
(4, 8, 13),
(5, 9, 14),
(2, 10, 15),
(4, 11, 1),
(5, 12, 2),
(3, 13, 3),
(4, 14, 4),
(5, 15, 5),
(2, 16, 6),
(4, 17, 7),
(5, 18, 8),
(3, 19, 9),
(4, 20, 10);

drop table categorias
drop table produtos_venda
drop table clientes_venda
drop table enderecos
drop table pedidos_venda
drop table itens_pedido
drop table pagamentos
drop table avaliacoes
