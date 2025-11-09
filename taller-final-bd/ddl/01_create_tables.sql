-- Script DDL: Creación de tablas principales
CREATE TABLE semester (
  id_semester SERIAL PRIMARY KEY,
  name VARCHAR(50) NOT NULL,
  start_date DATE NOT NULL,
  end_date DATE NOT NULL,
  CHECK (start_date < end_date)
);
-- (Se omiten las demás tablas por brevedad, iguales a las del documento principal)
