CREATE TABLE tiempo (
   id SERIAL PRIMARY KEY,
   ano INTEGER,
   mes INTEGER,
   dia INTEGER,
   text_mes VARCHAR(255)
);
CREATE TABLE localizacion (
   id SERIAL PRIMARY KEY,
   pais_destino VARCHAR(255),
   codigo_pais CHAR(3),
   region VARCHAR(255),
   grupo_ingresos VARCHAR(255)
);
CREATE TABLE pedido (
   id SERIAL PRIMARY KEY,
   metodo_venta VARCHAR(255)
);
CREATE TABLE cliente (
	
   id SERIAL PRIMARY KEY,
   edad INTEGER,
   genero VARCHAR(255)
);
CREATE TABLE producto (
   id SERIAL PRIMARY KEY,
   nombre VARCHAR(255),
   categoria VARCHAR(255)
);
CREATE TABLE promocion (
   id SERIAL PRIMARY KEY,
   codigo VARCHAR(255),
   codigo_num INTEGER,
   fuente_referencia VARCHAR(100)
);
CREATE TABLE proveedor (
   id SERIAL PRIMARY KEY,
   nombre VARCHAR(255)
);

CREATE TABLE ventas (
   cantidad INTEGER,
   precio_unidad NUMERIC(8, 2),
   tiempo INTEGER,
   localizacion INTEGER,
   pedido INTEGER,
   cliente INTEGER,
   producto INTEGER,
   promocion INTEGER,
   proveedor INTEGER,
   FOREIGN KEY (tiempo) REFERENCES tiempo(id),
   FOREIGN KEY (localizacion) REFERENCES localizacion(id),
   FOREIGN KEY (pedido) REFERENCES pedido(id),
   FOREIGN KEY (cliente) REFERENCES cliente(id),
   FOREIGN KEY (producto) REFERENCES producto(id),
   FOREIGN KEY (promocion) REFERENCES promocion(id),
   FOREIGN KEY (proveedor) REFERENCES proveedor(id),
   PRIMARY KEY(tiempo, localizacion, pedido, cliente, producto, promocion, proveedor)
);
