
---

## 🎬 Consulta de Filmes

### 1. Buscar nome e ano dos filmes  
```sql
Select Nome, Ano from Filmes
```
- **Objetivo**: Exibir os campos básicos de cada filme.
- **Exemplo**: "De Volta para o Futuro", 1985

---

### 2. Buscar nome e ano dos filmes ordenados por ano  
```sql
Select * from Filmes order by Ano
```
- **Objetivo**: Listar todos os dados dos filmes em ordem cronológica crescente.
- **Observação**: Usa `*`, o que traz todos os campos da tabela.

---

### 3. Buscar filme "De Volta para o Futuro"  
```sql
Select Nome, Ano, Duracao from Filmes where Nome like '%Futuro%'
```
- **Objetivo**: Filtrar filmes cujo nome contenha "Futuro".
- **Exemplo**: "De Volta para o Futuro", 1985, 116 min

---

### 4. Buscar filmes lançados em 1997  
```sql
Select Nome, Ano, Duracao from Filmes where Ano = '1997'
```
- **Objetivo**: Selecionar filmes específicos de um ano.
- **Nota**: O ano está como string, ideal seria usar número (`Ano = 1997`).

---

### 5. Buscar filmes lançados após 2000  
```sql
Select Nome, Ano, Duracao from Filmes where Ano > '2000'
```
- **Objetivo**: Filmes mais recentes.
- **Exemplo**: "O Senhor dos Anéis", 2001

---

### 6. Buscar filmes com duração entre 100 e 150 minutos  
```sql
Select * from Filmes where Duracao > '100' and Duracao < '150' Order by Duracao
```
- **Objetivo**: Filmes de duração média.
- **Observação**: Comparação com strings pode gerar inconsistência; ideal usar números.

---

### 7. Quantidade de filmes por ano  
```sql
Select Ano, COUNT(*) Quantidade from Filmes Group by Ano Order by Quantidade desc
```
- **Objetivo**: Estatística de produção anual.
- **Exemplo**: Ano 1997, 12 filmes

---

## 👥 Consulta de Atores

### 8. Atores do gênero masculino  
```sql
Select * from Atores where Genero = 'M'
```
- **Objetivo**: Listar todos os atores homens.
- **Campos esperados**: PrimeiroNome, UltimoNome, Id, etc.

---

### 9. Atores do gênero feminino ordenados por nome  
```sql
Select * from Atores where Genero = 'F' Order by PrimeiroNome
```
- **Objetivo**: Listar atrizes em ordem alfabética.

---

## 🔗 Relacionamentos entre Tabelas

### 10. Filmes e seus gêneros  
```sql
-- JOIN explícito
Select A.Nome, C.Genero 
from Filmes A 
Inner join FilmesGenero B On A.Id = B.IdFilme 
Inner join Generos C On B.IdGenero = C.Id

-- JOIN implícito
Select A.Nome, C.Genero 
from Filmes A, FilmesGenero B, Generos C 
where A.Id = B.IdFilme and C.Id = B.IdGenero
```
- **Objetivo**: Relacionar filmes com seus gêneros.
- **Exemplo**: "Matrix", "Ficção Científica"

---

### 11. Filmes do gênero "Mistério"  
```sql
-- JOIN explícito
Select A.Nome, C.Genero 
from Filmes A 
Inner join FilmesGenero B On A.Id = B.IdFilme 
Inner join Generos C On B.IdGenero = C.Id 
where C.Genero = 'Mistério'

-- JOIN implícito
Select A.Nome, C.Genero 
from Filmes A, FilmesGenero B, Generos C 
where A.Id = B.IdFilme and C.Id = B.IdGenero and C.Genero = 'Mistério'
```
- **Objetivo**: Filtrar filmes de um gênero específico.

---

### 12. Filmes e seus atores com papel  
```sql
-- JOIN explícito
Select A.Nome, C.PrimeiroNome, C.UltimoNome, B.Papel 
from Filmes A 
Inner join ElencoFilme B On A.Id = B.IdFilme 
Inner join Atores C On B.IdAtor = C.Id

-- JOIN implícito
Select A.Nome, C.PrimeiroNome, C.UltimoNome, B.Papel 
from Filmes A, ElencoFilme B, Atores C 
where A.Id = B.IdFilme and B.IdAtor = C.Id
```
- **Objetivo**: Mostrar os atores e seus papéis em cada filme.
- **Exemplo**: "Titanic", Leonardo DiCaprio, "Jack Dawson"

---
