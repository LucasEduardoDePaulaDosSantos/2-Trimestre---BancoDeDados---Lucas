use world_x;
SELECT * FROM countryinfo;

SELECT doc FROM countryinfo;

SELECT doc FROM countryinfo WHERE _id = 'BRA';

SELECT JSON_KEYS(doc) FROM countryinfo WHERE _id = 'USA';

SELECT JSON_KEYS(doc, "$.geaography") FROM countryinfo
WHERE _id = 'BRA';

SELECT JSON_EXTRACT(doc, "$.IndepYear") FROM countryinfo
WHERE _id = 'BRA';

SELECT JSON_EXTRACT(doc, "$.IndepYear") FROM countryinfo
WHERE _id = 'USA';

SELECT JSON_EXTRACT(doc, "$.government.HeadOfState") FROM countryinfo
WHERE _id = 'USA';

#Exiba uma tabela com a população total e média
#Da expectativa de vida de cada continente para os países
#Que são monarquias. Agrupe e ordene os dados exibidos.
SELECT JSON_EXTRACT(doc, "$.geography.Continent") as Continente,
SUM(JSON_EXTRACT(doc, "$.demographics.Population")) as Populacao,