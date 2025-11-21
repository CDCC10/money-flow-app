CREATE DATABASE money_flow_db;

USE money_flow_db;

CREATE TABLE tags (
    id SERIAL PRIMARY KEY,  -- Corregido: SERIAL en lugar de INT AUTO_INCREMENT
    name VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE transactions (
    id SERIAL PRIMARY KEY,  -- Corregido: SERIAL en lugar de INT AUTO_INCREMENT
    date DATE NOT NULL,
    amount NUMERIC(10, 2) NOT NULL,
    description VARCHAR(255) NOT NULL,
    create_on TIMESTAMP DEFAULT NOW() -- Corregido: Uso de NOW() o CURRENT_TIMESTAMP, y eliminación del ';' extra
);

CREATE TABLE transactions_tags (
    transaction_id INTEGER NOT NULL,
    tag_id INTEGER NOT NULL,
    PRIMARY KEY (transaction_id, tag_id),
    FOREIGN KEY (transaction_id) REFERENCES transactions(id) ON DELETE CASCADE,
    FOREIGN KEY (tag_id) REFERENCES tags(id) ON DELETE CASCADE
);

-- ===================================
-- INSERCIÓN DE DATOS
-- ===================================

INSERT INTO tags (name) VALUES ('Alquiler');
INSERT INTO tags (name) VALUES ('Servicio');
INSERT INTO tags (name) VALUES ('Sueldo');

INSERT INTO transactions (date, amount, description) VALUES ('2023-01-01', 1000.00, 'Pago de alquiler');
INSERT INTO transactions (date, amount, description) VALUES ('2023-01-02', 200.00, 'Factura de luz y agua');
INSERT INTO transactions (date, amount, description) VALUES ('2023-01-03', 500.00, 'Nómina de empleado');