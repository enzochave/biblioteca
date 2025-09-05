

CREATE TABLE Leitores (
    id_leitor SERIAL PRIMARY KEY,
    nome VARCHAR(120),
    cpf VARCHAR(14),
    telefone VARCHAR(20)
);


CREATE TABLE Generos (
    id_genero SERIAL PRIMARY KEY,
    descricao VARCHAR(100)
);

CREATE TABLE Obras (
    id_obra SERIAL PRIMARY KEY,
    titulo VARCHAR(200),
    escritor VARCHAR(120),
    ano INT,
    genero_id INT,
    FOREIGN KEY (genero_id) REFERENCES Generos(id_genero)
);

CREATE TABLE Locacoes (
    id_locacao SERIAL PRIMARY KEY,
    leitor_id INT,
    retirada DATE,
    devolucao DATE,
    FOREIGN KEY (leitor_id) REFERENCES Leitores(id_leitor)
);

CREATE TABLE ItensLocacao (
    id_item SERIAL PRIMARY KEY,
    locacao_id INT,
    obra_id INT,
    FOREIGN KEY (locacao_id) REFERENCES Locacoes(id_locacao),
    FOREIGN KEY (obra_id) REFERENCES Obras(id_obra)
);

