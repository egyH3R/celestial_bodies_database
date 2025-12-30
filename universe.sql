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
-- Name: constellation; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.constellation (
    constellation_id integer NOT NULL,
    name character varying(60) NOT NULL,
    abbreviation character(3),
    hemisphere character varying(20),
    visible_to_naked_eye boolean NOT NULL,
    area_sq_degrees numeric(10,2),
    description text
);


ALTER TABLE public.constellation OWNER TO freecodecamp;

--
-- Name: constellation_constellation_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.constellation_constellation_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.constellation_constellation_id_seq OWNER TO freecodecamp;

--
-- Name: constellation_constellation_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.constellation_constellation_id_seq OWNED BY public.constellation.constellation_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    distance_ly bigint NOT NULL,
    galaxy_type character varying(30),
    catalog_id character varying(20),
    name character varying(50) NOT NULL
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(60) NOT NULL,
    planet_id integer,
    description text,
    is_spherical boolean NOT NULL,
    has_atmosphere boolean DEFAULT false,
    radius_km numeric(10,2),
    orbital_period_days integer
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
    is_spherical boolean,
    has_life boolean DEFAULT false,
    star_id integer,
    description text,
    moon_count integer DEFAULT 0
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    galaxy_id integer,
    mass_solar_star numeric(10,3),
    name character varying(30) NOT NULL,
    temp_k integer,
    spectral_type character(10)
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_id_seq OWNER TO freecodecamp;

--
-- Name: star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_id_seq OWNED BY public.star.star_id;


--
-- Name: constellation constellation_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation ALTER COLUMN constellation_id SET DEFAULT nextval('public.constellation_constellation_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_id_seq'::regclass);


--
-- Data for Name: constellation; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.constellation VALUES (1, 'Orion', 'ORI', 'Northern', true, 594.12, NULL);
INSERT INTO public.constellation VALUES (2, 'Ursa Major', 'UMA', 'Northern', true, 1279.66, NULL);
INSERT INTO public.constellation VALUES (3, 'Crux', 'CRU', 'Southern', true, 68.45, NULL);
INSERT INTO public.constellation VALUES (4, 'Centaurus', 'CEN', 'Southern', true, 1060.42, NULL);
INSERT INTO public.constellation VALUES (5, 'Cassiopeia', 'CAS', 'Northern', true, 598.41, NULL);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 0, 'Spiral', 'N/A', 'Milky Way');
INSERT INTO public.galaxy VALUES (2, 2537000, 'Spiral', 'M31', 'Andromeda');
INSERT INTO public.galaxy VALUES (3, 2730000, 'Spiral', 'M33', 'Triangulum');
INSERT INTO public.galaxy VALUES (4, 29350000, 'Spiral', 'M104', 'Sombrero');
INSERT INTO public.galaxy VALUES (5, 53490000, 'Elliptical', 'M87', 'Messier 87');
INSERT INTO public.galaxy VALUES (6, 23160000, 'Spiral', 'M51', 'Whirlpool');
INSERT INTO public.galaxy VALUES (7, 158200, 'Irregular', 'LMC', 'Large Magellanic Cloud');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3, NULL, true, false, 1737.40, 27);
INSERT INTO public.moon VALUES (2, 'Phobos', 4, NULL, false, false, 11.26, 0);
INSERT INTO public.moon VALUES (3, 'Deimos', 4, NULL, false, false, 6.20, 1);
INSERT INTO public.moon VALUES (4, 'Io', 5, NULL, true, true, 1821.60, 1);
INSERT INTO public.moon VALUES (5, 'Europa', 5, NULL, true, true, 1560.80, 3);
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, NULL, true, true, 2634.10, 7);
INSERT INTO public.moon VALUES (7, 'Callisto', 5, NULL, true, false, 2410.30, 16);
INSERT INTO public.moon VALUES (8, 'Amalthea', 5, NULL, false, false, 83.50, 0);
INSERT INTO public.moon VALUES (9, 'Titan', 6, NULL, true, true, 2574.70, 15);
INSERT INTO public.moon VALUES (10, 'Rhea', 6, NULL, true, false, 763.80, 4);
INSERT INTO public.moon VALUES (11, 'Iapetus', 6, NULL, true, false, 734.50, 79);
INSERT INTO public.moon VALUES (12, 'Dione', 6, NULL, true, false, 561.40, 2);
INSERT INTO public.moon VALUES (13, 'Enceladus', 6, NULL, true, true, 252.10, 1);
INSERT INTO public.moon VALUES (14, 'Triton', 7, NULL, true, true, 1353.40, 5);
INSERT INTO public.moon VALUES (15, 'Proteus', 7, NULL, false, false, 210.00, 1);
INSERT INTO public.moon VALUES (16, 'Nereid', 7, NULL, false, false, 170.00, 360);
INSERT INTO public.moon VALUES (17, 'Vega Luna Alpha', 11, NULL, true, false, 500.00, 10);
INSERT INTO public.moon VALUES (18, 'Vega Luna Beta', 11, NULL, false, false, 150.00, 22);
INSERT INTO public.moon VALUES (19, 'Bete Rock', 13, NULL, true, false, 1200.00, 45);
INSERT INTO public.moon VALUES (20, 'Rigel Outpost', 14, NULL, true, true, 2100.00, 100);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', true, false, 1, NULL, 0);
INSERT INTO public.planet VALUES (2, 'Venus', true, false, 1, NULL, 0);
INSERT INTO public.planet VALUES (3, 'Earth', true, true, 1, NULL, 1);
INSERT INTO public.planet VALUES (4, 'Mars', true, false, 1, NULL, 2);
INSERT INTO public.planet VALUES (5, 'Jupiter', true, false, 1, NULL, 95);
INSERT INTO public.planet VALUES (6, 'Saturn', true, false, 1, NULL, 146);
INSERT INTO public.planet VALUES (7, 'Neptune', true, false, 1, NULL, 14);
INSERT INTO public.planet VALUES (8, 'Proxima Centauri b', true, false, 4, NULL, 0);
INSERT INTO public.planet VALUES (9, 'Proxima Centauri c', true, false, 4, NULL, 0);
INSERT INTO public.planet VALUES (10, 'Vega Major', true, false, 7, NULL, 0);
INSERT INTO public.planet VALUES (11, 'Vega Minor', true, false, 7, NULL, 3);
INSERT INTO public.planet VALUES (12, 'Sirius Prime', true, false, 2, NULL, 0);
INSERT INTO public.planet VALUES (13, 'Betelgeuse I', true, false, 5, NULL, 12);
INSERT INTO public.planet VALUES (14, 'Rigel VII', true, false, 6, NULL, 5);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 1, 1.000, 'Sun', 5778, 'G2V       ');
INSERT INTO public.star VALUES (2, 1, 2.020, 'Sirius', 9940, 'A1V       ');
INSERT INTO public.star VALUES (3, 1, 1.100, 'Alpha Centauri A', 5790, 'G2V       ');
INSERT INTO public.star VALUES (4, 1, 0.122, 'Proxima Centauri', 3042, 'M5.5Ve    ');
INSERT INTO public.star VALUES (5, 1, 17.000, 'Betelgeuse', 3500, 'M1-M2     ');
INSERT INTO public.star VALUES (6, 1, 21.000, 'Rigel', 12100, 'B8Iae     ');
INSERT INTO public.star VALUES (7, 1, 2.100, 'Vega', 9602, 'A0V       ');
INSERT INTO public.star VALUES (8, 2, 20.000, 'PA-99-N2', 10000, 'Blue Super');
INSERT INTO public.star VALUES (9, 3, 15.000, 'V1', 8000, 'Cepheid   ');
INSERT INTO public.star VALUES (10, 7, 200.000, 'R136a1', 50000, 'WN5h      ');
INSERT INTO public.star VALUES (11, 7, 25.000, 'S Doradus', 7500, 'A0e       ');


--
-- Name: constellation_constellation_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.constellation_constellation_id_seq', 5, true);


--
-- Name: galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_id_seq', 7, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_id_seq', 14, true);


--
-- Name: star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_id_seq', 11, true);


--
-- Name: constellation constellation_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constellation_name_key UNIQUE (name);


--
-- Name: constellation constellation_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constellation_pkey PRIMARY KEY (constellation_id);


--
-- Name: galaxy galaxy_catalog_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_catalog_id_key UNIQUE (catalog_id);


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
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: planet planet_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_unique UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: star unique_str; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT unique_str UNIQUE (name);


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

