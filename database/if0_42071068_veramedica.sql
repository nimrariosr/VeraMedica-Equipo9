-- phpMyAdmin SQL Dump
-- version 4.9.0.1
-- https://www.phpmyadmin.net/
--
-- Servidor: sql103.infinityfree.com
-- Tiempo de generación: 14-06-2026 a las 18:32:53
-- Versión del servidor: 11.4.12-MariaDB
-- Versión de PHP: 7.2.22

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `if0_42071068_veramedica`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categorias`
--

CREATE TABLE `categorias` (
  `id_categoria` int(11) NOT NULL,
  `nombre` varchar(80) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `categorias`
--

INSERT INTO `categorias` (`id_categoria`, `nombre`) VALUES
(1, 'Analgésicos'),
(2, 'Antigripal'),
(3, 'Controlado'),
(4, 'Curación'),
(5, 'Medicamentos'),
(6, 'Genéricos'),
(7, 'Patente'),
(8, 'Analgésicos'),
(9, 'Antigripales'),
(10, 'Antibióticos'),
(11, 'Vitaminas y Suplementos'),
(12, 'Curación'),
(13, 'Material Médico'),
(14, 'Dermatología'),
(15, 'Cuidado Personal'),
(16, 'Higiene Bucal'),
(17, 'Bebés'),
(18, 'Control de Diabetes'),
(19, 'Hipertensión'),
(20, 'Gastroenterología'),
(21, 'Alergias'),
(22, 'Salud Femenina'),
(23, 'Salud Sexual'),
(24, 'Adulto Mayor');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `citas`
--

CREATE TABLE `citas` (
  `id_cita` int(11) NOT NULL,
  `id_cliente_usuario` int(11) DEFAULT NULL,
  `id_doctor` int(11) NOT NULL,
  `id_servicio` int(11) NOT NULL,
  `nombre_paciente` varchar(120) NOT NULL,
  `apellido_paterno` varchar(100) DEFAULT NULL,
  `apellido_materno` varchar(100) DEFAULT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  `sexo` enum('Mujer','Hombre','Otro') DEFAULT 'Otro',
  `correo` varchar(150) DEFAULT NULL,
  `whatsapp` varchar(20) NOT NULL,
  `fecha` date NOT NULL,
  `hora` time NOT NULL,
  `estado` enum('Pendiente','Confirmada','Cancelada','Atendida','No asistió') DEFAULT 'Pendiente',
  `observaciones` text DEFAULT NULL,
  `diagnostico` text DEFAULT NULL,
  `tratamiento` text DEFAULT NULL,
  `observaciones_medicas` text DEFAULT NULL,
  `fecha_atencion` datetime DEFAULT NULL,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `citas`
--

INSERT INTO `citas` (`id_cita`, `id_cliente_usuario`, `id_doctor`, `id_servicio`, `nombre_paciente`, `apellido_paterno`, `apellido_materno`, `fecha_nacimiento`, `sexo`, `correo`, `whatsapp`, `fecha`, `hora`, `estado`, `observaciones`, `diagnostico`, `tratamiento`, `observaciones_medicas`, `fecha_atencion`, `creado_en`) VALUES
(31, NULL, 1, 18, 'Rios', 'Ruíz', 'Nimra', '2026-06-25', 'Hombre', 'nimraamsi.riosruiz@gmail.com', '2294392410', '2026-06-24', '20:00:00', 'Confirmada', 'snssnnsns', NULL, NULL, NULL, NULL, '2026-06-02 14:45:07'),
(32, NULL, 1, 3, 'pankyy', 'ortega ', 'kara', '2026-06-25', 'Mujer', 'saratoga1082@gmail.com', '2294392410', '2026-06-20', '20:00:00', 'Cancelada', NULL, NULL, NULL, NULL, NULL, '2026-06-02 15:07:02'),
(33, NULL, 1, 3, 'Alejandro', 'lopez', 'martinez', '2000-06-15', 'Hombre', 'cynthialimias5@gmail.com', '2219508338', '2026-06-18', '16:00:00', 'Confirmada', NULL, NULL, NULL, NULL, NULL, '2026-06-02 17:26:28'),
(34, NULL, 1, 4, 'Rios', 'Ruíz', 'Nimra', '2026-06-25', 'Mujer', 'nimraamsi.riosruiz@gmail.com', 'rgegerge', '2026-06-11', '16:00:00', 'No asistió', NULL, NULL, NULL, 'El paciente no asistió a la cita.', '2026-06-04 19:31:05', '2026-06-02 17:57:13'),
(35, NULL, 1, 4, 'Rios', 'Ruíz', 'Nimra', '2026-06-17', 'Mujer', 'nimraamsi.riosruiz@gmail.com', '2294392410', '2026-06-26', '16:00:00', 'Confirmada', NULL, NULL, NULL, NULL, NULL, '2026-06-02 18:04:17'),
(36, NULL, 1, 18, 'Rios', 'Ruíz', 'Nimra', '2026-06-24', 'Mujer', 'nimraamsi.riosruiz@gmail.com', 'sss', '2026-06-25', '20:00:00', 'Confirmada', NULL, NULL, NULL, NULL, NULL, '2026-06-04 17:06:42'),
(37, NULL, 1, 28, 'Rios', 'Ruíz', 'Nimra', '2026-06-26', 'Hombre', 'nimraamsi.riosruiz@gmail.com', '2294392410', '2026-06-24', '19:00:00', 'Atendida', NULL, 'ddddss', 'sssss', 'ddddd', '2026-06-04 19:29:21', '2026-06-04 17:09:29'),
(38, NULL, 2, 7, 'Ana', 'Lopez', 'Martinez', '1990-06-13', 'Mujer', 'analopez@gmail.com', '2294392410', '2026-06-12', '10:00:00', 'Atendida', NULL, 'zjzbbbx', 'nnananan', '123\r\nx4sa', '2026-06-04 10:19:35', '2026-06-04 17:17:12'),
(39, NULL, 1, 23, 'Ezequiel', 'Ruiz', 'Miranda', '2005-08-06', 'Hombre', 'ezequielruizmiranda06@gmail.com', '2294481246', '2026-06-05', '17:00:00', 'No asistió', NULL, NULL, NULL, 'El paciente no asistió a la cita.', '2026-06-04 19:31:59', '2026-06-05 00:46:40'),
(40, NULL, 1, 12, 'Ezequiel', 'Ruiz', 'Miranda', '2005-08-06', 'Hombre', 'ezequielruizmiranda06@gmail.com', '2294481246', '2026-06-10', '15:00:00', 'No asistió', NULL, NULL, NULL, 'El paciente no asistió a la cita.', '2026-06-04 19:31:24', '2026-06-05 00:47:09'),
(41, NULL, 2, 9, 'Alondra', 'Perez', 'Montero', '1990-07-31', 'Mujer', 'alondra@gmail.com', '1234567890', '2026-06-05', '14:00:00', 'Confirmada', NULL, NULL, NULL, NULL, NULL, '2026-06-05 00:50:27'),
(45, NULL, 1, 24, 'Rios', 'Ruíz', 'Nimra', NULL, 'Mujer', 'cynthialimias5@gmail.com', '2294392410', '2026-06-23', '18:00:00', 'Confirmada', 'x,wkcwc w', NULL, NULL, NULL, NULL, '2026-06-05 01:25:01'),
(52, 16, 1, 5, 'Ezequiel', 'Ruiz', 'Miranda', '2005-08-06', 'Mujer', 'ezequielruizmirand06@gmail.com', '2294481246', '2026-06-05', '15:00:00', 'No asistió', NULL, NULL, NULL, 'El paciente no asistió a la cita.', '2026-06-04 19:31:33', '2026-06-05 02:27:37'),
(53, 16, 1, 15, 'Ezequiel', 'Ruiz', 'Miranda', '2005-08-06', 'Mujer', 'ezequielruizmirand06@gmil.com', '2294481246', '2026-06-05', '19:00:00', 'Confirmada', NULL, NULL, NULL, NULL, NULL, '2026-06-05 02:27:52'),
(54, 16, 1, 2, 'Ezequiel', 'Ruiz', 'Miranda', '2005-08-06', 'Hombre', 'ezequielruizmirand06@gmail', '2294481246', '2026-06-05', '18:00:00', 'No asistió', NULL, NULL, NULL, 'El paciente no asistió a la cita.', '2026-06-04 19:38:19', '2026-06-05 02:28:29'),
(55, 16, 1, 6, 'Ezequiel', 'Ruiz', 'Miranda', '2005-08-06', 'Mujer', 'ezequielruizmirand06@gmail', '2294481246', '2026-06-05', '20:00:00', 'Confirmada', NULL, NULL, NULL, NULL, NULL, '2026-06-05 02:29:06'),
(56, 16, 1, 28, 'Ezequiel RM', 'Ruiz', 'Miranda', '2005-08-06', 'Mujer', 'ezequielruizmirand06@gmail', '2294481246', '2026-06-09', '15:00:00', 'Confirmada', NULL, NULL, NULL, NULL, NULL, '2026-06-05 02:31:03'),
(57, NULL, 1, 4, 'Ezequiel RM', 'Ruiz', 'Miranda', '2005-08-06', 'Mujer', 'ezequielruizmirand06@gm', '2294481246', '2026-06-08', '15:00:00', 'No asistió', NULL, NULL, NULL, 'El paciente no asistió a la cita.', '2026-06-04 19:38:26', '2026-06-05 02:32:35'),
(58, 16, 1, 23, 'Ezequiel', 'Ruiz', 'Miranda', '2027-05-11', 'Hombre', 'ezequielruizmirand06@gmail.com', '2294481246', '2026-06-08', '16:00:00', 'Confirmada', NULL, NULL, NULL, NULL, NULL, '2026-06-05 02:37:00'),
(59, 1, 1, 15, 'Rios', 'Ruíz', 'Nimra', '2026-06-24', 'Mujer', 'nimraamsi.riosruiz@gmail.com', '2294392410', '2026-06-26', '17:00:00', 'Confirmada', NULL, NULL, NULL, NULL, NULL, '2026-06-05 03:58:05'),
(60, NULL, 1, 3, 'Rios', 'Ruíz', 'Nimra', '2026-05-07', 'Hombre', 'nimraamsi.riosruiz@gmail.com', '2294392410', '2026-06-17', '16:00:00', 'Confirmada', NULL, NULL, NULL, NULL, NULL, '2026-06-05 14:15:28'),
(61, NULL, 1, 4, 'Rios', 'Ruíz', 'Nimra', '2025-06-05', 'Mujer', 'nnnnnkkk@gmsil.com', '2294392410', '2026-07-04', '15:00:00', 'Confirmada', NULL, NULL, NULL, NULL, NULL, '2026-06-05 15:37:15'),
(62, NULL, 1, 18, 'Rios', 'Ruíz', 'Nimra', '2026-04-30', 'Mujer', 'nimraamsi.riosruiz@gmail.com', '2294392410', '2026-06-20', '16:00:00', 'Confirmada', NULL, NULL, NULL, NULL, NULL, '2026-06-05 15:45:08'),
(63, NULL, 1, 4, 'Rios', 'Ruíz', 'Nimra', '2026-06-09', 'Mujer', 'nimraamsi.riosruiz@gmail.com', '2294392410', '2026-06-13', '16:00:00', 'Confirmada', NULL, NULL, NULL, NULL, NULL, '2026-06-12 01:17:46'),
(64, NULL, 1, 4, 'Fatima', 'Fati', 'Ma', '1994-06-12', 'Mujer', 'saratoga1082@gmail.com', '2146864676', '2026-06-18', '17:00:00', 'Confirmada', NULL, NULL, NULL, NULL, NULL, '2026-06-12 18:30:09'),
(65, 16, 1, 12, 'Ezequiel', 'Ruiz', 'Miranda', '2005-08-06', 'Hombre', 'ezequielruizmiranda06@gmail.com', '2294481246', '2026-06-13', '15:00:00', 'Confirmada', NULL, NULL, NULL, NULL, NULL, '2026-06-13 02:44:54'),
(66, NULL, 1, 24, 'monica', 'monic', 'loba', '2026-06-09', 'Mujer', 'cynthialimias5@gmail.com', '2232333333', '2026-06-26', '18:00:00', 'Confirmada', NULL, NULL, NULL, NULL, NULL, '2026-06-13 02:46:15'),
(67, 16, 1, 12, 'Ezequiel', 'Ruiz', 'Miranda', '2005-08-06', 'Hombre', 'ezequielruiranda06@gmail.com', '2294481246', '2026-06-13', '17:00:00', 'Confirmada', NULL, NULL, NULL, NULL, NULL, '2026-06-13 02:47:34'),
(68, NULL, 1, 1, 'Maria', 'Lopez', 'Ruiz', '2000-05-10', 'Mujer', 'maria@gmail.com', '2346899000', '2026-06-13', '20:00:00', 'Confirmada', NULL, NULL, NULL, NULL, NULL, '2026-06-13 20:07:48'),
(69, NULL, 1, 1, 'Maria', 'Lopez', 'Ruiz', '2000-05-10', 'Mujer', 'alondrarguez1717@gmail.com', '2346899000', '2026-06-15', '18:00:00', 'Confirmada', NULL, NULL, NULL, NULL, NULL, '2026-06-13 20:08:32'),
(70, NULL, 1, 15, 'Maria', 'Lopez', 'Ruiz', '2000-05-10', 'Mujer', 'alondrarguez1717@gmail.com', '2346899000', '2026-06-26', '15:00:00', 'Confirmada', NULL, NULL, NULL, NULL, NULL, '2026-06-13 20:10:11'),
(71, NULL, 1, 26, 'Maria', 'Robles', 'Perez', '2000-02-13', 'Mujer', 'febepamelaortega@gmail.com', '2741001544', '2026-06-27', '16:00:00', 'Confirmada', NULL, NULL, NULL, NULL, NULL, '2026-06-14 04:34:56');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `doctores`
--

CREATE TABLE `doctores` (
  `id_doctor` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `especialidad` varchar(100) NOT NULL,
  `activo` tinyint(4) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `doctores`
--

INSERT INTO `doctores` (`id_doctor`, `id_usuario`, `especialidad`, `activo`) VALUES
(1, 2, 'Ultrasonido', 1),
(2, 3, 'Ginecología', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `horarios_doctores`
--

CREATE TABLE `horarios_doctores` (
  `id_horario` int(11) NOT NULL,
  `id_doctor` int(11) NOT NULL,
  `dia_semana` enum('Lunes','Martes','Miércoles','Jueves','Viernes','Sábado','Domingo') NOT NULL,
  `hora_inicio` time NOT NULL,
  `hora_fin` time NOT NULL,
  `activo` tinyint(4) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `horarios_doctores`
--

INSERT INTO `horarios_doctores` (`id_horario`, `id_doctor`, `dia_semana`, `hora_inicio`, `hora_fin`, `activo`) VALUES
(1, 1, 'Lunes', '15:00:00', '21:00:00', 1),
(2, 1, 'Martes', '15:00:00', '21:00:00', 1),
(3, 1, 'Miércoles', '15:00:00', '21:00:00', 1),
(4, 1, 'Jueves', '15:00:00', '21:00:00', 1),
(5, 1, 'Viernes', '15:00:00', '21:00:00', 1),
(6, 1, 'Sábado', '15:00:00', '21:00:00', 1),
(7, 2, 'Lunes', '09:00:00', '15:00:00', 1),
(8, 2, 'Martes', '09:00:00', '15:00:00', 1),
(9, 2, 'Miércoles', '09:00:00', '15:00:00', 1),
(10, 2, 'Jueves', '09:00:00', '15:00:00', 1),
(11, 2, 'Viernes', '09:00:00', '15:00:00', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `horarios_personal`
--

CREATE TABLE `horarios_personal` (
  `id_horario_personal` int(11) NOT NULL,
  `id_personal` int(11) NOT NULL,
  `dia_semana` enum('Lunes','Martes','Miércoles','Jueves','Viernes','Sábado','Domingo') NOT NULL,
  `hora_inicio` time NOT NULL,
  `hora_fin` time NOT NULL,
  `activo` tinyint(4) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `horarios_personal`
--

INSERT INTO `horarios_personal` (`id_horario_personal`, `id_personal`, `dia_semana`, `hora_inicio`, `hora_fin`, `activo`) VALUES
(1, 1, 'Lunes', '09:00:00', '15:00:00', 1),
(2, 1, 'Martes', '09:00:00', '15:00:00', 1),
(3, 1, 'Miércoles', '09:00:00', '15:00:00', 1),
(4, 1, 'Jueves', '09:00:00', '15:00:00', 1),
(5, 1, 'Viernes', '09:00:00', '15:00:00', 1),
(6, 1, 'Sábado', '09:00:00', '15:00:00', 1),
(7, 2, 'Martes', '15:00:00', '21:00:00', 1),
(8, 2, 'Miércoles', '15:00:00', '21:00:00', 1),
(9, 2, 'Jueves', '15:00:00', '21:00:00', 1),
(10, 2, 'Viernes', '15:00:00', '21:00:00', 1),
(11, 2, 'Domingo', '10:00:00', '16:00:00', 1),
(12, 3, 'Sábado', '15:00:00', '21:00:00', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `personal_mostrador`
--

CREATE TABLE `personal_mostrador` (
  `id_personal` int(11) NOT NULL,
  `id_usuario` int(11) DEFAULT NULL,
  `nombre` varchar(120) NOT NULL,
  `turno` varchar(80) NOT NULL,
  `notas` text DEFAULT NULL,
  `activo` tinyint(4) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `personal_mostrador`
--

INSERT INTO `personal_mostrador` (`id_personal`, `id_usuario`, `nombre`, `turno`, `notas`, `activo`) VALUES
(1, 4, 'Marcela Miranda Fuentes', 'Matutino', 'Lunes a sábado de 9:00 am a 3:00 pm. Atiende ventas y limpieza de sala de ventas y pasillos de consultorios.', 1),
(2, 5, 'Mariela', 'Vespertino', 'Domingo cubre todo el horario de servicio. De martes a viernes atiende de 3:00 pm a 9:00 pm.', 1),
(3, 6, 'Ezequiel Ruiz Miranda', 'Vespertino sábado', 'Cubre descanso de Mariela los sábados de 3:00 pm a 9:00 pm.', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id_producto` int(11) NOT NULL,
  `nombre` varchar(120) NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `precio` decimal(10,2) NOT NULL,
  `stock` int(11) DEFAULT 0,
  `imagen` varchar(255) DEFAULT NULL,
  `id_categoria` int(11) DEFAULT NULL,
  `activo` tinyint(4) DEFAULT 1,
  `aplica_promocion` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id_producto`, `nombre`, `descripcion`, `precio`, `stock`, `imagen`, `id_categoria`, `activo`, `aplica_promocion`) VALUES
(1, 'Paracetamol', '500 MG 10 TABLETAS', '63.00', 30, 'uploads/productos/producto_20260601_012322_fdb2dfa4.png', 1, 1, 0),
(2, 'Ibuprofeno', '800 mg con 10 Tabletas', '72.00', 20, 'uploads/productos/producto_20260601_012308_d232106a.png', 1, 1, 0),
(3, 'Vick - Pack Jarabe 44Tos', '240 ml', '100.00', 15, 'uploads/productos/producto_20260601_012257_dcadcd43.jpg', 2, 1, 0),
(4, 'vXI-3 Xtra Antigripal', '800 mg con 10 Tabletas', '52.00', 0, 'uploads/productos/producto_20260601_012246_6d2adfc2.jpg', 2, 1, 0),
(5, 'Nasalub Solución Adulto', '240 ml', '150.00', 0, 'uploads/productos/producto_20260601_012236_f3e4b5ca.jpg', 2, 1, 0),
(6, 'Clonazepam', '2 mg', '100.00', 10, 'uploads/productos/producto_20260531_110017_66b4a546.jpg', 3, 1, 0),
(7, 'Afleno Ibuprofeno', 'Suspesión 100mg/5ml Infantil 120 ml', '55.00', 10, 'uploads/productos/producto_20260604_225812_573d7168.png', 1, 1, 0),
(8, 'KY6 Clofernamina Compuesta', 'Paracetamol / Cafeína / Fenilefrina / Clorfenamina   500 mg/25 mg/5 mg/4 mg 10 Tabletas', '20.00', 5, 'uploads/productos/producto_20260604_230225_5fae673a.png', 2, 1, 0),
(9, 'Fayrus', 'Amantadina / Clorfenamina / Paracetamol  50 mg/300 mg /3 mg 24 Cápsulas', '35.00', 7, 'uploads/productos/producto_20260604_230507_dba4b051.png', 2, 1, 0),
(10, 'Ceftriaxona Inyectable', '1G 1 Ampolleta', '60.00', 20, 'uploads/productos/producto_20260604_230935_17073027.png', 3, 1, 0),
(11, 'Microdacyn Antiseptico', '120 ml', '239.00', 0, 'uploads/productos/producto_20260604_231137_a60f0985.png', 4, 1, 0),
(12, 'Solución Hartmann', 'Cloruro de Calcio / Potasio / Sodio 600 mg/310 mg/30 mg/20 mg 500 ml', '56.00', 0, 'uploads/productos/producto_20260604_231342_d6665927.png', 4, 1, 0),
(13, 'Tribedoce Complejo B', 'Tiamina / Piridoxina / Cianocobalamina 100 mg /5 mg / 50 mcg 30 Tabletas', '33.00', 5, 'uploads/productos/producto_20260604_231645_75d00cdf.png', 1, 1, 0),
(14, 'Tribedoce 50,000 Complejo B Inyectable', 'Hidroxocobalamina, Tiamina, Piridoxina 10 mg/100 mg/50 mg/2 ml 5 ampolletas y 5 jeringas', '90.00', 10, 'uploads/productos/producto_20260604_231941_397378c8.png', 1, 1, 0),
(15, 'Mucoangin Limon', 'Ambroxol 20 mg 18 pastillas', '139.00', 1, 'uploads/productos/producto_20260604_232247_1d2ac886.jpg', 1, 1, 0),
(16, 'Ketorolaco', '10 mg 10 tabletas', '20.00', 20, 'uploads/productos/producto_20260604_232700_c613b999.png', 1, 1, 0),
(17, 'Celecoxib', '200 mg 20 capsulas', '99.00', 3, 'uploads/productos/producto_20260604_232940_fa3888eb.jpg', 1, 1, 0),
(18, 'Butilmaxil Dicloxacilina', '500mg 20 capsulas', '69.00', 5, 'uploads/productos/producto_20260604_233655_f49425e4.png', 3, 1, 0),
(19, 'Tempire PFC', 'Paracetamo / Cafeina 500 mg/50 mg 24 tabletas', '26.00', 0, 'uploads/productos/producto_20260604_234315_a2696dc7.png', 1, 1, 0),
(20, 'Alcohol Luna 70°', '125 ml', '17.00', 15, 'uploads/productos/producto_20260604_234605_f9252ca7.png', 4, 1, 1),
(21, 'Bicarbonato de Sodio Puro', '100 G', '11.00', 2, 'uploads/productos/producto_20260604_234743_c4ddb07b.png', 4, 1, 1),
(22, 'Mertodol Jaloma Tintura con Aplicador, 40ml.', 'Mertodol Jaloma Tintura con aplicador. Contiene 40 mililitros (Cloruro de benzalconio)', '25.00', 11, 'uploads/productos/producto_20260605_125542_839f6714.webp', 4, 1, 1),
(23, 'Mertodol Jaloma Tintura con Aplicador, 40ml.', 'Mertodol Jaloma Tintura con aplicador. Contiene 40 mililitros (Cloruro de benzalconio)', '25.00', 11, 'uploads/productos/producto_20260605_125723_9cd8d967.webp', 4, 0, 0),
(24, 'Le Roy', 'Premium Venda Elástica 5cm x 5m', '20.00', 30, 'uploads/productos/producto_20260605_130315_86972189.jpg', 4, 1, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `promociones`
--

CREATE TABLE `promociones` (
  `id_promocion` int(11) NOT NULL,
  `titulo` varchar(120) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `descuento` int(11) DEFAULT 0,
  `dia_semana` varchar(20) DEFAULT NULL,
  `tipo_aplicacion` varchar(20) NOT NULL DEFAULT 'todos',
  `id_categoria` int(11) DEFAULT NULL,
  `id_producto` int(11) DEFAULT NULL,
  `fecha_inicio` date DEFAULT NULL,
  `fecha_fin` date DEFAULT NULL,
  `activo` tinyint(4) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `promociones`
--

INSERT INTO `promociones` (`id_promocion`, `titulo`, `descripcion`, `descuento`, `dia_semana`, `tipo_aplicacion`, `id_categoria`, `id_producto`, `fecha_inicio`, `fecha_fin`, `activo`) VALUES
(6, 'Domingos de Ahorro', 'Todos los domingos disfruta de un 25% de descuento en medicamentos genéricos.', 25, 'Domingo', 'categoria', 2, NULL, '2026-05-31', '2026-09-30', 0),
(7, 'Lunes', 'Lunes de AHORRO', 19, 'Lunes', 'todos', NULL, NULL, '2026-06-09', '2026-06-30', 0),
(9, 'vñkgbgmkb', 'kbltkrblrkl', 80, NULL, 'todos', NULL, NULL, '2026-06-02', NULL, 0),
(10, 'Sabado de Ahorro', 'Todos los sabados disfruta de un 15% de descuento en productos de curación', 15, 'Sábado', 'categoria', 4, NULL, '2026-06-10', '2026-07-01', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `recuperacion_password`
--

CREATE TABLE `recuperacion_password` (
  `id_recuperacion` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `token` varchar(100) NOT NULL,
  `expira_en` datetime NOT NULL,
  `usado` tinyint(4) DEFAULT 0,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `recuperacion_password`
--

INSERT INTO `recuperacion_password` (`id_recuperacion`, `id_usuario`, `token`, `expira_en`, `usado`, `creado_en`) VALUES
(1, 8, '454500d759f4a99f1958e2ab96c80ebe0f38973ea852ed57379b5ec623f7398a', '2026-05-31 08:25:33', 0, '2026-05-31 05:55:33'),
(2, 8, 'ad5b64cf7a89c4646e3e9bcccef648d0b379d62e10d7a66de2ba070d454972e0', '2026-05-31 08:25:34', 0, '2026-05-31 05:55:34'),
(3, 8, 'c3b6674220e9882a9d20246c533d2eb54b49a694ff92fd54921e10ba64f84476', '2026-05-31 08:25:35', 0, '2026-05-31 05:55:35'),
(4, 8, 'a63a61a6f21f6abb2dc2ed2df58622c7714b88556f9e8439dab5f64da242da83', '2026-05-31 08:25:37', 0, '2026-05-31 05:55:37'),
(5, 8, 'f064ed02d45528cb494240d6fb6c7c04b4ce8054b6987fa54e0a0fc7fc4d4a6d', '2026-05-31 08:25:37', 0, '2026-05-31 05:55:37'),
(6, 8, 'eea24aa48fa37f34796c6c9b13b1fa469f19d85bbdc2af86602c749da0764242', '2026-05-31 08:25:37', 0, '2026-05-31 05:55:37'),
(7, 8, '8413f3c0469a6ac7d240df2a7d90b504dd5f146082c4a059c2ce539a5f32d5ce', '2026-05-31 08:25:38', 0, '2026-05-31 05:55:38'),
(8, 8, 'd8649e827ab2f1aad299bba2cdcbafd3f0227bc3b9cc52c45e2e3fc57be098a1', '2026-05-31 08:25:39', 0, '2026-05-31 05:55:39'),
(9, 8, '22beaa6ffc4149a66e3ab78592d582e2b30d5bccb986087bca28b8131449ede9', '2026-05-31 08:25:39', 0, '2026-05-31 05:55:39'),
(10, 8, '39d21397dca71377c0e81cc6c8701a7646304d04ddb3b4e34d43acfa82fd4e9c', '2026-05-31 08:25:40', 0, '2026-05-31 05:55:40'),
(11, 8, 'ab424267c9297f633c7cd85ffaae0ae2fa824225808f619ba775b2e06a9ec37c', '2026-05-31 08:25:46', 0, '2026-05-31 05:55:46'),
(12, 8, '05d82917b989345690201584496caa9751a39438485cffbd5a9c9e635fd1f598', '2026-05-31 08:25:46', 0, '2026-05-31 05:55:46'),
(13, 8, '953a842c5dd548b9568effa9b6023d07f6f78798c6caebcd1359a816e6a28f46', '2026-05-31 08:25:47', 0, '2026-05-31 05:55:47'),
(14, 8, '71668ff2a10cd9a50d28f4987ed8be06ad5dd69be0ec2eb22f1e4d22016113c4', '2026-05-31 08:25:47', 0, '2026-05-31 05:55:47'),
(15, 8, '1ac55b7eab0ef1be1a5a3de49abf48ff7f27166c1a2ced0669ff83de004ec87e', '2026-05-31 08:25:47', 0, '2026-05-31 05:55:47'),
(16, 8, '850d894d6cd905c46be7455120e662e4f6b2fab4ed30c135d5616dc8734eaf84', '2026-05-31 08:25:47', 0, '2026-05-31 05:55:47'),
(17, 8, 'cec425e028c2220d461959fb8442052f886236c6038de9c780178c45e588f547', '2026-05-31 08:25:48', 0, '2026-05-31 05:55:48'),
(18, 8, '5821957c2b360ae8af6626a4d849ca431e3edc360a1abd84131bb7ca37ff7b1d', '2026-05-31 08:25:48', 0, '2026-05-31 05:55:48'),
(19, 8, 'e2e5c5da7640d13dab0a4634e2b7b9e18b80611f49276af2be6ee6eafcbc3c86', '2026-05-31 08:25:48', 0, '2026-05-31 05:55:48'),
(20, 8, '4ed40e4a66f5fac9e37052f9ec308a238d9311c444c4d85b1e2db3453e720f46', '2026-05-31 08:25:48', 0, '2026-05-31 05:55:48'),
(21, 8, 'e8cee59106742a153d27868ca266904dfe5c1e0ce4a0f825a8b0252caae739c5', '2026-05-31 08:25:48', 0, '2026-05-31 05:55:48'),
(22, 8, '4b344abc3d3add916d029ae4372874f51edd11a6db8d0863a0d438e4ca4c83c0', '2026-05-31 08:25:49', 0, '2026-05-31 05:55:49'),
(23, 8, 'bac0a56c2d8a71ccd0f9151020da35a5ddd36909df0488d4991f32c5e40d2c8a', '2026-05-31 08:25:49', 0, '2026-05-31 05:55:49'),
(24, 8, '645fd5b0075fc9eaf58d08228b03fc8b4f6cdf5ef236474b78c3d8a137316694', '2026-05-31 08:25:49', 0, '2026-05-31 05:55:49'),
(25, 8, '5ac1bcf25ab8bc532b452f7f0e7e5764783431fa55211bf4a4ad216b777cb397', '2026-05-31 08:25:49', 0, '2026-05-31 05:55:49'),
(26, 8, 'd187da4a9b1e7fa2170b235ff728cef141748fa1a5777735653f901138884887', '2026-05-31 08:25:50', 0, '2026-05-31 05:55:50'),
(27, 8, '4b1e8fda0daaf16186780e3f9b54966604fb7cb3fcc4aa5a86f3313a5e5c95db', '2026-05-31 08:25:50', 0, '2026-05-31 05:55:50'),
(28, 8, '4d0c08fcd62ad5e8954b4e3435a79adfe171ed3dfb4b386309b88a249726c2c7', '2026-05-31 08:25:50', 0, '2026-05-31 05:55:50'),
(29, 8, '86fc87d3030a8b79927bfa6794eff7e4cdeedf52dc3a92b002fa62f5a7d10525', '2026-05-31 08:25:59', 0, '2026-05-31 05:55:59'),
(30, 8, '6e0a551a838d0cc8ecbd2ffcbfa4baacde221d7361bbf9c6a3587579bd5ed3f7', '2026-05-31 08:25:59', 0, '2026-05-31 05:55:59'),
(31, 8, '6d0e71dac5751943d63beafbbc2859fe1c5c10c569d92023f76aad678b94f4f6', '2026-05-31 08:26:00', 0, '2026-05-31 05:56:00'),
(32, 8, 'baaaa643dbfb4c0b8b6cc52c2e208b2128cd063788c75c2f1e34facdb49c936e', '2026-05-31 08:26:00', 0, '2026-05-31 05:56:00'),
(33, 7, '2e5dd021c2bfd24d51a8f9bca14e6f4826111e65288a18d69844b84f266053b3', '2026-05-31 08:26:07', 0, '2026-05-31 05:56:07'),
(34, 7, 'b31694fd367826c442228f7be8fe2ba1c3e18695f8c808ba5a4e3f4121942787', '2026-05-31 08:26:08', 0, '2026-05-31 05:56:08'),
(35, 7, 'eabba87c29d4dfad7cf3375ab79d1b3581c72f62d323d3c8d4684d74215ffe27', '2026-05-31 08:26:08', 0, '2026-05-31 05:56:08'),
(36, 7, '966e93fcae80d359a43f2a2580a490ed824c50c365542433de88562d0f7f12c8', '2026-05-31 08:26:09', 0, '2026-05-31 05:56:09'),
(37, 8, '95b2191bd00a835ae1ee65d9e35e104723af4ec022fc393810252bf9e2cc2f41', '2026-05-31 08:26:18', 0, '2026-05-31 05:56:18'),
(38, 8, '07e482dc017554dee263f263bebcc7fb64bbcd40d6e62572e2c948d0cc3c5dbd', '2026-05-31 08:31:15', 0, '2026-05-31 06:01:15'),
(39, 8, '5c1a41d5ce181eec5c674272604ce091f57d206298df7b53bd34ec45e0b5ff49', '2026-05-31 09:44:06', 0, '2026-05-31 07:14:06'),
(40, 8, 'e6e67712bc6e6620f386fff62404bb342196d1a77be63c83f793a91c5b67a98d', '2026-05-31 09:44:11', 0, '2026-05-31 07:14:11'),
(41, 8, '489071299594d564e425301245173b5759d7d541f3963ba4af601d037068397f', '2026-05-31 09:44:45', 0, '2026-05-31 07:14:45'),
(42, 8, 'a7af9ac50dbe948d4e5d1cd22d080560b42ed15dff9d4b3cd10b7959bb014756', '2026-05-31 09:45:32', 0, '2026-05-31 07:15:32'),
(43, 8, 'adae24e560fb6a0ca65f86d8f2362bbbdbf21cc3ba55c0775b661f774867a3a3', '2026-05-31 09:46:25', 0, '2026-05-31 07:16:25'),
(44, 8, '379c26641ed9a6f4d5ae7bec830085b01a98476a829fa0e79882add6ae554d8a', '2026-05-31 09:52:04', 0, '2026-05-31 07:22:04'),
(45, 8, '13afa370a86817497eecab2ae929708e8646993b20eb536b9b484b321b42b1f2', '2026-05-31 09:52:31', 0, '2026-05-31 07:22:31'),
(46, 8, '4b8b41700eed862e6f9eacd19ebf12a46f5eb6b0227765cba55ae0e0c693233e', '2026-05-31 09:53:01', 0, '2026-05-31 07:23:01'),
(47, 8, 'bbbd00f84447d534ad87e8b7e27a53e1402e06493cd94f97b8f4c644c0f5cd7a', '2026-05-31 09:55:28', 0, '2026-05-31 07:25:28'),
(48, 8, 'a500d160e4f507497eb383cd5c197029f7bdc8fb1e9365b507700eaeeb938325', '2026-05-31 09:55:49', 0, '2026-05-31 07:25:49'),
(49, 8, 'dc35adedd9b1b4fd09237dbfe6b6b0b3c866b25a586661a101e684de358b9855', '2026-05-31 09:55:53', 0, '2026-05-31 07:25:53'),
(50, 8, '951afaf6dce33950683ab65b4636f6c8577cd52a552cf622462299f44399ee6a', '2026-05-31 10:06:32', 0, '2026-05-31 07:36:32'),
(51, 8, 'bea96c32cc58abee1eaf4d2a14a69f9d07600697ebc2c9d1003bd5ea098e13b6', '2026-05-31 10:06:45', 0, '2026-05-31 07:36:45'),
(52, 8, '020b188dacf513957192c3f623f06a20f517deb3792aaa35250810cc892e6739', '2026-05-31 10:08:33', 0, '2026-05-31 07:38:33'),
(53, 8, '61431edee52ce153dced90f2b2093f6b8664271d3b7b1c877a46c266d40a065d', '2026-05-31 10:08:40', 0, '2026-05-31 07:38:40'),
(54, 8, '8db25460d040f20d00c6a80e348ca7a8bbda1d8d66083b8abb92131e7b60e247', '2026-05-31 10:11:23', 0, '2026-05-31 07:41:23'),
(55, 8, '7cb0225700fbfc0804f41db9ddd5de76bbec7c6efe3d9b85d37e29abaef4a2b6', '2026-05-31 10:11:30', 1, '2026-05-31 07:41:30'),
(56, 8, 'c93878f1849e14d2ba88eb5f987dbd0191d584a957b3d462bfccc9e52ce1f828', '2026-05-31 10:40:38', 0, '2026-05-31 08:10:38'),
(57, 8, '19a8e18e6ee44ab2efff89ddd7fff833f21da30a74747fc1a8a33d30bd4cd856', '2026-05-31 10:41:58', 0, '2026-05-31 08:11:58'),
(58, 8, 'ec1f5358eface8fa546de3b3c2850aa9fc8bb04b3ee10fa743de8af92de640bb', '2026-05-31 10:49:45', 1, '2026-05-31 08:19:45'),
(59, 8, '1634cab97cb3037f429b22798ddd774bdcef8a457b7cef4d14cd572cc8a4bfbf', '2026-05-31 11:04:13', 0, '2026-05-31 08:34:13'),
(60, 8, 'cfe9d31398aa0315b8c3d2b9858d609cbd546a7e6e959dddbe583256b1ff7a6a', '2026-05-31 11:04:20', 0, '2026-05-31 08:34:20'),
(61, 8, '953c8a7b834d5081f6ec41a44d9b55ddb51d99f1d68c4c11ece1e9ad1f3d8dd4', '2026-05-31 11:04:27', 0, '2026-05-31 08:34:27'),
(62, 8, '3edf42885637d1111a9eac3e1498b7e07baf4a3e574c96d84c9c44dc5ced55dd', '2026-05-31 11:05:28', 0, '2026-05-31 08:35:28'),
(63, 8, 'c18586188dbb90fc77b76ce615932236db85e490624659fac193b24b346183ef', '2026-05-31 11:05:34', 0, '2026-05-31 08:35:34'),
(64, 8, 'ee48b542dbecfbf264fdc0e99633ffc8004daced6e977b0d017bf6bf5434dbd0', '2026-05-31 11:05:35', 0, '2026-05-31 08:35:35'),
(65, 8, '41f5ef3fedf1fde09351b484612653c9d81b4b69f3baae9b7a703090a9e0e098', '2026-05-31 11:05:46', 0, '2026-05-31 08:35:46'),
(66, 8, '4cc69c3de655b1904c2b7ded861846cc42fa7123558f4ed3012f3f3228785730', '2026-05-31 11:07:49', 0, '2026-05-31 08:37:49'),
(67, 8, '395599f8e171782679e70646fce9ea14cf7f83f034b904daa7848d4e9020d252', '2026-05-31 11:07:53', 0, '2026-05-31 08:37:53'),
(68, 8, '03bb7d9879ba9981070e17f3fbcc8b2a6b08e25cce1b30f8dda9516dbcd6aefa', '2026-05-31 11:08:02', 0, '2026-05-31 08:38:02'),
(69, 8, '889a94bd60062d2f9afdfc450f44d9a7f43504dfb43e35263776aa85442d5698', '2026-05-31 11:10:06', 0, '2026-05-31 08:40:06'),
(70, 8, 'e73923b9d5cca2dbe13ff320a4418f144c6cacfaac8c9b347d76c998aea4f2a4', '2026-05-31 11:12:26', 0, '2026-05-31 08:42:26'),
(71, 8, 'a1a64190439a235c8c70ac3ec40502b537079cc9e4eb5ff53766f12e4b22477c', '2026-05-31 11:12:39', 0, '2026-05-31 08:42:39'),
(72, 8, '0e4ef2948eddb5ab7796f55f6ab110a367478203fe7fb35a2aa803125e25d7ca', '2026-05-31 11:12:40', 0, '2026-05-31 08:42:40'),
(73, 8, '37bc9d3892968fd5da16a903c2215d8cb4018f91ae877693ffa44c880bb2d445', '2026-05-31 11:12:40', 0, '2026-05-31 08:42:40'),
(74, 8, 'a229dacf9c7d487d2741474d756ae9d76c24fe18d1afdb4bd05f618805093b90', '2026-05-31 11:12:41', 0, '2026-05-31 08:42:41'),
(75, 8, 'f7520f088a1f673d52762530443303ff40bb035c9bde30616128cad0df6244d5', '2026-05-31 11:12:48', 0, '2026-05-31 08:42:48'),
(76, 8, '406654702d20a1d950200edda9851574cadd4fcb110539ab28e120e719dd6c36', '2026-05-31 11:14:10', 0, '2026-05-31 08:44:10'),
(77, 8, '9da3bc0ed4e33d1cecdf0d826b313e43d8a0ee54ea6ac30fa68602fe9615099d', '2026-05-31 11:14:15', 0, '2026-05-31 08:44:15'),
(78, 8, '4aa187de33eef51b4eda948dea9138bedf5c1cf0064c4efc4269dfca5c3df9be', '2026-05-31 11:14:20', 0, '2026-05-31 08:44:20'),
(79, 8, '3d1c2ee5d125c9c05441aa90f9bd93eef7782d3150aea43e3764fead3e4ad6ff', '2026-05-31 11:14:42', 0, '2026-05-31 08:44:42'),
(80, 8, '5060b0a4d070bf588f057991d5b062f4e47a9e33e64c7035c0aa6b1377e47931', '2026-05-31 11:20:07', 1, '2026-05-31 08:50:07'),
(81, 8, 'a99d03581afec9057320ff5278e076aaf0371e017c2e3b7d6db81258483db4be', '2026-05-31 20:19:14', 1, '2026-05-31 17:49:14'),
(82, 10, '2382d6a8cef697c5e928e2053efb0ca566749044ca8ff7c3f4685c65959da9da', '2026-06-01 04:20:03', 1, '2026-06-01 01:50:03'),
(83, 10, '4d40376e329598dc3ca7e88788b303209f376e67830a749a8b5608ce6f71af3e', '2026-06-01 04:26:49', 0, '2026-06-01 01:56:49'),
(84, 15, '512658e1005cf44fe051621a617c61974dc32564503ccb8973fa3c1ba0c1998f', '2026-06-01 23:06:56', 0, '2026-06-01 20:36:56'),
(85, 15, '69470522caa66b13193bd1f7d879673b7cc661ddaf2a82337187a888a5fe54ed', '2026-06-01 23:06:59', 0, '2026-06-01 20:36:59'),
(86, 10, '7c1fd61696c085a47714c8e84e0e312181b01c8460a2c304994691dd384dfec2', '2026-06-02 07:06:29', 1, '2026-06-02 04:36:29'),
(87, 10, '5ccfa91707df7be8e5999b3713d087bc4974e9fe9ab7ac7ec0090a8d31465ffd', '2026-06-02 07:07:42', 0, '2026-06-02 04:37:42'),
(88, 10, '352c0a73cf028de52c8b69501fe0cde8da2c2a63a0d870ef475052e4fcaaa065', '2026-06-02 07:17:10', 1, '2026-06-02 04:47:10'),
(89, 8, '3b6f8aa5b3fd8665e7f784c1588df903b778bcc3081b13f87ff43cf7008bf8eb', '2026-06-02 03:23:20', 0, '2026-06-02 06:53:21'),
(90, 10, 'ac84d5c0c62455ab56b89d362d5a8778cb1adfc0bd68b5ab28d5f7e1d829ee49', '2026-06-02 13:08:33', 0, '2026-06-02 16:38:33'),
(91, 10, '8a5384d7d23c50d394eda6e8ad52625edaf2f3deb50395dd4842f67f4c3d10f5', '2026-06-02 13:12:39', 1, '2026-06-02 16:42:40'),
(92, 16, 'a1265a1429153082f90c38e5e9cece5ee68582ddc3aa1ecbbc0c15ccbf0f7f95', '2026-06-04 22:06:00', 1, '2026-06-05 01:36:00'),
(93, 8, '676eca7865cbd94b42bf7532621d228080ed901652f398dd0a986984947ae5b4', '2026-06-05 00:28:38', 1, '2026-06-05 03:58:38'),
(94, 8, '9325524e4f1f4e9ebd6b4126e0609d8e55973d38caeb13b7f744253fb57d0e3e', '2026-06-05 00:34:04', 0, '2026-06-05 04:04:04'),
(95, 8, 'fdb4bbf36c2bc708a7cec5aff22acfc30eff31bf7776c5de4b8d144fdfa1389c', '2026-06-05 12:55:39', 0, '2026-06-05 16:25:40'),
(96, 10, '376d3998be45a2237435a4945a25f82248cfe8a088f1016396c4b153a4838cf3', '2026-06-05 12:56:05', 0, '2026-06-05 16:26:05'),
(97, 10, '4195431058298d77e10f861c46cb29fbc9d284f055d93325606b29bf1106e9a9', '2026-06-10 18:21:10', 1, '2026-06-10 21:51:10'),
(98, 10, '18c0d8233fa4d77ad9fbcd928783d1b75113e189719d8d09f54468a883d55c28', '2026-06-12 23:12:20', 0, '2026-06-13 02:42:20'),
(99, 21, 'b504456ea4431eb43a89fe4d377c307ec93be978e5dbd4bee8f38923a0279320', '2026-06-13 16:42:12', 0, '2026-06-13 20:12:12'),
(100, 22, '62fcacccdffb349304b375906c0472bf4351e4a9c5d4026c7a6fbf50d1f96ad7', '2026-06-14 01:13:30', 1, '2026-06-14 04:43:31');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `roles`
--

CREATE TABLE `roles` (
  `id_rol` int(11) NOT NULL,
  `nombre` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `roles`
--

INSERT INTO `roles` (`id_rol`, `nombre`) VALUES
(1, 'cliente'),
(3, 'doctor'),
(2, 'mostrador');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `servicios`
--

CREATE TABLE `servicios` (
  `id_servicio` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `precio` decimal(10,2) DEFAULT 0.00,
  `id_doctor` int(11) DEFAULT NULL,
  `activo` tinyint(4) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `servicios`
--

INSERT INTO `servicios` (`id_servicio`, `nombre`, `descripcion`, `precio`, `id_doctor`, `activo`) VALUES
(1, 'Tiroides', 'Ultrasonido realizado por Dr. Edgar.', '300.00', 1, 1),
(2, 'Partes Blandass', 'Ultrasonido realizado por Dr. Edgar.', '300.00', 1, 1),
(3, 'Abdomen total', 'Ultrasonido realizado por Dr. Edgar.', '600.00', 1, 1),
(4, 'Apendicular', 'Ultrasonido realizado por Dr. Edgar.', '300.00', 1, 1),
(5, 'Renal y vías urinarias', 'Ultrasonido realizado por Dr. Edgar.', '350.00', 1, 1),
(6, 'Hígado y vías biliares', 'Ultrasonido realizado por Dr. Edgar.', '350.00', 1, 1),
(7, 'Pélvico', 'Servicio ginecológico para ellas.', '350.00', 2, 1),
(8, 'Endovaginal', 'Servicio ginecológico para ellas.', '400.00', 2, 1),
(9, 'Mama', 'Servicio ginecológico para ellas.', '350.00', 2, 1),
(10, 'Prostático', 'Servicio para ellos.', '400.00', 1, 1),
(11, 'Testicular', 'Servicio para ellos.', '400.00', 1, 1),
(12, 'Consulta médica general', 'Consulta básica en farmacia.', '100.00', 1, 1),
(13, 'Consulta días festivos', 'Consulta médica en día festivo.', '120.00', 1, 0),
(14, 'Toma de presión', 'Servicio médico general.', '25.00', 1, 1),
(15, 'Aplicación de inyección', 'Servicio médico general.', '25.00', 1, 1),
(16, 'Toma de glucosa', 'Servicio médico general.', '45.00', 1, 1),
(17, 'Lavado de oído', 'Servicio médico general.', '80.00', 1, 1),
(18, 'Certificado Médico Simple', 'Servicio médico general.', '80.00', 1, 1),
(19, 'Consulta médico completo', 'Servicio médico general.', '100.00', 1, 1),
(20, 'Revisión de DIU', 'Servicio médico general.', '150.00', 2, 1),
(21, 'Retiro de DIU', 'Servicio médico general.', '180.00', 2, 1),
(22, 'Colocación de DIU', 'Servicio médico general.', '250.00', 2, 1),
(23, 'Curación menor', 'Servicio médico general.', '100.00', 1, 1),
(24, 'Curación mayor', 'Servicio médico general.', '150.00', 1, 1),
(25, 'Retiro de puntos', 'Servicio médico general.', '80.00', 1, 1),
(26, 'Retiro de uña', 'Servicio médico general.', '150.00', 1, 1),
(27, 'Retiro de sonda Foley', 'Servicio médico general.', '150.00', 1, 1),
(28, 'Colocación de sonda Foley', 'Servicio médico general.', '200.00', 1, 1),
(29, 'Retiro de implante', 'Servicio médico general.', '380.00', 1, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id_usuario` int(11) NOT NULL,
  `nombre` varchar(120) NOT NULL,
  `correo` varchar(150) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `password_hash` varchar(255) NOT NULL,
  `id_rol` int(11) NOT NULL,
  `estado` tinyint(4) DEFAULT 1,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id_usuario`, `nombre`, `correo`, `telefono`, `password_hash`, `id_rol`, `estado`, `creado_en`) VALUES
(1, 'Mostrador VeraMedica', 'mostrador@gmail.com', '229234566', '$2y$12$D0XvydYwq63.tPMTQ65xdusMeqbSZ6kBCtOJ33SXF4eC9XqDCtzma', 2, 1, '2026-05-31 04:05:02'),
(2, 'Dr. Edgar Reyes', 'edgar@gmail.com', '2291111111', '$2y$12$D0XvydYwq63.tPMTQ65xdusMeqbSZ6kBCtOJ33SXF4eC9XqDCtzma', 3, 1, '2026-05-31 04:05:02'),
(3, 'Dra. Isis Patiño', 'isis@veramedica.com', '2292222222', '$2y$12$D0XvydYwq63.tPMTQ65xdusMeqbSZ6kBCtOJ33SXF4eC9XqDCtzma', 3, 1, '2026-05-31 04:05:02'),
(4, 'Marcela Miranda Fuentes', 'marcela@veramedica.com', '2290000001', '$2y$12$D0XvydYwq63.tPMTQ65xdusMeqbSZ6kBCtOJ33SXF4eC9XqDCtzma', 2, 1, '2026-05-31 04:05:02'),
(5, 'Mariela', 'mariela@veramedica.com', '2290000002', '$2y$12$D0XvydYwq63.tPMTQ65xdusMeqbSZ6kBCtOJ33SXF4eC9XqDCtzma', 2, 1, '2026-05-31 04:05:02'),
(6, 'Ezequiel Ruiz Miranda', 'ezequiel@veramedica.com', '2290000003', '$2y$12$D0XvydYwq63.tPMTQ65xdusMeqbSZ6kBCtOJ33SXF4eC9XqDCtzma', 2, 1, '2026-05-31 04:05:02'),
(7, 'Cliente Demo', 'cliente@veramedica.com', '2293333333', '$2y$12$D0XvydYwq63.tPMTQ65xdusMeqbSZ6kBCtOJ33SXF4eC9XqDCtzma', 1, 1, '2026-05-31 04:05:02'),
(8, 'Rios', 'nninoruiz16@gmail.com', '255522', '$2y$10$hn/owA426jQJtGy4f9wbNeRKnLfYkyiBYlpMm/C.DEL903..AAKR.', 1, 1, '2026-05-31 05:55:24'),
(10, 'Partes Blandass', 'nimraamsi.riosruiz@gmail.com', '8522333554', '$2y$10$Gr8LdsO9YoB27uk3fSSuXeCUGX/fAtrGw6i/sj7N4/9AAHjmvVuqS', 1, 1, '2026-06-01 01:47:26'),
(15, 'Cynthia Limias', 'cynthialimias5@gmail.com', '2219508338', '$2y$10$6SAT1yv8gFKoW3lstXtxYOrNmZMZ6luUyqiGHq6W3j2pEDaAAwpoK', 1, 1, '2026-06-01 20:24:54'),
(16, 'Ezequiel Ruiz Miranda', 'ezequielruizmiranda06@gmail.com', '2294481246', '$2y$10$Y8HI.hQgjUtNyiBl8iPWFOu2ZFuQImARBW9pu8v.qf0zIlNX3A3L.', 1, 1, '2026-06-05 01:14:32'),
(17, 'Ezdsa', 'sfs@cmc.com', '1234567890', '$2y$10$kGqHfRcsOR.BCnEhGyMAYOAsRYrWMKpBo61fmFeboL5ucl80nFWGy', 1, 1, '2026-06-05 01:22:47'),
(21, 'Alondra', 'alondra17hernandez06@gmail.com', '2294403096', '$2y$10$.woi22l3D.6xFcC5z7U0CuHOQERF5IUhBJVu42OTLiMNZiA0dPV0a', 1, 1, '2026-06-13 20:00:34'),
(22, 'Maria', 'febepamelaortega@gmail.com', '2294102969', '$2y$10$VCwx/byCoHSiMfLoBk3IZeZHOH.NHv2aQbEiQszPClDnacYAgLZPm', 1, 1, '2026-06-14 04:43:16');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `categorias`
--
ALTER TABLE `categorias`
  ADD PRIMARY KEY (`id_categoria`);

--
-- Indices de la tabla `citas`
--
ALTER TABLE `citas`
  ADD PRIMARY KEY (`id_cita`),
  ADD UNIQUE KEY `cita_unica` (`id_doctor`,`fecha`,`hora`,`estado`),
  ADD KEY `id_cliente_usuario` (`id_cliente_usuario`),
  ADD KEY `id_servicio` (`id_servicio`);

--
-- Indices de la tabla `doctores`
--
ALTER TABLE `doctores`
  ADD PRIMARY KEY (`id_doctor`),
  ADD UNIQUE KEY `id_usuario` (`id_usuario`);

--
-- Indices de la tabla `horarios_doctores`
--
ALTER TABLE `horarios_doctores`
  ADD PRIMARY KEY (`id_horario`),
  ADD KEY `id_doctor` (`id_doctor`);

--
-- Indices de la tabla `horarios_personal`
--
ALTER TABLE `horarios_personal`
  ADD PRIMARY KEY (`id_horario_personal`),
  ADD KEY `id_personal` (`id_personal`);

--
-- Indices de la tabla `personal_mostrador`
--
ALTER TABLE `personal_mostrador`
  ADD PRIMARY KEY (`id_personal`),
  ADD UNIQUE KEY `id_usuario` (`id_usuario`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id_producto`),
  ADD KEY `id_categoria` (`id_categoria`);

--
-- Indices de la tabla `promociones`
--
ALTER TABLE `promociones`
  ADD PRIMARY KEY (`id_promocion`);

--
-- Indices de la tabla `recuperacion_password`
--
ALTER TABLE `recuperacion_password`
  ADD PRIMARY KEY (`id_recuperacion`),
  ADD UNIQUE KEY `token` (`token`),
  ADD KEY `id_usuario` (`id_usuario`);

--
-- Indices de la tabla `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id_rol`),
  ADD UNIQUE KEY `nombre` (`nombre`);

--
-- Indices de la tabla `servicios`
--
ALTER TABLE `servicios`
  ADD PRIMARY KEY (`id_servicio`),
  ADD KEY `id_doctor` (`id_doctor`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id_usuario`),
  ADD UNIQUE KEY `correo` (`correo`),
  ADD KEY `id_rol` (`id_rol`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `categorias`
--
ALTER TABLE `categorias`
  MODIFY `id_categoria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT de la tabla `citas`
--
ALTER TABLE `citas`
  MODIFY `id_cita` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=72;

--
-- AUTO_INCREMENT de la tabla `doctores`
--
ALTER TABLE `doctores`
  MODIFY `id_doctor` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `horarios_doctores`
--
ALTER TABLE `horarios_doctores`
  MODIFY `id_horario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT de la tabla `horarios_personal`
--
ALTER TABLE `horarios_personal`
  MODIFY `id_horario_personal` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT de la tabla `personal_mostrador`
--
ALTER TABLE `personal_mostrador`
  MODIFY `id_personal` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `id_producto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT de la tabla `promociones`
--
ALTER TABLE `promociones`
  MODIFY `id_promocion` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `recuperacion_password`
--
ALTER TABLE `recuperacion_password`
  MODIFY `id_recuperacion` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=101;

--
-- AUTO_INCREMENT de la tabla `roles`
--
ALTER TABLE `roles`
  MODIFY `id_rol` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `servicios`
--
ALTER TABLE `servicios`
  MODIFY `id_servicio` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id_usuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `citas`
--
ALTER TABLE `citas`
  ADD CONSTRAINT `citas_ibfk_1` FOREIGN KEY (`id_cliente_usuario`) REFERENCES `usuarios` (`id_usuario`),
  ADD CONSTRAINT `citas_ibfk_2` FOREIGN KEY (`id_doctor`) REFERENCES `doctores` (`id_doctor`),
  ADD CONSTRAINT `citas_ibfk_3` FOREIGN KEY (`id_servicio`) REFERENCES `servicios` (`id_servicio`);

--
-- Filtros para la tabla `doctores`
--
ALTER TABLE `doctores`
  ADD CONSTRAINT `doctores_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`);

--
-- Filtros para la tabla `horarios_doctores`
--
ALTER TABLE `horarios_doctores`
  ADD CONSTRAINT `horarios_doctores_ibfk_1` FOREIGN KEY (`id_doctor`) REFERENCES `doctores` (`id_doctor`);

--
-- Filtros para la tabla `horarios_personal`
--
ALTER TABLE `horarios_personal`
  ADD CONSTRAINT `horarios_personal_ibfk_1` FOREIGN KEY (`id_personal`) REFERENCES `personal_mostrador` (`id_personal`);

--
-- Filtros para la tabla `personal_mostrador`
--
ALTER TABLE `personal_mostrador`
  ADD CONSTRAINT `personal_mostrador_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`);

--
-- Filtros para la tabla `productos`
--
ALTER TABLE `productos`
  ADD CONSTRAINT `productos_ibfk_1` FOREIGN KEY (`id_categoria`) REFERENCES `categorias` (`id_categoria`);

--
-- Filtros para la tabla `recuperacion_password`
--
ALTER TABLE `recuperacion_password`
  ADD CONSTRAINT `recuperacion_password_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`);

--
-- Filtros para la tabla `servicios`
--
ALTER TABLE `servicios`
  ADD CONSTRAINT `servicios_ibfk_1` FOREIGN KEY (`id_doctor`) REFERENCES `doctores` (`id_doctor`);

--
-- Filtros para la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD CONSTRAINT `usuarios_ibfk_1` FOREIGN KEY (`id_rol`) REFERENCES `roles` (`id_rol`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
