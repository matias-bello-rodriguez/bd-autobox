-- 1. Pega aquí el código que copiaste de la web
SET @pass_hash = '$2a$12$gw6aUa1dPHvXL0kPSupLs.4BnZAS2OEow0ott7hMLhHolNc/Zix9q'; 

-- 2. Ejecuta todo esto
INSERT INTO `usuario` (id, rut, primerNombre, segundoNombre, primerApellido, segundoApellido, email, rol, fechaNacimiento, saldo, password, telefono, activo, fechaCreacion) VALUES 
-- Admins
(UUID(), '11.111.111-1', 'Admin', 'Jefe', 'Supremo', 'Total', 'admin1@autobox.cl', 'Administrador', '1985-05-20', 0, @pass_hash, '+56911111111', 1, NOW()),
(UUID(), '12.222.222-2', 'Carla', 'Andrea', 'Gerente', 'Taller', 'admin2@autobox.cl', 'Administrador', '1990-08-15', 0, @pass_hash, '+56922222222', 1, NOW()),
-- Mecánicos
(UUID(), '13.333.333-3', 'Mario', 'Luis', 'Tuercas', 'Rápidas', 'mecanico1@autobox.cl', 'Mecánico', '1988-03-10', 0, @pass_hash, '+56933333333', 1, NOW()),
(UUID(), '14.444.444-4', 'Luisa', NULL, 'Pistones', 'Fuertes', 'mecanico2@autobox.cl', 'Mecánico', '1995-11-25', 0, @pass_hash, '+56944444444', 1, NOW()),
-- Clientes
(UUID(), '15.555.555-5', 'Juan', 'Carlos', 'Cliente', 'Pagador', 'cliente1@autobox.cl', 'Usuario', '2000-01-01', 50000, @pass_hash, '+56955555555', 1, NOW()),
(UUID(), '16.666.666-6', 'Ana', 'Maria', 'Piloto', 'Pruebas', 'cliente2@autobox.cl', 'Usuario', '1998-07-30', 25000, @pass_hash, '+56966666666', 1, NOW());