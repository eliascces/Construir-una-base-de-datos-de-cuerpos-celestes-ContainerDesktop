#  Universe Database Project

Este proyecto corresponde al curso de **Relational Databases** de freeCodeCamp.  
El objetivo fue crear una base de datos en **PostgreSQL** llamada `universe` con tablas relacionadas que representan galaxias, estrellas, planetas y lunas.

---

##  Objetivos cumplidos
- Crear la base de datos `universe`.
- Definir tablas: `galaxy`, `star`, `planet`, `moon` y una quinta tabla extra (`comet`).
- Cada tabla con:
  - Primary key autoincremental (`SERIAL`).
  - Columna `name` de tipo `VARCHAR` con restricción `UNIQUE`.
  - Al menos 5 columnas en las tablas principales.
  - Uso de tipos `INT`, `NUMERIC`, `TEXT`, `BOOLEAN`.
- Relaciones:
  - `star.galaxy_id` → referencia a `galaxy`.
  - `planet.star_id` → referencia a `star`.
  - `moon.planet_id` → referencia a `planet`.
- Inserción de datos mínimos:
  - 6 galaxias, 6 estrellas, 12 planetas, 20 lunas, 3 cometas.

