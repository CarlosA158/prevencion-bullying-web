# 📘 Plantilla de Documentación Técnica (README.md)
> **Materia:** Implementacion de Aplicaciones Web  
> **Semana 14:** Documentacion y como subir el sitio  
> **Proyecto:** Pagina para prevenir el bullying (CBTIS No 49)

---

##  1. Información General del Proyecto

* **Nombre del Proyecto:** Pagina para Prevenir el Bullying
* **Institución:** Centro de Bachillerato Tecnologico Industrial y de Servicios No 49
* **Equipo de Desarrollo / Autores:**
  * Carlos Alejandro Tiznado Velazquez - hizo el PHP y la conexion con el hosting
  * Leonardo Ramirez Hermosillo - se encargo del diseño los colores y las imagenes
  * Juan Ramon Romero Caudillo - hizo las tablas de la base de datos y reviso que todo sirviera
* **Grupo y Turno:** 5° semestre grupo E
* **Profesor(a):** Dunia Luna Martinez
* **Enlace al Repositorio en GitHub:** `https://github.com/CarlosA158/prevencion-bullying-web.git`
* **Enlace al Sitio Web Publicado:** `carlos145.infinityfreeapp.com`

---

## 2. Descripción General y Propósito del Sitio

### 2.1 ¿Qué es este sitio web?
Es una pagina web sobre el bullying en la escuela
En el inicio explica que es el bullying y los 4 tipos que pusimos (fisico verbal social y ciberbullying)
Tambien salen las señales de que alguien lo sufre las consecuencias y que hacer si lo vives o si eres testigo
Tiene una galeria de fotos y una parte de donde pedir ayuda con la Linea de la Vida (800 911 2000) y el 911
Aparte hay formularios para contestar una encuesta sin poner tu nombre mandar un mensaje y hacer un compromiso de respeto
Y hay una seccion de estadisticas con los resultados de una encuesta de 20 personas

### 2.2 Problema que resuelve
* Mucha gente no se anima a hablar del bullying en persona y aqui puede opinar sin dar su nombre
* Junta informacion y telefonos de ayuda en un solo lugar
* Las estadisticas dejan ver que opinan y que ven los compañeros sobre burlas rumores redes sociales y confianza en la escuela

### 2.3 Público Objetivo
1. **Estudiantes de 12 a 18 años:** para informarse contestar la encuesta y mandar mensajes
2. **Docentes y Orientadores:** para leer los mensajes y ver los resultados

---

## 💻 3. Requisitos del Sistema y Stack Tecnológico

|   Parte      | Tecnologia | Version | Para que sirve |
| :--- | :--- | :--- | :--- |
| **Frontend** | HTML5 CSS3 JavaScript | - | Las paginas el diseño y validar los formularios |
| **Backend**  | PHP | 8.x | Recibir los formularios y la base de datos |
| **Base de Datos** | MySQL / MariaDB | 10.x | Guardar mensajes encuestas y compromisos |
| **Servidor Local** | XAMPP (Apache + MySQL) | 8.x | Probar todo en la compu con `localhost` |
| **Hosting Remoto** | InfinityFree | - | Tener la pagina en internet |
| **Gestión BD Remota** | phpMyAdmin | - | Importar `tablas.sql` y ver los datos |
| **Transferencia FTP** | FileZilla | 3.x | Pasar los archivos al hosting |
| **Control de Versiones** | Git + GitHub | - | Guardar los cambios |
| **Editor de Código** | Visual Studio Code | - | Escribir el codigo |

---

##  4. Estructura de Directorios del Proyecto

```text
paginabullyng/
├── css/
│   └── estilos.css           # colores y diseño para celular
├── js/
│   └── validaciones.js       # validaciones menu del celular y espacios de imagen
├── imagen/                   # imagenes del sitio
│   ├── logo.png              # logo de la escuela
│   ├── images.jpeg           # imagen de portada
│   ├── foto1.jpg ... foto3.jpg  # fotos de la galeria
│   └── equipo.jpg            # foto del equipo o la escuela
├── includes/
│   ├── header.php            # parte de arriba con logo y menu
│   └── footer.php            # parte de abajo
├── db.php                    # conexion a MySQL con PDO y la funcion e()
├── index.php                 # pagina de inicio
├── encuesta.php              # encuesta anonima
├── estadisticas.php          # graficas de la encuesta de la escuela
├── compromiso.php            # compromiso por el respeto
├── contacto.php              # formulario para mandar mensaje
├── mensajes.php              # lista de mensajes guardados
├── tablas.sql                # crea las tablas en phpMyAdmin
└── README.md                 # este archivo
```

### Descripción de Archivos Clave:
* **`index.php`**: la pagina principal con la informacion la galeria y los botones a los formularios
* **`db.php`**: hace la conexion a la base de datos con PDO y tiene la funcion `e()` que usa `htmlspecialchars()` para que no se pueda meter codigo raro
* **`encuesta.php`**: revisa cada respuesta la guarda en la tabla `encuestas` y muestra cuantas respuestas hay y el promedio de que tan seguros se sienten
* **`estadisticas.php`**: muestra en barras de Si y No los resultados de la encuesta que hicimos (son 27 preguntas que contestaron 20 personas separadas en 5 grupos) los numeros los pusimos directo en el codigo y no vienen de la base de datos la pagina tiene un link al PDF `encuesta_bullying_final2.pdf` asi que ese archivo hay que ponerlo junto a `estadisticas.php` y subirlo tambien con FileZilla
* **`compromiso.php`**: guarda el compromiso (el nombre es opcional y solo letras) y muestra los 10 mas recientes
* **`mensajes.php`**: muestra los ultimos 50 mensajes con su fecha
* **`contacto.php`**: formulario que guarda el mensaje en la tabla `mensajes` con consulta preparada
* **`tablas.sql`**: crea las tablas `mensajes` `encuestas` y `compromisos`

---

## 5. Guía de Instalación y Configuración Local (XAMPP)

1. **Clonar Repositorio:**
   ```bash
   cd C:/xampp/htdocs/
   git clone https://github.com/CarlosA158/prevencion-bullying-web.git
   ```
2. **Iniciar Servidores en XAMPP Control Panel:** prender Apache y MySQL
3. **Importar Base de Datos:**
   * Entrar a `http://localhost/phpmyadmin`
   * Crear una base que se llame `cbtis_web` e importar `tablas.sql`
4. **Cambiar `db.php` a credenciales locales** porque el archivo trae los de InfinityFree:
   ```php
   $host = 'localhost';
   $dbname = 'cbtis_web';
   $user = 'root';
   $password = '';
   ```
5. **Prueba en Navegador:** abrir `http://localhost/paginabullyng/index.php`

---

## 6. Guía de Despliegue en Producción (InfinityFree + FileZilla)

1. **Crear Base de Datos Remota:** en InfinityFree ir a MySQL Databases crear `cbtis_web` abrir phpMyAdmin e importar `tablas.sql`
2. **Actualizar `db.php` para Producción:**
   ```php
   $host     = "sqlXXX.infinityfree.com";   // en nuestro caso sql104.infinityfree.com
   $dbname   = "if0_XXXX_cbtis_web";
   $user     = "if0_XXXX";
   $password = "CLAVE_ASIGNADA";
   ```
3. **Subir por FTP en FileZilla:**
   * Conectarse al servidor FTP (`ftpupload.net`) con tu usuario (`if0_XXXX`) y puerto 21
   * Pasar todos los archivos a la carpeta **`htdocs`** del hosting
   * No subir el instalador de FileZilla que estaba en `imagen/`
   * Checar que el archivo principal sea `index.php`

---

##  7. Arquitectura de Datos y Seguridad Web

### 7.1 Esquema de las tablas (resumen; ver `tablas.sql`)
Son tres tablas: `mensajes` `encuestas` y `compromisos`
Todas tienen un `id` que sube solo y una `fecha` que se pone sola
Usan `utf8mb4` para que salgan bien los acentos

**Tabla `mensajes`**
|    Campo  |       Tipo     |     Llave   |           Descripcion            |
| :--- | :--- | :--- | :--- |
| `id`      | `INT`          | Primary Key | sube solo                        |
| `mensaje` | `VARCHAR(500)` | NOT NULL    | lo que escribio la persona       |
| `fecha`   | `TIMESTAMP`    | DEFAULT     | cuando se guardo                 |

**Tabla `encuestas`**
|    Campo     |       Tipo     |     Llave   |           Descripcion            |
| :--- | :--- | :--- | :--- |
| `id`         | `INT`          | Primary Key | sube solo                        |
| `grado`      | `VARCHAR(20)`  | NOT NULL    | secundaria / preparatoria / universidad |
| `visto`      | `VARCHAR(10)`  | NOT NULL    | si / no / aveces                 |
| `tipos`      | `VARCHAR(100)` | NULL        | tipos de bullying que ha visto separados por coma |
| `avisar`     | `VARCHAR(10)`  | NOT NULL    | si / no / nose                   |
| `seguridad`  | `TINYINT`      | NOT NULL    | que tan seguro se siente del 1 al 5 |
| `comentario` | `VARCHAR(500)` | NOT NULL    | opinion sin nombre               |
| `fecha`      | `TIMESTAMP`    | DEFAULT     | se guarda sola                   |

**Tabla `compromisos`**
|    Campo     |       Tipo     |     Llave   |           Descripcion            |
| :--- | :--- | :--- | :--- |
| `id`         | `INT`          | Primary Key | sube solo                        |
| `nombre`     | `VARCHAR(30)`  | NULL        | nombre opcional (si no ponen sale "Anonimo") |
| `compromiso` | `VARCHAR(30)`  | NOT NULL    | clave del compromiso que eligio  |
| `fecha`      | `TIMESTAMP`    | DEFAULT     | se guarda sola                   |

### 7.2 Medidas de Seguridad
1. **Consultas Preparadas PDO:** para que nadie meta codigo SQL en los formularios
2. **Sanitización XSS:** usamos `htmlspecialchars()` y si alguien escribe HTML o JavaScript solo se ve como texto
3. **Validación Doble Capa:** con HTML5 en el navegador y otra vez con PHP en el servidor
4. **Listas Permitidas:** en la encuesta y el compromiso PHP compara con una lista fija y si no esta lo rechaza
5. **Errores Controlados:** si falla la base solo sale un mensaje general y nada tecnico

---

## 8. Control de Calidad: Pruebas y Rendimiento

* **Pruebas Funcionales:** probamos mandar datos buenos y malos como campos vacios mensajes de mas de 500 caracteres seguridad fuera del 1 al 5 y nombres con numeros o espacios y lo malo se rechazo
* **Código raro:** metimos texto con etiquetas HTML y salio como texto normal sin ejecutarse
* **Auditoría Lighthouse:** la meta era sacar 85 o mas en rendimiento y que cargue en menos de 3 segundos con imagenes ligeras

---

##  9. Flujo de Trabajo con Git y GitHub

```bash
git status
git add .
git commit -m "Semana 14: Finaliza documentacion README.md"
git push origin main
```

---

##  10. Conclusiones

Este proyecto nos sirvio para aprender a hacer una pagina completa con PHP y MySQL y ademas el tema si importa en la escuela
Lo que mas nos costo fue que algo que servia en la compu con XAMPP no siempre servia igual en el hosting porque cambian los datos de la base y las restricciones
Tambien aprendimos que validar en el navegador ayuda a quien llena el formulario pero la validacion que de verdad protege los datos es la del servidor
Y que es mejor usar consultas preparadas y escapar el texto desde el principio que arreglar fallas al final
Git nos ayudo a regresar a una version anterior cuando algun cambio rompia la pagina
