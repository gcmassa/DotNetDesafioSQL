-- 1 - Buscar o nome e ano dos filmes

Select Nome, Ano from Filmes

-- 2 - Buscar o nome e ano dos filmes, ordenados por ordem crescente pelo ano

Select * from Filmes order by Ano

-- 3 - Buscar pelo filme de volta para o futuro, trazendo o nome, ano e a duração

Select Nome, Ano, Duracao from Filmes where Nome like '%Futuro%'

-- 4 - Buscar os filmes lançados em 1997

Select Nome, Ano, Duracao from Filmes where Ano = '1997'

-- 5 - Buscar os filmes lançados APÓS o ano 2000

Select Nome, Ano, Duracao from Filmes where Ano > '2000'

-- 6 - Buscar os filmes com a duracao maior que 100 e menor que 150, ordenando pela duracao em ordem crescente

Select * from Filmes where Duracao > '100' and Duracao < '150' Order by Duracao

-- 7 - Buscar a quantidade de filmes lançadas no ano, agrupando por ano, ordenando pela duracao em ordem decrescente

Select Ano, COUNT(*) Quantidade from Filmes Group by Ano Order by Quantidade desc

-- 8 - Buscar os Atores do gênero masculino, retornando o PrimeiroNome, UltimoNome

Select * from Atores where Genero = 'M'

-- 9 - Buscar os Atores do gênero feminino, retornando o PrimeiroNome, UltimoNome, e ordenando pelo PrimeiroNome

Select * from Atores where Genero = 'F' Order by PrimeiroNome

-- 10 - Buscar o nome do filme e o gênero

Select A.Nome, C.Genero from Filmes A Inner join FilmesGenero B On A.Id = B.IdFilme Inner join Generos C On B.IdGenero = C.Id

Select A.Nome, C.Genero from Filmes A, FilmesGenero B, Generos C where A.Id = B.IdFilme and C.Id = B.IdGenero --Resolução de maneira implicita

-- 11 - Buscar o nome do filme e o gênero do tipo "Mistério"

Select A.Nome, C.Genero from Filmes A Inner join FilmesGenero B On A.Id = B.IdFilme Inner join Generos C On B.IdGenero = C.Id where C.Genero = 'Mistério'

Select A.Nome, C.Genero from Filmes A, FilmesGenero B, Generos C where A.Id = B.IdFilme and C.Id = B.IdGenero and C.Genero = 'Mistério' --Resolução de maneira implicita

-- 12 - Buscar o nome do filme e os atores, trazendo o PrimeiroNome, UltimoNome e seu Papel

Select A.Nome, C.PrimeiroNome, C.UltimoNome, B.Papel from Filmes A Inner join ElencoFilme B On A.Id = B.IdFilme Inner join Atores C On B.IdAtor = C.Id

Select A.Nome, C.PrimeiroNome, C.UltimoNome, B.Papel from Filmes A, ElencoFilme B, Atores C where A.Id = B.IdFilme and B.IdAtor = C.Id --Resolução de maneira implicita