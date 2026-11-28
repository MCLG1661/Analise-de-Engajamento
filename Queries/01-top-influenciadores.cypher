// Quem são os maiores influenciadores em cada nicho?
MATCH (i:Influencer)-[:POSTS_IN_CATEGORY]->(c:Category)
RETURN c.name AS Categoria,
       i.username AS Usuario,
       i.followers AS Seguidores,
       i.engagementRate AS TaxaEngajamento,
       i.posts AS TotalPosts
ORDER BY Categoria, Seguidores DESC;
