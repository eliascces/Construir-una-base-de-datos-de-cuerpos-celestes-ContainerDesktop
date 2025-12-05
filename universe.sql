CREATE DATABASE universe;
\c universe

CREATE TABLE galaxy (
  galaxy_id        INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  name             VARCHAR(255) NOT NULL UNIQUE,      -- name must be VARCHAR
  type             VARCHAR(50) NOT NULL,              -- e.g., "Spiral", "Elliptical"
  num_stars        INT,                               -- INT non-PK
  description      TEXT,                              -- TEXT used
  has_bar          BOOLEAN NOT NULL DEFAULT FALSE     -- BOOLEAN used
);

-- Tabla: star
CREATE TABLE star (
  star_id          INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  name             VARCHAR(255) NOT NULL UNIQUE,
  galaxy_id        INT NOT NULL,                      -- FK referencing galaxy(galaxy_id)
  spectral_type    VARCHAR(10) NOT NULL,
  temperature_k    INT,                               -- INT non-PK
  mass_solar       NUMERIC(10,5),                     -- NUMERIC used
  is_giant         BOOLEAN NOT NULL DEFAULT FALSE,
  FOREIGN KEY (galaxy_id) REFERENCES galaxy(galaxy_id)
);

-- Tabla: planet
CREATE TABLE planet (
  planet_id        INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  name             VARCHAR(255) NOT NULL UNIQUE,
  star_id          INT NOT NULL,                      -- FK referencing star(star_id)
  radius_km        INT,                               -- INT non-PK
  mass_earth       NUMERIC(12,6),                     -- NUMERIC used
  has_life         BOOLEAN NOT NULL DEFAULT FALSE,
  atm_description  TEXT,
  FOREIGN KEY (star_id) REFERENCES star(star_id)
);

-- Tabla: moon
CREATE TABLE moon (
  moon_id          INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  name             VARCHAR(255) NOT NULL UNIQUE,
  planet_id        INT NOT NULL,                      -- FK referencing planet(planet_id)
  orbital_period_d INT,                               -- INT non-PK
  radius_km        INT,
  has_atmosphere   BOOLEAN NOT NULL DEFAULT FALSE,
  notes            TEXT,
  FOREIGN KEY (planet_id) REFERENCES planet(planet_id)
);

-- Quinta tabla (requisito: al menos 5 tablas) - asteroid_belt
CREATE TABLE asteroid_belt (
  asteroid_belt_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  name             VARCHAR(255) NOT NULL UNIQUE,
  galaxy_id        INT NOT NULL,
  count_estimate   INT,
  average_radius_km NUMERIC(8,2),
  is_dense         BOOLEAN NOT NULL DEFAULT FALSE,
  description      TEXT,
  FOREIGN KEY (galaxy_id) REFERENCES galaxy(galaxy_id)
);

ALTER TABLE galaxy
  ALTER COLUMN num_stars TYPE BIGINT
  USING num_stars::bigint;

ALTER TABLE star
  ALTER COLUMN temperature_k TYPE BIGINT,
  ALTER COLUMN mass_solar TYPE NUMERIC(20,10);

ALTER TABLE planet
  ALTER COLUMN radius_km TYPE BIGINT,
  ALTER COLUMN mass_earth TYPE NUMERIC(20,10);

ALTER TABLE moon
  ALTER COLUMN orbital_period_d TYPE BIGINT,
  ALTER COLUMN radius_km TYPE BIGINT;

ALTER TABLE asteroid_belt
  ALTER COLUMN count_estimate TYPE BIGINT,
  ALTER COLUMN average_radius_km TYPE NUMERIC(20,5);




  INSERT INTO galaxy (name, type, num_stars, description, has_bar) VALUES
('Milky Way', 'Barred Spiral', 250000000000, 'Our home galaxy.', TRUE),
('Andromeda', 'Spiral', 1000000000000, 'Nearest large neighbor galaxy.', TRUE),
('Triangulum', 'Spiral', 40000000000, 'Smaller spiral in Local Group.', FALSE),
('Sombrero', 'Unbarred Spiral', 80000000000, 'Bright central bulge.', FALSE),
('Messier 87', 'Elliptical', 2000000000000, 'Massive elliptical with a jet.', FALSE),
('Large Magellanic Cloud', 'Irregular', 10000000000, 'Satellite galaxy of the Milky Way.', FALSE);


INSERT INTO galaxy (name, type, num_stars, description, has_bar) VALUES
('Milky Way', 'Barred Spiral', 250000000000, 'Our home galaxy.', TRUE),
('Andromeda', 'Spiral', 1000000000000, 'Nearest large neighbor galaxy.', TRUE),
('Triangulum', 'Spiral', 40000000000, 'Small spiral in the Local Group.', FALSE),
('Sombrero', 'Unbarred Spiral', 80000000000, 'Bright central bulge.', FALSE),
('Messier 87', 'Elliptical', 2000000000000, 'Massive elliptical with jet.', FALSE),
('Large Magellanic Cloud', 'Irregular', 10000000000, 'Satellite of Milky Way.', FALSE);


INSERT INTO star (name, galaxy_id, spectral_type, temperature_k, mass_solar, is_giant) VALUES
('Sun', 1, 'G2V', 5778, 1.0, FALSE),
('Proxima Centauri', 1, 'M5V', 3042, 0.12, FALSE),
('Alpha Centauri A', 1, 'G2V', 5790, 1.1, FALSE),
('Rigel', 5, 'B8I', 12100, 17.0, TRUE),
('Vega', 2, 'A0V', 9600, 2.1, FALSE),
('Betelgeuse', 5, 'M2I', 3500, 11.6, TRUE);


INSERT INTO planet (name, star_id, radius_km, mass_earth, has_life, atm_description) VALUES
('Mercury', 1, 2440, 0.055, FALSE, 'Thin exosphere'),
('Venus', 1, 6052, 0.815, FALSE, 'Dense CO2 atmosphere'),
('Earth', 1, 6371, 1.0, TRUE, 'Nitrogen/Oxygen'),
('Mars', 1, 3389, 0.107, FALSE, 'Thin CO2'),
('Proxima b', 2, 7000, 1.27, FALSE, 'Unknown'),
('Alpha Cen Bb', 3, 6000, 0.9, FALSE, 'Estimated'),
('Rigel I', 4, 80000, 300.0, FALSE, 'Gas giant'),
('Vega I', 5, 70000, 318.0, FALSE, 'Gas giant'),
('Betel I', 6, 50000, 620.0, FALSE, 'Massive gas giant'),
('Kepler-186f', 2, 6400, 1.4, FALSE, 'Possibly rocky'),
('Exo-Prime', 4, 9000, 2.5, FALSE, 'Super-Earth'),
('Exo-Neptune', 5, 12000, 10.0, FALSE, 'Ice giant');


INSERT INTO moon (name, planet_id, orbital_period_d, radius_km, has_atmosphere, notes) VALUES
('Luna', 3, 27, 1737, FALSE, 'Earth moon'),
('Phobos', 4, 0, 11, FALSE, 'Mars moon'),
('Deimos', 4, 1, 6, FALSE, 'Mars moon'),

('Europa', 8, 3, 1560, FALSE, 'Icy moon'),
('Ganymede', 8, 7, 2634, FALSE, 'Largest moon'),
('Callisto', 8, 16, 2400, FALSE, 'Cratered'),
('Io', 8, 1, 1821, FALSE, 'Volcanic'),

('Titan', 9, 16, 2575, TRUE, 'Thick atmosphere'),
('Rhea', 9, 4, 764, FALSE, 'Icy'),
('Iapetus', 9, 79, 734, FALSE, 'Two-tone'),

('Betel-M1', 7, 12, 300, FALSE, 'Rigel I moon'),
('Betel-M2', 7, 30, 120, FALSE, 'Second moon'),

('Vega-M1', 8, 14, 400, FALSE, 'Gas giant moon'),
('Vega-M2', 8, 28, 200, FALSE, 'Small moon'),

('ExoP-M1', 11, 10, 200, FALSE, 'Moon of Exo-Prime'),
('ExoP-M2', 11, 22, 150, FALSE, 'Moon 2'),

('ExoN-M1', 12, 36, 500, TRUE, 'Dense atmosphere'),
('ExoN-M2', 12, 40, 120, FALSE, 'Thin atmosphere'),

('Kepler-M1', 10, 18, 350, FALSE, 'Possible ocean'),
('Kepler-M2', 10, 30, 250, FALSE, 'Inner moon');


INSERT INTO asteroid_belt (name, galaxy_id, count_estimate, average_radius_km, is_dense, description) VALUES
('Main Belt', 1, 2000000, 5.50, TRUE, 'Between orbits'),
('Kuiper Belt', 1, 500000, 30.00, FALSE, 'Outer system objects'),
('Perseus Belt', 2, 350000, 2.75, FALSE, 'Dense region');


ALTER TABLE asteroid_belt
ADD COLUMN extra_count INT,
ADD COLUMN risk_level INT;
