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
-- Name: asteroid; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.asteroid (
    asteroid_id integer NOT NULL,
    name character varying(100) NOT NULL,
    size integer NOT NULL,
    is_dangerous boolean NOT NULL
);


ALTER TABLE public.asteroid OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.asteroid ALTER COLUMN asteroid_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.asteroid_asteroid_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(100) NOT NULL,
    description text NOT NULL,
    age numeric,
    is_visible boolean NOT NULL
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.galaxy ALTER COLUMN galaxy_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.galaxy_galaxy_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(100) NOT NULL,
    planet_id integer NOT NULL,
    diameter integer,
    has_env boolean NOT NULL,
    composition text
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.moon ALTER COLUMN moon_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.moon_moon_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(100) NOT NULL,
    star_id integer NOT NULL,
    radius integer,
    gravity numeric,
    is_liveable boolean NOT NULL
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_plant_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.planet ALTER COLUMN planet_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.planet_plant_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(100) NOT NULL,
    galaxy_id integer NOT NULL,
    temperature integer,
    is_active boolean NOT NULL,
    mass numeric
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.star ALTER COLUMN star_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.star_star_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Data for Name: asteroid; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroid OVERRIDING SYSTEM VALUE VALUES (1, 'asteroid1', 1000, true);
INSERT INTO public.asteroid OVERRIDING SYSTEM VALUE VALUES (2, 'asteroid2', 2000, false);
INSERT INTO public.asteroid OVERRIDING SYSTEM VALUE VALUES (3, 'asteroid3', 3000, true);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (1, 'galaxy1', 'desc1', 10.1, true);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (2, 'galaxy2', 'desc2', 11.2, true);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (3, 'galaxy3', 'desc3', 12.3, false);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (4, 'galaxy4', 'desc4', 13.4, true);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (5, 'galaxy5', 'desc5', 14.5, false);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (6, 'galaxy6', 'desc6', 15.6, true);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (1, 'moon1', 1, 100, false, 'rock');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (2, 'moon2', 1, 110, false, 'rock');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (3, 'moon3', 2, 120, false, 'rock');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (4, 'moon4', 2, 130, false, 'rock');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (5, 'moon5', 3, 140, true, 'ice');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (6, 'moon6', 3, 150, false, 'ice');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (7, 'moon7', 4, 160, false, 'rock');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (8, 'moon8', 4, 170, false, 'rock');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (9, 'moon9', 5, 180, true, 'ice');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (10, 'moon10', 5, 190, false, 'ice');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (11, 'moon11', 6, 200, false, 'rock');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (12, 'moon12', 6, 210, false, 'rock');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (13, 'moon13', 7, 220, true, 'ice');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (14, 'moon14', 7, 230, false, 'ice');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (15, 'moon15', 8, 240, false, 'rock');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (16, 'moon16', 8, 250, false, 'rock');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (17, 'moon17', 9, 260, true, 'ice');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (18, 'moon18', 10, 270, false, 'rock');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (19, 'moon19', 11, 280, false, 'rock');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (20, 'moon20', 12, 290, false, 'rock');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (1, 'planet1', 1, 1000, 9.1, false);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (2, 'planet2', 1, 1100, 9.2, false);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (3, 'planet3', 2, 1200, 9.3, true);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (4, 'planet4', 2, 1300, 9.4, false);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (5, 'planet5', 3, 1400, 9.5, false);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (6, 'planet6', 3, 1500, 9.6, false);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (7, 'planet7', 4, 1600, 9.7, true);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (8, 'planet8', 4, 1700, 9.8, false);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (9, 'planet9', 5, 1800, 9.9, false);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (10, 'planet10', 5, 1900, 10.0, false);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (11, 'planet11', 6, 2000, 10.1, false);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (12, 'planet12', 6, 2100, 10.2, false);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (1, 'star1', 1, 5000, true, 1.1);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (2, 'star2', 1, 5200, true, 1.2);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (3, 'star3', 2, 5400, false, 1.3);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (4, 'star4', 3, 5600, true, 1.4);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (5, 'star5', 4, 5800, true, 1.5);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (6, 'star6', 5, 6000, false, 1.6);


--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroid_asteroid_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_plant_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_plant_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: asteroid asteroid_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_name_key UNIQUE (name);


--
-- Name: asteroid asteroid_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_pkey PRIMARY KEY (asteroid_id);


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
-- Name: moon fk_moon_planet; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT fk_moon_planet FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet fk_planet_star; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT fk_planet_star FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star fk_star_galaxy; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT fk_star_galaxy FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

