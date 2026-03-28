--
-- PostgreSQL database dump
--

\restrict TOnjskeVlVgB1SA1FDFribEQsn6UbrpPmaAnNA2cU1mYxoeZE5WVEt9dektP6HB

-- Dumped from database version 18.3
-- Dumped by pg_dump version 18.3

-- Started on 2026-03-28 15:15:37

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- TOC entry 4 (class 2615 OID 2200)
-- Name: public; Type: SCHEMA; Schema: -; Owner: pg_database_owner
--

CREATE SCHEMA public;


ALTER SCHEMA public OWNER TO pg_database_owner;

--
-- TOC entry 5068 (class 0 OID 0)
-- Dependencies: 4
-- Name: SCHEMA public; Type: COMMENT; Schema: -; Owner: pg_database_owner
--

COMMENT ON SCHEMA public IS 'standard public schema';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 220 (class 1259 OID 16533)
-- Name: constellation; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.constellation (
    constellation_id integer NOT NULL,
    name character varying(255) NOT NULL,
    short_desc text NOT NULL,
    iau_abbr character(3) NOT NULL,
    nasa_abbr character(4) NOT NULL,
    is_zodiac boolean
);


ALTER TABLE public.constellation OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16532)
-- Name: constellation_constellation_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.constellation_constellation_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.constellation_constellation_id_seq OWNER TO postgres;

--
-- TOC entry 5069 (class 0 OID 0)
-- Dependencies: 219
-- Name: constellation_constellation_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.constellation_constellation_id_seq OWNED BY public.constellation.constellation_id;


--
-- TOC entry 222 (class 1259 OID 16549)
-- Name: galaxy; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(255) NOT NULL,
    type character varying(255),
    cluster character varying(255),
    constellation_id integer
);


ALTER TABLE public.galaxy OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 16548)
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNER TO postgres;

--
-- TOC entry 5070 (class 0 OID 0)
-- Dependencies: 221
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- TOC entry 228 (class 1259 OID 16612)
-- Name: moon; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(255) NOT NULL,
    diameter_km numeric NOT NULL,
    orbital_period_days numeric NOT NULL,
    planet_id integer
);


ALTER TABLE public.moon OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 16611)
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.moon_moon_id_seq OWNER TO postgres;

--
-- TOC entry 5071 (class 0 OID 0)
-- Dependencies: 227
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- TOC entry 226 (class 1259 OID 16592)
-- Name: planet; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(255) NOT NULL,
    gaseous boolean NOT NULL,
    orbital_period_days integer NOT NULL,
    eccentricity numeric,
    star_id integer
);


ALTER TABLE public.planet OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 16591)
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.planet_planet_id_seq OWNER TO postgres;

--
-- TOC entry 5072 (class 0 OID 0)
-- Dependencies: 225
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- TOC entry 224 (class 1259 OID 16567)
-- Name: star; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(255) NOT NULL,
    full_name character varying(255),
    surface_degrees_kelvin integer NOT NULL,
    distance_lightyears numeric NOT NULL,
    url text,
    constellation_id integer,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 16566)
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.star_star_id_seq OWNER TO postgres;

--
-- TOC entry 5073 (class 0 OID 0)
-- Dependencies: 223
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- TOC entry 4876 (class 2604 OID 16536)
-- Name: constellation constellation_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.constellation ALTER COLUMN constellation_id SET DEFAULT nextval('public.constellation_constellation_id_seq'::regclass);


--
-- TOC entry 4877 (class 2604 OID 16552)
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- TOC entry 4880 (class 2604 OID 16615)
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- TOC entry 4879 (class 2604 OID 16595)
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- TOC entry 4878 (class 2604 OID 16570)
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- TOC entry 5054 (class 0 OID 16533)
-- Dependencies: 220
-- Data for Name: constellation; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.constellation (constellation_id, name, short_desc, iau_abbr, nasa_abbr, is_zodiac) FROM stdin;
1	Aquila	Eagle	Aql	Aqil	f
2	Aries	Ram	Ari	Arie	t
3	Orion	Hunter	Ori	Orio	f
4	Scorpio	Scorpion	Sco	Scor	t
5	Andromeda	Aethiopian Princess	And	Andr	f
6	Sculptor	sculptor, or 'sculptor's studio'	Scl	Scul	f
7	Solar System	Solar System	Sol	Solr	f
8	Virgo	Virgin, Maiden	Vir	Virg	t
9	Corvus	Crow	Crv	Corv	f
10	Draco	Dragon	Dra	Drac	f
\.


--
-- TOC entry 5056 (class 0 OID 16549)
-- Dependencies: 222
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.galaxy (galaxy_id, name, type, cluster, constellation_id) FROM stdin;
1	Milky Way	Spiral	Local Group	7
2	Andromeda	Barred Spiral	Local Group	5
3	Sculptor	Disk		6
4	Spindle	Lenticular		10
5	Sombrero	Irregular		8
6	NGC 4038	Irregular		9
7	NGC 4039	Irregular		9
\.


--
-- TOC entry 5062 (class 0 OID 16612)
-- Dependencies: 228
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.moon (moon_id, name, diameter_km, orbital_period_days, planet_id) FROM stdin;
1	Deimos	12.4	1.2624	5
2	Phobos	22.5	0.3189	5
3	Callisto	4800	16.689	4
4	Europa	3126	3.551	4
5	Ganymede	5276	7.155	4
6	Io	3629	1.769	4
7	Leda	10	238.72	4
8	Metis	40	0.295	4
9	Thebe	100	0.675	4
10	Dione	1120	2.737	9
11	Mimas	398	0.942	9
12	Pan	19.32	0.575	9
13	Phoebe	220	550.48	9
14	Rhea	1528	4.518	9
15	Tethys	1060	1.888	9
16	Titan	5150	15.945	9
17	Ariel	1160	2.52	10
18	Cupid	12	0.618	10
19	Desdemona	54	0.474	10
20	Miranda	472	1.414	10
21	Portia	108	0.513	10
22	Proteus	420	1.12	7
23	Thalassa	90	0.31	7
24	Charon	1207	6.387	8
25	Styx	46320	20.2	8
26	Moon (Luna)	3475	27.322	1
\.


--
-- TOC entry 5060 (class 0 OID 16592)
-- Dependencies: 226
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.planet (planet_id, name, gaseous, orbital_period_days, eccentricity, star_id) FROM stdin;
1	Earth	f	365	0.02	16
2	HD 20367's planet	t	500	0	15
3	HR 6094's Jupiter	t	540	0	13
4	Jupiter	t	4270	0.05	16
5	Mars	f	687	0.09	16
6	Mercury	f	88	0.21	16
7	Neptune	t	60190	0.01	16
8	Pluto	f	90520	0.2488	16
9	Saturn	t	10759	0.06	16
10	Uranus	t	30687	0.05	16
11	Venus	f	225	0.01	16
12	Xi Aql b	t	137	0	14
\.


--
-- TOC entry 5058 (class 0 OID 16567)
-- Dependencies: 224
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.star (star_id, name, full_name, surface_degrees_kelvin, distance_lightyears, url, constellation_id, galaxy_id) FROM stdin;
1	Altair	Alpha Aquilae	7550	16	http://stars.astro.illinois.edu/sow/altair.html	1	1
2	Alshain	Beta Aquilae	5300	45	http://stars.astro.illinois.edu/sow/alshain.html	1	1
3	Tarazed	Gamma Aquilae	4100	460	http://stars.astro.illinois.edu/sow/tarazed.html	1	1
4	Hamal	Alpha Arietis	4950	66	http://stars.astro.illinois.edu/sow/hamal.html	2	1
5	Sheratan	Beta Arietis	8200	60	http://stars.astro.illinois.edu/sow/sheratan.html	2	1
6	Mesarthim	Gamma Arietis	11000	204	http://stars.astro.illinois.edu/sow/mesarthim.html	2	1
7	Betelgeuse	Alpha Orionis	2650	570	http://stars.astro.illinois.edu/sow/betelgeuse.html	3	1
8	Rigel	Beta Orionis	11500	860	http://stars.astro.illinois.edu/sow/rigel.html	3	1
9	Bellatrix	Gamma Orionis	21750	252	http://stars.astro.illinois.edu/sow/bellatrix.html	3	1
10	Antares	Alpha Scorpii	3600	550	http://stars.astro.illinois.edu/sow/antares.html	4	1
11	Graffias	Beta Scorpii	27000	530	http://stars.astro.illinois.edu/sow/graffias.html	4	1
12	Zubenhakrabi	Gamma Scorpii	3600	290	http://stars.astro.illinois.edu/sow/zubenh.html	4	1
13	HR 6094	HD 147513	5880	42	http://stars.astro.illinois.edu/sow/hr6094.html	4	1
14	Xi Aquilae		4780	184	http://stars.astro.illinois.edu/sow/xiaql.html	1	1
15	HD 20367		6120	88	http://stars.astro.illinois.edu/sow/hd20367.html	2	1
16	Sun	Sol	5800	0.0000158052789631737		7	1
\.


--
-- TOC entry 5074 (class 0 OID 0)
-- Dependencies: 219
-- Name: constellation_constellation_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.constellation_constellation_id_seq', 10, true);


--
-- TOC entry 5075 (class 0 OID 0)
-- Dependencies: 221
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 7, true);


--
-- TOC entry 5076 (class 0 OID 0)
-- Dependencies: 227
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 26, true);


--
-- TOC entry 5077 (class 0 OID 0)
-- Dependencies: 225
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- TOC entry 5078 (class 0 OID 0)
-- Dependencies: 223
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.star_star_id_seq', 16, true);


--
-- TOC entry 4882 (class 2606 OID 16547)
-- Name: constellation constellation_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constellation_name_key UNIQUE (name);


--
-- TOC entry 4884 (class 2606 OID 16545)
-- Name: constellation constellation_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constellation_pkey PRIMARY KEY (constellation_id);


--
-- TOC entry 4886 (class 2606 OID 16560)
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- TOC entry 4888 (class 2606 OID 16558)
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- TOC entry 4898 (class 2606 OID 16625)
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- TOC entry 4900 (class 2606 OID 16623)
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- TOC entry 4894 (class 2606 OID 16605)
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- TOC entry 4896 (class 2606 OID 16603)
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- TOC entry 4890 (class 2606 OID 16580)
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- TOC entry 4892 (class 2606 OID 16578)
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- TOC entry 4901 (class 2606 OID 16561)
-- Name: galaxy fk_constellation_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT fk_constellation_id FOREIGN KEY (constellation_id) REFERENCES public.constellation(constellation_id);


--
-- TOC entry 4902 (class 2606 OID 16586)
-- Name: star fk_constellation_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT fk_constellation_id FOREIGN KEY (constellation_id) REFERENCES public.constellation(constellation_id);


--
-- TOC entry 4903 (class 2606 OID 16581)
-- Name: star fk_galaxy_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT fk_galaxy_id FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- TOC entry 4905 (class 2606 OID 16626)
-- Name: moon fk_planet_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT fk_planet_id FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- TOC entry 4904 (class 2606 OID 16606)
-- Name: planet fk_star_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT fk_star_id FOREIGN KEY (star_id) REFERENCES public.star(star_id);


-- Completed on 2026-03-28 15:15:37

--
-- PostgreSQL database dump complete
--

\unrestrict TOnjskeVlVgB1SA1FDFribEQsn6UbrpPmaAnNA2cU1mYxoeZE5WVEt9dektP6HB

