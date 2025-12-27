-- Create the universe database
CREATE DATABASE universe;

-- Connect to universe database
\c universe

-- Create galaxy table
CREATE TABLE galaxy (
  galaxy_id SERIAL PRIMARY KEY,
  name VARCHAR(255) UNIQUE NOT NULL,
  diameter_in_light_years NUMERIC NOT NULL,
  age_in_billions_of_years NUMERIC,
  description TEXT,
  number_of_stars INT
);

-- Create star table
CREATE TABLE star (
  star_id SERIAL PRIMARY KEY,
  name VARCHAR(255) UNIQUE NOT NULL,
  galaxy_id INT NOT NULL,
  distance_from_earth_in_light_years NUMERIC NOT NULL,
  has_planets BOOLEAN,
  mass_in_solar_masses INT,
  FOREIGN KEY (galaxy_id) REFERENCES galaxy(galaxy_id)
);

-- Create planet table
CREATE TABLE planet (
  planet_id SERIAL PRIMARY KEY,
  name VARCHAR(255) UNIQUE NOT NULL,
  star_id INT NOT NULL,
  orbital_period_in_earth_years NUMERIC NOT NULL,
  is_habitable BOOLEAN,
  FOREIGN KEY (star_id) REFERENCES star(star_id)
);

-- Create moon table
CREATE TABLE moon (
  moon_id SERIAL PRIMARY KEY,
  name VARCHAR(255) UNIQUE NOT NULL,
  planet_id INT NOT NULL,
  orbital_period_in_earth_days NUMERIC NOT NULL,
  mass_in_earth_masses NUMERIC,
  FOREIGN KEY (planet_id) REFERENCES planet(planet_id)
);

-- Create constellation table (5th table required)
CREATE TABLE constellation (
  constellation_id SERIAL PRIMARY KEY,
  name VARCHAR(255) UNIQUE NOT NULL,
  description TEXT NOT NULL,
  has_bright_stars BOOLEAN
);

-- Insert galaxy data (need 6+)
INSERT INTO galaxy (name, diameter_in_light_years, age_in_billions_of_years, description, number_of_stars) VALUES
('Milky Way', 100000, 13.6, 'Our home galaxy', 100),
('Andromeda', 220000, 10, 'Nearest major galaxy', 1000),
('Triangulum Galaxy', 60000, 10, 'Third largest in group', 40),
('Whirlpool Galaxy', 76000, 8, 'M51 with spiral arms', 30),
('Sombrero Galaxy', 50000, 12, 'Edge-on spiral galaxy', 800),
('Pinwheel Galaxy', 170000, 11, 'Face-on spiral galaxy', 1000);

-- Insert star data (need 6+)
INSERT INTO star (name, galaxy_id, distance_from_earth_in_light_years, has_planets, mass_in_solar_masses) VALUES
('Sun', 1, 0, true, 1),
('Sirius', 1, 8.6, true, 2),
('Betelgeuse', 1, 642.5, false, 17),
('Rigel', 1, 860, true, 18),
('Vega', 1, 25.04, true, 3),
('Altair', 1, 16.73, true, 2);

-- Insert planet data (need 12+)
INSERT INTO planet (name, star_id, orbital_period_in_earth_years, is_habitable) VALUES
('Earth', 1, 1, true),
('Mars', 1, 1.88, false),
('Mercury', 1, 0.24, false),
('Venus', 1, 0.615, false),
('Jupiter', 1, 11.86, false),
('Saturn', 1, 29.46, false),
('Sirius b', 2, 50, false),
('Betelgeuse Prime', 3, 1000, true),
('Rigel b', 4, 365, true),
('Vega Prime', 5, 400, false),
('Altair b', 6, 200, true),
('Neptune', 1, 164.79, false);

-- Insert moon data (need 20+)
INSERT INTO moon (name, planet_id, orbital_period_in_earth_days, mass_in_earth_masses) VALUES
('Moon', 1, 27.3, 0.0123),
('Phobos', 2, 0.31, 0.0000015),
('Deimos', 2, 1.26, 0.000002),
('Io', 5, 1.77, 0.015),
('Europa', 5, 3.55, 0.008),
('Ganymede', 5, 7.15, 0.025),
('Callisto', 5, 16.69, 0.018),
('Titan', 6, 15.95, 0.022),
('Rhea', 6, 4.52, 0.0004),
('Iapetus', 6, 79.33, 0.0003),
('Enceladus', 6, 1.37, 0.00002),
('Mimas', 6, 0.94, 0.00001),
('Triton', 12, 5.88, 0.0035),
('Proteus', 12, 0.32, 0.0000504),
('Charon', 1, 27.3, 0.018),
('Eris Moon 1', 3, 15.5, 0.001),
('Pluto Moon 1', 4, 20, 0.005),
('Kepler Moon 1', 9, 45.3, 0.003),
('Wolf Moon 1', 10, 30.2, 0.002),
('HD Moon 1', 11, 55.1, 0.004);

-- Insert constellation data
INSERT INTO constellation (name, description, has_bright_stars) VALUES
('Orion', 'The Hunter constellation', true),
('Ursa Major', 'The Great Bear', true),
('Cassiopeia', 'The Queen', true),
('Leo', 'The Lion constellation', true);
