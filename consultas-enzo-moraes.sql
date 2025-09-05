
SELECT * FROM Leitores;

SELECT O.titulo, O.escritor, G.descricao
FROM Obras O
JOIN Generos G ON O.genero_id = G.id_genero;

SELECT Lc.id_locacao, Le.nome, Lc.retirada, Lc.devolucao
FROM Locacoes Lc
JOIN Leitores Le ON Lc.leitor_id = Le.id_leitor;

SELECT IL.id_item, O.titulo, Le.nome AS leitor
FROM ItensLocacao IL
JOIN Obras O ON IL.obra_id = O.id_obra
JOIN Locacoes Lc ON IL.locacao_id = Lc.id_locacao
JOIN Leitores Le ON Lc.leitor_id = Le.id_leitor;


SELECT G.descricao, COUNT(O.id_obra) AS total_obras
FROM Generos G
LEFT JOIN Obras O ON G.id_genero = O.genero_id
GROUP BY G.descricao;

SELECT DISTINCT Le.nome
FROM Leitores Le
JOIN Locacoes Lc ON Le.id_leitor = Lc.leitor_id
JOIN ItensLocacao IL ON Lc.id_locacao = IL.locacao_id
JOIN Obras O ON IL.obra_id = O.id_obra
JOIN Generos G ON O.genero_id = G.id_genero
WHERE G.descricao = 'Informática';
