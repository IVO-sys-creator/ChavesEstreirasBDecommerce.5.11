-- Chaves Estrangeiras para garantir a integridade referencial
ALTER TABLE Enderecos
ADD CONSTRAINT fk_enderecos_usuario_id FOREIGN KEY (usuario_id) REFERENCES Usuarios(id);

ALTER TABLE Produtos
ADD CONSTRAINT fk_Produtos_categoria_id FOREIGN KEY (categoria_id) REFERENCES categorias(id);

ALTER TABLE Pedidos
ADD CONSTRAINT fk_pedidos_cliente_id FOREIGN KEY (cliente_id) REFERENCES usuarios(id);

ALTER TABLE Itens_Pedidos
ADD CONSTRAINT fk_itens_pedido_pedido_id FOREIGN KEY (pedido_id) REFERENCES pedidos(id);

ALTER TABLE Itens_Pedidos
ADD CONSTRAINT fk_itens_pedido_produto_id FOREIGN KEY (produto_id) REFERENCES produtos(id);