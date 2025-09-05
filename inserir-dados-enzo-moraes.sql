
INSERT INTO Leitores (nome, cpf, telefone) VALUES
('João Pereira', '123.456.789-00', '11988880001'),
('Luciana Gomes', '987.654.321-11', '11988880002'),
('Fernando Alves', '456.789.123-22', '11988880003'),
('Patrícia Costa', '321.654.987-33', '11988880004'),
('Gabriel Mendes', '741.852.963-44', '11988880005');


INSERT INTO Generos (descricao) VALUES
('Literatura Clássica'),
('Informática'),
('Biografia'),
('Ciência'),
('Aventura');


INSERT INTO Obras (titulo, escritor, ano, genero_id) VALUES
('O Guarani', 'José de Alencar', 1857, 1),
('Banco de Dados Simplificado', 'Ricardo Tech', 2021, 2),
('A Vida de Santos Dumont', 'Cláudia Histor', 2019, 3),
('Astronomia Contemporânea', 'Paulo Estelar', 2020, 4),
('Exploradores do Mar', 'Luís Navegante', 2022, 5);


INSERT INTO Locacoes (leitor_id, retirada, devolucao) VALUES
(1, '2023-07-02', '2023-07-16'),
(2, '2023-07-06', '2023-07-21'),
(3, '2023-07-12', '2023-07-27'),
(4, '2023-07-18', '2023-08-02'),
(5, '2023-07-25', '2023-08-09');


INSERT INTO ItensLocacao (locacao_id, obra_id) VALUES
(1, 1),
(1, 2),
(2, 3),
(3, 4),
(5, 5);
