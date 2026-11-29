--
-- PostgreSQL database dump
--

\restrict DBifxsxvS5G0KgokKjtvIyp1jDn4k0ekzcqxmAq68br0rbZtd7rLZWyH9RNz3zg

-- Dumped from database version 18.6 (Postgres.app)
-- Dumped by pg_dump version 18.6 (Postgres.app)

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
-- Data for Name: classes; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.classes (id, name, description, hit_die) FROM stdin;
1	Barbarian	Fierce warrior of primal might	12
2	Sorcerer	Innate spellcaster	6
3	Druid	Protector of nature	8
4	Fighter	Master of martial combat	10
5	Rogue	Stealthy and dexterous	8
6	Cleric	Divine spellcaster and healer	8
7	Paladin	Holy warrior	10
8	Monk	Master of martial arts	8
9	Ranger	Skilled hunter and tracker	10
10	Wizard	Master of arcane magic	6
11	Bard	Charismatic spellcaster and performer	8
12	Warlock	Pact-bound spellcaster	8
13	Artificer	Master of magical invention	8
\.


--
-- Data for Name: races; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.races (id, name, description, traits) FROM stdin;
1	Dragonborn	Proud and strong	Breath weapon, Draconic ancestry
2	Elf	Graceful and wise	Keen senses, Longevity
3	Dwarf	Stout and resilient	Hardy, Skilled craftsmen
4	Human	Versatile and ambitious	Adaptable, Resourceful
5	Halfling	Small and nimble	Lucky, Brave
6	Gnome	Small and intelligent	Inventive, Curious
7	Half-Orc	Strong and fierce	Relentless, Menacing
8	Tiefling	Infernal heritage	Darkvision, Hellish resistance
9	Half-Elf	Versatile and charismatic	Darkvision, Fey Ancestry
10	Orc	Savage and strong	Aggressive, Enduring
\.


--
-- Name: classes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.classes_id_seq', 13, true);


--
-- Name: races_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.races_id_seq', 10, true);


--
-- PostgreSQL database dump complete
--

\unrestrict DBifxsxvS5G0KgokKjtvIyp1jDn4k0ekzcqxmAq68br0rbZtd7rLZWyH9RNz3zg

