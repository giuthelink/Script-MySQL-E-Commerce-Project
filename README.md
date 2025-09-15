
# Script MySQL Projeto E-commerce

Neste Desafio de Projeto, foi proposta a criação de um Script MySQL sobre um sistema de E-Commerce. Então, baseado nas modelagens Física e Conceitual, realizei a criação das tabelas com todas as suas respectivas Primary Keys e Foreign Keys, valendo-me de todas as peculiaridades presentes em cada atributo.

Em seguida, utilizei duas Triggers para impedir que um mesmo Cliente seja PJ e PF simultaneamente, retornando assim um erro caso isso ocorra eventualmente.

Após isso, começei a realizar Inserts com seus respectivos valores para cada tabela, agregando valores a cada uma delas.

A seguir, desenvolvi algumas consultas com comandos Insert que simulam situações reais do dia a dia empresarial, como por exemplo:

 Ex: Quais são todos os produtos disponíveis?
    
    SELECT * FROM Produto;

#### Em seguida, utilizei o comando WHERE para filtragem das consultas:

Ex: Quais pedidos estão “Em processamento”?
    
    SELECT * FROM Pedido WHERE Status_do_pedido = 'Em processamento';

#### Logo após, utilizei o conceito de Atributos Derivados para extrair informações valiosas das consultas:

Ex: Qual o valor dos produtos com acréscimo dos impostos?


    SELECT Descricao, Valor, Round(Valor * 1.1, 3) AS Valor_Com_Imposto FROM Produto;

#### Também realizei consultas Ordenadas:

Ex: Quais produtos têm o maior valor?

    SELECT * FROM Produto ORDER BY Valor ASC;

#### Realizei, também, consultas com condicionais HAVING:

 Ex: Clientes com pedidos cujo valor total ultrapassa R$2000:


    SELECT idProduto_FK, SUM(Quantidade * (SELECT Valor FROM Produto 
    WHERE Produto.idproduto = Produto_Pedido.idproduto_FK)) AS Total_Pedido FROM Produto_Pedido 
    GROUP BY idProduto_FK HAVING Total_Pedido > 2000;

#### Enfim, utilizei o Comando JOIN para unir Informações de várias tabelas em uma única Consulta:

Ex: Quais produtos têm fornecedores associados?

    SELECT p.Descricao, f.razao_social FROM Produto p
    INNER JOIN Disponibiliza d ON p.idproduto = d.idproduto_FK
    INNER JOIN Fornecedor f ON d.idFornecedor_FK = f.idFornecedor;

### Extra: 
Além do que foi requerido pelo Desafio, criei também Triggers de Backup de Dados para as informações das tabelas 'Pedido' e 'Cliente', a fim de evitar que esses Dados sejam perdidos em eventuais circunstâncias inesperadas no futuro.

Criei também Views para automatizar processos, tornando mais prático o uso do Banco de Dados no dia a dia empresarial.

## Dificuldades Enfrentadas

Dentre as dificuldades enfrentadas, a mais difícil delas foi a criação de todas as Triggers, pois o uso delas não é prático na própia Workbench do MySQL, sendo recomendado utilizar a CLI do própio MySQL, onde um erro discreto pode levar o Desenvolvedor a se ver obrigado a reescrever tudo novamente.

Outra dificuldade enfrentada foi relativa ao relacionamento das Foreign Keys, onde tive que utilizar o comando 'DROP TABLE' algumas vezes para fazer alterações nos relacionamententos entre as tabelas

### Conecte-se comigo 🤝🌐

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/giuliano-ferreira-563823210/)
[![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/giuthelink)
[![E-mail](https://img.shields.io/badge/-Email-000?style=for-the-badge&logo=microsoft-outlook&logoColor=007BFF)](mailto:giuliano.br.work@outlook.com)

# (us) MySQL Script – E-commerce Project

In this Project Challenge, the task was to create a MySQL Script for an E-Commerce system. Based on the Physical and Conceptual models, I designed the tables with their respective Primary Keys and Foreign Keys, making use of all the particularities of each attribute.

Next, I implemented two Triggers to prevent the same Customer from being both a Legal Entity (PJ) and an Individual (PF) simultaneously, returning an error if this occurs.

After that, I started inserting records with their respective values into each table, adding data to all of them.

Then, I developed some queries with INSERT commands that simulate real business situations, such as:

What are all the available products?

    SELECT * FROM Produto;

#### Next, I used the WHERE clause for query filtering:

Which orders are "Em processamento"?

    SELECT * FROM Pedido WHERE Status_do_pedido = 'Em processamento';

#### After that, I applied the concept of Derived Attributes to extract valuable information from the queries:

What is the value of products with added taxes?

    SELECT Descricao, Valor, Round(Valor * 1.1, 3) AS Valor_Com_Imposto FROM Produto;

#### I also created Ordered Queries:

Which products have the highest value?

    SELECT * FROM Produto ORDER BY Valor ASC;

#### I also performed queries with HAVING conditionals:

Customers with orders whose total value exceeds R$2000:

    SELECT idProduto_FK, SUM(Quantidade * (SELECT Valor FROM Produto 
    WHERE Produto.idproduto = Produto_Pedido.idproduto_FK)) AS Total_Pedido 
    FROM Produto_Pedido GROUP BY idProduto_FK HAVING Total_Pedido > 2000;

#### Finally, I used the JOIN command to combine information from multiple tables into a single query:

Which products have associated suppliers?

    SELECT p.Descricao, f.razao_social FROM Produto p
    INNER JOIN Disponibiliza d ON p.idproduto = d.idproduto_FK
    INNER JOIN Fornecedor f ON d.idFornecedor_FK = f.idFornecedor;

## Extra:

In addition to what was required in the Challenge, I also created Data Backup Triggers for the information in the 'Pedido' and 'Cliente' tables, in order to prevent data loss in unexpected future circumstances.

I also created Views to automate processes, making the use of the Database more practical in daily business operations.

## Challenges Faced

Among the difficulties I encountered, the most challenging was the creation of all the Triggers, since their usage is not very practical in MySQL Workbench itself. It is recommended to use the MySQL CLI, where even a small error can force the developer to rewrite everything again.

Another difficulty was related to the relationships of Foreign Keys, where I had to use the DROP TABLE command several times to make adjustments in the relationships between the tables.

### Connect with me 🤝🌐
[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/giuliano-ferreira-563823210/)
[![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/giuthelink)
[![E-mail](https://img.shields.io/badge/-Email-000?style=for-the-badge&logo=microsoft-outlook&logoColor=007BFF)](mailto:giuliano.br.work@outlook.com)