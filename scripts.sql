CREATE TABLE cliente (
id_cliente SERIAL PRIMARY KEY,
nome VARCHAR(100) NOT NULL,
telefone VARCHAR(100),
email VARCHAR(100),
endereco VARCHAR(150)
);



CREATE TABLE pagamento (
id_pagamento SERIAL PRIMARY KEY,
forma VARCHAR(50) NOT NULL,
parcelas VARCHAR(10),
total VARCHAR(8),
data TIMESTAMP DEFAULT CURRENT_TIMESTAMP
id_pedidos INT NOT NULL UNIQUE
       REFERENCES pedidos(id_pedidos)
);
  


CREATE TABLE cadastros (
id_cadastros SERIAL PRIMARY KEY,
data TIMESTAMP DEFAULT CURRENT_TIMESTAMP, 
produto VARCHAR(100),
);




CREATE TABLE pedidos (
id_pedidos SERIAL PRIMARY KEY,
numero VARCHAR(10), 
data TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
id_cadastros INT NOT NULL UNIQUE 
     REFERENCES cadastros(id_cadastros)
);




CREATE TABLE perfil (
id_perfil SERIAL PRIMARY KEY,
id_cliente INT NOT NULL UNIQUE
    REFERENCES cliente(id_cliente) 
);



CREATE TABLE produtos (
id_produtos SERIAL PRIMARY KEY,
nome TEXT,
quantidade INT,
id_pedidos INT NOT NULL UNIQUE
       REFERENCES pedidos(id_pedidos)
); 



