camper@codespaces-086818:/workspace/project$ psql --username=freecodecamp --dbname=postgres
Border style is 2.
Pager usage is off.
psql (12.22 (Ubuntu 12.22-0ubuntu0.20.04.4))
Type "help" for help.

postgres=> CREATE DATABASE universe;
CREATE DATABASE
postgres=> \c universe
You are now connected to database "universe" as user "freecodecamp".
universe=> CREATE TABLE galaxy (  galaxy_id SERIAL PRIMARY KEY,  name VARCHAR(60) NOT NULL UNIQUE,  galaxy_type VARCHAR(30) NOT NULL,  has_life BOOLEAN NOT NULL,  distance_from_earth NUMERIC(10,2));
CREATE TABLE
universe=> INSERT INTO galaxy (name, galaxy_type, has_life, distance_from_earth) VALUES('Milky Way', 'Spiral', TRUE, 0.00),('Andromeda', 'Spiral', FALSE, 2537000.00),('Triangulum', 'Spiral', FALSE, 3000000.00),('Sombrero', 'Spiral', FALSE, 29000000.00),('Whirlpool', 'Spiral', FALSE, 23000000.00),('Large Magellanic Cloud', 'Irregular', FALSE, 163000.00);
INSERT 0 6
universe=> 
universe=> SELECT * FROM galaxy;
+-----------+------------------------+-------------+----------+---------------------+
| galaxy_id |          name          | galaxy_type | has_life | distance_from_earth |
+-----------+------------------------+-------------+----------+---------------------+
|         1 | Milky Way              | Spiral      | t        |                0.00 |
|         2 | Andromeda              | Spiral      | f        |          2537000.00 |
|         3 | Triangulum             | Spiral      | f        |          3000000.00 |
|         4 | Sombrero               | Spiral      | f        |         29000000.00 |
|         5 | Whirlpool              | Spiral      | f        |         23000000.00 |
|         6 | Large Magellanic Cloud | Irregular   | f        |           163000.00 |
+-----------+------------------------+-------------+----------+---------------------+
(6 rows)

universe=> CREATE TABLE star (  star_id SERIAL PRIMARY KEY,  name VARCHAR(60) NOT NULL UNIQUE,  galaxy_id INT NOT NULL REFERENCES galaxy(galaxy_id),  star_type VARCHAR(30) NOT NULL,  is_spherical BOOLEAN NOT NULL,  age_in_millions_of_years INT);
CREATE TABLE
universe=> SELECT galaxy_id, name FROM galaxy;
+-----------+------------------------+
| galaxy_id |          name          |
+-----------+------------------------+
|         1 | Milky Way              |
|         2 | Andromeda              |
|         3 | Triangulum             |
|         4 | Sombrero               |
|         5 | Whirlpool              |
|         6 | Large Magellanic Cloud |
+-----------+------------------------+
(6 rows)

universe=> INSERT INTO star (name, galaxy_id, star_type, is_spherical, age_in_millions_of_years) VALUES('Sun', 1, 'G-Type', TRUE, 4600),('Proxima Centauri', 1, 'Red Dwarf', TRUE, 4850),('Sirius', 1, 'A-Type', TRUE, 242),('Betelgeuse', 1, 'Red Supergiant', TRUE, 10),('Rigel', 1, 'Blue Supergiant', TRUE, 8),('Vega', 1, 'A-Type', TRUE, 455);
INSERT 0 6
universe=> SELECT * FROM star;
+---------+------------------+-----------+-----------------+--------------+--------------------------+
| star_id |       name       | galaxy_id |    star_type    | is_spherical | age_in_millions_of_years |
+---------+------------------+-----------+-----------------+--------------+--------------------------+
|       1 | Sun              |         1 | G-Type          | t            |                     4600 |
|       2 | Proxima Centauri |         1 | Red Dwarf       | t            |                     4850 |
|       3 | Sirius           |         1 | A-Type          | t            |                      242 |
|       4 | Betelgeuse       |         1 | Red Supergiant  | t            |                       10 |
|       5 | Rigel            |         1 | Blue Supergiant | t            |                        8 |
|       6 | Vega             |         1 | A-Type          | t            |                      455 |
+---------+------------------+-----------+-----------------+--------------+--------------------------+
(6 rows)

universe=> CREATE TABLE planet (  planet_id SERIAL PRIMARY KEY,  name VARCHAR(60) NOT NULL UNIQUE,  star_id INT NOT NULL REFERENCES star(star_id),  planet_type VARCHAR(30) NOT NULL,  has_life BOOLEAN NOT NULL,  age_in_millions_of_years INT);
CREATE TABLE
universe=> INSERT INTO planet (name, star_id, planet_type, has_life, age_in_millions_of_years) VALUES('Mercury', 1, 'Terrestrial', FALSE, 4500),('Venus', 1, 'Terrestrial', FALSE, 4500),('Earth', 1, 'Terrestrial', TRUE, 4500),('Mars', 1, 'Terrestrial', FALSE, 4500),('Jupiter', 1, 'Gas Giant', FALSE, 4500),('Saturn', 1, 'Gas Giant', FALSE, 4500),('Uranus', 1, 'Ice Giant', FALSE, 4500),('Neptune', 1, 'Ice Giant', FALSE, 4500),('Proxima b', 2, 'Terrestrial', FALSE, 4800),('Proxima c', 2, 'Terrestrial', FALSE, 4800),('Sirius I', 3, 'Terrestrial', FALSE, 200),('Vega I', 6, 'Terrestrial', FALSE, 400);
INSERT 0 12
universe=> SELECT COUNT(*) FROM planet;
+-------+
| count |
+-------+
|    12 |
+-------+
(1 row)

universe=> SELECT star_id, name FROM star;
+---------+------------------+
| star_id |       name       |
+---------+------------------+
|       1 | Sun              |
|       2 | Proxima Centauri |
|       3 | Sirius           |
|       4 | Betelgeuse       |
|       5 | Rigel            |
|       6 | Vega             |
+---------+------------------+
(6 rows)

universe=> CREATE TABLE moon (  moon_id SERIAL PRIMARY KEY,  name VARCHAR(60) NOT NULL UNIQUE,  planet_id INT NOT NULL REFERENCES planet(planet_id),  is_spherical BOOLEAN NOT NULL,  diameter_km INT,  description TEXT);
CREATE TABLE
universe=> SELECT planet_id, name FROM planet ORDER BY planet_id;
+-----------+-----------+
| planet_id |   name    |
+-----------+-----------+
|         1 | Mercury   |
|         2 | Venus     |
|         3 | Earth     |
|         4 | Mars      |
|         5 | Jupiter   |
|         6 | Saturn    |
|         7 | Uranus    |
|         8 | Neptune   |
|         9 | Proxima b |
|        10 | Proxima c |
|        11 | Sirius I  |
|        12 | Vega I    |
+-----------+-----------+
(12 rows)

universe=> 
universe=> INSERT INTO moon (name, planet_id, is_spherical, diameter_km, description) VALUES-- Earth('Moon', 3, TRUE, 3474, 'Earths natural satellite'),-- Mars('Phobos', 4, FALSE, 22, 'Inner moon of Mars'),('Deimos', 4, FALSE, 12, 'Outer moon of Mars'),-- Jupiter('Io', 5, TRUE, 3643, 'Volcanically active'),('Europa', 5, TRUE, 3122, 'Icy surface with ocean'),('Ganymede', 5, TRUE, 5268, 'Largest moon in the Solar System'),('Callisto', 5, TRUE, 4821, 'Heavily cratered'),('Amalthea', 5, FALSE, 167, 'Small irregular moon'),-- Saturn('Titan', 6, TRUE, 5150, 'Thick atmosphere'),('Enceladus', 6, TRUE, 504, 'Ice geysers'),('Rhea', 6, TRUE, 1528, 'Second largest Saturn moon'),('Iapetus', 6, TRUE, 1469, 'Two-tone coloration'),('Dione', 6, TRUE, 1123, 'Icy surface'),-- Uranus('Titania', 7, TRUE, 1578, 'Largest Uranian moon'),('Oberon', 7, TRUE, 1523, 'Second largest Uranian moon'),('Umbriel', 7, TRUE, 1169, 'Dark surface'),('Ariel', 7, TRUE, 1158, 'Bright icy surface'),-- Neptune('Triton', 8, TRUE, 2706, 'Retrograde orbit'),('Nereid', 8, TRUE, 340, 'Eccentric orbit'),('Proteus', 8, FALSE, 420, 'Irregular moon');
universe-> SELECT COUNT(*) FROM moon;
ERROR:  syntax error at or near "SELECT"
LINE 2: SELECT COUNT(*) FROM moon;
        ^
universe=> 
universe=> INSERT INTO moon (name, planet_id, is_spherical, diameter_km, description) VALUES('Moon', 3, TRUE, 3474, 'Earths natural satellite'),('Phobos', 4, FALSE, 22, 'Inner moon of Mars'),('Deimos', 4, FALSE, 12, 'Outer moon of Mars'),('Io', 5, TRUE, 3643, 'Volcanically active'),('Europa', 5, TRUE, 3122, 'Icy surface with ocean'),('Ganymede', 5, TRUE, 5268, 'Largest moon in the Solar System'),('Callisto', 5, TRUE, 4821, 'Heavily cratered'),('Amalthea', 5, FALSE, 167, 'Small irregular moon'),('Titan', 6, TRUE, 5150, 'Thick atmosphere'),('Enceladus', 6, TRUE, 504, 'Ice geysers'),('Rhea', 6, TRUE, 1528, 'Second largest Saturn moon'),('Iapetus', 6, TRUE, 1469, 'Two-tone coloration'),('Dione', 6, TRUE, 1123, 'Icy surface'),('Titania', 7, TRUE, 1578, 'Largest Uranian moon'),('Oberon', 7, TRUE, 1523, 'Second largest Uranian moon'),('Umbriel', 7, TRUE, 1169, 'Dark surface'),('Ariel', 7, TRUE, 1158, 'Bright icy surface'),('Triton', 8, TRUE, 2706, 'Retrograde orbit'),('Nereid', 8, TRUE, 340, 'Eccentric orbit'),('Proteus', 8, FALSE, 420, 'Irregular moon');
INSERT 0 20
universe=> SELECT COUNT(*) FROM moon;
+-------+
| count |
+-------+
|    20 |
+-------+
(1 row)

universe=> SELECT COUNT(*) FROM galaxy;SELECT COUNT(*) FROM star;SELECT COUNT(*) FROM planet;SELECT COUNT(*) FROM moon;SELECT COUNT(*) FROM comet;
+-------+
| count |
+-------+
|     6 |
+-------+
(1 row)

+-------+
| count |
+-------+
|     6 |
+-------+
(1 row)

+-------+
| count |
+-------+
|    12 |
+-------+
(1 row)

+-------+
| count |
+-------+
|    20 |
+-------+
(1 row)

ERROR:  relation "comet" does not exist
LINE 1: SELECT COUNT(*) FROM comet;
                             ^
universe=> CREATE TABLE comet (  comet_id SERIAL PRIMARY KEY,  name VARCHAR(60) NOT NULL UNIQUE,  period_years INT NOT NULL,  is_periodic BOOLEAN NOT NULL,  notes TEXT);
CREATE TABLE
universe=> INSERT INTO comet (name, period_years, is_periodic, notes) VALUES
universe-> ('Halley', 76, TRUE, 'Famous periodic comet'),
universe-> ('Hale-Bopp', 2533, TRUE, 'Bright comet seen in 1997'),
universe-> ('NEOWISE', 6800, TRUE, 'Visible in 2020');
INSERT 0 3
universe=> SELECT COUNT(*) FROM comet;
+-------+
| count |
+-------+
|     3 |
+-------+
(1 row)

universe=> pg_dump -cC --inserts -U freecodecamp universe > universe.sql
universe-> ls
universe-> \q
camper@codespaces-086818:/workspace/project$ pg_dump -cC --inserts -U freecodecamp universe > universe.sql
camper@codespaces-086818:/workspace/project$ ls
universe.sql
camper@codespaces-086818:/workspace/project$ cd ..
camper@codespaces-086818:/workspace$ cd projects
bash: cd: projects: No such file or directory
camper@codespaces-086818:/workspace$ cat universe.sql
cat: universe.sql: No such file or directory
camper@codespaces-086818:/workspace$ find /workspace -name universe.sql
/workspace/project/universe.sql
camper@codespaces-086818:/workspace$ cd /workspace/project
camper@codespaces-086818:/workspace/project$ ls
universe.sql
camper@codespaces-086818:/workspace/project$ cat universe.sql
--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: comet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.comet (
    comet_id integer NOT NULL,
    name character varying(60) NOT NULL,
    period_years integer NOT NULL,
    is_periodic boolean NOT NULL,
    notes text
);


ALTER TABLE public.comet OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.comet_comet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.comet_comet_id_seq OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.comet_comet_id_seq OWNED BY public.comet.comet_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(60) NOT NULL,
    galaxy_type character varying(30) NOT NULL,
    has_life boolean NOT NULL,
    distance_from_earth numeric(10,2)
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(60) NOT NULL,
    planet_id integer NOT NULL,
    is_spherical boolean NOT NULL,
    diameter_km integer,
    description text
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(60) NOT NULL,
    star_id integer NOT NULL,
    planet_type character varying(30) NOT NULL,
    has_life boolean NOT NULL,
    age_in_millions_of_years integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(60) NOT NULL,
    galaxy_id integer NOT NULL,
    star_type character varying(30) NOT NULL,
    is_spherical boolean NOT NULL,
    age_in_millions_of_years integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: comet comet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet ALTER COLUMN comet_id SET DEFAULT nextval('public.comet_comet_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: comet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.comet VALUES (1, 'Halley', 76, true, 'Famous periodic comet');
INSERT INTO public.comet VALUES (2, 'Hale-Bopp', 2533, true, 'Bright comet seen in 1997');
INSERT INTO public.comet VALUES (3, 'NEOWISE', 6800, true, 'Visible in 2020');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Spiral', true, 0.00);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral', false, 2537000.00);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral', false, 3000000.00);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'Spiral', false, 29000000.00);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'Spiral', false, 23000000.00);
INSERT INTO public.galaxy VALUES (6, 'Large Magellanic Cloud', 'Irregular', false, 163000.00);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3, true, 3474, 'Earths natural satellite');
INSERT INTO public.moon VALUES (2, 'Phobos', 4, false, 22, 'Inner moon of Mars');
INSERT INTO public.moon VALUES (3, 'Deimos', 4, false, 12, 'Outer moon of Mars');
INSERT INTO public.moon VALUES (4, 'Io', 5, true, 3643, 'Volcanically active');
INSERT INTO public.moon VALUES (5, 'Europa', 5, true, 3122, 'Icy surface with ocean');
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, true, 5268, 'Largest moon in the Solar System');
INSERT INTO public.moon VALUES (7, 'Callisto', 5, true, 4821, 'Heavily cratered');
INSERT INTO public.moon VALUES (8, 'Amalthea', 5, false, 167, 'Small irregular moon');
INSERT INTO public.moon VALUES (9, 'Titan', 6, true, 5150, 'Thick atmosphere');
INSERT INTO public.moon VALUES (10, 'Enceladus', 6, true, 504, 'Ice geysers');
INSERT INTO public.moon VALUES (11, 'Rhea', 6, true, 1528, 'Second largest Saturn moon');
INSERT INTO public.moon VALUES (12, 'Iapetus', 6, true, 1469, 'Two-tone coloration');
INSERT INTO public.moon VALUES (13, 'Dione', 6, true, 1123, 'Icy surface');
INSERT INTO public.moon VALUES (14, 'Titania', 7, true, 1578, 'Largest Uranian moon');
INSERT INTO public.moon VALUES (15, 'Oberon', 7, true, 1523, 'Second largest Uranian moon');
INSERT INTO public.moon VALUES (16, 'Umbriel', 7, true, 1169, 'Dark surface');
INSERT INTO public.moon VALUES (17, 'Ariel', 7, true, 1158, 'Bright icy surface');
INSERT INTO public.moon VALUES (18, 'Triton', 8, true, 2706, 'Retrograde orbit');
INSERT INTO public.moon VALUES (19, 'Nereid', 8, true, 340, 'Eccentric orbit');
INSERT INTO public.moon VALUES (20, 'Proteus', 8, false, 420, 'Irregular moon');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, 'Terrestrial', false, 4500);
INSERT INTO public.planet VALUES (2, 'Venus', 1, 'Terrestrial', false, 4500);
INSERT INTO public.planet VALUES (3, 'Earth', 1, 'Terrestrial', true, 4500);
INSERT INTO public.planet VALUES (4, 'Mars', 1, 'Terrestrial', false, 4500);
INSERT INTO public.planet VALUES (5, 'Jupiter', 1, 'Gas Giant', false, 4500);
INSERT INTO public.planet VALUES (6, 'Saturn', 1, 'Gas Giant', false, 4500);
INSERT INTO public.planet VALUES (7, 'Uranus', 1, 'Ice Giant', false, 4500);
INSERT INTO public.planet VALUES (8, 'Neptune', 1, 'Ice Giant', false, 4500);
INSERT INTO public.planet VALUES (9, 'Proxima b', 2, 'Terrestrial', false, 4800);
INSERT INTO public.planet VALUES (10, 'Proxima c', 2, 'Terrestrial', false, 4800);
INSERT INTO public.planet VALUES (11, 'Sirius I', 3, 'Terrestrial', false, 200);
INSERT INTO public.planet VALUES (12, 'Vega I', 6, 'Terrestrial', false, 400);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 'G-Type', true, 4600);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 1, 'Red Dwarf', true, 4850);
INSERT INTO public.star VALUES (3, 'Sirius', 1, 'A-Type', true, 242);
INSERT INTO public.star VALUES (4, 'Betelgeuse', 1, 'Red Supergiant', true, 10);
INSERT INTO public.star VALUES (5, 'Rigel', 1, 'Blue Supergiant', true, 8);
INSERT INTO public.star VALUES (6, 'Vega', 1, 'A-Type', true, 455);


--
-- Name: comet_comet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.comet_comet_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: comet comet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_name_key UNIQUE (name);


--
-- Name: comet comet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_pkey PRIMARY KEY (comet_id);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

camper@codespaces-086818:/workspace/project$ 