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

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

\connect number_guess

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
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    game_id integer NOT NULL,
    user_id integer,
    guesses integer NOT NULL
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_game_id_seq OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_game_id_seq OWNED BY public.games.game_id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_user_id_seq OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (1, 1, 853);
INSERT INTO public.games VALUES (2, 1, 155);
INSERT INTO public.games VALUES (3, 2, 84);
INSERT INTO public.games VALUES (4, 2, 259);
INSERT INTO public.games VALUES (5, 1, 907);
INSERT INTO public.games VALUES (6, 1, 235);
INSERT INTO public.games VALUES (7, 1, 737);
INSERT INTO public.games VALUES (8, 3, 134);
INSERT INTO public.games VALUES (9, 3, 430);
INSERT INTO public.games VALUES (10, 4, 467);
INSERT INTO public.games VALUES (11, 4, 707);
INSERT INTO public.games VALUES (12, 3, 435);
INSERT INTO public.games VALUES (13, 3, 479);
INSERT INTO public.games VALUES (14, 3, 501);
INSERT INTO public.games VALUES (15, 5, 10);
INSERT INTO public.games VALUES (16, 5, 10);
INSERT INTO public.games VALUES (17, 5, 12);
INSERT INTO public.games VALUES (18, 6, 999);
INSERT INTO public.games VALUES (19, 6, 308);
INSERT INTO public.games VALUES (20, 7, 368);
INSERT INTO public.games VALUES (21, 7, 539);
INSERT INTO public.games VALUES (22, 6, 593);
INSERT INTO public.games VALUES (23, 6, 69);
INSERT INTO public.games VALUES (24, 6, 630);
INSERT INTO public.games VALUES (25, 8, 184);
INSERT INTO public.games VALUES (26, 8, 888);
INSERT INTO public.games VALUES (27, 9, 973);
INSERT INTO public.games VALUES (28, 9, 708);
INSERT INTO public.games VALUES (29, 8, 809);
INSERT INTO public.games VALUES (30, 8, 622);
INSERT INTO public.games VALUES (31, 8, 500);
INSERT INTO public.games VALUES (32, 10, 679);
INSERT INTO public.games VALUES (33, 10, 174);
INSERT INTO public.games VALUES (34, 11, 351);
INSERT INTO public.games VALUES (35, 11, 71);
INSERT INTO public.games VALUES (36, 10, 950);
INSERT INTO public.games VALUES (37, 10, 390);
INSERT INTO public.games VALUES (38, 10, 199);
INSERT INTO public.games VALUES (39, 12, 100);
INSERT INTO public.games VALUES (40, 12, 589);
INSERT INTO public.games VALUES (41, 13, 9);
INSERT INTO public.games VALUES (42, 13, 694);
INSERT INTO public.games VALUES (43, 12, 454);
INSERT INTO public.games VALUES (44, 12, 618);
INSERT INTO public.games VALUES (45, 12, 50);
INSERT INTO public.games VALUES (46, 14, 558);
INSERT INTO public.games VALUES (47, 14, 887);
INSERT INTO public.games VALUES (48, 15, 958);
INSERT INTO public.games VALUES (49, 15, 55);
INSERT INTO public.games VALUES (50, 14, 385);
INSERT INTO public.games VALUES (51, 14, 171);
INSERT INTO public.games VALUES (52, 14, 526);
INSERT INTO public.games VALUES (53, 16, 917);
INSERT INTO public.games VALUES (54, 16, 537);
INSERT INTO public.games VALUES (55, 17, 281);
INSERT INTO public.games VALUES (56, 17, 859);
INSERT INTO public.games VALUES (57, 16, 697);
INSERT INTO public.games VALUES (58, 16, 677);
INSERT INTO public.games VALUES (59, 16, 632);
INSERT INTO public.games VALUES (60, 18, 182);
INSERT INTO public.games VALUES (61, 18, 93);
INSERT INTO public.games VALUES (62, 19, 33);
INSERT INTO public.games VALUES (63, 19, 444);
INSERT INTO public.games VALUES (64, 18, 792);
INSERT INTO public.games VALUES (65, 18, 439);
INSERT INTO public.games VALUES (66, 18, 842);
INSERT INTO public.games VALUES (67, 20, 215);
INSERT INTO public.games VALUES (68, 20, 474);
INSERT INTO public.games VALUES (69, 21, 524);
INSERT INTO public.games VALUES (70, 21, 292);
INSERT INTO public.games VALUES (71, 20, 670);
INSERT INTO public.games VALUES (72, 20, 918);
INSERT INTO public.games VALUES (73, 20, 305);
INSERT INTO public.games VALUES (74, 22, 544);
INSERT INTO public.games VALUES (75, 22, 990);
INSERT INTO public.games VALUES (76, 23, 230);
INSERT INTO public.games VALUES (77, 23, 401);
INSERT INTO public.games VALUES (78, 22, 601);
INSERT INTO public.games VALUES (79, 22, 26);
INSERT INTO public.games VALUES (80, 22, 248);
INSERT INTO public.games VALUES (81, 5, 9);
INSERT INTO public.games VALUES (82, 24, 84);
INSERT INTO public.games VALUES (83, 24, 794);
INSERT INTO public.games VALUES (84, 25, 371);
INSERT INTO public.games VALUES (85, 25, 781);
INSERT INTO public.games VALUES (86, 24, 629);
INSERT INTO public.games VALUES (87, 24, 768);
INSERT INTO public.games VALUES (88, 24, 690);
INSERT INTO public.games VALUES (89, 26, 102);
INSERT INTO public.games VALUES (90, 26, 180);
INSERT INTO public.games VALUES (91, 27, 12);
INSERT INTO public.games VALUES (92, 27, 892);
INSERT INTO public.games VALUES (93, 26, 653);
INSERT INTO public.games VALUES (94, 26, 570);
INSERT INTO public.games VALUES (95, 26, 642);
INSERT INTO public.games VALUES (96, 28, 878);
INSERT INTO public.games VALUES (97, 28, 99);
INSERT INTO public.games VALUES (98, 29, 845);
INSERT INTO public.games VALUES (99, 29, 112);
INSERT INTO public.games VALUES (100, 28, 869);
INSERT INTO public.games VALUES (101, 28, 54);
INSERT INTO public.games VALUES (102, 28, 484);
INSERT INTO public.games VALUES (103, 30, 150);
INSERT INTO public.games VALUES (104, 30, 121);
INSERT INTO public.games VALUES (105, 31, 850);
INSERT INTO public.games VALUES (106, 31, 183);
INSERT INTO public.games VALUES (107, 30, 821);
INSERT INTO public.games VALUES (108, 30, 864);
INSERT INTO public.games VALUES (109, 30, 719);
INSERT INTO public.games VALUES (110, 32, 745);
INSERT INTO public.games VALUES (111, 32, 672);
INSERT INTO public.games VALUES (112, 33, 39);
INSERT INTO public.games VALUES (113, 33, 773);
INSERT INTO public.games VALUES (114, 32, 522);
INSERT INTO public.games VALUES (115, 32, 867);
INSERT INTO public.games VALUES (116, 32, 344);
INSERT INTO public.games VALUES (117, 34, 735);
INSERT INTO public.games VALUES (118, 34, 435);
INSERT INTO public.games VALUES (119, 35, 190);
INSERT INTO public.games VALUES (120, 35, 427);
INSERT INTO public.games VALUES (121, 34, 80);
INSERT INTO public.games VALUES (122, 34, 782);
INSERT INTO public.games VALUES (123, 34, 931);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'user_1773074505661');
INSERT INTO public.users VALUES (2, 'user_1773074505660');
INSERT INTO public.users VALUES (3, 'user_1773074652615');
INSERT INTO public.users VALUES (4, 'user_1773074652614');
INSERT INTO public.users VALUES (5, 'Emilio');
INSERT INTO public.users VALUES (6, 'user_1773075051238');
INSERT INTO public.users VALUES (7, 'user_1773075051237');
INSERT INTO public.users VALUES (8, 'user_1773075068956');
INSERT INTO public.users VALUES (9, 'user_1773075068955');
INSERT INTO public.users VALUES (10, 'user_1773075077563');
INSERT INTO public.users VALUES (11, 'user_1773075077562');
INSERT INTO public.users VALUES (12, 'user_1773075084690');
INSERT INTO public.users VALUES (13, 'user_1773075084689');
INSERT INTO public.users VALUES (14, 'user_1773075216637');
INSERT INTO public.users VALUES (15, 'user_1773075216636');
INSERT INTO public.users VALUES (16, 'user_1773075391837');
INSERT INTO public.users VALUES (17, 'user_1773075391836');
INSERT INTO public.users VALUES (18, 'user_1773075425274');
INSERT INTO public.users VALUES (19, 'user_1773075425273');
INSERT INTO public.users VALUES (20, 'user_1773075451103');
INSERT INTO public.users VALUES (21, 'user_1773075451102');
INSERT INTO public.users VALUES (22, 'user_1773075478301');
INSERT INTO public.users VALUES (23, 'user_1773075478300');
INSERT INTO public.users VALUES (24, 'user_1773075696786');
INSERT INTO public.users VALUES (25, 'user_1773075696785');
INSERT INTO public.users VALUES (26, 'user_1773075773414');
INSERT INTO public.users VALUES (27, 'user_1773075773413');
INSERT INTO public.users VALUES (28, 'user_1773075787456');
INSERT INTO public.users VALUES (29, 'user_1773075787455');
INSERT INTO public.users VALUES (30, 'user_1773075794547');
INSERT INTO public.users VALUES (31, 'user_1773075794546');
INSERT INTO public.users VALUES (32, 'user_1773075895085');
INSERT INTO public.users VALUES (33, 'user_1773075895084');
INSERT INTO public.users VALUES (34, 'user_1773075962493');
INSERT INTO public.users VALUES (35, 'user_1773075962492');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 123, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 35, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: games games_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--
