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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying NOT NULL,
    description text,
    galaxy_type_id integer,
    age_in_millions_of_years integer NOT NULL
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
-- Name: galaxy_type; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy_type (
    galaxy_type_id integer NOT NULL,
    name character varying NOT NULL,
    description text,
    weight integer
);


ALTER TABLE public.galaxy_type OWNER TO freecodecamp;

--
-- Name: galaxy_type_galaxy_type_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.galaxy_type ALTER COLUMN galaxy_type_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.galaxy_type_galaxy_type_id_seq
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
    name character varying NOT NULL,
    description text,
    is_spherical boolean NOT NULL,
    planet_id integer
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
    name character varying NOT NULL,
    planet_type_id integer,
    has_life boolean NOT NULL,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.planet ALTER COLUMN planet_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.planet_planet_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: planet_type; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet_type (
    planet_type_id integer NOT NULL,
    name character varying NOT NULL,
    description text
);


ALTER TABLE public.planet_type OWNER TO freecodecamp;

--
-- Name: planet_type_planet_type_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.planet_type ALTER COLUMN planet_type_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.planet_type_planet_type_id_seq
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
    name character varying NOT NULL,
    description text,
    distance_from_earth numeric,
    galaxy_id integer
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
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (1, 'galaxy1', NULL, 1, 0);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (2, 'galaxy2', NULL, 2, 0);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (3, 'galaxy3', NULL, 3, 0);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (4, 'galaxy4', NULL, 1, 0);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (5, 'galaxy5', NULL, 2, 0);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (6, 'galaxy6', NULL, 3, 0);


--
-- Data for Name: galaxy_type; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy_type OVERRIDING SYSTEM VALUE VALUES (1, 'galaxyType1', NULL, NULL);
INSERT INTO public.galaxy_type OVERRIDING SYSTEM VALUE VALUES (2, 'galaxyType2', NULL, NULL);
INSERT INTO public.galaxy_type OVERRIDING SYSTEM VALUE VALUES (3, 'galaxyType3', NULL, NULL);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (1, 'moon1', NULL, false, 1);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (2, 'moon2', NULL, false, 2);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (3, 'moon3', NULL, false, 3);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (4, 'moon4', NULL, false, 4);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (5, 'moon5', NULL, false, 5);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (6, 'moon6', NULL, false, 6);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (7, 'moon7', NULL, false, 7);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (8, 'moon8', NULL, false, 8);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (9, 'moon9', NULL, false, 9);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (10, 'moon10', NULL, false, 10);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (11, 'moon11', NULL, false, 11);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (12, 'moon12', NULL, false, 12);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (13, 'moon13', NULL, false, 1);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (14, 'moon14', NULL, false, 2);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (15, 'moon15', NULL, false, 3);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (16, 'moon16', NULL, false, 4);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (17, 'moon17', NULL, false, 5);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (18, 'moon18', NULL, false, 6);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (19, 'moon19', NULL, false, 7);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (20, 'moon20', NULL, false, 8);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (1, 'planet1', 1, true, 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (2, 'planet2', 2, true, 2);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (3, 'planet3', 3, true, 3);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (4, 'planet4', 1, true, 4);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (5, 'planet5', 2, true, 5);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (6, 'planet6', 3, true, 6);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (7, 'planet7', 1, true, 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (8, 'planet8', 2, true, 2);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (9, 'planet9', 3, true, 3);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (10, 'planet10', 1, true, 4);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (11, 'planet11', 2, true, 5);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (12, 'planet12', 3, true, 6);


--
-- Data for Name: planet_type; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet_type OVERRIDING SYSTEM VALUE VALUES (1, 'planetType1', NULL);
INSERT INTO public.planet_type OVERRIDING SYSTEM VALUE VALUES (2, 'planetType2', NULL);
INSERT INTO public.planet_type OVERRIDING SYSTEM VALUE VALUES (3, 'planetType3', NULL);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (1, 'star1', NULL, 0, 1);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (2, 'star2', NULL, 0, 2);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (3, 'star3', NULL, 0, 3);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (4, 'star4', NULL, 0, 4);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (5, 'star5', NULL, 0, 5);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (6, 'star6', NULL, 0, 6);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 12, true);


--
-- Name: galaxy_type_galaxy_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_type_galaxy_type_id_seq', 3, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 40, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 24, true);


--
-- Name: planet_type_planet_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_type_planet_type_id_seq', 9, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 12, true);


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
-- Name: galaxy_type galaxy_type_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_type
    ADD CONSTRAINT galaxy_type_name_key UNIQUE (name);


--
-- Name: galaxy_type galaxy_type_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_type
    ADD CONSTRAINT galaxy_type_pkey PRIMARY KEY (galaxy_type_id);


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
-- Name: planet_type planet_type_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_type
    ADD CONSTRAINT planet_type_name_key UNIQUE (name);


--
-- Name: planet_type planet_type_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_type
    ADD CONSTRAINT planet_type_pkey PRIMARY KEY (planet_type_id);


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
-- Name: planet planet_planet_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_planet_type_id_fkey FOREIGN KEY (planet_type_id) REFERENCES public.planet_type(planet_type_id);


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

