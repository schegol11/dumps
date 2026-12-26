--
-- PostgreSQL database dump
--

\restrict bEAmpCtE6Sfgo2CQLlP0AxFEjIHbKBlUbBAEyFN8yDp6Xk1hZOi447S3xQTQPjA

-- Dumped from database version 16.16 (Ubuntu 16.16-0ubuntu0.24.04.1)
-- Dumped by pg_dump version 16.16 (Ubuntu 16.16-0ubuntu0.24.04.1)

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
-- Name: book_table; Type: TABLE; Schema: public; Owner: myuser123
--

CREATE TABLE public.book_table (
    id integer NOT NULL,
    name character varying(100),
    phone_number character varying(30),
    persons character varying(50),
    book_date date,
    book_time character varying(20)
);


ALTER TABLE public.book_table OWNER TO myuser123;

--
-- Name: book_table_id_seq; Type: SEQUENCE; Schema: public; Owner: myuser123
--

CREATE SEQUENCE public.book_table_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.book_table_id_seq OWNER TO myuser123;

--
-- Name: book_table_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: myuser123
--

ALTER SEQUENCE public.book_table_id_seq OWNED BY public.book_table.id;


--
-- Name: contact_message; Type: TABLE; Schema: public; Owner: myuser123
--

CREATE TABLE public.contact_message (
    id integer NOT NULL,
    name character varying(100),
    email character varying(150),
    phone_number character varying(30),
    subject character varying(150),
    message text
);


ALTER TABLE public.contact_message OWNER TO myuser123;

--
-- Name: contact_message_id_seq; Type: SEQUENCE; Schema: public; Owner: myuser123
--

CREATE SEQUENCE public.contact_message_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.contact_message_id_seq OWNER TO myuser123;

--
-- Name: contact_message_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: myuser123
--

ALTER SEQUENCE public.contact_message_id_seq OWNED BY public.contact_message.id;


--
-- Name: subscribers; Type: TABLE; Schema: public; Owner: myuser123
--

CREATE TABLE public.subscribers (
    id integer NOT NULL,
    email character varying(150) NOT NULL
);


ALTER TABLE public.subscribers OWNER TO myuser123;

--
-- Name: subscribers_id_seq; Type: SEQUENCE; Schema: public; Owner: myuser123
--

CREATE SEQUENCE public.subscribers_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.subscribers_id_seq OWNER TO myuser123;

--
-- Name: subscribers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: myuser123
--

ALTER SEQUENCE public.subscribers_id_seq OWNED BY public.subscribers.id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: myuser123
--

CREATE TABLE public.users (
    id integer NOT NULL,
    login character varying(100) NOT NULL,
    password_hash character varying(255) NOT NULL
);


ALTER TABLE public.users OWNER TO myuser123;

--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: myuser123
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO myuser123;

--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: myuser123
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: book_table id; Type: DEFAULT; Schema: public; Owner: myuser123
--

ALTER TABLE ONLY public.book_table ALTER COLUMN id SET DEFAULT nextval('public.book_table_id_seq'::regclass);


--
-- Name: contact_message id; Type: DEFAULT; Schema: public; Owner: myuser123
--

ALTER TABLE ONLY public.contact_message ALTER COLUMN id SET DEFAULT nextval('public.contact_message_id_seq'::regclass);


--
-- Name: subscribers id; Type: DEFAULT; Schema: public; Owner: myuser123
--

ALTER TABLE ONLY public.subscribers ALTER COLUMN id SET DEFAULT nextval('public.subscribers_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: myuser123
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Data for Name: book_table; Type: TABLE DATA; Schema: public; Owner: myuser123
--

COPY public.book_table (id, name, phone_number, persons, book_date, book_time) FROM stdin;
1	Мистер твистер	666	4 Person	2024-07-21	19:00 PM
\.


--
-- Data for Name: contact_message; Type: TABLE DATA; Schema: public; Owner: myuser123
--

COPY public.contact_message (id, name, email, phone_number, subject, message) FROM stdin;
1	Мистер твистер	test@mail.com	666	Обед	Не хватает еды щяс умру
\.


--
-- Data for Name: subscribers; Type: TABLE DATA; Schema: public; Owner: myuser123
--

COPY public.subscribers (id, email) FROM stdin;
1	test@mail.com
2	test2@mail.rrr
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: myuser123
--

COPY public.users (id, login, password_hash) FROM stdin;
1	Twister	$2b$10$5.zO1E2i8pCS8SgL8XUWDu8roxu0abcvGHUcAfTPgjjbElY/hZHee
2	123	$2b$10$sXI0dVDF.So6DKQ9aqUoIeKum8TfEqkr31eA/E.SavClyC.qs72L2
\.


--
-- Name: book_table_id_seq; Type: SEQUENCE SET; Schema: public; Owner: myuser123
--

SELECT pg_catalog.setval('public.book_table_id_seq', 1, true);


--
-- Name: contact_message_id_seq; Type: SEQUENCE SET; Schema: public; Owner: myuser123
--

SELECT pg_catalog.setval('public.contact_message_id_seq', 1, true);


--
-- Name: subscribers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: myuser123
--

SELECT pg_catalog.setval('public.subscribers_id_seq', 2, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: myuser123
--

SELECT pg_catalog.setval('public.users_id_seq', 2, true);


--
-- Name: book_table book_table_pkey; Type: CONSTRAINT; Schema: public; Owner: myuser123
--

ALTER TABLE ONLY public.book_table
    ADD CONSTRAINT book_table_pkey PRIMARY KEY (id);


--
-- Name: contact_message contact_message_pkey; Type: CONSTRAINT; Schema: public; Owner: myuser123
--

ALTER TABLE ONLY public.contact_message
    ADD CONSTRAINT contact_message_pkey PRIMARY KEY (id);


--
-- Name: subscribers subscribers_pkey; Type: CONSTRAINT; Schema: public; Owner: myuser123
--

ALTER TABLE ONLY public.subscribers
    ADD CONSTRAINT subscribers_pkey PRIMARY KEY (id);


--
-- Name: users users_login_key; Type: CONSTRAINT; Schema: public; Owner: myuser123
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_login_key UNIQUE (login);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: myuser123
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- PostgreSQL database dump complete
--

\unrestrict bEAmpCtE6Sfgo2CQLlP0AxFEjIHbKBlUbBAEyFN8yDp6Xk1hZOi447S3xQTQPjA

