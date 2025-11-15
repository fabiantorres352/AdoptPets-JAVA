create database adopcion_mascotas;
use adopcion_mascotas;

-- 1. tabla de roles
create table roles (
    id_rol int primary key auto_increment,
    nombre_rol varchar(50) not null unique,
    descripcion text,
    fecha_creacion timestamp default current_timestamp
);

-- 2. tabla de usuarios
create table usuarios (
    id_usuario int primary key auto_increment,
    nombre varchar(100) not null,
    apellido varchar(100) not null,
    email varchar(150) unique not null,
    telefono varchar(20),
    direccion text,
    ciudad varchar(50) default 'bogotá',
    cedula varchar(20) unique,
    fecha_nacimiento date,
    id_rol int,
    activo boolean default true,
    fecha_registro timestamp default current_timestamp,
    foreign key (id_rol) references roles(id_rol)
);

-- 3. tabla de refugios
create table refugios (
    id_refugio int primary key auto_increment,
    nombre_refugio varchar(150) not null,
    direccion text not null,
    telefono varchar(20),
    email varchar(150),
    responsable varchar(100),
    capacidad_maxima int,
    localidad varchar(50),
    descripcion text,
    activo boolean default true,
    fecha_registro timestamp default current_timestamp
);

-- 4. tabla de mascotas
create table mascotas (
    id_mascota int primary key auto_increment,
    nombre varchar(100) not null,
    especie enum('perro', 'gato', 'conejo', 'ave', 'otro') not null,
    raza varchar(100),
    edad_aproximada int,
    sexo enum('macho', 'hembra') not null,
    tamaño enum('pequeño', 'mediano', 'grande') not null,
    peso decimal(5,2),
    color varchar(100),
    descripcion text,
    estado_salud text,
    vacunado boolean default false,
    esterilizado boolean default false,
    microchip boolean default false,
    estado_adopcion enum('disponible', 'en proceso', 'adoptado', 'no disponible') default 'disponible',
    fecha_ingreso date,
    id_refugio int,
    fecha_registro timestamp default current_timestamp,
    foreign key (id_refugio) references refugios(id_refugio)
);

-- 5. tabla de galería de fotos
create table galeria_fotos (
    id_foto int primary key auto_increment,
    id_mascota int,
    url_foto varchar(500) not null,
    descripcion varchar(255),
    es_principal boolean default false,
    fecha_subida timestamp default current_timestamp,
    foreign key (id_mascota) references mascotas(id_mascota) on delete cascade
);

-- 6. tabla de adopciones
create table adopciones (
    id_adopcion int primary key auto_increment,
    id_adoptante int,
    id_mascota int,
    fecha_solicitud date not null,
    fecha_aprobacion date,
    estado_adopcion enum('pendiente', 'aprobada', 'rechazada', 'completada') default 'pendiente',
    url_formulario_descarga varchar(500),
    formulario_enviado boolean default false,
    fecha_envio_formulario timestamp null,
    observaciones text,
    fecha_registro timestamp default current_timestamp,
    foreign key (id_adoptante) references usuarios(id_usuario),
    foreign key (id_mascota) references mascotas(id_mascota)
);

-- 7. tabla de seguimiento
create table seguimientos (
    id_seguimiento int primary key auto_increment,
    id_adoptante int,
    id_mascota int,
    fecha_seguimiento date not null,
    tipo_seguimiento enum('llamada', 'visita', 'reporte adoptante', 'veterinario') not null,
    observaciones text,
    estado_mascota enum('excelente', 'bueno', 'regular', 'preocupante') default 'bueno',
    proximo_seguimiento date,
    realizado_por varchar(100),
    fecha_registro timestamp default current_timestamp,
    foreign key (id_adoptante) references usuarios(id_usuario),
    foreign key (id_mascota) references mascotas(id_mascota)
);

-- 8. tabla de noticias
create table noticias (
    id_noticia int primary key auto_increment,
    titulo varchar(200) not null,
    contenido text not null,
    resumen varchar(500),
    autor varchar(100),
    fecha_publicacion date not null,
    activa boolean default true,
    categoria enum('adopción', 'cuidado', 'eventos', 'salud', 'general') default 'general',
    imagen_url varchar(500),
    fecha_registro timestamp default current_timestamp
);

-- 9. tabla de blog
create table blog (
    id_blog int primary key auto_increment,
    titulo varchar(200) not null,
    contenido text not null,
    resumen varchar(500),
    autor varchar(100),
    fecha_publicacion date not null,
    activo boolean default true,
    categoria enum('cuidado', 'entrenamiento', 'salud', 'historias', 'consejos') default 'consejos',
    imagen_url varchar(500),
    visitas int default 0,
    fecha_registro timestamp default current_timestamp
);

-- 10. tabla de comentarios
create table comentarios (
    id_comentario int primary key auto_increment,
    id_usuario int,
    tipo_contenido enum('noticia', 'blog') not null,
    id_contenido int not null,
    comentario text not null,
    activo boolean default true,
    fecha_comentario timestamp default current_timestamp,
    foreign key (id_usuario) references usuarios(id_usuario)
);

-- ========================================
-- inserción de datos de ejemplo
-- ========================================

-- insertar roles
insert into roles (nombre_rol, descripcion) values
('administrador', 'usuario con permisos completos del sistema'),
('refugio', 'organizaciones que cuidan mascotas para adopción'),
('adoptante', 'personas interesadas en adoptar mascotas');

-- insertar 10 refugios de bogotá
insert into refugios (nombre_refugio, direccion, telefono, email, responsable, capacidad_maxima, localidad, descripcion) values
('fundación protectora de animales bogotá', 'calle 26 #68-35, zona industrial', '601-234-5678', 'info@protectorabogota.org', 'maría gonzález', 50, 'puente aranda', 'refugio especializado en perros y gatos abandonados'),
('hogar de paso san francisco', 'carrera 15 #127-45, usaquén', '601-345-6789', 'contacto@hogarsanfrancisco.com', 'carlos rodríguez', 30, 'usaquén', 'centro de rescate y rehabilitación animal'),
('refugio patitas felices', 'calle 170 #45-23, suba', '601-456-7890', 'patitasfelices@gmail.com', 'ana martínez', 40, 'suba', 'refugio familiar especializado en cachorros'),
('fundación amor animal chapinero', 'carrera 13 #85-67, chapinero', '601-567-8901', 'amoranimal@outlook.com', 'luis hernández', 25, 'chapinero', 'refugio urbano para animales rescatados'),
('centro de adopción la candelaria', 'calle 10 #3-45, la candelaria', '601-678-9012', 'adopcion@lacandelaria.org', 'patricia lópez', 35, 'la candelaria', 'centro histórico de adopción animal'),
('refugio esperanza animal', 'calle 80 #115-20, engativá', '601-789-0123', 'esperanza@animalrefugio.com', 'roberto silva', 60, 'engativá', 'refugio con programas de esterilización'),
('hogar temporal fontibón', 'carrera 100 #25-15, fontibón', '601-890-1234', 'temporal@fontibon.net', 'sandra ramírez', 20, 'fontibón', 'hogar temporal especializado en gatos'),
('fundación rescate animal sur', 'calle 38 sur #27-45, san cristóbal', '601-901-2345', 'rescatesur@gmail.com', 'diego morales', 45, 'san cristóbal', 'refugio comunitario del sur de bogotá'),
('centro protección animal kennedy', 'carrera 78 #38-20, kennedy', '601-012-3456', 'proteccion@kennedy.org', 'elena vargas', 55, 'kennedy', 'centro integral de protección animal'),
('refugio amigos de cuatro patas', 'calle 134 #52-18, barrios unidos', '601-123-4567', 'cuatropatas@hotmail.com', 'fernando castro', 30, 'barrios unidos', 'refugio familiar con adopciones responsables');

-- insertar 10 usuarios adoptantes
insert into usuarios (nombre, apellido, email, telefono, direccion, cedula, fecha_nacimiento, id_rol) values
('andrea', 'jiménez', 'andrea.jimenez@gmail.com', '310-234-5678', 'calle 72 #11-45, chapinero norte', '52456789', '1985-03-15', 3),
('miguel', 'torres', 'miguel.torres@outlook.com', '320-345-6789', 'carrera 50 #127-23, suba', '80234567', '1990-07-22', 3),
('claudia', 'pérez', 'claudia.perez@yahoo.com', '315-456-7890', 'calle 134 #45-67, usaquén', '63789456', '1988-11-08', 3),
('juan carlos', 'mendoza', 'jc.mendoza@gmail.com', '300-567-8901', 'carrera 68 #26-15, zona rosa', '74123456', '1982-09-14', 3),
('valentina', 'rojas', 'vale.rojas@hotmail.com', '318-678-9012', 'calle 85 #15-23, zona norte', '52987654', '1993-05-30', 3),
('sebastián', 'garcía', 'sebastian.garcia@gmail.com', '311-789-0123', 'carrera 15 #93-45, chicó', '80456123', '1987-12-03', 3),
('carolina', 'vásquez', 'carolina.vasquez@outlook.com', '316-890-1234', 'calle 116 #69-12, cedritos', '63234789', '1991-04-18', 3),
('andrés', 'moreno', 'andres.moreno@yahoo.com', '305-901-2345', 'carrera 30 #45-67, teusaquillo', '74567890', '1984-08-25', 3),
('diana', 'castillo', 'diana.castillo@gmail.com', '317-012-3456', 'calle 63 #24-35, zona g', '52123789', '1989-01-12', 3),
('ricardo', 'suárez', 'ricardo.suarez@hotmail.com', '312-123-4567', 'carrera 7 #140-25, cedritos', '80789123', '1986-10-07', 3);

-- insertar usuario administrador
insert into usuarios (nombre, apellido, email, telefono, direccion, cedula, fecha_nacimiento, id_rol) values
('admin', 'sistema', 'admin@adopcionmascotas.com', '601-000-0000', 'oficina central bogotá', '12345678', '1980-01-01', 1);

-- insertar 10 mascotas
insert into mascotas (nombre, especie, raza, edad_aproximada, sexo, tamaño, peso, color, descripcion, estado_salud, vacunado, esterilizado, microchip, fecha_ingreso, id_refugio) values
('luna', 'perro', 'mestizo', 2, 'hembra', 'mediano', 15.5, 'negro con blanco', 'perra muy cariñosa y tranquila, ideal para familias', 'excelente estado de salud', true, true, true, '2024-11-15', 1),
('max', 'perro', 'golden retriever', 3, 'macho', 'grande', 28.0, 'dorado', 'perro muy activo y juguetón, ama los niños', 'excelente, solo necesita ejercicio regular', true, true, false, '2024-12-01', 2),
('mimi', 'gato', 'siamés', 1, 'hembra', 'pequeño', 3.2, 'crema con puntos oscuros', 'gata muy elegante y independiente', 'perfecta salud', true, true, true, '2024-11-20', 7),
('rocky', 'perro', 'pitbull', 4, 'macho', 'grande', 25.8, 'gris', 'perro protector pero muy dulce con su familia', 'buena salud, tratamiento preventivo parasitos', true, true, true, '2024-10-30', 3),
('pelusa', 'gato', 'persa', 5, 'hembra', 'mediano', 4.5, 'blanco', 'gata tranquila, perfecta para apartamentos', 'excelente, cuidado especial del pelaje', true, true, false, '2024-11-10', 4),
('buddy', 'perro', 'labrador', 2, 'macho', 'grande', 30.2, 'chocolate', 'perro muy inteligente y fácil de entrenar', 'excelente estado físico', true, false, true, '2024-12-05', 5),
('nala', 'gato', 'mestizo', 3, 'hembra', 'pequeño', 3.8, 'atigrado', 'gata muy sociable y juguetona', 'perfecta salud', true, true, true, '2024-11-25', 6),
('thor', 'perro', 'pastor alemán', 6, 'macho', 'grande', 35.0, 'negro con café', 'perro maduro, tranquilo y obediente', 'buena salud, chequeos regulares por edad', true, true, true, '2024-10-15', 8),
('coco', 'conejo', 'mini lop', 1, 'macho', 'pequeño', 1.2, 'café claro', 'conejo muy dócil y cariñoso', 'excelente salud', true, true, false, '2024-11-30', 9),
('princesa', 'gato', 'ragdoll', 2, 'hembra', 'mediano', 4.0, 'gris con blanco', 'gata muy tranquila y cariñosa', 'perfecta salud', true, true, true, '2024-12-08', 10);

-- insertar algunas fotos de ejemplo
insert into galeria_fotos (id_mascota, url_foto, descripcion, es_principal) values
(1, '/images/mascotas/luna_principal.jpg', 'foto principal de luna', true),
(1, '/images/mascotas/luna_jugando.jpg', 'luna jugando en el parque', false),
(2, '/images/mascotas/max_principal.jpg', 'foto principal de max', true),
(3, '/images/mascotas/mimi_principal.jpg', 'foto principal de mimi', true),
(4, '/images/mascotas/rocky_principal.jpg', 'foto principal de rocky', true),
(5, '/images/mascotas/pelusa_principal.jpg', 'foto principal de pelusa', true);

-- insertar algunas adopciones de ejemplo
insert into adopciones (id_adoptante, id_mascota, fecha_solicitud, estado_adopcion, url_formulario_descarga, formulario_enviado, observaciones) values
(1, 1, '2024-12-10', 'pendiente', '/forms/formulario_adopcion_luna.pdf', true, 'adoptante vive en apartamento con balcón'),
(2, 3, '2024-12-12', 'aprobada', '/forms/formulario_adopcion_mimi.pdf', true, 'adoptante tiene experiencia con gatos'),
(4, 5, '2024-12-08', 'completada', '/forms/formulario_adopcion_pelusa.pdf', true, 'adopción exitosa, seguimiento programado');

-- insertar seguimientos de ejemplo
insert into seguimientos (id_adoptante, id_mascota, fecha_seguimiento, tipo_seguimiento, observaciones, estado_mascota, proximo_seguimiento, realizado_por) values
(4, 5, '2024-12-15', 'llamada', 'pelusa se adaptó muy bien a su nuevo hogar', 'excelente', '2025-01-15', 'patricia lópez'),
(2, 3, '2024-12-20', 'visita', 'mimi está muy contenta, buena alimentación', 'excelente', '2025-02-20', 'luis hernández');

-- insertar noticias de ejemplo
insert into noticias (titulo, contenido, resumen, autor, fecha_publicacion, categoria, imagen_url) values
('campaña de esterilización gratuita en bogotá', 'la alcaldía de bogotá lanza una nueva campaña...', 'campaña gratuita para esterilizar mascotas en toda la ciudad', 'redacción', '2024-12-01', 'salud', '/images/noticias/esterilizacion.jpg'),
('récord de adopciones en diciembre', 'este mes hemos logrado un récord histórico...', 'más de 200 mascotas encontraron hogar este mes', 'maría gonzález', '2024-12-15', 'adopción', '/images/noticias/adopciones_record.jpg');

-- insertar posts de blog de ejemplo
insert into blog (titulo, contenido, resumen, autor, fecha_publicacion, categoria, imagen_url) values
('cómo preparar tu casa para una nueva mascota', 'adoptar una mascota es una decisión importante...', 'guía completa para preparar el hogar antes de la llegada de tu nueva mascota', 'dr. carlos veterinario', '2024-11-20', 'consejos', '/images/blog/preparar_casa.jpg'),
('la historia de max: de abandono a amor', 'max llegó a nuestro refugio en muy mal estado...', 'historia inspiradora de rescate y adopción exitosa', 'ana martínez', '2024-12-05', 'historias', '/images/blog/historia_max.jpg');

-- insertar comentarios de ejemplo
insert into comentarios (id_usuario, tipo_contenido, id_contenido, comentario) values
(1, 'noticia', 1, 'excelente iniciativa, mi perro fue esterilizado en una campaña similar'),
(3, 'blog', 1, 'muy buenos consejos, me ayudaron mucho antes de adoptar a mi gata'),
(5, 'noticia', 2, '¡qué alegría saber que tantas mascotas encontraron hogar!'),
(7, 'blog', 2, 'historias como esta me motivan a seguir apoyando los refugios');

-- crear índices para mejorar el rendimiento
create index idx_mascotas_estado on mascotas(estado_adopcion);
create index idx_mascotas_refugio on mascotas(id_refugio);
create index idx_usuarios_rol on usuarios(id_rol);
create index idx_adopciones_estado on adopciones(estado_adopcion);
create index idx_seguimientos_fecha on seguimientos(fecha_seguimiento);
create index idx_noticias_activa on noticias(activa);
create index idx_blog_activo on blog(activo);
create index idx_comentarios_contenido on comentarios(tipo_contenido, id_contenido);

-- vistas útiles
create view vista_mascotas_disponibles as
select 
    m.id_mascota,
    m.nombre,
    m.especie,
    m.raza,
    m.edad_aproximada,
    m.sexo,
    m.tamaño,
    m.color,
    r.nombre_refugio,
    r.localidad,
    r.telefono as telefono_refugio
from mascotas m
join refugios r on m.id_refugio = r.id_refugio
where m.estado_adopcion = 'disponible' and r.activo = true;

create view vista_adopciones_pendientes as
select 
    a.id_adopcion,
    concat(u.nombre, ' ', u.apellido) as adoptante,
    u.telefono,
    u.email,
    m.nombre as mascota,
    m.especie,
    a.fecha_solicitud,
    a.formulario_enviado,
    r.nombre_refugio
from adopciones a
join usuarios u on a.id_adoptante = u.id_usuario
join mascotas m on a.id_mascota = m.id_mascota
join refugios r on m.id_refugio = r.id_refugio
where a.estado_adopcion = 'pendiente';

-- procedimiento almacenado para registrar adopción
delimiter //
create procedure registraradopcion(
    in p_id_adoptante int,
    in p_id_mascota int,
    in p_observaciones text
)
begin
    declare exit handler for sqlexception 
    begin
        rollback;
        resignal;
    end;
    
    start transaction;
    
    -- insertar adopción
    insert into adopciones (id_adoptante, id_mascota, fecha_solicitud, observaciones)
    values (p_id_adoptante, p_id_mascota, curdate(), p_observaciones);
    
    -- cambiar estado de mascota
    update mascotas 
    set estado_adopcion = 'en proceso' 
    where id_mascota = p_id_mascota;
    
    commit;
end //
delimiter ;

show tables;
