CREATE TABLE `coalicion` (
  `id_coalicion` integer PRIMARY KEY,
  `nombre` varchar(255),
  `fecha_fundacion` date
);

CREATE TABLE `clase` (
  `id_clase` integer PRIMARY KEY,
  `nombre` varchar(255),
  `ventaja` varchar(255),
  `desventaja` varchar(255),
  `descripcion` text
);

CREATE TABLE `forma_vida` (
  `id_forma_vida` integer PRIMARY KEY,
  `nombre` varchar(255)
);

CREATE TABLE `usuarios` (
  `id_usuario` integer PRIMARY KEY,
  `nick` varchar(255),
  `password` varchar(255),
  `mail` varchar(255),
  `estado` varchar(255),
  `fecha_alta` datetime,
  `fecha_ultima_actividad` datetime,
  `fecha_ultimo_login` datetime,
  `id_coalicion` integer,
  `fecha_incorporacion` date,
  `id_clase` integer
);

CREATE TABLE `planetas` (
  `id_planeta` integer PRIMARY KEY,
  `nombre` varchar(255),
  `coordenadas` varchar(255),
  `ultima_actualizacion` datetime,
  `metal` integer,
  `cristal` integer,
  `deuterio` integer,
  `capacidad_metal` integer,
  `capacidad_cristal` integer,
  `capacidad_deuterio` integer,
  `id_usuario` integer NOT NULL,
  `id_forma_vida` integer
);

CREATE TABLE `edificios` (
  `id_edificio` integer PRIMARY KEY,
  `nivel` integer,
  `tipo` varchar(255),
  `fecha_fin_construccion` datetime,
  `construccion_metal` integer,
  `construccion_cristal` integer,
  `construccion_deuterio` integer,
  `id_planeta` integer
);

CREATE TABLE `naves` (
  `id_nave` integer PRIMARY KEY,
  `tipo` varchar(255),
  `descripcion` text,
  `construccion_metal` integer,
  `construccion_cristal` integer,
  `construccion_deuterio` integer
);

CREATE TABLE `usuario_naves` (
  `id_usuario` integer,
  `id_nave` integer,
  `cantidad` integer,
  `planeta_ubicacion` varchar(255),
  PRIMARY KEY (`id_usuario`, `id_nave`)
);

CREATE TABLE `mision` (
  `id_mision` integer PRIMARY KEY,
  `origen` varchar(255),
  `destino` varchar(255),
  `tipo` varchar(255),
  `fecha_salida` datetime,
  `fecha_llegada` datetime,
  `id_usuario` integer NOT NULL
);

CREATE TABLE `mision_naves` (
  `id_mision` integer,
  `id_nave` integer,
  PRIMARY KEY (`id_mision`, `id_nave`)
);

CREATE TABLE `informe` (
  `id_informe` integer PRIMARY KEY,
  `texto` text,
  `id_mision` integer UNIQUE NOT NULL,
  `id_usuario` integer NOT NULL
);

ALTER TABLE `usuarios` ADD FOREIGN KEY (`id_coalicion`) REFERENCES `coalicion` (`id_coalicion`);

ALTER TABLE `usuarios` ADD FOREIGN KEY (`id_clase`) REFERENCES `clase` (`id_clase`);

ALTER TABLE `planetas` ADD FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`);

ALTER TABLE `planetas` ADD FOREIGN KEY (`id_forma_vida`) REFERENCES `forma_vida` (`id_forma_vida`);

ALTER TABLE `edificios` ADD FOREIGN KEY (`id_planeta`) REFERENCES `planetas` (`id_planeta`);

ALTER TABLE `usuario_naves` ADD FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`);

ALTER TABLE `usuario_naves` ADD FOREIGN KEY (`id_nave`) REFERENCES `naves` (`id_nave`);

ALTER TABLE `mision` ADD FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`);

ALTER TABLE `mision_naves` ADD FOREIGN KEY (`id_mision`) REFERENCES `mision` (`id_mision`);

ALTER TABLE `mision_naves` ADD FOREIGN KEY (`id_nave`) REFERENCES `naves` (`id_nave`);

ALTER TABLE `mision` ADD FOREIGN KEY (`id_mision`) REFERENCES `informe` (`id_mision`);

ALTER TABLE `informe` ADD FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`);
