-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 31-10-2025 a las 01:13:20
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `ventas_db`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `clientes`
--

CREATE TABLE `clientes` (
  `id_cliente` int(11) NOT NULL,
  `nombre` varchar(200) NOT NULL,
  `documento` varchar(50) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `direccion` text DEFAULT NULL,
  `fecha_registro` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `clientes`
--

INSERT INTO `clientes` (`id_cliente`, `nombre`, `documento`, `telefono`, `email`, `direccion`, `fecha_registro`) VALUES
(1, 'Juan Pérez García', '12345678', '555-0101', 'juan.perez@email.com', 'Av. Principal 123', '2025-10-21 22:56:29'),
(2, 'María López Sánchez', '87654321', '555-0102', 'maria.lopez@email.com', 'Calle Secundaria 456', '2025-10-21 22:56:29'),
(3, 'Carlos Rodríguez', '11223344', '555-0103', 'carlos.rod@email.com', 'Barrio Centro 789', '2025-10-21 22:56:29'),
(4, 'Ana Martínez', '44332211', '555-0104', 'ana.martinez@email.com', 'Zona Norte 321', '2025-10-21 22:56:29'),
(5, 'Pedro Gómez', '55667788', '555-0105', 'pedro.gomez@email.com', 'Residencial Sur 654', '2025-10-21 22:56:29'),
(6, 'Laura Fernández', '99887766', '555-0106', 'laura.fernandez@email.com', 'Colonia Este 987', '2025-10-21 22:56:29'),
(7, 'Miguel Ángel Torres', '22334455', '555-0107', 'miguel.torres@email.com', 'Urbanización Oeste 147', '2025-10-21 22:56:29'),
(8, 'Sofia Ramírez', '66778899', '555-0108', 'sofia.ramirez@email.com', 'Sector Central 258', '2025-10-21 22:56:29'),
(9, 'Diego Morales', '33445566', '555-0109', 'diego.morales@email.com', 'Avenida 10 de Mayo 369', '2025-10-21 22:56:29'),
(10, 'Valeria Castro', '77889900', '555-0110', 'valeria.castro@email.com', 'Conjunto Residencial 741', '2025-10-21 22:56:29');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_ventas`
--

CREATE TABLE `detalle_ventas` (
  `id_detalle` int(11) NOT NULL,
  `id_venta` int(11) NOT NULL,
  `id_producto` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `precio_unitario` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id_producto` int(11) NOT NULL,
  `codigo` varchar(50) NOT NULL,
  `nombre` varchar(200) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `precio` decimal(10,2) NOT NULL,
  `stock` int(11) NOT NULL DEFAULT 0,
  `categoria` varchar(100) DEFAULT NULL,
  `fecha_registro` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id_producto`, `codigo`, `nombre`, `descripcion`, `precio`, `stock`, `categoria`, `fecha_registro`) VALUES
(1, 'PROD001', 'Laptop Dell Inspiron', 'Laptop 15.6 pulgadas, 8GB RAM', 650.00, 10, 'Electrónica', '2025-10-21 22:56:26'),
(2, 'PROD002', 'Mouse Logitech', 'Mouse inalámbrico', 25.50, 50, 'Accesorios', '2025-10-21 22:56:26'),
(3, 'PROD003', 'Teclado Mecánico', 'Teclado RGB retroiluminado', 85.00, 30, 'Accesorios', '2025-10-21 22:56:26'),
(4, 'PROD004', 'Monitor Samsung 24\"', 'Monitor Full HD', 180.00, 15, 'Electrónica', '2025-10-21 22:56:26'),
(5, 'PROD005', 'Audífonos Sony', 'Audífonos bluetooth', 45.00, 25, 'Audio', '2025-10-21 22:56:26'),
(6, 'PROD006', 'Webcam HD', 'Cámara web 1080p', 55.00, 20, 'Accesorios', '2025-10-21 22:56:26'),
(7, 'PROD007', 'SSD 500GB', 'Disco sólido Samsung', 75.00, 40, 'Almacenamiento', '2025-10-21 22:56:26'),
(8, 'PROD008', 'Memoria RAM 8GB', 'DDR4 3200MHz', 40.00, 35, 'Componentes', '2025-10-21 22:56:26'),
(9, 'PROD009', 'Cable HDMI', 'Cable HDMI 2.0 - 2m', 12.00, 100, 'Cables', '2025-10-21 22:56:26'),
(10, 'PROD010', 'Hub USB 4 puertos', 'Hub USB 3.0', 18.50, 45, 'Accesorios', '2025-10-21 22:56:26');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ventas`
--

CREATE TABLE `ventas` (
  `id_venta` int(11) NOT NULL,
  `id_cliente` int(11) NOT NULL,
  `fecha_venta` datetime DEFAULT current_timestamp(),
  `subtotal` decimal(10,2) NOT NULL,
  `impuesto` decimal(10,2) DEFAULT 0.00,
  `total` decimal(10,2) NOT NULL,
  `estado` varchar(20) DEFAULT 'completada'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `clientes`
--
ALTER TABLE `clientes`
  ADD PRIMARY KEY (`id_cliente`),
  ADD UNIQUE KEY `documento` (`documento`);

--
-- Indices de la tabla `detalle_ventas`
--
ALTER TABLE `detalle_ventas`
  ADD PRIMARY KEY (`id_detalle`),
  ADD KEY `id_venta` (`id_venta`),
  ADD KEY `id_producto` (`id_producto`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id_producto`),
  ADD UNIQUE KEY `codigo` (`codigo`);

--
-- Indices de la tabla `ventas`
--
ALTER TABLE `ventas`
  ADD PRIMARY KEY (`id_venta`),
  ADD KEY `id_cliente` (`id_cliente`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `clientes`
--
ALTER TABLE `clientes`
  MODIFY `id_cliente` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `detalle_ventas`
--
ALTER TABLE `detalle_ventas`
  MODIFY `id_detalle` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `id_producto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `ventas`
--
ALTER TABLE `ventas`
  MODIFY `id_venta` int(11) NOT NULL AUTO_INCREMENT;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `detalle_ventas`
--
ALTER TABLE `detalle_ventas`
  ADD CONSTRAINT `detalle_ventas_ibfk_1` FOREIGN KEY (`id_venta`) REFERENCES `ventas` (`id_venta`) ON DELETE CASCADE,
  ADD CONSTRAINT `detalle_ventas_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`);

--
-- Filtros para la tabla `ventas`
--
ALTER TABLE `ventas`
  ADD CONSTRAINT `ventas_ibfk_1` FOREIGN KEY (`id_cliente`) REFERENCES `clientes` (`id_cliente`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
