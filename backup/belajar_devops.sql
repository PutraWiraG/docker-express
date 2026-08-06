--
-- PostgreSQL database dump
--

\restrict vjCV0h0erPTWqjeNJTTu2IrA5ZOt1fEXUtI0F77qsgUPdBOKhinXbClPXEFxTsI

-- Dumped from database version 16.14 (Debian 16.14-1.pgdg13+1)
-- Dumped by pg_dump version 16.14 (Debian 16.14-1.pgdg13+1)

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
-- Name: latihan_backup; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.latihan_backup (
    id integer NOT NULL,
    message character varying(100)
);


ALTER TABLE public.latihan_backup OWNER TO root;

--
-- Name: latihan_backup_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.latihan_backup_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.latihan_backup_id_seq OWNER TO root;

--
-- Name: latihan_backup_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.latihan_backup_id_seq OWNED BY public.latihan_backup.id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.users (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    email character varying(150) NOT NULL
);


ALTER TABLE public.users OWNER TO root;

--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO root;

--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: latihan_backup id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.latihan_backup ALTER COLUMN id SET DEFAULT nextval('public.latihan_backup_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Data for Name: latihan_backup; Type: TABLE DATA; Schema: public; Owner: root
--

COPY public.latihan_backup (id, message) FROM stdin;
1	Data sebelum simulasi restore
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: root
--

COPY public.users (id, name, email) FROM stdin;
1	Putra	putra@example.com
\.


--
-- Name: latihan_backup_id_seq; Type: SEQUENCE SET; Schema: public; Owner: root
--

SELECT pg_catalog.setval('public.latihan_backup_id_seq', 1, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: root
--

SELECT pg_catalog.setval('public.users_id_seq', 1, true);


--
-- Name: latihan_backup latihan_backup_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.latihan_backup
    ADD CONSTRAINT latihan_backup_pkey PRIMARY KEY (id);


--
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- PostgreSQL database dump complete
--

\unrestrict vjCV0h0erPTWqjeNJTTu2IrA5ZOt1fEXUtI0F77qsgUPdBOKhinXbClPXEFxTsI

