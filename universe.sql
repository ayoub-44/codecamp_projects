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
    name character varying(40) NOT NULL,
    description text,
    age_in_millions_of_years integer NOT NULL,
    distance_from_earth numeric,
    gazrich boolean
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
-- Name: galaxy_types; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy_types (
    galaxy_types_id integer NOT NULL,
    name character varying(40) NOT NULL,
    description text,
    discovery_year integer NOT NULL
);


ALTER TABLE public.galaxy_types OWNER TO freecodecamp;

--
-- Name: galaxy_types_type_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_types_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_types_type_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_types_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_types_type_id_seq OWNED BY public.galaxy_types.galaxy_types_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(40) NOT NULL,
    description text,
    distance_from_earth numeric,
    age_in_millions_of_years integer,
    planet_id integer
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
    name character varying(40) NOT NULL,
    description text,
    has_life boolean NOT NULL,
    is_spherical boolean,
    star_id integer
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
    name character varying(40) NOT NULL,
    description text,
    distance_from_earth numeric,
    age_in_millions_of_years integer NOT NULL,
    galaxy_id integer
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
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: galaxy_types galaxy_types_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_types ALTER COLUMN galaxy_types_id SET DEFAULT nextval('public.galaxy_types_type_id_seq'::regclass);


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
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Our home galaxy', 13600, 0, true);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Nearest major galaxy', 10000, 2500000, true);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Small spiral galaxy', 12000, 3000000, true);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'Bright galaxy with large bulge', 13000, 29000000, false);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'Interacting spiral galaxy', 14000, 23000000, true);
INSERT INTO public.galaxy VALUES (6, 'Large Magellanic Cloud', 'Satellite galaxy of Milky Way', 13000, 163000, true);
INSERT INTO public.galaxy VALUES (7, 'Small Magellanic Cloud', 'Satellite galaxy of Milky Way', 13000, 200000, true);
INSERT INTO public.galaxy VALUES (8, 'Messier 87', 'Giant elliptical galaxy in Virgo cluster', 13500, 53000000, false);
INSERT INTO public.galaxy VALUES (9, 'Messier 81', 'Spiral galaxy in Ursa Major', 12000, 12000000, true);
INSERT INTO public.galaxy VALUES (10, 'Messier 82', 'Starburst galaxy near M81', 12000, 12000000, true);
INSERT INTO public.galaxy VALUES (11, 'Centaurus A', 'Elliptical galaxy with dust lane', 13000, 13000000, false);
INSERT INTO public.galaxy VALUES (12, 'NGC 1300', 'Barred spiral galaxy', 12000, 61000000, true);
INSERT INTO public.galaxy VALUES (13, 'NGC 6744', 'Milky Way-like spiral galaxy', 10000, 30000000, true);
INSERT INTO public.galaxy VALUES (14, 'NGC 253', 'Sculptor galaxy, starburst type', 10000, 11000000, true);
INSERT INTO public.galaxy VALUES (15, 'NGC 300', 'Spiral galaxy in Sculptor group', 10000, 6500000, true);
INSERT INTO public.galaxy VALUES (16, 'NGC 2403', 'Spiral galaxy in M81 group', 10000, 8000000, true);
INSERT INTO public.galaxy VALUES (17, 'NGC 3370', 'Spiral galaxy in Leo', 10000, 98000000, true);
INSERT INTO public.galaxy VALUES (18, 'NGC 4414', 'Flocculent spiral galaxy', 10000, 62000000, true);
INSERT INTO public.galaxy VALUES (19, 'NGC 4622', 'Spiral galaxy with unusual arms', 10000, 200000000, true);
INSERT INTO public.galaxy VALUES (20, 'NGC 4993', 'Elliptical galaxy, site of neutron star merger', 11000, 130000000, false);


--
-- Data for Name: galaxy_types; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy_types VALUES (1, 'Spiral', 'Galaxies with spiral arms and central bulge', 1845);
INSERT INTO public.galaxy_types VALUES (2, 'Elliptical', 'Galaxies with smooth, ellipsoidal shape', 1926);
INSERT INTO public.galaxy_types VALUES (3, 'Irregular', 'Galaxies without distinct regular shape', 1926);
INSERT INTO public.galaxy_types VALUES (4, 'Lenticular', 'Galaxies with disk but no spiral arms', 1959);
INSERT INTO public.galaxy_types VALUES (5, 'Dwarf', 'Small galaxies often orbiting larger ones', 1938);
INSERT INTO public.galaxy_types VALUES (6, 'Ring Galaxy', 'Galaxies with ring-like structure', 1950);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 'Earth’s natural satellite', 384400, 4500, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 'Mars moon, irregular shape', 9377, 4500, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 'Mars moon, small and far', 23460, 4500, 4);
INSERT INTO public.moon VALUES (4, 'Io', 'Volcanic moon of Jupiter', 421700, 4500, 5);
INSERT INTO public.moon VALUES (5, 'Europa', 'Icy moon of Jupiter', 670900, 4500, 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', 'Largest moon in Solar System', 1070400, 4500, 5);
INSERT INTO public.moon VALUES (7, 'Callisto', 'Cratered moon of Jupiter', 1882700, 4500, 5);
INSERT INTO public.moon VALUES (8, 'Titan', 'Saturn’s largest moon', 1222000, 4500, 6);
INSERT INTO public.moon VALUES (9, 'Rhea', 'Saturn moon, icy surface', 527000, 4500, 6);
INSERT INTO public.moon VALUES (10, 'Iapetus', 'Saturn moon, two-tone coloration', 3560000, 4500, 6);
INSERT INTO public.moon VALUES (11, 'Dione', 'Saturn moon, icy terrain', 377400, 4500, 6);
INSERT INTO public.moon VALUES (12, 'Tethys', 'Saturn moon, large crater', 294700, 4500, 6);
INSERT INTO public.moon VALUES (13, 'Enceladus', 'Saturn moon, geysers of water', 238000, 4500, 6);
INSERT INTO public.moon VALUES (14, 'Mimas', 'Saturn moon, giant crater', 186000, 4500, 6);
INSERT INTO public.moon VALUES (15, 'Miranda', 'Uranus moon, strange geology', 129900, 4500, 7);
INSERT INTO public.moon VALUES (16, 'Ariel', 'Uranus moon, icy surface', 191000, 4500, 7);
INSERT INTO public.moon VALUES (17, 'Umbriel', 'Uranus moon, dark terrain', 266000, 4500, 7);
INSERT INTO public.moon VALUES (18, 'Titania', 'Largest Uranus moon', 436000, 4500, 7);
INSERT INTO public.moon VALUES (19, 'Oberon', 'Uranus moon, heavily cratered', 583000, 4500, 7);
INSERT INTO public.moon VALUES (20, 'Triton', 'Neptune’s largest moon', 354800, 4500, 8);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 'Closest planet to the Sun', false, true, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 'Hot planet with thick atmosphere', false, true, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 'Our home planet', true, true, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 'The red planet', false, true, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'Gas giant with Great Red Spot', false, true, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 'Gas giant with rings', false, true, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 'Ice giant with tilted axis', false, true, 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 'Farthest planet in Solar System', false, true, 1);
INSERT INTO public.planet VALUES (9, 'Pluto', 'Dwarf planet in Kuiper Belt', false, true, 1);
INSERT INTO public.planet VALUES (10, 'Kepler-22b', 'Exoplanet in habitable zone', false, true, 2);
INSERT INTO public.planet VALUES (11, 'Proxima b', 'Exoplanet near Proxima Centauri', false, true, 2);
INSERT INTO public.planet VALUES (12, 'Gliese 581g', 'Candidate exoplanet', false, true, 2);
INSERT INTO public.planet VALUES (13, 'HD 209458b', 'Hot Jupiter exoplanet', false, true, 2);
INSERT INTO public.planet VALUES (14, 'TRAPPIST-1d', 'Exoplanet in TRAPPIST system', false, true, 2);
INSERT INTO public.planet VALUES (15, 'TRAPPIST-1e', 'Potentially habitable exoplanet', false, true, 2);
INSERT INTO public.planet VALUES (16, 'TRAPPIST-1f', 'Cold exoplanet', false, true, 2);
INSERT INTO public.planet VALUES (17, 'TRAPPIST-1g', 'Large exoplanet', false, true, 2);
INSERT INTO public.planet VALUES (18, '55 Cancri e', 'Super-Earth exoplanet', false, true, 2);
INSERT INTO public.planet VALUES (19, 'LHS 1140b', 'Rocky exoplanet', false, true, 2);
INSERT INTO public.planet VALUES (20, 'TOI-700d', 'Habitable zone exoplanet', false, true, 2);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'Main sequence G-type star', 0, 4600, 1);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 'Closest star to Earth', 4, 4700, 1);
INSERT INTO public.star VALUES (3, 'Sirius', 'Brightest star in night sky', 9, 250, 1);
INSERT INTO public.star VALUES (4, 'Betelgeuse', 'Red supergiant in Orion', 642, 8, 1);
INSERT INTO public.star VALUES (5, 'Rigel', 'Blue supergiant in Orion', 860, 8, 1);
INSERT INTO public.star VALUES (6, 'Vega', 'Bright star in Lyra', 25, 455, 1);
INSERT INTO public.star VALUES (7, 'Altair', 'Bright star in Aquila', 17, 1200, 1);
INSERT INTO public.star VALUES (8, 'Deneb', 'Supergiant in Cygnus', 2600, 10, 1);
INSERT INTO public.star VALUES (9, 'Polaris', 'North Star', 433, 70, 1);
INSERT INTO public.star VALUES (10, 'Antares', 'Red supergiant in Scorpius', 550, 12, 1);
INSERT INTO public.star VALUES (11, 'Arcturus', 'Orange giant in Bootes', 37, 7100, 1);
INSERT INTO public.star VALUES (12, 'Capella', 'Bright star in Auriga', 43, 600, 1);
INSERT INTO public.star VALUES (13, 'Spica', 'Binary star in Virgo', 250, 200, 8);
INSERT INTO public.star VALUES (14, 'Fomalhaut', 'Bright star in Piscis Austrinus', 25, 440, 1);
INSERT INTO public.star VALUES (15, 'Aldebaran', 'Orange giant in Taurus', 65, 6500, 1);
INSERT INTO public.star VALUES (16, 'Barnard’s Star', 'Nearby red dwarf', 6, 10000, 1);
INSERT INTO public.star VALUES (17, 'Wolf 359', 'Red dwarf star', 8, 10000, 1);
INSERT INTO public.star VALUES (18, 'Luyten’s Star', 'Red dwarf in Canis Minor', 12, 8000, 1);
INSERT INTO public.star VALUES (19, 'Epsilon Eridani', 'Nearby K-type star', 11, 800, 1);
INSERT INTO public.star VALUES (20, 'Tau Ceti', 'Nearby G-type star', 12, 5800, 1);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 1, false);


--
-- Name: galaxy_types_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_types_type_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 1, false);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 1, false);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 1, false);


--
-- Name: galaxy galaxy_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_unique UNIQUE (name);


--
-- Name: galaxy galaxy_pk; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pk PRIMARY KEY (galaxy_id);


--
-- Name: galaxy_types galaxy_types_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_types
    ADD CONSTRAINT galaxy_types_name_key UNIQUE (name);


--
-- Name: galaxy_types galaxy_types_pk; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_types
    ADD CONSTRAINT galaxy_types_pk PRIMARY KEY (galaxy_types_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pk; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pk PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_unique UNIQUE (name);


--
-- Name: planet planet_pk; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pk PRIMARY KEY (planet_id);


--
-- Name: star star_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_unique UNIQUE (name);


--
-- Name: star star_pk; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pk PRIMARY KEY (star_id);


--
-- Name: star fk_galaxy; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT fk_galaxy FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: planet fk_star; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT fk_star FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: moon pk_planet; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT pk_planet FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- PostgreSQL database dump complete
--

