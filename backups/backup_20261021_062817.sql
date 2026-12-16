--
-- PostgreSQL database dump
--


-- Dumped from database version 17.10
-- Dumped by pg_dump version 17.11 (Debian 17.11-0+deb13u1)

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
-- Name: public; Type: SCHEMA; Schema: -; Owner: amcadmmap
--

-- *not* creating schema, since initdb creates it


ALTER SCHEMA public OWNER TO amcadmmap;

--
-- Name: SCHEMA public; Type: COMMENT; Schema: -; Owner: amcadmmap
--

COMMENT ON SCHEMA public IS '';


--
-- Name: userrole; Type: TYPE; Schema: public; Owner: amcadmmap
--

CREATE TYPE public.userrole AS ENUM (
    'admin',
    'user'
);


ALTER TYPE public.userrole OWNER TO amcadmmap;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: departments; Type: TABLE; Schema: public; Owner: amcadmmap
--

CREATE TABLE public.departments (
    id integer NOT NULL,
    name character varying(200) NOT NULL
);


ALTER TABLE public.departments OWNER TO amcadmmap;

--
-- Name: departments_id_seq; Type: SEQUENCE; Schema: public; Owner: amcadmmap
--

CREATE SEQUENCE public.departments_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.departments_id_seq OWNER TO amcadmmap;

--
-- Name: departments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: amcadmmap
--

ALTER SEQUENCE public.departments_id_seq OWNED BY public.departments.id;


--
-- Name: desks; Type: TABLE; Schema: public; Owner: amcadmmap
--

CREATE TABLE public.desks (
    id integer NOT NULL,
    label character varying(50),
    x double precision NOT NULL,
    y double precision NOT NULL,
    width double precision NOT NULL,
    height double precision NOT NULL,
    rotation double precision NOT NULL
);


ALTER TABLE public.desks OWNER TO amcadmmap;

--
-- Name: desks_id_seq; Type: SEQUENCE; Schema: public; Owner: amcadmmap
--

CREATE SEQUENCE public.desks_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.desks_id_seq OWNER TO amcadmmap;

--
-- Name: desks_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: amcadmmap
--

ALTER SEQUENCE public.desks_id_seq OWNED BY public.desks.id;


--
-- Name: feedback_reports; Type: TABLE; Schema: public; Owner: amcadmmap
--

CREATE TABLE public.feedback_reports (
    id integer NOT NULL,
    message text NOT NULL,
    contact character varying(200),
    created_at timestamp with time zone NOT NULL,
    is_read boolean NOT NULL
);


ALTER TABLE public.feedback_reports OWNER TO amcadmmap;

--
-- Name: feedback_reports_id_seq; Type: SEQUENCE; Schema: public; Owner: amcadmmap
--

CREATE SEQUENCE public.feedback_reports_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.feedback_reports_id_seq OWNER TO amcadmmap;

--
-- Name: feedback_reports_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: amcadmmap
--

ALTER SEQUENCE public.feedback_reports_id_seq OWNED BY public.feedback_reports.id;


--
-- Name: labels; Type: TABLE; Schema: public; Owner: amcadmmap
--

CREATE TABLE public.labels (
    id integer NOT NULL,
    text character varying(500) NOT NULL,
    x double precision NOT NULL,
    y double precision NOT NULL,
    width double precision NOT NULL,
    height double precision NOT NULL,
    rotation double precision NOT NULL
);


ALTER TABLE public.labels OWNER TO amcadmmap;

--
-- Name: labels_id_seq; Type: SEQUENCE; Schema: public; Owner: amcadmmap
--

CREATE SEQUENCE public.labels_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.labels_id_seq OWNER TO amcadmmap;

--
-- Name: labels_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: amcadmmap
--

ALTER SEQUENCE public.labels_id_seq OWNED BY public.labels.id;


--
-- Name: persons; Type: TABLE; Schema: public; Owner: amcadmmap
--

CREATE TABLE public.persons (
    id integer NOT NULL,
    desk_id integer NOT NULL,
    full_name character varying(150) NOT NULL,
    short_name character varying(50),
    email character varying(150),
    phone character varying(30),
    position_id integer,
    department_id integer
);


ALTER TABLE public.persons OWNER TO amcadmmap;

--
-- Name: persons_id_seq; Type: SEQUENCE; Schema: public; Owner: amcadmmap
--

CREATE SEQUENCE public.persons_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.persons_id_seq OWNER TO amcadmmap;

--
-- Name: persons_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: amcadmmap
--

ALTER SEQUENCE public.persons_id_seq OWNED BY public.persons.id;


--
-- Name: positions; Type: TABLE; Schema: public; Owner: amcadmmap
--

CREATE TABLE public.positions (
    id integer NOT NULL,
    name character varying(100) NOT NULL
);


ALTER TABLE public.positions OWNER TO amcadmmap;

--
-- Name: positions_id_seq; Type: SEQUENCE; Schema: public; Owner: amcadmmap
--

CREATE SEQUENCE public.positions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.positions_id_seq OWNER TO amcadmmap;

--
-- Name: positions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: amcadmmap
--

ALTER SEQUENCE public.positions_id_seq OWNED BY public.positions.id;


--
-- Name: printers; Type: TABLE; Schema: public; Owner: amcadmmap
--

CREATE TABLE public.printers (
    id integer NOT NULL,
    name character varying(150) NOT NULL,
    location character varying(300),
    ip_address character varying(50),
    x double precision NOT NULL,
    y double precision NOT NULL,
    width double precision NOT NULL,
    height double precision NOT NULL,
    rotation double precision NOT NULL
);


ALTER TABLE public.printers OWNER TO amcadmmap;

--
-- Name: printers_id_seq; Type: SEQUENCE; Schema: public; Owner: amcadmmap
--

CREATE SEQUENCE public.printers_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.printers_id_seq OWNER TO amcadmmap;

--
-- Name: printers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: amcadmmap
--

ALTER SEQUENCE public.printers_id_seq OWNED BY public.printers.id;


--
-- Name: refresh_token; Type: TABLE; Schema: public; Owner: amcadmmap
--

CREATE TABLE public.refresh_token (
    id integer NOT NULL,
    token text NOT NULL,
    user_id integer NOT NULL,
    expires_at timestamp with time zone NOT NULL,
    created_at timestamp with time zone
);


ALTER TABLE public.refresh_token OWNER TO amcadmmap;

--
-- Name: refresh_token_id_seq; Type: SEQUENCE; Schema: public; Owner: amcadmmap
--

CREATE SEQUENCE public.refresh_token_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.refresh_token_id_seq OWNER TO amcadmmap;

--
-- Name: refresh_token_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: amcadmmap
--

ALTER SEQUENCE public.refresh_token_id_seq OWNED BY public.refresh_token.id;


--
-- Name: settings; Type: TABLE; Schema: public; Owner: amcadmmap
--

CREATE TABLE public.settings (
    id integer NOT NULL,
    key character varying(100) NOT NULL,
    value text
);


ALTER TABLE public.settings OWNER TO amcadmmap;

--
-- Name: settings_id_seq; Type: SEQUENCE; Schema: public; Owner: amcadmmap
--

CREATE SEQUENCE public.settings_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.settings_id_seq OWNER TO amcadmmap;

--
-- Name: settings_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: amcadmmap
--

ALTER SEQUENCE public.settings_id_seq OWNED BY public.settings.id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: amcadmmap
--

CREATE TABLE public.users (
    id integer NOT NULL,
    username character varying(20) NOT NULL,
    password_hash character varying(255) NOT NULL,
    role public.userrole NOT NULL
);


ALTER TABLE public.users OWNER TO amcadmmap;

--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: amcadmmap
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO amcadmmap;

--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: amcadmmap
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: departments id; Type: DEFAULT; Schema: public; Owner: amcadmmap
--

ALTER TABLE ONLY public.departments ALTER COLUMN id SET DEFAULT nextval('public.departments_id_seq'::regclass);


--
-- Name: desks id; Type: DEFAULT; Schema: public; Owner: amcadmmap
--

ALTER TABLE ONLY public.desks ALTER COLUMN id SET DEFAULT nextval('public.desks_id_seq'::regclass);


--
-- Name: feedback_reports id; Type: DEFAULT; Schema: public; Owner: amcadmmap
--

ALTER TABLE ONLY public.feedback_reports ALTER COLUMN id SET DEFAULT nextval('public.feedback_reports_id_seq'::regclass);


--
-- Name: labels id; Type: DEFAULT; Schema: public; Owner: amcadmmap
--

ALTER TABLE ONLY public.labels ALTER COLUMN id SET DEFAULT nextval('public.labels_id_seq'::regclass);


--
-- Name: persons id; Type: DEFAULT; Schema: public; Owner: amcadmmap
--

ALTER TABLE ONLY public.persons ALTER COLUMN id SET DEFAULT nextval('public.persons_id_seq'::regclass);


--
-- Name: positions id; Type: DEFAULT; Schema: public; Owner: amcadmmap
--

ALTER TABLE ONLY public.positions ALTER COLUMN id SET DEFAULT nextval('public.positions_id_seq'::regclass);


--
-- Name: printers id; Type: DEFAULT; Schema: public; Owner: amcadmmap
--

ALTER TABLE ONLY public.printers ALTER COLUMN id SET DEFAULT nextval('public.printers_id_seq'::regclass);


--
-- Name: refresh_token id; Type: DEFAULT; Schema: public; Owner: amcadmmap
--

ALTER TABLE ONLY public.refresh_token ALTER COLUMN id SET DEFAULT nextval('public.refresh_token_id_seq'::regclass);


--
-- Name: settings id; Type: DEFAULT; Schema: public; Owner: amcadmmap
--

ALTER TABLE ONLY public.settings ALTER COLUMN id SET DEFAULT nextval('public.settings_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: amcadmmap
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Data for Name: departments; Type: TABLE DATA; Schema: public; Owner: amcadmmap
--

COPY public.departments (id, name) FROM stdin;
1	Отдел развития инфраструктуры
2	Отдел имущественного обеспечения Центра по организации закупочной деятельности
3	Группа координации и контроля Центра сбора, анализа и обработки данных
4	Группа снабжения и транспортного обеспечения Отдела противодействия БАС Центра внедрения и эксплуатации
5	Конструкторско - технологический отдел
6	Отдел входного контроля Центра СМК и сертификации
7	Центр по организации закупочной деятельности
8	Центр по связям с общественностью и маркетингу
9	Отдел применения и апробаций БАС Центра внедрения и эксплуатации
10	Группа аналитики и визуализации данных Отдела маркетинга Центра по связям с общественностью и маркетингу
12	Экспертная группа
13	Группа хранения общехозяйственных ценностей Отдела хранения и учета комплектующих изделий Центра складского хранения и учета
14	Отдел защиты государственной тайны
15	Центр контроля деятельности ДХО
16	Отдел противодействия БАС Центра внедрения и эксплуатации
17	Руководство
18	Центр взаимодействия с ДХО
19	Дирекция
20	Центр системного инжиниринга Службы научно - технических разработок и инноваций
21	Отдел по работе с ДХО Центра взаимодействия с ДХО
22	Группа по технической эксплуатации Центр главного инженера
23	Административно - хозяйственная группа Центра по снабжению
24	Группа летных испытаний и организации мишенной обстановки Отдела противодействия БАС Центра внедрения и эксплуатации
25	Отдел экспертизы и методического сопровождения Центра по организации закупочной деятельности
26	Группа подбора и адаптации Отдела сопровождения трудовых отношений и отчетности Центра управления персоналом
27	Группа продвижения и взаимодействия Отдела маркетинга Центра по связям с общественностью и маркетингу
28	Отдел информационных технологий
29	Центр бюджетного планирования
30	Отдел правового обеспечения Центр правового и корпоративного обеспечения
31	Группа бронирования и воинского учета Центра управления персоналом
32	Центр по снабжению
33	Отдел документооборота Аппарата генерального директора
34	Группа по договорной работе Центра по снабжению
35	Центр правового и корпоративного обеспечения
36	Бухгалтерия Центра бюджетного планирования
37	Отдел учета расчетов с персоналом Бухгалтерии Центра бюджетного планирования
38	Планово – экономический отдел Центра бюджетного планирования
39	Центр по инфраструктурному обеспечению
40	Отдел экономической безопасности Центра обеспечения безопасности
41	Аппарат генерального директора
42	Центр внедрения и эксплуатации
43	Отдел по работе с государственным заказчиком Центра по работе с заказчиками
44	Группа учета затрат, оборотных активов и капиталовложений Бухгалтерии Центра бюджетного планирования
45	Отдел хранения и учета готовой продукции Центра складского хранения и учета
46	Центр складского хранения и учета
47	Центр обеспечения безопасности
48	Отдел сопровождения трудовых отношений и отчетности Центра управления персоналом
49	Центр по сопровождению научно - исследовательских и опытно - конструкторских работ Службы научно - технических разработок и инноваций
50	Отдел мотивации и развития Центра управления персоналом
51	Отдел испытаний БАС Центра внедрения и эксплуатации
52	Центр главного инженера
53	Отдел по экспорту и международному сотрудничеству
54	Центр СМК и сертификации
55	Транспортная группа Центра главного инженера
56	Группа казначейских и валютных банковских операций Отдела учета расчетов с персоналом Бухгалтерии Центра бюджетного планирования
58	Центр организации воздушного движения
59	Проектный офис по роботизации и автоматизации
60	Контрактный отдел
61	Отдел кадров
\.


--
-- Data for Name: desks; Type: TABLE DATA; Schema: public; Owner: amcadmmap
--

COPY public.desks (id, label, x, y, width, height, rotation) FROM stdin;
47		536	1434	90	50	0
49		1062	2088	90	50	-90
51		774	2624	90	50	90
54		722	2414	90	50	0
46		534	1204	90	50	0
33		2720	1103	90	50	-90
31		2482	1105	90	50	90
30		2533	1105	90	50	-90
32		2649	1082	90	50	0
59	\N	3090	498	90	50	0
81	\N	532	1099	90	50	0
82	\N	708	987	90	50	0
63	\N	993	1541	90	50	0
48		1012	1470	90	50	-90
83	\N	2263	224	90	50	-90
39		1790	504	90	50	90
37		1808	229	90	50	0
38		1959	223	90	50	-90
64	\N	1961	404	90	50	270
36		2993	497	90	50	90
65	\N	716	1333	90	50	0
66	\N	1062	1272	90	50	-90
52		787	1853	90	50	0
86	\N	1636	273	90	50	0
76	\N	723	2466	90	50	0
78	\N	823	2825	90	50	90
77	\N	823	2736	90	50	90
89	\N	3078	2940	90	50	0
40		2702	216	90	50	90
94	\N	3721	2063	90	50	89.26465981071676
88	\N	616	881	90	50	0
114	\N	616	820	90	50	0
43		515	633	90	50	90
60	\N	997	1938	90	50	0
92	\N	3630	2075	90	50	0
93	\N	3630	2149	90	50	0
71	\N	591	1651	90	50	0
95	\N	2791	503	90	50	0
96	\N	2696	504	90	50	0
55		716	2246	90	50	0
166	\N	2404	314	79	47	90
140	\N	4138	559	90	50	-450
97	\N	2993	406	90	50	90
80	\N	808	2194	90	50	0
102	\N	801	2055	90	50	0
68	\N	698	1956	90	50	0
69	\N	621	1879	90	50	90
109	\N	3664	435	90	50	0
100	\N	497	881	90	50	0
35		2630	994	90	50	-90
50		1068	1918	90	50	-90
134	\N	4137	662	90	50	90
103	\N	813	2414	90	50	0
53		814	2465	90	50	0
122	\N	1083	2880	90	50	90
85	\N	2111	500	90	50	90
126	\N	1136	2788	90	50	-90
105	\N	3074	2821	90	50	-90
73	\N	787	1905	90	50	0
115	\N	496	757	90	50	0
70	\N	519	1677	90	50	90
133	\N	1333	2746	90	50	-90
121	\N	1083	2787	90	50	90
120	\N	1084	2694	90	50	90
113	\N	4139	811	90	50	90
75	\N	716	2194	90	50	0
41		2702	307	90	50	90
79	\N	900	2953	90	50	0
117	\N	901	2856	90	50	0
116	\N	922	2787	90	50	90
34		2719	994	90	50	-90
124	\N	1155	2953	90	50	0
104	\N	906	2669	90	50	0
74	\N	695	1906	90	50	0
72	\N	809	2246	90	50	0
98	\N	756	878	90	50	0
123	\N	1062	2953	90	50	0
129	\N	1281	2837	90	50	90
128	\N	1280	2930	90	50	90
125	\N	1135	2880	90	50	270
127	\N	1138	2695	90	50	-90
130	\N	1282	2745	90	50	90
131	\N	1352	2910	90	50	0
132	\N	1334	2837	90	50	-90
67	\N	3181	220	90	50	0
61	\N	4066	2821	90	50	0
84	\N	4066	788	90	50	0
137	\N	3975	839	90	50	0
58	\N	1740	905	90	50	-90
135	\N	4027	661	90	50	-90
99	\N	775	807	90	50	89.25025701506779
136	\N	4066	839	90	50	0
138	\N	3974	787	90	50	0
205	\N	3843	2834	90	50	-90
204	\N	3843	2690	90	50	-90
210	\N	3368	2719	90	50	90
206	\N	3770	2867	90	50	0
108	\N	3665	486	90	50	0
202	\N	3118	2444	90	50	0
141	\N	4138	466	90	50	-90
142	\N	4138	362	90	50	-90
144	\N	4110	195	90	50	0
169	\N	3162	291	90	50	-90
173	\N	3074	2730	90	50	-90
175	\N	2963	2629	90	50	0
209	\N	3657	2763	90	50	0
207	\N	3771	2763	90	50	0
208	\N	3772	2658	90	50	0
181	\N	4005	1886	90	50	0
212	\N	4068	2610	90	50	0
194	\N	4091	1740	90	50	0
213	\N	3984	2764	90	50	-90
197	\N	3904	1465	90	50	0
199	\N	4086	1465	90	50	0
195	\N	3995	1516	90	50	0
189	\N	4091	1689	90	50	0
171	\N	1479	299	90	50	0
167	\N	2773	289	90	50	0
180	\N	3914	1885	90	50	0
179	\N	4167	1906	90	50	-90
184	\N	4147	1835	90	50	0
185	\N	4056	1835	90	50	0
186	\N	3965	1834	90	50	0
153	\N	2190	488	90	50	0
203	\N	591	1703	90	50	0
182	\N	4096	1886	90	50	0
151	\N	684	1651	90	50	0
183	\N	3909	1739	90	50	0
154	\N	2088	230	90	50	90
158	\N	2406	394	76	46	90
160	\N	2405	216	80	46	90
155	\N	2089	321	90	50	90
187	\N	4000	1740	90	50	0
156	\N	2260	372	90	50	-90
211	\N	3974	2610	90	50	0
157	\N	2398	502	90	50	90
145	\N	4086	558	90	50	90
214	\N	4098	2750	90	50	270
215	\N	1340	2671	90	50	0
161	\N	2499	238	90	50	0
146	\N	4086	465	90	50	90
192	\N	4162	1715	90	50	-90
147	\N	4086	361	90	50	90
188	\N	4000	1689	90	50	0
190	\N	3909	1688	90	50	0
143	\N	4138	270	90	50	-450
164	\N	2499	501	90	50	90
193	\N	3952	1605	90	50	0
216	\N	1249	2672	90	50	0
148	\N	4086	269	90	50	90
150	\N	3955	668	90	50	-90
170	\N	734	1544	90	50	0
172	\N	711	2055	90	50	0
174	\N	3055	2629	90	50	0
177	\N	2836	2939	90	50	0
176	\N	2957	2939	90	50	0
198	\N	3995	1465	90	50	0
163	\N	2991	231	90	50	-90
165	\N	2539	383	90	50	90
191	\N	3904	1516	90	50	0
196	\N	4086	1516	90	50	0
200	\N	4157	1492	90	50	-90
168	\N	2870	214	90	50	270
162	\N	2570	218	90	50	-90
\.


--
-- Data for Name: feedback_reports; Type: TABLE DATA; Schema: public; Owner: amcadmmap
--

COPY public.feedback_reports (id, message, contact, created_at, is_read) FROM stdin;
\.


--
-- Data for Name: labels; Type: TABLE DATA; Schema: public; Owner: amcadmmap
--

COPY public.labels (id, text, x, y, width, height, rotation) FROM stdin;
13	Кроссовая 2	2428	2419	120	40	0
15	Кроссовая 3	3649	1905	120	40	0
14	Склад  АХО	2316	2087	120	40	0
4	Кухня	852	391	120	40	0
11	Склад ИТ	2266	876	119	40	0
5	Серверная 1	2839	802	123	50	0
10	Склад АХО	976	1812	112	53	0
2	Планово-экономический отдел	2725	407	200	54	0
7	Юристы	695	1781	119	41	0
12	Бухгалтерия	3094	399	120	40	0
9	Административно-хозяйственный отдел	975	1993	194	60	0
17	Место вне пространства и времени	2495	779	119	80	0
1	IT отдел	2496	1002	120	40	0
8	Закупщики	754	2337	120	40	0
3	Переговорная	1006	914	138	41	0
18	Бухгалтерия	857	2623	120	40	0
19	Центр по снабжению	1198	2805	113	46	-0.4951677275226132
16	Центральный узел пополнения запасов пресных водных ресурсов	2660	2440	196	128	0
21	Склад ИТ 2	2429	2273	120	40	0
\.


--
-- Data for Name: persons; Type: TABLE DATA; Schema: public; Owner: amcadmmap
--

COPY public.persons (id, desk_id, full_name, short_name, email, phone, position_id, department_id) FROM stdin;
106	40	Старостина Оксана Петровна	О.П. Старостина	StarostinaOP@cluster.mos.ru	1302	21	38
108	41	Ковалев Алексей Михайлович	А.М. Ковалев	KovalevAM7@cluster.mos.ru	1303	5	38
114	46	Лиховид Евгения Владимировна	Е.В. Лиховид	LikhovidEV@cluster.mos.ru	1004	54	17
117	48	Кузина Татьяна Дмитриевна	Т.Д. Кузина	LikhovidEV@cluster.mos.ru	1319	12	29
119	49	Гинкул Алексей Александрович	А.А. Гинкул	GinkulAA@cluster.mos.ru	1401	28	7
126	55	Баженова Алина Владимировна	А.В. Баженова	BazhenovaAV5@cluster.mos.ru	1325	55	2
267	98	Кузнецова Надежда Дмитриевна	Н.Д. Кузнецова	KuznetsovaND1@cluster.mos.ru	1114	72	41
102	38	Балабин Александр Николаевич	А.Н. Балабин	BalabinAN@cluster.mos.ru	1015	29	47
269	47	Гинкул Виктор Александрович	В.А. Гинкул	GinkulVA@cluster.mos.ru	1006	53	17
136	59	Кошелева Наталья Александровна	Н.А. Кошелева	KoshelevaNA5@cluster.mos.ru	1322	44	56
137	36	Волкова Татьяна Игоревна	Т.И. Волкова	VolkovaTI7@cluster.mos.ru	1314	34	56
139	39	Морозова Елизавета Михайловна	Е.М. Морозова	MorozovaEM7@cluster.mos.ru	1012	29	40
140	43	Фролова Екатерина Андреевна	Е.А. Фролова	FrolovaEA9@cluster.mos.ru	1101	39	41
142	50	Артемова Елена Александровна	Е.А. Артемова	ArtemovaEA6@cluster.mos.ru	1102	42	23
144	60	Фокина Оксана Витальевна	О.В. Фокина	FokinaOV5@cluster.mos.ru	1110	55	23
147	63	Алешина Татьяна Валерьевна	Т.В. Алешина	AleshinaTV2@cluster.mos.ru	1307	62	36
148	64	Крупнова Анастасия Сергеевна	А.С. Крупнова	KrupnovaAS@cluster.mos.ru	1013	27	14
149	65	Подгорнев Павел Вячеславович	П.В. Подгорнев	PodgornevPV1@cluster.mos.ru	1002	58	17
150	66	Ветров Александр Михайлович	А.М. Ветров	VetrovAM@cluster.mos.ru	1003	43	17
284	102	Малышева Ирина Олеговна	И.О. Малышева	MalyshevaIO@cluster.mos.ru	1609	52	60
293	189	Шпаченко Александр Владимирович	А.В. Шпаченко	ShpachenkoAV1@cluster.mos.ru	1722	73	59
308	52	Симоненко Никита Александрович	Н.А. Симоненко	SimonenkoNA@cluster.mos.ru	1608	52	60
327	53	Холод Тарас Федорович	Т.Ф. Холод	KholodTF@cluster.mos.ru	1409	21	2
330	182	Зотова Вероника Сергеевна	В.С. Зотова	ZotovaVS3@mos.ru	1342	10	4
168	37	Введенский Александр Владимирович	А.В. Введенский	VvedenskiyAV@cluster.mos.ru	1008	28	47
174	85	Овчинников Дмитрий Владимирович	Д.В. Овчинников	OvchinnikovDV3@cluster.mos.ru	1019	66	40
175	83	Стексова Юлия Анатольевна	Ю.А. Стексова	SteksovaYA@cluster.mos.ru	1016	51	40
178	84	Шатилова Жанна Сергеевна	Ж.С. Шатилова	ShatilovaZS@cluster.mos.ru	1906	67	58
179	67	Акопян Анна Эдиковна	А.Э. Акопян	AkopyanAE@cluster.mos.ru	1310	21	37
334	210	Николаева Ангелина Станиславовна	А.С. Николаева	NikolaevaAS9@cluster.mos.ru	1202	21	48
336	205	Кузнецов Иван Владимирович	И.В. Кузнецов	Кузнецов Иван Владимирович	1207	49	31
185	82	Лавроненко Ольга Ивановна	О.И. Лавроненко	LavronenkoOI@cluster.mos.ru	1502	21	15
339	211	Медведева ** Михайловна	*.М. Медведева			\N	\N
341	214	Юрьева Ольга	О. Юрьева			\N	\N
342	30	Славгородский Сергей Романович	С.Р. Славгородский	SlavgorodskiySR@cluster.mos.ru	1122	61	28
189	71	Мещерякова Елизавета Михайловна	Е.М. Мещерякова	MescheryakovaEM1@cluster.mos.ru	1606	18	35
344	216	Кондратенко Никита	Н. Кондратенко			3	23
191	73	Янцевич Кирилл Владимирович	К.В. Янцевич	YantsevichKV1@cluster.mos.ru	1412	49	25
193	72	Волчков Максим Юрьевич	М.Ю. Волчков	VolchkovMY@cluster.mos.ru	1411	49	25
346	70	Фомин Александр Владимирович	А.В. Фомин	FominAV19@cluster.mos.ru	1612	37	35
196	69	Некрасов Аким Сергеевич	А.С. Некрасов	NekrasovAS1@cluster.mos.ru	1603	21	30
199	68	Вишнякова Карина Артуровна	К.А. Вишнякова	VishnyakovaKA@cluster.mos.ru	1414	52	30
201	51	Зеленов Владимир Викторович	В.В. Зеленов	ZelenovVV1@cluster.mos.ru	1301	28	29
204	80	Коваленко Анна Сергеевна	А.С. Коваленко	KovalenkoAS7@cluster.mos.ru	1407	49	25
205	75	Сомова Екатерина Александровна	Е.А. Сомова	SomovaEA1@cluster.mos.ru	1406	55	2
207	77	Нурхаева Дания Абдулхаковна	Д.А. Нурхаева	NurkhaevaDA@cluster.mos.ru	1320	42	44
209	78	Кудрявцева Юлия Юрьевна	Ю.Ю. Кудрявцева	KudryavtsevaYY1@cluster.mos.ru	1311	34	44
281	54	Артемова Вера Владимировна	В.В. Артемова	ArtemovaVV1@cluster.mos.ru	1410	49	2
285	172	Каширская Дарья Алексеевна	Д.А. Каширская	KashirskayaDA@cluster.mos.ru	1413	55	25
296	32	Кондауров Игорь Юрьевич	И.Ю. Кондауров	KondaurovIY@cluster.mos.ru	1113	61	28
312	33	Макаров Виктор Александрович	В.А. Макаров	MakarovVA19@cluster.mos.ru	1103	21	28
321	100	Фролова Надежда Андреевна	Н.А. Фролова	FrolovaNA18@cluster.mos.ru	1108	72	41
325	115	Проховцев Павел Владимирович	П.В. Проховцев	ProhovcevPV@cluster.mos.ru	1123	21	41
340	212	Бадерина Александра Александровна	А.А. Бадерина	BaderinaAA@cluster.mos.ru	1219	55	50
343	215	Юркова Полина Витальевна	П.В. Юркова		1107	\N	23
206	76	Дуюнова Алла Викторовна	А.В. Дуюнова	DuyunovaAV@cluster.mos.ru	1403	12	7
270	170	Казымов Эдуард Иванович	Э.И. Казымов	KazymovEI@cluster.mos.ru	1014	48	17
272	171	Бирюкова Мария Викторовна	М.В. Бирюкова	BiryukovaMV2@cluster.mos.ru	1023	49	59
273	99	Тишина Арина Максимовна	А.М. Тишина	TishinaAM@cluster.mos.ru	1126	\N	41
287	103	Новикова Валерия Дмитриевна	В.Д. Новикова	NovikovaVD@cluster.mos.ru	1416	52	7
295	188	Петров Александр Сергеевич	А.С. Петров	PetrovAS17@cluster.mos.ru	1724	74	59
297	74	Романова Ирина Васильевна	И.В. Романова	RomanovaIV16@cluster.mos.ru	1604	16	30
299	113	Захарова Екатерина Сергеевна	Е.С. Захарова	ZakharovaES14@cluster.mos.ru	1907	21	1
305	61	Ершова Наталия Владимировна	Н.В. Ершова	ErshovaNV3@cluster.mos.ru	1201	21	61
320	202	Охрана пост 2		VoykovAA@cluster.mos.ru	8080	\N	47
323	203	Красова Елена Владимировна	Е.В. Красова		1602	18	35
210	79	Рябыкина Татьяна Валерьевна	Т.В. Рябыкина	RyabykinaTV@cluster.mos.ru	1309	31	36
275	114	Ионина Елизавета Сергеевна	Е.С. Ионина	IoninaES@cluster.mos.ru	1125	\N	41
212	88	Смотров Никита Сергеевич	Н.С. Смотров	SmotrovNS@cluster.mos.ru	1120	68	41
307	109	Максименкова Лариса Михайловна	Л.М. Максименкова	MaksimenkovaLM@cluster.mos.ru	1723	55	42
309	31	Мацнев Андрей Александрович	А.А. Мацнев	MatsnevAA@cluster.mos.ru	1105	38	28
310	31	Сорокин Алексей Витальевич	А.В. Сорокин	SorokinAV28@cluster.mos.ru	1104	15	28
219	89	Музыкантский Никита Леонидович	Н.Л. Музыкантский	MuzykantskiyNL@cluster.mos.ru	1656	25	53
220	35	Мартыненко Иван Александрович	И.А. Мартыненко	MartynenkoIA@cluster.mos.ru	1118	61	28
311	31	Вшивский Захар Сергеевич	З.С. Вшивский	VshivskiyZS@cluster.mos.ru	1124	61	28
313	34	Легоньков Алексей Сергеевич	А.С. Легоньков	LegonkovAS@cluster.mos.ru	1115	50	28
223	81	Мороз Артём Игоревич	А.И. Мороз	MorozAI2@cluster.mos.ru	1501	14	17
225	86	Петров Александр Юрьевич	А.Ю. Петров	PetrovAY12@cluster.mos.ru	1022	70	17
329	58	Охрана пост 1	Охрана пост 1	VoykovAA@cluster.mos.ru	8081	\N	47
335	209	Морозова Александра Павловна	А.П. Морозова	MorozovaAP5@cluster.mos.ru	1217	55	48
229	93	Стрельников Александр Александрович	А.А. Стрельников	StrelnikovAA6@cluster.mos.ru	1005	11	52
231	92	Назаренко Владимир Николаевич	В.Н. Назаренко	NazarenkoVN@cluster.mos.ru		71	19
245	108	Бажанова Екаиерина Викторовна	Е.В. Бажанова	BazhanovaEV4@cluster.mos.ru	1713	55	42
260	134	Исмайлов Эрнест Оглы	Э.О. Исмайлов		1703	21	9
261	125	Садков Илья Алексеевич	И.А. Садков	SadkovIA@cluster.mos.ru	1673	3	32
262	126	Бородина Агния Сергеевна	А.С. Бородина	BorodinaAS4@cluster.mos.ru	1676	52	32
264	128	Новинская Екатерина Дмитриевна	Е.Д. Новинская	NovinskayaED@cluster.mos.ru	1672	\N	32
\.


--
-- Data for Name: positions; Type: TABLE DATA; Schema: public; Owner: amcadmmap
--

COPY public.positions (id, name) FROM stdin;
3	Аналитик
4	Главный специалист по экономической безопасности
5	Главный экономист
6	Главный энергетик
7	Ведущий экономист
8	Главный метролог
9	Главный инженер - конструктор
10	Специалист по сопровождению
11	Главный инженер
12	Заместитель руководителя центра
13	Главный специалист по инфраструктурному обеспечению
14	Заместитель генерального директора - коммерческий директор
15	Ведущий системный администратор
16	Ведущий юрисконсульт
17	Ведущий инженер - испытатель
18	Ведущий юрисконсульт по корпоративному обеспечению
20	Инженер - испытатель
21	Руководитель отдела
22	Заместитель главного инженера по инфраструктурному развитию
23	Директор по качеству
24	Инженер по развитию инфраструктуры
25	Главный аналитик
26	Заместитель генерального директора по безопасности
27	Ведущий специалист по защите гостайны
28	Руководитель центра
29	Специалист по экономической безопасности
30	Заместитель генерального директора - технический директор
31	Заместитель главного бухгалтера
32	Ведущий эксперт
33	Инженер по документационному сопровождению
34	Ведущий бухгалтер
35	Методолог
36	Ведущий аналитик
37	Руководитель по правовому и корпоративному обеспечению
38	Главный специалист по системному администрированию
39	Руководитель аппарата генерального директора
40	Специалист по транспорту
41	Инженер
42	Руководитель группы
43	Заместитель генерального директора по снабжению и комплектации
44	Бухгалтер
45	Директор по связям с общественностью и маркетингу
46	Старший кладовщик
47	Главный специалист по бронированию и воинскому учету
48	Заместитель генерального директора по координации и контролю
49	Главный специалист
50	Ведущий программист
51	Ведущий специалист по экономической безопасности
52	Специалист
53	Заместитель генерального директора по правовому обеспечению
54	Заместитель генерального директора по экономике и финансам
55	Ведущий специалист
57	Директор по инфраструктурному развитию
58	Заместитель генерального директора по продвижению
59	Ведущий инженер - конструктор
60	Ведущий специалист по инфраструктурному обеспечению
61	Системный администратор
62	Главный бухгалтер
63	Глава отдела информационных технологий
64	Генеральный директор
66	Инженер-сметчик
67	Ведущий специалист по управлению безопасностью полетов
68	Корректор
69	Специалист по информационной безопасности
70	Операционный директор
71	Заместитель технического директора
72	Ведущий специалист по электронному документообороту
73	Заместитель руководителя
74	Директор по автоматизации
\.


--
-- Data for Name: printers; Type: TABLE DATA; Schema: public; Owner: amcadmmap
--

COPY public.printers (id, name, location, ip_address, x, y, width, height, rotation) FROM stdin;
4	Kyocera ECOSYS MA4500ix	Отдел кадров	10.20.3.44	3863	2761	50	50	0
3	Kyocera 6054ci	Отдел ИТ	10.20.3.17	2587	947	50	50	0
\.


--
-- Data for Name: refresh_token; Type: TABLE DATA; Schema: public; Owner: amcadmmap
--

COPY public.refresh_token (id, token, user_id, expires_at, created_at) FROM stdin;
1	37ZiZU4BUTYfBfcWturi6uaP8nhppxTUwgiwo5TCOBbFNZBoKh3TLWvWfPR9f65HJA7OFuye8z8uWXk-B7KOhA	1	2026-07-06 11:19:39.938981+00	2026-06-06 11:19:39.939748+00
2	kM2NvOwC63GTJM79JNnBliE3g8c1Qs0wBmDHi6RMBWOEtZxGXSs9eVncZTsb0s6oLaQxuEEj2V3qfVddvT3L4Q	1	2026-07-06 11:27:09.368748+00	2026-06-06 11:27:09.369846+00
3	-0x99LA_IyVdPoTzkzJwYPQNO73Xh2Ja7MmXLVyrlgSIYxgj-dqdnJjamWIh5OKJSvunjVNhIyDLNXG5MOhXjQ	1	2026-07-06 11:31:41.324722+00	2026-06-06 11:31:41.325636+00
4	ccjAis2Jd-Hod6F-80vIAuUMFpMs3keW3iG1Tq0cZbwfEdGQLybJAOU6oXNH7SwAuUyMGiMMsmjoZY6LDlWJng	1	2026-07-06 11:37:50.566262+00	2026-06-06 11:37:50.567494+00
5	MjbmW6TMvuDQyWRCPgD8BgX6XuaGeEPhpVTJaEVmwsEAWFQvQn89MbP6xQqlZf7TJJiYdGVSDRCOuVCLBRrE6A	1	2026-07-06 12:44:22.691004+00	2026-06-06 12:44:22.691332+00
6	iSer6U9EaD56lLFb784Cm6ZrAIrbLgo11qhR-xjZubslkSVm03O2FlrjiqoM3pfGeHifGRsd8ZG-EaFe_6fy2A	1	2026-07-06 12:44:47.131646+00	2026-06-06 12:44:47.131905+00
7	8dCjbdVIDxuV3Z2ccIwEaIMzpKi8rkcf6_t4Zc6Y24smwelQow2fd6wwjZ9czNu9MtpnGTNgysS2JwKrd1-p4w	1	2026-07-06 12:52:48.276293+00	2026-06-06 12:52:48.276572+00
8	vjkbLLhrAfy2yZi7GJpueQstMUDtsxPQU6uerveGWFAaaTRbJEsAwZsFi4adviuBaK1mAyKduS63g0hcvMramg	1	2026-07-06 12:53:56.715103+00	2026-06-06 12:53:56.71542+00
9	XHmld1nCrC-J_1xe3WcnR1V1kkAouWHQqzbOA9OsEq1WMGo5STRiNjqe0Ai3MSHAMZ98dQ8Qh-O9U8pNBrEpnw	1	2026-07-06 13:02:10.801878+00	2026-06-06 13:02:10.803223+00
10	mHD1hqryQc8Q0vsq0PMZtytRVENtA-N-V-f6-y1MbTqURHfutYUyvZrHaj_d_3ZQBDjeGft58On7h6ePFAf7Kw	1	2026-07-06 13:11:58.576669+00	2026-06-06 13:11:58.577021+00
11	rxMb7ouwL62lEtBF6SHdWuar-yId4FXvjmcR_rT7HxZkao63aPvjgxhtbgh59amxLGzy-vcYGk1ANR2kv7mrHA	1	2026-07-06 13:17:09.03423+00	2026-06-06 13:17:09.034689+00
12	REpQKERNjLes3Le7BO0TMncMPHHjU7Sr1piVibhFm9Qe0Jgl1daCzkUjOP9_3lw9dr-d3q8A3Z7sUC8iaph9Fw	1	2026-07-06 13:35:02.665774+00	2026-06-06 13:35:02.673234+00
13	Bmqap1O8ALQLCuhXWOXpgf170RnKsj8Qy_9W1ABKuoMslSKqOdbzGRoGepRKr6Ph020nehnYu0cp8KGHSjyncA	1	2026-07-06 13:35:44.840477+00	2026-06-06 13:35:44.841006+00
14	F7Y0xEc0k7t2_uJL0dueap0XutefejTvDLkALNHm8vKVgT11ODnqBaGt2p5XWSSj0-7fvUdzwovSVyo98I4gAQ	1	2026-07-06 13:39:52.453157+00	2026-06-06 13:39:52.455112+00
15	iF-yAwjQlIpj3PbcRchFXJ9dWBOs5oQH9n8fKsiBhJYwT64-x2qMM1tNusuFmrLiXUA3PR-9NPiM8VQ49D7sgw	1	2026-07-06 13:39:58.866649+00	2026-06-06 13:39:58.86706+00
16	z2D7O2VHUh6oFulfq_rNXwAOcECq1LrtyXmsqW8KHAOF_IjE7myKWLil8M9QwHzycJTxdLuIwO97LKuYfPYtCw	1	2026-07-06 13:42:37.346494+00	2026-06-06 13:42:37.34766+00
17	B5hQmx40u77z08Uz2DlqKJ9cbjOhcm2iQ28N050m8I4UKIRA9fIi6D9X-Jjxgw7CA-acloqxTiN0_Z0Ra8EtBg	1	2026-07-06 13:42:52.041345+00	2026-06-06 13:42:52.042699+00
18	WsXXU8E5UQW_cyVKClDs0delfLj7WxqClrBFqpuhmCIjxaJPNSeWjwbyeVePfFx_AQg5l5nxnLEyEMKsOkkiwA	1	2026-07-06 13:43:26.292128+00	2026-06-06 13:43:26.293403+00
19	SQxnevdan9WExms-9Ykn0FYMtq_90gtC-4D0cnEK1LayA8xrFgR5dOrVB-ywqTKwb79fuQZUrX1xKoWzvHvGiQ	1	2026-07-06 13:45:19.842479+00	2026-06-06 13:45:19.842864+00
24	7wpD08CKSI38Ur1GI1Q8HtLusT5638OuUsB3H9Ap3_evyxsbFoemFGySLo_xNOyKTRn1i9Qvn-z27uOc3JjDgw	1	2026-07-06 14:01:17.314503+00	2026-06-06 14:01:17.315122+00
31	RT-WWG8PoMavnfuqBW-dwIXfwjPyMF6GbiQg-SU004mW3QViSAckFPkCCQxPVfotz5CGikq05Vz6pdoFP69FHg	1	2026-07-09 08:45:31.162608+00	2026-06-09 08:45:31.163159+00
32	keUD8sOoidDDkG_iPJMwuuRw4PJfIQ7vnUQnoShh_6PT1I0QhGzeIps-ViJ8D0VbAxuaC0toFoFNcQrC6iLuYw	1	2026-07-15 14:18:19.917915+00	2026-06-15 14:18:19.918199+00
33	wwWc6o81Dq0O10VzeRZ_nHebLz8g-PXO_HluyF8lfWGpSrYGFrtkI8fJlQQ-wO7LfRR91iFwIpvXr-cqit20ag	1	2026-07-15 14:35:53.629764+00	2026-06-15 14:35:53.62998+00
34	EfHuzH5IQevfcQOrbEUPG1AePy31cdHQtKd6iPLsmYHRPzXXY1ccKIMzo6yyfztDWXSR69iLRPzKqa7E7azqkw	1	2026-07-17 10:08:20.732774+00	2026-06-17 10:08:20.733335+00
35	7KHkbtZS9fYQxzTI1vRUJkc_FCzT0I0T3nWWkESDucthJ3SDOxNXDGwDt1BFRS7wmqLgOObkXrtMuWIy6PgA3Q	1	2026-07-17 11:10:47.71763+00	2026-06-17 11:10:47.717911+00
37	gl0xE686FHapR41QE64GWOYYwvIfoAwxyGNiZ-TrcqcF9HD91lNMCwLFmcZv040DIp0LPq7-1b1Ne4CcOypRrQ	1	2026-07-24 07:27:17.944004+00	2026-06-24 07:27:17.945003+00
38	wRlnC1WiujjaLhWih6sV8wXXF4OZKZpCS5DXvvyLPBN0uvUrtvKGnOmSsRTss8JAsfuEmD57xGwHbjBmbG8xNQ	1	2026-08-14 06:17:36.00119+00	2026-07-15 06:17:36.006958+00
43	aioJKkiCCCaiDNmIvJh4URnhQ59nKydayeCmlQUxyZsID8zh2wbMmuq_UZhL20zIFZzLekpWSsLSc0DRfEW8jA	1	2026-08-28 17:46:41.097204+00	2026-07-29 17:46:41.101294+00
45	K9NUR0xFfqt5hsoJqoXobBZXGkrdCecTfuyonzYVAgfuCRlaKzxM6z6WSlB7_o89TmVGZ6yCZioDpeVnvsC9qA	1	2026-08-29 10:10:03.648754+00	2026-07-30 10:10:03.651621+00
46	SJCnBLMWZUoIdMfwZdbWrrXDxenfuNYFjzYVpQ7enMkP7rzmQx8_Zb48huSo6jDnYiDys25MN_2CX95-3tj9hA	1	2026-09-16 08:31:55.233717+00	2026-08-17 08:31:55.234689+00
47	ZAqHxpj0WgkZk1jnNc4cuyG4P5EiR-vjCzgujvqHwhwqL-ZIY2DSQumCeTJzn8eTncci5FpjtxsRfHYLosuiyA	1	2026-09-20 13:51:54.689991+00	2026-08-21 13:51:54.691172+00
48	U8vI191y3lQjpbs7r5KPzGuDISl1-IGY8eyTOm6TE1VItSeiPIH8yBWb7l0J66ZahPtExX09q-iz-IJIZ97CEw	1	2026-09-24 06:55:06.897582+00	2026-08-25 06:55:06.897997+00
49	uNQERAdVU46EHnHmD-E2gxG0CkmESB7l4P15O1aSdHn2F73P_TMvRrDbHJUgAf43QagDHuUdq6uFh4CMfMZ8FA	1	2026-09-24 08:11:56.73539+00	2026-08-25 08:11:56.735756+00
50	1Jm4LZybw-ae9-ah01iTt1jyqMl7jZWnklE2tjWmBLCOUSB7BTN-UDiuLj1Vup68ycUoiUIcQDIHLy2XRArxRA	1	2026-10-02 11:33:20.774291+00	2026-09-02 11:33:20.775395+00
51	hj7hJD4yK6ZeU2hCfT4CU1QOzYHZHDcDKIbLexXhvyjWcxPZHvCXKkjhYnXLL8dkT8xwv8SYiOsR-Em6M63gvg	1	2026-10-10 13:09:46.249572+00	2026-09-10 13:09:46.250566+00
52	99XZwbNi8Ku7NI7kVJRmEWN3PdX1vEHRFWsEd66KFaWXrONlNQWrp6BIN15pNC__mSVkFJQr5LhdAJ2jnJVu6A	1	2026-10-28 10:06:39.079275+00	2026-09-28 10:06:39.080479+00
53	Lxzk_UJvjZcCTyMoBOcJNUmr9UuhS_EaRC5CEybQGYU0MygI0XOP-A3-V57-_-sc6edJzOs4n6yVqV_6R4ObvA	1	2026-10-30 07:01:38.949657+00	2026-09-30 07:01:38.950906+00
55	OKZ7ovnFGPCg-QkMasVqiKa9fFvQ4DuMfKx_1lXUsZLgCla9K0r_ohmXllKsqzkAocslmd9Fw_-HK14cuDi46A	1	2026-11-13 14:26:19.265024+00	2026-10-14 14:26:19.265988+00
56	uFODmGLSurhp6lvhd9LyMdDxD6X5yHNJ3IXavPZMi9UHPix-6S1kq8Kc9ozgGMhhOk-052IXhCDiF3psF61Feg	1	2026-11-14 06:45:24.418826+00	2026-10-15 06:45:24.419237+00
57	q0A0VDODDby-ttfHPjg9tK0XXo1j3OrtMaIfgJ1UFnXdViPZ-qVN65aSvJlpB7mQBjPkGzVfuyHMJkQCCJJH1Q	1	2026-11-14 07:02:59.029144+00	2026-10-15 07:02:59.03029+00
58	8BIEl-oRdawNDzqgWIf_xrUIstSnawTd_GLCXUOYzdHTQpaqfr2jhcZNsHNNUINJjSh38qj27TTo80Ba2dyABg	1	2026-11-14 07:23:27.499126+00	2026-10-15 07:23:27.500578+00
59	BJwg4ZeSYnbfnLWqvT9zPXmBNBBmyNuvBAPphAz5g_zY9WkvCdo0BfwUKY4NTF_P0zHaQxsRkakXSTXEyP_61w	1	2026-11-14 07:32:21.903039+00	2026-10-15 07:32:21.904248+00
60	Sl72w3sPBltynbv61L2jeqAPWg_JDypA_z_o-1ePyFWY962adzOB3qybf7ejwot5wPFyadj7SsE7QmlUx18tfA	1	2026-11-14 08:06:59.935001+00	2026-10-15 08:06:59.936156+00
61	0Tzm5TCkl_9A-7p8MpX-DRL29p0As9aku99kheMj_YBz-W0Wz8pdmztjlYEq0oqpwA90UM_omFKNk044ZjTscw	1	2026-11-14 08:09:23.753947+00	2026-10-15 08:09:23.755485+00
62	WsHX5-WCAkam0xXO8NIwLZmXn9FRL-uXCp4U0OKYJuHISAozf6WFSNRLiA1TMgDEcdmFqVElL9s2utsFfZ3iSw	1	2026-11-14 08:09:45.207007+00	2026-10-15 08:09:45.207418+00
63	GEXqZcqmgc4Uh7F5pM4HMEAjHFbWqd9oibccq6kBQi5pKTQLOZb0WQ9UjOjCm3vCW0aMCcmLvp8yX2MPI1A2lA	2	2026-11-14 08:11:28.471321+00	2026-10-15 08:11:28.472152+00
64	e66Ykr7bAxyYQ9SGwTDhL22-SSzDj2_S6b_NsvZ9KCklmqRL5TS8emhLFzrR76JIDr3HTy8Cf5pdwIcBmkkqOQ	1	2026-11-14 08:14:32.484636+00	2026-10-15 08:14:32.485025+00
65	TXypkRLpHOq2QH39oKOUlC5oEc_12JpIAbRBE4izywLXf5OjC7HrRY34nxcidv4KDTQb0b3ua09UZJlQZZfNrQ	1	2026-11-14 12:00:27.385566+00	2026-10-15 12:00:27.385999+00
\.


--
-- Data for Name: settings; Type: TABLE DATA; Schema: public; Owner: amcadmmap
--

COPY public.settings (id, key, value) FROM stdin;
1	floor_bg	data:image/svg+xml;base64,PD94bWwgdmVyc2lvbj0iMS4wIiBlbmNvZGluZz0iVVRGLTgiIHN0YW5kYWxvbmU9Im5vIj8+CjwhLS0gQ3JlYXRlZCB3aXRoIElua3NjYXBlIChodHRwOi8vd3d3Lmlua3NjYXBlLm9yZy8pIC0tPgoKPHN2ZwogICB3aWR0aD0iMjk3bW0iCiAgIGhlaWdodD0iMjEwbW0iCiAgIHZpZXdCb3g9IjAgMCAyOTcgMjEwIgogICB2ZXJzaW9uPSIxLjEiCiAgIGlkPSJzdmcxIgogICB4bWw6c3BhY2U9InByZXNlcnZlIgogICBpbmtzY2FwZTp2ZXJzaW9uPSIxLjQuMiAoZjQzMjdmNCwgMjAyNS0wNS0xMykiCiAgIHNvZGlwb2RpOmRvY25hbWU9Im1hcC1uby1iZy5zdmciCiAgIGlua3NjYXBlOmV4cG9ydC1maWxlbmFtZT0ibWFwLnBuZyIKICAgaW5rc2NhcGU6ZXhwb3J0LXhkcGk9Ijk2LjA0MTA3NyIKICAgaW5rc2NhcGU6ZXhwb3J0LXlkcGk9Ijk2LjA0MTA3NyIKICAgeG1sbnM6aW5rc2NhcGU9Imh0dHA6Ly93d3cuaW5rc2NhcGUub3JnL25hbWVzcGFjZXMvaW5rc2NhcGUiCiAgIHhtbG5zOnNvZGlwb2RpPSJodHRwOi8vc29kaXBvZGkuc291cmNlZm9yZ2UubmV0L0RURC9zb2RpcG9kaS0wLmR0ZCIKICAgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIgogICB4bWxuczpzdmc9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj48c29kaXBvZGk6bmFtZWR2aWV3CiAgICAgaWQ9Im5hbWVkdmlldzEiCiAgICAgcGFnZWNvbG9yPSIjZmZmZmZmIgogICAgIGJvcmRlcmNvbG9yPSIjMDAwMDAwIgogICAgIGJvcmRlcm9wYWNpdHk9IjAuMjUiCiAgICAgaW5rc2NhcGU6c2hvd3BhZ2VzaGFkb3c9IjIiCiAgICAgaW5rc2NhcGU6cGFnZW9wYWNpdHk9IjAuMCIKICAgICBpbmtzY2FwZTpwYWdlY2hlY2tlcmJvYXJkPSIwIgogICAgIGlua3NjYXBlOmRlc2tjb2xvcj0iI2QxZDFkMSIKICAgICBpbmtzY2FwZTpkb2N1bWVudC11bml0cz0ibW0iCiAgICAgaW5rc2NhcGU6em9vbT0iOCIKICAgICBpbmtzY2FwZTpjeD0iOTg4LjMxMjUiCiAgICAgaW5rc2NhcGU6Y3k9IjQ3MS42ODc1IgogICAgIGlua3NjYXBlOndpbmRvdy13aWR0aD0iMzQ0MCIKICAgICBpbmtzY2FwZTp3aW5kb3ctaGVpZ2h0PSIxMzY5IgogICAgIGlua3NjYXBlOndpbmRvdy14PSItOCIKICAgICBpbmtzY2FwZTp3aW5kb3cteT0iLTgiCiAgICAgaW5rc2NhcGU6d2luZG93LW1heGltaXplZD0iMSIKICAgICBpbmtzY2FwZTpjdXJyZW50LWxheWVyPSJzdmcxIiAvPjxkZWZzCiAgICAgaWQ9ImRlZnMxIj48aW5rc2NhcGU6cGF0aC1lZmZlY3QKICAgICAgIGVmZmVjdD0ic3Bpcm8iCiAgICAgICBpZD0icGF0aC1lZmZlY3Q5MiIKICAgICAgIGlzX3Zpc2libGU9InRydWUiCiAgICAgICBscGV2ZXJzaW9uPSIxIiAvPjxpbmtzY2FwZTpwYXRoLWVmZmVjdAogICAgICAgZWZmZWN0PSJzcGlybyIKICAgICAgIGlkPSJwYXRoLWVmZmVjdDkxIgogICAgICAgaXNfdmlzaWJsZT0idHJ1ZSIKICAgICAgIGxwZXZlcnNpb249IjEiIC8+PGlua3NjYXBlOnBhdGgtZWZmZWN0CiAgICAgICBlZmZlY3Q9InNwaXJvIgogICAgICAgaWQ9InBhdGgtZWZmZWN0OTAiCiAgICAgICBpc192aXNpYmxlPSJ0cnVlIgogICAgICAgbHBldmVyc2lvbj0iMSIgLz48aW5rc2NhcGU6cGF0aC1lZmZlY3QKICAgICAgIGVmZmVjdD0ic3Bpcm8iCiAgICAgICBpZD0icGF0aC1lZmZlY3Q4OSIKICAgICAgIGlzX3Zpc2libGU9InRydWUiCiAgICAgICBscGV2ZXJzaW9uPSIxIiAvPjxpbmtzY2FwZTpwYXRoLWVmZmVjdAogICAgICAgZWZmZWN0PSJzcGlybyIKICAgICAgIGlkPSJwYXRoLWVmZmVjdDg4IgogICAgICAgaXNfdmlzaWJsZT0idHJ1ZSIKICAgICAgIGxwZXZlcnNpb249IjEiIC8+PGlua3NjYXBlOnBhdGgtZWZmZWN0CiAgICAgICBlZmZlY3Q9InNwaXJvIgogICAgICAgaWQ9InBhdGgtZWZmZWN0ODciCiAgICAgICBpc192aXNpYmxlPSJ0cnVlIgogICAgICAgbHBldmVyc2lvbj0iMSIgLz48aW5rc2NhcGU6cGF0aC1lZmZlY3QKICAgICAgIGVmZmVjdD0ic3Bpcm8iCiAgICAgICBpZD0icGF0aC1lZmZlY3Q4NiIKICAgICAgIGlzX3Zpc2libGU9InRydWUiCiAgICAgICBscGV2ZXJzaW9uPSIxIiAvPjxpbmtzY2FwZTpwYXRoLWVmZmVjdAogICAgICAgZWZmZWN0PSJzcGlybyIKICAgICAgIGlkPSJwYXRoLWVmZmVjdDg1IgogICAgICAgaXNfdmlzaWJsZT0idHJ1ZSIKICAgICAgIGxwZXZlcnNpb249IjEiIC8+PGlua3NjYXBlOnBhdGgtZWZmZWN0CiAgICAgICBlZmZlY3Q9InNwaXJvIgogICAgICAgaWQ9InBhdGgtZWZmZWN0ODQiCiAgICAgICBpc192aXNpYmxlPSJ0cnVlIgogICAgICAgbHBldmVyc2lvbj0iMSIgLz48aW5rc2NhcGU6cGF0aC1lZmZlY3QKICAgICAgIGVmZmVjdD0ic3Bpcm8iCiAgICAgICBpZD0icGF0aC1lZmZlY3Q4MyIKICAgICAgIGlzX3Zpc2libGU9InRydWUiCiAgICAgICBscGV2ZXJzaW9uPSIxIiAvPjxpbmtzY2FwZTpwYXRoLWVmZmVjdAogICAgICAgZWZmZWN0PSJzcGlybyIKICAgICAgIGlkPSJwYXRoLWVmZmVjdDgyIgogICAgICAgaXNfdmlzaWJsZT0idHJ1ZSIKICAgICAgIGxwZXZlcnNpb249IjEiIC8+PGlua3NjYXBlOnBhdGgtZWZmZWN0CiAgICAgICBlZmZlY3Q9InNwaXJvIgogICAgICAgaWQ9InBhdGgtZWZmZWN0NiIKICAgICAgIGlzX3Zpc2libGU9InRydWUiCiAgICAgICBscGV2ZXJzaW9uPSIxIiAvPjxpbmtzY2FwZTpwYXRoLWVmZmVjdAogICAgICAgZWZmZWN0PSJzcGlybyIKICAgICAgIGlkPSJwYXRoLWVmZmVjdDgxIgogICAgICAgaXNfdmlzaWJsZT0idHJ1ZSIKICAgICAgIGxwZXZlcnNpb249IjEiIC8+PGlua3NjYXBlOnBhdGgtZWZmZWN0CiAgICAgICBlZmZlY3Q9InNwaXJvIgogICAgICAgaWQ9InBhdGgtZWZmZWN0ODAiCiAgICAgICBpc192aXNpYmxlPSJ0cnVlIgogICAgICAgbHBldmVyc2lvbj0iMSIgLz48aW5rc2NhcGU6cGF0aC1lZmZlY3QKICAgICAgIGVmZmVjdD0ic3Bpcm8iCiAgICAgICBpZD0icGF0aC1lZmZlY3Q3OSIKICAgICAgIGlzX3Zpc2libGU9InRydWUiCiAgICAgICBscGV2ZXJzaW9uPSIxIiAvPjxpbmtzY2FwZTpwYXRoLWVmZmVjdAogICAgICAgZWZmZWN0PSJzcGlybyIKICAgICAgIGlkPSJwYXRoLWVmZmVjdDc4IgogICAgICAgaXNfdmlzaWJsZT0idHJ1ZSIKICAgICAgIGxwZXZlcnNpb249IjEiIC8+PGlua3NjYXBlOnBhdGgtZWZmZWN0CiAgICAgICBlZmZlY3Q9InNwaXJvIgogICAgICAgaWQ9InBhdGgtZWZmZWN0NzciCiAgICAgICBpc192aXNpYmxlPSJ0cnVlIgogICAgICAgbHBldmVyc2lvbj0iMSIgLz48aW5rc2NhcGU6cGF0aC1lZmZlY3QKICAgICAgIGVmZmVjdD0ic3Bpcm8iCiAgICAgICBpZD0icGF0aC1lZmZlY3Q3NiIKICAgICAgIGlzX3Zpc2libGU9InRydWUiCiAgICAgICBscGV2ZXJzaW9uPSIxIiAvPjxpbmtzY2FwZTpwYXRoLWVmZmVjdAogICAgICAgZWZmZWN0PSJzcGlybyIKICAgICAgIGlkPSJwYXRoLWVmZmVjdDc1IgogICAgICAgaXNfdmlzaWJsZT0idHJ1ZSIKICAgICAgIGxwZXZlcnNpb249IjEiIC8+PGlua3NjYXBlOnBhdGgtZWZmZWN0CiAgICAgICBlZmZlY3Q9InNwaXJvIgogICAgICAgaWQ9InBhdGgtZWZmZWN0NzQiCiAgICAgICBpc192aXNpYmxlPSJ0cnVlIgogICAgICAgbHBldmVyc2lvbj0iMSIgLz48aW5rc2NhcGU6cGF0aC1lZmZlY3QKICAgICAgIGVmZmVjdD0ic3Bpcm8iCiAgICAgICBpZD0icGF0aC1lZmZlY3Q3MyIKICAgICAgIGlzX3Zpc2libGU9InRydWUiCiAgICAgICBscGV2ZXJzaW9uPSIxIiAvPjxpbmtzY2FwZTpwYXRoLWVmZmVjdAogICAgICAgZWZmZWN0PSJzcGlybyIKICAgICAgIGlkPSJwYXRoLWVmZmVjdDcyIgogICAgICAgaXNfdmlzaWJsZT0idHJ1ZSIKICAgICAgIGxwZXZlcnNpb249IjEiIC8+PGlua3NjYXBlOnBhdGgtZWZmZWN0CiAgICAgICBlZmZlY3Q9InNwaXJvIgogICAgICAgaWQ9InBhdGgtZWZmZWN0NzEiCiAgICAgICBpc192aXNpYmxlPSJ0cnVlIgogICAgICAgbHBldmVyc2lvbj0iMSIgLz48aW5rc2NhcGU6cGF0aC1lZmZlY3QKICAgICAgIGVmZmVjdD0ic3Bpcm8iCiAgICAgICBpZD0icGF0aC1lZmZlY3Q3MCIKICAgICAgIGlzX3Zpc2libGU9InRydWUiCiAgICAgICBscGV2ZXJzaW9uPSIxIiAvPjxpbmtzY2FwZTpwYXRoLWVmZmVjdAogICAgICAgZWZmZWN0PSJzcGlybyIKICAgICAgIGlkPSJwYXRoLWVmZmVjdDY5IgogICAgICAgaXNfdmlzaWJsZT0idHJ1ZSIKICAgICAgIGxwZXZlcnNpb249IjEiIC8+PGlua3NjYXBlOnBhdGgtZWZmZWN0CiAgICAgICBlZmZlY3Q9InNwaXJvIgogICAgICAgaWQ9InBhdGgtZWZmZWN0NjgiCiAgICAgICBpc192aXNpYmxlPSJ0cnVlIgogICAgICAgbHBldmVyc2lvbj0iMSIgLz48aW5rc2NhcGU6cGF0aC1lZmZlY3QKICAgICAgIGVmZmVjdD0ic3Bpcm8iCiAgICAgICBpZD0icGF0aC1lZmZlY3Q2NyIKICAgICAgIGlzX3Zpc2libGU9InRydWUiCiAgICAgICBscGV2ZXJzaW9uPSIxIiAvPjxpbmtzY2FwZTpwYXRoLWVmZmVjdAogICAgICAgZWZmZWN0PSJzcGlybyIKICAgICAgIGlkPSJwYXRoLWVmZmVjdDY2IgogICAgICAgaXNfdmlzaWJsZT0idHJ1ZSIKICAgICAgIGxwZXZlcnNpb249IjEiIC8+PGlua3NjYXBlOnBhdGgtZWZmZWN0CiAgICAgICBlZmZlY3Q9InNwaXJvIgogICAgICAgaWQ9InBhdGgtZWZmZWN0NjUiCiAgICAgICBpc192aXNpYmxlPSJ0cnVlIgogICAgICAgbHBldmVyc2lvbj0iMSIgLz48aW5rc2NhcGU6cGF0aC1lZmZlY3QKICAgICAgIGVmZmVjdD0ic3Bpcm8iCiAgICAgICBpZD0icGF0aC1lZmZlY3Q2NCIKICAgICAgIGlzX3Zpc2libGU9InRydWUiCiAgICAgICBscGV2ZXJzaW9uPSIxIiAvPjxpbmtzY2FwZTpwYXRoLWVmZmVjdAogICAgICAgZWZmZWN0PSJzcGlybyIKICAgICAgIGlkPSJwYXRoLWVmZmVjdDYzIgogICAgICAgaXNfdmlzaWJsZT0idHJ1ZSIKICAgICAgIGxwZXZlcnNpb249IjEiIC8+PGlua3NjYXBlOnBhdGgtZWZmZWN0CiAgICAgICBlZmZlY3Q9InNwaXJvIgogICAgICAgaWQ9InBhdGgtZWZmZWN0NjIiCiAgICAgICBpc192aXNpYmxlPSJ0cnVlIgogICAgICAgbHBldmVyc2lvbj0iMSIgLz48aW5rc2NhcGU6cGF0aC1lZmZlY3QKICAgICAgIGVmZmVjdD0ic3Bpcm8iCiAgICAgICBpZD0icGF0aC1lZmZlY3Q2MSIKICAgICAgIGlzX3Zpc2libGU9InRydWUiCiAgICAgICBscGV2ZXJzaW9uPSIxIiAvPjxpbmtzY2FwZTpwYXRoLWVmZmVjdAogICAgICAgZWZmZWN0PSJzcGlybyIKICAgICAgIGlkPSJwYXRoLWVmZmVjdDYwIgogICAgICAgaXNfdmlzaWJsZT0idHJ1ZSIKICAgICAgIGxwZXZlcnNpb249IjEiIC8+PGlua3NjYXBlOnBhdGgtZWZmZWN0CiAgICAgICBlZmZlY3Q9InNwaXJvIgogICAgICAgaWQ9InBhdGgtZWZmZWN0NTkiCiAgICAgICBpc192aXNpYmxlPSJ0cnVlIgogICAgICAgbHBldmVyc2lvbj0iMSIgLz48aW5rc2NhcGU6cGF0aC1lZmZlY3QKICAgICAgIGVmZmVjdD0ic3Bpcm8iCiAgICAgICBpZD0icGF0aC1lZmZlY3Q1OCIKICAgICAgIGlzX3Zpc2libGU9InRydWUiCiAgICAgICBscGV2ZXJzaW9uPSIxIiAvPjxpbmtzY2FwZTpwYXRoLWVmZmVjdAogICAgICAgZWZmZWN0PSJzcGlybyIKICAgICAgIGlkPSJwYXRoLWVmZmVjdDU3IgogICAgICAgaXNfdmlzaWJsZT0idHJ1ZSIKICAgICAgIGxwZXZlcnNpb249IjEiIC8+PGlua3NjYXBlOnBhdGgtZWZmZWN0CiAgICAgICBlZmZlY3Q9InNwaXJvIgogICAgICAgaWQ9InBhdGgtZWZmZWN0NTYiCiAgICAgICBpc192aXNpYmxlPSJ0cnVlIgogICAgICAgbHBldmVyc2lvbj0iMSIgLz48aW5rc2NhcGU6cGF0aC1lZmZlY3QKICAgICAgIGVmZmVjdD0ic3Bpcm8iCiAgICAgICBpZD0icGF0aC1lZmZlY3Q1NSIKICAgICAgIGlzX3Zpc2libGU9InRydWUiCiAgICAgICBscGV2ZXJzaW9uPSIxIiAvPjxpbmtzY2FwZTpwYXRoLWVmZmVjdAogICAgICAgZWZmZWN0PSJzcGlybyIKICAgICAgIGlkPSJwYXRoLWVmZmVjdDU0IgogICAgICAgaXNfdmlzaWJsZT0idHJ1ZSIKICAgICAgIGxwZXZlcnNpb249IjEiIC8+PGlua3NjYXBlOnBhdGgtZWZmZWN0CiAgICAgICBlZmZlY3Q9InNwaXJvIgogICAgICAgaWQ9InBhdGgtZWZmZWN0NTMiCiAgICAgICBpc192aXNpYmxlPSJ0cnVlIgogICAgICAgbHBldmVyc2lvbj0iMSIgLz48aW5rc2NhcGU6cGF0aC1lZmZlY3QKICAgICAgIGVmZmVjdD0ic3Bpcm8iCiAgICAgICBpZD0icGF0aC1lZmZlY3QyNyIKICAgICAgIGlzX3Zpc2libGU9InRydWUiCiAgICAgICBscGV2ZXJzaW9uPSIxIiAvPjxpbmtzY2FwZTpwYXRoLWVmZmVjdAogICAgICAgZWZmZWN0PSJzcGlybyIKICAgICAgIGlkPSJwYXRoLWVmZmVjdDI0IgogICAgICAgaXNfdmlzaWJsZT0idHJ1ZSIKICAgICAgIGxwZXZlcnNpb249IjEiIC8+PGlua3NjYXBlOnBhdGgtZWZmZWN0CiAgICAgICBlZmZlY3Q9InNwaXJvIgogICAgICAgaWQ9InBhdGgtZWZmZWN0MTkiCiAgICAgICBpc192aXNpYmxlPSJ0cnVlIgogICAgICAgbHBldmVyc2lvbj0iMSIgLz48aW5rc2NhcGU6cGF0aC1lZmZlY3QKICAgICAgIGVmZmVjdD0ic3Bpcm8iCiAgICAgICBpZD0icGF0aC1lZmZlY3QxOCIKICAgICAgIGlzX3Zpc2libGU9InRydWUiCiAgICAgICBscGV2ZXJzaW9uPSIxIiAvPjxpbmtzY2FwZTpwYXRoLWVmZmVjdAogICAgICAgZWZmZWN0PSJzcGlybyIKICAgICAgIGlkPSJwYXRoLWVmZmVjdDUiCiAgICAgICBpc192aXNpYmxlPSJ0cnVlIgogICAgICAgbHBldmVyc2lvbj0iMSIgLz48aW5rc2NhcGU6cGF0aC1lZmZlY3QKICAgICAgIGVmZmVjdD0ic3Bpcm8iCiAgICAgICBpZD0icGF0aC1lZmZlY3Q0IgogICAgICAgaXNfdmlzaWJsZT0idHJ1ZSIKICAgICAgIGxwZXZlcnNpb249IjEiIC8+PGlua3NjYXBlOnBhdGgtZWZmZWN0CiAgICAgICBlZmZlY3Q9InNwaXJvIgogICAgICAgaWQ9InBhdGgtZWZmZWN0MSIKICAgICAgIGlzX3Zpc2libGU9InRydWUiCiAgICAgICBscGV2ZXJzaW9uPSIxIiAvPjxpbmtzY2FwZTpwYXRoLWVmZmVjdAogICAgICAgZWZmZWN0PSJzcGlybyIKICAgICAgIGlkPSJwYXRoLWVmZmVjdDUyIgogICAgICAgaXNfdmlzaWJsZT0idHJ1ZSIKICAgICAgIGxwZXZlcnNpb249IjEiIC8+PGlua3NjYXBlOnBhdGgtZWZmZWN0CiAgICAgICBlZmZlY3Q9InNwaXJvIgogICAgICAgaWQ9InBhdGgtZWZmZWN0NTEiCiAgICAgICBpc192aXNpYmxlPSJ0cnVlIgogICAgICAgbHBldmVyc2lvbj0iMSIgLz48aW5rc2NhcGU6cGF0aC1lZmZlY3QKICAgICAgIGVmZmVjdD0ic3Bpcm8iCiAgICAgICBpZD0icGF0aC1lZmZlY3Q1MCIKICAgICAgIGlzX3Zpc2libGU9InRydWUiCiAgICAgICBscGV2ZXJzaW9uPSIxIiAvPjxpbmtzY2FwZTpwYXRoLWVmZmVjdAogICAgICAgZWZmZWN0PSJzcGlybyIKICAgICAgIGlkPSJwYXRoLWVmZmVjdDQ5IgogICAgICAgaXNfdmlzaWJsZT0idHJ1ZSIKICAgICAgIGxwZXZlcnNpb249IjEiIC8+PGlua3NjYXBlOnBhdGgtZWZmZWN0CiAgICAgICBlZmZlY3Q9InNwaXJvIgogICAgICAgaWQ9InBhdGgtZWZmZWN0NDgiCiAgICAgICBpc192aXNpYmxlPSJ0cnVlIgogICAgICAgbHBldmVyc2lvbj0iMSIgLz48aW5rc2NhcGU6cGF0aC1lZmZlY3QKICAgICAgIGVmZmVjdD0ic3Bpcm8iCiAgICAgICBpZD0icGF0aC1lZmZlY3Q0NyIKICAgICAgIGlzX3Zpc2libGU9InRydWUiCiAgICAgICBscGV2ZXJzaW9uPSIxIiAvPjxpbmtzY2FwZTpwYXRoLWVmZmVjdAogICAgICAgZWZmZWN0PSJzcGlybyIKICAgICAgIGlkPSJwYXRoLWVmZmVjdDQ2IgogICAgICAgaXNfdmlzaWJsZT0idHJ1ZSIKICAgICAgIGxwZXZlcnNpb249IjEiIC8+PGlua3NjYXBlOnBhdGgtZWZmZWN0CiAgICAgICBlZmZlY3Q9InNwaXJvIgogICAgICAgaWQ9InBhdGgtZWZmZWN0NDUiCiAgICAgICBpc192aXNpYmxlPSJ0cnVlIgogICAgICAgbHBldmVyc2lvbj0iMSIgLz48aW5rc2NhcGU6cGF0aC1lZmZlY3QKICAgICAgIGVmZmVjdD0ic3Bpcm8iCiAgICAgICBpZD0icGF0aC1lZmZlY3Q0NCIKICAgICAgIGlzX3Zpc2libGU9InRydWUiCiAgICAgICBscGV2ZXJzaW9uPSIxIiAvPjxpbmtzY2FwZTpwYXRoLWVmZmVjdAogICAgICAgZWZmZWN0PSJzcGlybyIKICAgICAgIGlkPSJwYXRoLWVmZmVjdDQzIgogICAgICAgaXNfdmlzaWJsZT0idHJ1ZSIKICAgICAgIGxwZXZlcnNpb249IjEiIC8+PGlua3NjYXBlOnBhdGgtZWZmZWN0CiAgICAgICBlZmZlY3Q9InNwaXJvIgogICAgICAgaWQ9InBhdGgtZWZmZWN0NDIiCiAgICAgICBpc192aXNpYmxlPSJ0cnVlIgogICAgICAgbHBldmVyc2lvbj0iMSIgLz48aW5rc2NhcGU6cGF0aC1lZmZlY3QKICAgICAgIGVmZmVjdD0ic3Bpcm8iCiAgICAgICBpZD0icGF0aC1lZmZlY3Q0MSIKICAgICAgIGlzX3Zpc2libGU9InRydWUiCiAgICAgICBscGV2ZXJzaW9uPSIxIiAvPjxpbmtzY2FwZTpwYXRoLWVmZmVjdAogICAgICAgZWZmZWN0PSJzcGlybyIKICAgICAgIGlkPSJwYXRoLWVmZmVjdDQwIgogICAgICAgaXNfdmlzaWJsZT0idHJ1ZSIKICAgICAgIGxwZXZlcnNpb249IjEiIC8+PGlua3NjYXBlOnBhdGgtZWZmZWN0CiAgICAgICBlZmZlY3Q9InNwaXJvIgogICAgICAgaWQ9InBhdGgtZWZmZWN0MzkiCiAgICAgICBpc192aXNpYmxlPSJ0cnVlIgogICAgICAgbHBldmVyc2lvbj0iMSIgLz48aW5rc2NhcGU6cGF0aC1lZmZlY3QKICAgICAgIGVmZmVjdD0ic3Bpcm8iCiAgICAgICBpZD0icGF0aC1lZmZlY3QzOCIKICAgICAgIGlzX3Zpc2libGU9InRydWUiCiAgICAgICBscGV2ZXJzaW9uPSIxIiAvPjxpbmtzY2FwZTpwYXRoLWVmZmVjdAogICAgICAgZWZmZWN0PSJzcGlybyIKICAgICAgIGlkPSJwYXRoLWVmZmVjdDM3IgogICAgICAgaXNfdmlzaWJsZT0idHJ1ZSIKICAgICAgIGxwZXZlcnNpb249IjEiIC8+PGlua3NjYXBlOnBhdGgtZWZmZWN0CiAgICAgICBlZmZlY3Q9InNwaXJvIgogICAgICAgaWQ9InBhdGgtZWZmZWN0MzYiCiAgICAgICBpc192aXNpYmxlPSJ0cnVlIgogICAgICAgbHBldmVyc2lvbj0iMSIgLz48aW5rc2NhcGU6cGF0aC1lZmZlY3QKICAgICAgIGVmZmVjdD0ic3Bpcm8iCiAgICAgICBpZD0icGF0aC1lZmZlY3QzNSIKICAgICAgIGlzX3Zpc2libGU9InRydWUiCiAgICAgICBscGV2ZXJzaW9uPSIxIiAvPjxpbmtzY2FwZTpwYXRoLWVmZmVjdAogICAgICAgZWZmZWN0PSJzcGlybyIKICAgICAgIGlkPSJwYXRoLWVmZmVjdDM0IgogICAgICAgaXNfdmlzaWJsZT0idHJ1ZSIKICAgICAgIGxwZXZlcnNpb249IjEiIC8+PGlua3NjYXBlOnBhdGgtZWZmZWN0CiAgICAgICBlZmZlY3Q9InNwaXJvIgogICAgICAgaWQ9InBhdGgtZWZmZWN0MzMiCiAgICAgICBpc192aXNpYmxlPSJ0cnVlIgogICAgICAgbHBldmVyc2lvbj0iMSIgLz48aW5rc2NhcGU6cGF0aC1lZmZlY3QKICAgICAgIGVmZmVjdD0ic3Bpcm8iCiAgICAgICBpZD0icGF0aC1lZmZlY3QzMiIKICAgICAgIGlzX3Zpc2libGU9InRydWUiCiAgICAgICBscGV2ZXJzaW9uPSIxIiAvPjxpbmtzY2FwZTpwYXRoLWVmZmVjdAogICAgICAgZWZmZWN0PSJzcGlybyIKICAgICAgIGlkPSJwYXRoLWVmZmVjdDMxIgogICAgICAgaXNfdmlzaWJsZT0idHJ1ZSIKICAgICAgIGxwZXZlcnNpb249IjEiIC8+PGlua3NjYXBlOnBhdGgtZWZmZWN0CiAgICAgICBlZmZlY3Q9InNwaXJvIgogICAgICAgaWQ9InBhdGgtZWZmZWN0MzAiCiAgICAgICBpc192aXNpYmxlPSJ0cnVlIgogICAgICAgbHBldmVyc2lvbj0iMSIgLz48aW5rc2NhcGU6cGF0aC1lZmZlY3QKICAgICAgIGVmZmVjdD0ic3Bpcm8iCiAgICAgICBpZD0icGF0aC1lZmZlY3QyOSIKICAgICAgIGlzX3Zpc2libGU9InRydWUiCiAgICAgICBscGV2ZXJzaW9uPSIxIiAvPjxpbmtzY2FwZTpwYXRoLWVmZmVjdAogICAgICAgZWZmZWN0PSJzcGlybyIKICAgICAgIGlkPSJwYXRoLWVmZmVjdDI4IgogICAgICAgaXNfdmlzaWJsZT0idHJ1ZSIKICAgICAgIGxwZXZlcnNpb249IjEiIC8+PGlua3NjYXBlOnBhdGgtZWZmZWN0CiAgICAgICBlZmZlY3Q9InNwaXJvIgogICAgICAgaWQ9InBhdGgtZWZmZWN0MTciCiAgICAgICBpc192aXNpYmxlPSJ0cnVlIgogICAgICAgbHBldmVyc2lvbj0iMSIgLz48aW5rc2NhcGU6cGF0aC1lZmZlY3QKICAgICAgIGVmZmVjdD0ic3Bpcm8iCiAgICAgICBpZD0icGF0aC1lZmZlY3QzIgogICAgICAgaXNfdmlzaWJsZT0idHJ1ZSIKICAgICAgIGxwZXZlcnNpb249IjEiIC8+PGlua3NjYXBlOnBhdGgtZWZmZWN0CiAgICAgICBlZmZlY3Q9InNwaXJvIgogICAgICAgaWQ9InBhdGgtZWZmZWN0MiIKICAgICAgIGlzX3Zpc2libGU9InRydWUiCiAgICAgICBscGV2ZXJzaW9uPSIxIiAvPjwvZGVmcz48ZwogICAgIGlua3NjYXBlOmdyb3VwbW9kZT0ibGF5ZXIiCiAgICAgaWQ9ImxheWVyMiIKICAgICBpbmtzY2FwZTpsYWJlbD0i0KHQu9C+0LkgMiIKICAgICBzdHlsZT0iZGlzcGxheTppbmxpbmU7ZmlsbDojMjVmYjAwO2ZpbGwtb3BhY2l0eToxO3N0cm9rZTojMDAwMDAwO3N0cm9rZS1vcGFjaXR5OjEiPjxwYXRoCiAgICAgICBzdHlsZT0iZmlsbDojMjVmYjAwO2ZpbGwtb3BhY2l0eToxO2ZpbGwtcnVsZTpldmVub2RkO3N0cm9rZTojMDAwMDAwO3N0cm9rZS13aWR0aDowLjI2NTYxNnB4O3N0cm9rZS1saW5lY2FwOmJ1dHQ7c3Ryb2tlLWxpbmVqb2luOm1pdGVyO3N0cm9rZS1vcGFjaXR5OjEiCiAgICAgICBkPSJtIDE1Mi43ODQxNiw0OS4yNjQ4IDAuMTM0OTMsMTkuNTQ2NTg5IgogICAgICAgaWQ9InBhdGg0IgogICAgICAgaW5rc2NhcGU6Y29ubmVjdG9yLXR5cGU9InBvbHlsaW5lIgogICAgICAgaW5rc2NhcGU6Y29ubmVjdG9yLWN1cnZhdHVyZT0iMCIgLz48cGF0aAogICAgICAgc3R5bGU9ImZpbGw6IzI1ZmIwMDtmaWxsLW9wYWNpdHk6MTtmaWxsLXJ1bGU6ZXZlbm9kZDtzdHJva2U6IzAwMDAwMDtzdHJva2Utd2lkdGg6MC4yNjQ1ODNweDtzdHJva2UtbGluZWNhcDpidXR0O3N0cm9rZS1saW5lam9pbjptaXRlcjtzdHJva2Utb3BhY2l0eToxIgogICAgICAgZD0ibSAxNTIuOTQxNjEsNjQuNDQ3Mzc0IDEwLjUyNzUzLC0wLjA2NzQ4IgogICAgICAgaWQ9InBhdGg2IgogICAgICAgaW5rc2NhcGU6Y29ubmVjdG9yLXR5cGU9InBvbHlsaW5lIgogICAgICAgaW5rc2NhcGU6Y29ubmVjdG9yLWN1cnZhdHVyZT0iMCIgLz48cGF0aAogICAgICAgc3R5bGU9ImZpbGw6IzI1ZmIwMDtmaWxsLW9wYWNpdHk6MTtmaWxsLXJ1bGU6ZXZlbm9kZDtzdHJva2U6IzAwMDAwMDtzdHJva2Utd2lkdGg6MC4yNjQ1ODNweDtzdHJva2UtbGluZWNhcDpidXR0O3N0cm9rZS1saW5lam9pbjptaXRlcjtzdHJva2Utb3BhY2l0eToxIgogICAgICAgZD0ibSAxNjMuMzc5MTYsNjYuMjAxOTY0IC0wLjA0NSwtMS43NTQ1OSIKICAgICAgIGlkPSJwYXRoNyIKICAgICAgIGlua3NjYXBlOmNvbm5lY3Rvci10eXBlPSJwb2x5bGluZSIKICAgICAgIGlua3NjYXBlOmNvbm5lY3Rvci1jdXJ2YXR1cmU9IjAiIC8+PHBhdGgKICAgICAgIHN0eWxlPSJmaWxsOiMyNWZiMDA7ZmlsbC1vcGFjaXR5OjE7ZmlsbC1ydWxlOmV2ZW5vZGQ7c3Ryb2tlOiMwMDAwMDA7c3Ryb2tlLXdpZHRoOjAuMjY0NTgzcHg7c3Ryb2tlLWxpbmVjYXA6YnV0dDtzdHJva2UtbGluZWpvaW46bWl0ZXI7c3Ryb2tlLW9wYWNpdHk6MSIKICAgICAgIGQ9Ik0gMTg3LjI0NjA1LDY1Ljg2NDU0MSAxNjMuNDQ2NjQsNjYuMDQ0NSIKICAgICAgIGlkPSJwYXRoOCIKICAgICAgIGlua3NjYXBlOmNvbm5lY3Rvci10eXBlPSJwb2x5bGluZSIKICAgICAgIGlua3NjYXBlOmNvbm5lY3Rvci1jdXJ2YXR1cmU9IjAiIC8+PHBhdGgKICAgICAgIHN0eWxlPSJkaXNwbGF5OmlubGluZTtmaWxsOiMyNWZiMDA7ZmlsbC1vcGFjaXR5OjE7ZmlsbC1ydWxlOmV2ZW5vZGQ7c3Ryb2tlOiMwMDAwMDA7c3Ryb2tlLXdpZHRoOjAuMjY0ODA2cHg7c3Ryb2tlLWxpbmVjYXA6YnV0dDtzdHJva2UtbGluZWpvaW46bWl0ZXI7c3Ryb2tlLW9wYWNpdHk6MSIKICAgICAgIGQ9Im0gMTUyLjY1MzM2LDQ5LjI2MzQzNiA1MC4xNTkwNCwtMC4wODk5NyIKICAgICAgIGlkPSJwYXRoOSIKICAgICAgIGlua3NjYXBlOmNvbm5lY3Rvci10eXBlPSJwb2x5bGluZSIKICAgICAgIGlua3NjYXBlOmNvbm5lY3Rvci1jdXJ2YXR1cmU9IjAiIC8+PHBhdGgKICAgICAgIHN0eWxlPSJmaWxsOiMyNWZiMDA7ZmlsbC1vcGFjaXR5OjE7ZmlsbC1ydWxlOmV2ZW5vZGQ7c3Ryb2tlOiMwMDAwMDA7c3Ryb2tlLXdpZHRoOjAuMjY0NTgzcHg7c3Ryb2tlLWxpbmVjYXA6YnV0dDtzdHJva2UtbGluZWpvaW46bWl0ZXI7c3Ryb2tlLW9wYWNpdHk6MSIKICAgICAgIGQ9Im0gMTUyLjQ2OTIyLDY4Ljc4ODg1NiAwLjA0NSwxMC43MDc0ODYiCiAgICAgICBpZD0icGF0aDEwIgogICAgICAgaW5rc2NhcGU6Y29ubmVjdG9yLXR5cGU9InBvbHlsaW5lIgogICAgICAgaW5rc2NhcGU6Y29ubmVjdG9yLWN1cnZhdHVyZT0iMCIgLz48cGF0aAogICAgICAgc3R5bGU9ImZpbGw6IzI1ZmIwMDtmaWxsLW9wYWNpdHk6MTtmaWxsLXJ1bGU6ZXZlbm9kZDtzdHJva2U6IzAwMDAwMDtzdHJva2Utd2lkdGg6MC4yNjQ1ODNweDtzdHJva2UtbGluZWNhcDpidXR0O3N0cm9rZS1saW5lam9pbjptaXRlcjtzdHJva2Utb3BhY2l0eToxIgogICAgICAgZD0iTSAxNzQuNDY5MDUsNjYuMDIyMDA1IFYgNzkuMzYxMzc2IgogICAgICAgaWQ9InBhdGgxMSIKICAgICAgIGlua3NjYXBlOmNvbm5lY3Rvci10eXBlPSJwb2x5bGluZSIKICAgICAgIGlua3NjYXBlOmNvbm5lY3Rvci1jdXJ2YXR1cmU9IjAiIC8+PHBhdGgKICAgICAgIHN0eWxlPSJmaWxsOiMyNWZiMDA7ZmlsbC1vcGFjaXR5OjE7ZmlsbC1ydWxlOmV2ZW5vZGQ7c3Ryb2tlOiMwMDAwMDA7c3Ryb2tlLXdpZHRoOjAuMjY5MjM3cHg7c3Ryb2tlLWxpbmVjYXA6YnV0dDtzdHJva2UtbGluZWpvaW46bWl0ZXI7c3Ryb2tlLW9wYWNpdHk6MSIKICAgICAgIGQ9Im0gMTUzLjA1MDgsNjguNzMwNTczIC0yOS4zMDMzNCwwLjA0NzY5IgogICAgICAgaWQ9InBhdGgxMiIKICAgICAgIGlua3NjYXBlOmNvbm5lY3Rvci10eXBlPSJwb2x5bGluZSIKICAgICAgIGlua3NjYXBlOmNvbm5lY3Rvci1jdXJ2YXR1cmU9IjAiIC8+PHBhdGgKICAgICAgIHN0eWxlPSJmaWxsOiMyNWZiMDA7ZmlsbC1vcGFjaXR5OjE7ZmlsbC1ydWxlOmV2ZW5vZGQ7c3Ryb2tlOiMwMDAwMDA7c3Ryb2tlLXdpZHRoOjAuMjY0NTgzcHg7c3Ryb2tlLWxpbmVjYXA6YnV0dDtzdHJva2UtbGluZWpvaW46bWl0ZXI7c3Ryb2tlLW9wYWNpdHk6MSIKICAgICAgIGQ9Im0gMTQ2Ljg3NzU3LDY4LjczMDU1OCAtMC4wMzE4LC0xOS40MjE0MzMiCiAgICAgICBpZD0icGF0aDEzIgogICAgICAgaW5rc2NhcGU6Y29ubmVjdG9yLXR5cGU9InBvbHlsaW5lIgogICAgICAgaW5rc2NhcGU6Y29ubmVjdG9yLWN1cnZhdHVyZT0iMCIgLz48cGF0aAogICAgICAgc3R5bGU9ImZpbGw6IzI1ZmIwMDtmaWxsLW9wYWNpdHk6MTtmaWxsLXJ1bGU6ZXZlbm9kZDtzdHJva2U6IzAwMDAwMDtzdHJva2Utd2lkdGg6MC4yNjQ4MThweDtzdHJva2UtbGluZWNhcDpidXR0O3N0cm9rZS1saW5lam9pbjptaXRlcjtzdHJva2Utb3BhY2l0eToxIgogICAgICAgZD0ibSAxMTguNDUzMjQsNDkuNDUyMjc5IDI4LjUyMzczLC0wLjA5NTQ0IgogICAgICAgaWQ9InBhdGgxNCIKICAgICAgIGlua3NjYXBlOmNvbm5lY3Rvci10eXBlPSJwb2x5bGluZSIKICAgICAgIGlua3NjYXBlOmNvbm5lY3Rvci1jdXJ2YXR1cmU9IjAiIC8+PHBhdGgKICAgICAgIHN0eWxlPSJmaWxsOiMyNWZiMDA7ZmlsbC1vcGFjaXR5OjE7ZmlsbC1ydWxlOmV2ZW5vZGQ7c3Ryb2tlOiMwMDAwMDA7c3Ryb2tlLXdpZHRoOjAuMjY0NTgzcHg7c3Ryb2tlLWxpbmVjYXA6YnV0dDtzdHJva2UtbGluZWpvaW46bWl0ZXI7c3Ryb2tlLW9wYWNpdHk6MSIKICAgICAgIGQ9Im0gMTA3LjU5MjI1LDY2LjY1MTg1NiAxNi4yMTg2OSwtMC4wNjc0OCIKICAgICAgIGlkPSJwYXRoMTUiCiAgICAgICBpbmtzY2FwZTpjb25uZWN0b3ItdHlwZT0icG9seWxpbmUiCiAgICAgICBpbmtzY2FwZTpjb25uZWN0b3ItY3VydmF0dXJlPSIwIiAvPjxwYXRoCiAgICAgICBzdHlsZT0iZmlsbDojMjVmYjAwO2ZpbGwtb3BhY2l0eToxO2ZpbGwtcnVsZTpldmVub2RkO3N0cm9rZTojMDAwMDAwO3N0cm9rZS13aWR0aDowLjI2NDU4M3B4O3N0cm9rZS1saW5lY2FwOmJ1dHQ7c3Ryb2tlLWxpbmVqb2luOm1pdGVyO3N0cm9rZS1vcGFjaXR5OjEiCiAgICAgICBkPSJtIDEyMy43MjA5Niw0OS4zNzU5MTEgMC4wNDUsMjkuODcyOTkiCiAgICAgICBpZD0icGF0aDE2IgogICAgICAgaW5rc2NhcGU6Y29ubmVjdG9yLXR5cGU9InBvbHlsaW5lIgogICAgICAgaW5rc2NhcGU6Y29ubmVjdG9yLWN1cnZhdHVyZT0iMCIgLz48cGF0aAogICAgICAgc3R5bGU9ImZpbGw6IzI1ZmIwMDtmaWxsLW9wYWNpdHk6MTtmaWxsLXJ1bGU6ZXZlbm9kZDtzdHJva2U6IzAwMDAwMDtzdHJva2Utd2lkdGg6MC4yNjUzNTFweDtzdHJva2UtbGluZWNhcDpidXR0O3N0cm9rZS1saW5lam9pbjptaXRlcjtzdHJva2Utb3BhY2l0eToxIgogICAgICAgZD0iTSAyMDIuNzI0MTIsNDkuMzA1MzQ2IDIwMi41NDkxNywxNy42NTU4MjIiCiAgICAgICBpZD0icGF0aDE5IgogICAgICAgaW5rc2NhcGU6Y29ubmVjdG9yLXR5cGU9InBvbHlsaW5lIgogICAgICAgaW5rc2NhcGU6Y29ubmVjdG9yLWN1cnZhdHVyZT0iMCIgLz48cGF0aAogICAgICAgc3R5bGU9ImZpbGw6IzI1ZmIwMDtmaWxsLW9wYWNpdHk6MTtmaWxsLXJ1bGU6ZXZlbm9kZDtzdHJva2U6IzAwMDAwMDtzdHJva2Utd2lkdGg6MC4yNjQ1ODNweDtzdHJva2UtbGluZWNhcDpidXR0O3N0cm9rZS1saW5lam9pbjptaXRlcjtzdHJva2Utb3BhY2l0eToxIgogICAgICAgZD0iTSAxODQuMjc2NzUsNDEuMjU1MzE3IDE4NC4wNzQzLDE3LjM0MzQzIgogICAgICAgaWQ9InBhdGgyMCIKICAgICAgIGlua3NjYXBlOmNvbm5lY3Rvci10eXBlPSJwb2x5bGluZSIKICAgICAgIGlua3NjYXBlOmNvbm5lY3Rvci1jdXJ2YXR1cmU9IjAiIC8+PHBhdGgKICAgICAgIHN0eWxlPSJmaWxsOiMyNWZiMDA7ZmlsbC1vcGFjaXR5OjE7ZmlsbC1ydWxlOmV2ZW5vZGQ7c3Ryb2tlOiMwMDAwMDA7c3Ryb2tlLXdpZHRoOjAuMjY0NTgzcHg7c3Ryb2tlLWxpbmVjYXA6YnV0dDtzdHJva2UtbGluZWpvaW46bWl0ZXI7c3Ryb2tlLW9wYWNpdHk6MSIKICAgICAgIGQ9Im0gMTY1Ljc4NjA5LDQxLjQ1Nzc3MSAtMC40MDQ5LC0yNC4yOTQyOTkiCiAgICAgICBpZD0icGF0aDIxIgogICAgICAgaW5rc2NhcGU6Y29ubmVjdG9yLXR5cGU9InBvbHlsaW5lIgogICAgICAgaW5rc2NhcGU6Y29ubmVjdG9yLWN1cnZhdHVyZT0iMCIgLz48cGF0aAogICAgICAgc3R5bGU9ImZpbGw6IzI1ZmIwMDtmaWxsLW9wYWNpdHk6MTtmaWxsLXJ1bGU6ZXZlbm9kZDtzdHJva2U6IzAwMDAwMDtzdHJva2Utd2lkdGg6MC4yNjQ1ODNweDtzdHJva2UtbGluZWNhcDpidXR0O3N0cm9rZS1saW5lam9pbjptaXRlcjtzdHJva2Utb3BhY2l0eToxIgogICAgICAgZD0iTSAxNDcuMDI1NDksNDEuNjE1MjMyIDE0Ni42NjU1OCwxNy4zMjA5MzUiCiAgICAgICBpZD0icGF0aDIyIgogICAgICAgaW5rc2NhcGU6Y29ubmVjdG9yLXR5cGU9InBvbHlsaW5lIgogICAgICAgaW5rc2NhcGU6Y29ubmVjdG9yLWN1cnZhdHVyZT0iMCIgLz48cGF0aAogICAgICAgc3R5bGU9ImZpbGw6IzI1ZmIwMDtmaWxsLW9wYWNpdHk6MTtmaWxsLXJ1bGU6ZXZlbm9kZDtzdHJva2U6IzAwMDAwMDtzdHJva2Utd2lkdGg6MC4yNjQ1ODNweDtzdHJva2UtbGluZWNhcDpidXR0O3N0cm9rZS1saW5lam9pbjptaXRlcjtzdHJva2Utb3BhY2l0eToxIgogICAgICAgZD0iTSAxMjguMjY0OSw0MS43Mjc3MDcgMTI3Ljk3MjQ3LDE4LjI2NTcxMyIKICAgICAgIGlkPSJwYXRoMjMiCiAgICAgICBpbmtzY2FwZTpjb25uZWN0b3ItdHlwZT0icG9seWxpbmUiCiAgICAgICBpbmtzY2FwZTpjb25uZWN0b3ItY3VydmF0dXJlPSIwIiAvPjxwYXRoCiAgICAgICBzdHlsZT0iZmlsbDojMjVmYjAwO2ZpbGwtb3BhY2l0eToxO2ZpbGwtcnVsZTpldmVub2RkO3N0cm9rZTojMDAwMDAwO3N0cm9rZS13aWR0aDowLjI2NDU4M3B4O3N0cm9rZS1saW5lY2FwOmJ1dHQ7c3Ryb2tlLWxpbmVqb2luOm1pdGVyO3N0cm9rZS1vcGFjaXR5OjEiCiAgICAgICBkPSJNIDEwOS40NTkzMSw0MS43NTAyMDIgMTA5LjMyNDM0LDE3LjkwNTc5OCIKICAgICAgIGlkPSJwYXRoMjUiCiAgICAgICBpbmtzY2FwZTpjb25uZWN0b3ItdHlwZT0icG9seWxpbmUiCiAgICAgICBpbmtzY2FwZTpjb25uZWN0b3ItY3VydmF0dXJlPSIwIiAvPjxwYXRoCiAgICAgICBzdHlsZT0iZmlsbDojMjVmYjAwO2ZpbGwtb3BhY2l0eToxO2ZpbGwtcnVsZTpldmVub2RkO3N0cm9rZTojMDAwMDAwO3N0cm9rZS13aWR0aDowLjI2NDY2N3B4O3N0cm9rZS1saW5lY2FwOmJ1dHQ7c3Ryb2tlLWxpbmVqb2luOm1pdGVyO3N0cm9rZS1vcGFjaXR5OjEiCiAgICAgICBkPSJtIDk3Ljg1MjAzMyw0MS45OTA2NTUgLTAuMzE0OTIsLTIzLjc5MjQzIgogICAgICAgaWQ9InBhdGgyNiIKICAgICAgIGlua3NjYXBlOmNvbm5lY3Rvci10eXBlPSJwb2x5bGluZSIKICAgICAgIGlua3NjYXBlOmNvbm5lY3Rvci1jdXJ2YXR1cmU9IjAiIC8+PHBhdGgKICAgICAgIHN0eWxlPSJmaWxsOiMyNWZiMDA7c3Ryb2tlOiMwMDAwMDA7c3Ryb2tlLXdpZHRoOjAuMjY0OTk5O3N0cm9rZS1kYXNoYXJyYXk6bm9uZTtzdHJva2Utb3BhY2l0eToxO2ZpbGwtb3BhY2l0eToxIgogICAgICAgZD0iTSA1Mi40MzUxOTYsNTEuMjIwNDggSCAzMC4xODc5MTUiCiAgICAgICBpZD0icGF0aDI5IgogICAgICAgaW5rc2NhcGU6cGF0aC1lZmZlY3Q9IiNwYXRoLWVmZmVjdDI5IgogICAgICAgaW5rc2NhcGU6b3JpZ2luYWwtZD0iTSA1Mi40MzUxOTYsNTEuMjIwNDggSCAzMC4xODc5MTUiIC8+PHBhdGgKICAgICAgIHN0eWxlPSJmaWxsOiMyNWZiMDA7ZmlsbC1vcGFjaXR5OjE7c3Ryb2tlOiMwMDAwMDA7c3Ryb2tlLXdpZHRoOjAuMjY0OTk5O3N0cm9rZS1kYXNoYXJyYXk6bm9uZTtzdHJva2Utb3BhY2l0eToxIgogICAgICAgZD0ibSA1Mi4zOTAyMDYsNTEuMTk3OTg2IDAuODIzODg2LDU1LjQyOTAyNCIKICAgICAgIGlkPSJwYXRoMzAiCiAgICAgICBpbmtzY2FwZTpwYXRoLWVmZmVjdD0iI3BhdGgtZWZmZWN0MzAiCiAgICAgICBpbmtzY2FwZTpvcmlnaW5hbC1kPSJtIDUyLjM5MDIwNiw1MS4xOTc5ODYgMC44MjM4ODYsNTUuNDI5MDI0IgogICAgICAgdHJhbnNmb3JtPSJtYXRyaXgoMC45OTk5Mzg1NiwwLDAsMS4wMDQwODQ0LDAuMDAzMjQ0LC0wLjMxNzY1ODQpIiAvPjxwYXRoCiAgICAgICBzdHlsZT0iZmlsbDojMjVmYjAwO2ZpbGwtb3BhY2l0eToxO3N0cm9rZTojMDAwMDAwO3N0cm9rZS13aWR0aDowLjI2NDk5OTtzdHJva2UtZGFzaGFycmF5Om5vbmU7c3Ryb2tlLW9wYWNpdHk6MSIKICAgICAgIGQ9Ik0gNTMuMjY5NzYzLDEwNi42MTkwNiBIIDMwLjI1MzUzNSIKICAgICAgIGlkPSJwYXRoMzEiCiAgICAgICBpbmtzY2FwZTpwYXRoLWVmZmVjdD0iI3BhdGgtZWZmZWN0MzEiCiAgICAgICBpbmtzY2FwZTpvcmlnaW5hbC1kPSJNIDUzLjI2OTc2MywxMDYuNjE5MDYgSCAzMC4yNTM1MzUiCiAgICAgICB0cmFuc2Zvcm09Im1hdHJpeCgxLjAwMzE0MzMsMCwwLDEsLTAuMDk1MDk2MDYsMCkiIC8+PHBhdGgKICAgICAgIHN0eWxlPSJmaWxsOiMyNWZiMDA7c3Ryb2tlOiMwMDAwMDA7c3Ryb2tlLXdpZHRoOjAuMjY0OTk5O3N0cm9rZS1kYXNoYXJyYXk6bm9uZTtzdHJva2Utb3BhY2l0eToxO2ZpbGwtb3BhY2l0eToxIgogICAgICAgZD0ibSA1Mi45Njc1NDUsOTIuOTA3OTM5IC0yMi42MDI2NjYsMC4wNjM2MiIKICAgICAgIGlkPSJwYXRoMzIiCiAgICAgICBpbmtzY2FwZTpwYXRoLWVmZmVjdD0iI3BhdGgtZWZmZWN0MzIiCiAgICAgICBpbmtzY2FwZTpvcmlnaW5hbC1kPSJtIDUyLjk2NzU0NSw5Mi45MDc5MzkgLTIyLjYwMjY2NiwwLjA2MzYyIiAvPjxwYXRoCiAgICAgICBzdHlsZT0iZmlsbDojMjVmYjAwO3N0cm9rZTojMDAwMDAwO3N0cm9rZS13aWR0aDowLjI2NDk5OTtzdHJva2UtZGFzaGFycmF5Om5vbmU7c3Ryb2tlLW9wYWNpdHk6MTtmaWxsLW9wYWNpdHk6MSIKICAgICAgIGQ9Ik0gNTIuNzYwNzY2LDc5LjA2OTU2OSAzMC4xNzQwMDQsNzguOTc0MTM0IgogICAgICAgaWQ9InBhdGgzMyIKICAgICAgIGlua3NjYXBlOnBhdGgtZWZmZWN0PSIjcGF0aC1lZmZlY3QzMyIKICAgICAgIGlua3NjYXBlOm9yaWdpbmFsLWQ9Ik0gNTIuNzYwNzY2LDc5LjA2OTU2OSAzMC4xNzQwMDQsNzguOTc0MTM0IiAvPjxwYXRoCiAgICAgICBzdHlsZT0iZmlsbDojMjVmYjAwO3N0cm9rZTojMDAwMDAwO3N0cm9rZS13aWR0aDowLjI2NDk5OTtzdHJva2UtZGFzaGFycmF5Om5vbmU7c3Ryb2tlLW9wYWNpdHk6MTtmaWxsLW9wYWNpdHk6MSIKICAgICAgIGQ9Ik0gNTIuNTM4MDc5LDY1LjA1NjIzMyAzMC4zODA3ODQsNjUuMjE1Mjk2IgogICAgICAgaWQ9InBhdGgzNCIKICAgICAgIGlua3NjYXBlOnBhdGgtZWZmZWN0PSIjcGF0aC1lZmZlY3QzNCIKICAgICAgIGlua3NjYXBlOm9yaWdpbmFsLWQ9Ik0gNTIuNTM4MDc5LDY1LjA1NjIzMyAzMC4zODA3ODQsNjUuMjE1Mjk2IiAvPjxwYXRoCiAgICAgICBzdHlsZT0iZmlsbDojMjVmYjAwO2ZpbGwtb3BhY2l0eToxO3N0cm9rZTojMDAwMDAwO3N0cm9rZS13aWR0aDowLjI2NDk5OTtzdHJva2UtZGFzaGFycmF5Om5vbmU7c3Ryb2tlLW9wYWNpdHk6MSIKICAgICAgIGQ9Ik0gNTguNjMyNDkxLDUwLjk5NTUzMiBIIDcyLjI5ODAzMyIKICAgICAgIGlkPSJwYXRoMzUiCiAgICAgICBpbmtzY2FwZTpwYXRoLWVmZmVjdD0iI3BhdGgtZWZmZWN0MzUiCiAgICAgICBpbmtzY2FwZTpvcmlnaW5hbC1kPSJNIDU4LjYzMjQ5MSw1MC45OTU1MzIgSCA3Mi4yOTgwMzMiCiAgICAgICB0cmFuc2Zvcm09Im1hdHJpeCgxLjAwMjM0NDUsMCwwLDEsLTAuMTM3NDY2MTMsMCkiIC8+PHBhdGgKICAgICAgIHN0eWxlPSJmaWxsOiMyNWZiMDA7ZmlsbC1vcGFjaXR5OjE7c3Ryb2tlOiMwMDAwMDA7c3Ryb2tlLXdpZHRoOjAuMjY0OTk5O3N0cm9rZS1kYXNoYXJyYXk6bm9uZTtzdHJva2Utb3BhY2l0eToxIgogICAgICAgZD0ibSA1OC43NTYyMTEsNTEuMDA2Nzc5IDAuOTIyMjg0LDU1LjcwODE4MSIKICAgICAgIGlkPSJwYXRoMzYiCiAgICAgICBpbmtzY2FwZTpwYXRoLWVmZmVjdD0iI3BhdGgtZWZmZWN0MzYiCiAgICAgICBpbmtzY2FwZTpvcmlnaW5hbC1kPSJtIDU4Ljc1NjIxMSw1MS4wMDY3NzkgMC45MjIyODQsNTUuNzA4MTgxIgogICAgICAgdHJhbnNmb3JtPSJtYXRyaXgoMS4wMDAwMDU3LDAsMCwwLjk5OTYxMDMxLC0zLjM2MTg4ODZlLTQsMC4wMTk4Nzk1NCkiIC8+PHBhdGgKICAgICAgIHN0eWxlPSJmaWxsOiMyNWZiMDA7c3Ryb2tlOiMwMDAwMDA7c3Ryb2tlLXdpZHRoOjAuMjY0OTk5O3N0cm9rZS1kYXNoYXJyYXk6bm9uZTtzdHJva2Utb3BhY2l0eToxO2ZpbGwtb3BhY2l0eToxIgogICAgICAgZD0ibSA1OS43MDA5OSwxMDYuNTU3NDkgOC4xNjU1ODQsMC4wNjc1IgogICAgICAgaWQ9InBhdGgzNyIKICAgICAgIGlua3NjYXBlOnBhdGgtZWZmZWN0PSIjcGF0aC1lZmZlY3QzNyIKICAgICAgIGlua3NjYXBlOm9yaWdpbmFsLWQ9Im0gNTkuNzAwOTksMTA2LjU1NzQ5IDguMTY1NTg0LDAuMDY3NSIgLz48cGF0aAogICAgICAgc3R5bGU9ImZpbGw6IzI1ZmIwMDtzdHJva2U6IzAwMDAwMDtzdHJva2Utd2lkdGg6MC4yNjQ5OTk7c3Ryb2tlLWRhc2hhcnJheTpub25lO3N0cm9rZS1vcGFjaXR5OjE7ZmlsbC1vcGFjaXR5OjEiCiAgICAgICBkPSJtIDU5LjQzMTA1NCw5My40NDMwNzIgaCA3LjcxNTY4OSIKICAgICAgIGlkPSJwYXRoMzgiCiAgICAgICBpbmtzY2FwZTpwYXRoLWVmZmVjdD0iI3BhdGgtZWZmZWN0MzgiCiAgICAgICBpbmtzY2FwZTpvcmlnaW5hbC1kPSJtIDU5LjQzMTA1NCw5My40NDMwNzIgaCA3LjcxNTY4OSIgLz48cGF0aAogICAgICAgc3R5bGU9ImZpbGw6IzI1ZmIwMDtzdHJva2U6IzAwMDAwMDtzdHJva2Utd2lkdGg6MC4yNjQ5OTk7c3Ryb2tlLWRhc2hhcnJheTpub25lO3N0cm9rZS1vcGFjaXR5OjE7ZmlsbC1vcGFjaXR5OjEiCiAgICAgICBkPSJNIDU5LjIyODYsODAuMTQ4NjkxIEggNzIuMjA4MDU2IgogICAgICAgaWQ9InBhdGgzOSIKICAgICAgIGlua3NjYXBlOnBhdGgtZWZmZWN0PSIjcGF0aC1lZmZlY3QzOSIKICAgICAgIGlua3NjYXBlOm9yaWdpbmFsLWQ9Ik0gNTkuMjI4Niw4MC4xNDg2OTEgSCA3Mi4yMDgwNTYiIC8+PHBhdGgKICAgICAgIHN0eWxlPSJmaWxsOiMyNWZiMDA7c3Ryb2tlOiMwMDAwMDA7c3Ryb2tlLXdpZHRoOjAuMjY0OTk5O3N0cm9rZS1kYXNoYXJyYXk6bm9uZTtzdHJva2Utb3BhY2l0eToxO2ZpbGwtb3BhY2l0eToxIgogICAgICAgZD0iTSA3Mi4xOTgxMDUsNTAuOTk1MTggViA2Ni41MTk2MDEiCiAgICAgICBpZD0icGF0aDQwIgogICAgICAgaW5rc2NhcGU6cGF0aC1lZmZlY3Q9IiNwYXRoLWVmZmVjdDQwIgogICAgICAgaW5rc2NhcGU6b3JpZ2luYWwtZD0iTSA3Mi4xOTgxMDUsNTAuOTk1MTggViA2Ni41MTk2MDEiIC8+PHBhdGgKICAgICAgIHN0eWxlPSJmaWxsOiMyNWZiMDA7ZmlsbC1vcGFjaXR5OjE7c3Ryb2tlOiMwMDAwMDA7c3Ryb2tlLXdpZHRoOjAuMjY0OTk5O3N0cm9rZS1kYXNoYXJyYXk6bm9uZTtzdHJva2Utb3BhY2l0eToxIgogICAgICAgZD0ibSA3OS42ODk5MTEsNjYuODM3NzI2IC0wLjI1NDUsLTE4LjY0MjAzMSIKICAgICAgIGlkPSJwYXRoNDEiCiAgICAgICBpbmtzY2FwZTpwYXRoLWVmZmVjdD0iI3BhdGgtZWZmZWN0NDEiCiAgICAgICBpbmtzY2FwZTpvcmlnaW5hbC1kPSJtIDc5LjY4OTkxMSw2Ni44Mzc3MjYgLTAuMjU0NSwtMTguNjQyMDMxIgogICAgICAgdHJhbnNmb3JtPSJtYXRyaXgoMS4wMDAyMDE0LDAsMCwwLjk5MzQ1MzY3LC0wLjAxNjAyNTQ0LDAuNDM3NTAxODQpIiAvPjxwYXRoCiAgICAgICBzdHlsZT0iZmlsbDojMjVmYjAwO2ZpbGwtb3BhY2l0eToxO3N0cm9rZTojMDAwMDAwO3N0cm9rZS13aWR0aDowLjI2NDk5OTtzdHJva2UtZGFzaGFycmF5Om5vbmU7c3Ryb2tlLW9wYWNpdHk6MSIKICAgICAgIGQ9Im0gNzkuNDM1NDExLDQ4LjE5NTY5NSBoIDIwLjM5MTcxIgogICAgICAgaWQ9InBhdGg0MiIKICAgICAgIGlua3NjYXBlOnBhdGgtZWZmZWN0PSIjcGF0aC1lZmZlY3Q0MiIKICAgICAgIGlua3NjYXBlOm9yaWdpbmFsLWQ9Im0gNzkuNDM1NDExLDQ4LjE5NTY5NSBoIDIwLjM5MTcxIgogICAgICAgdHJhbnNmb3JtPSJtYXRyaXgoMS4wMDgzMTIxLDAsMCwxLC0wLjc5MjU2OTczLDApIiAvPjxwYXRoCiAgICAgICBzdHlsZT0iZmlsbDojMjVmYjAwO3N0cm9rZTojMDAwMDAwO3N0cm9rZS13aWR0aDowLjI2NDk5OTtzdHJva2UtZGFzaGFycmF5Om5vbmU7c3Ryb2tlLW9wYWNpdHk6MTtmaWxsLW9wYWNpdHk6MSIKICAgICAgIGQ9Ik0gOTkuNzMxNjg2LDQ4LjIyNzUwNiBWIDY2LjY0Njg1MyIKICAgICAgIGlkPSJwYXRoNDMiCiAgICAgICBpbmtzY2FwZTpwYXRoLWVmZmVjdD0iI3BhdGgtZWZmZWN0NDMiCiAgICAgICBpbmtzY2FwZTpvcmlnaW5hbC1kPSJNIDk5LjczMTY4Niw0OC4yMjc1MDYgViA2Ni42NDY4NTMiIC8+PHBhdGgKICAgICAgIHN0eWxlPSJmaWxsOiMyNWZiMDA7ZmlsbC1vcGFjaXR5OjE7c3Ryb2tlOiMwMDAwMDA7c3Ryb2tlLXdpZHRoOjAuMjY0OTk5O3N0cm9rZS1kYXNoYXJyYXk6bm9uZTtzdHJva2Utb3BhY2l0eToxIgogICAgICAgZD0ibSA1OS41MzY3OTUsMTE2LjE3MDcxIGggOC42MDUyMzciCiAgICAgICBpZD0icGF0aDQ0IgogICAgICAgaW5rc2NhcGU6cGF0aC1lZmZlY3Q9IiNwYXRoLWVmZmVjdDQ0IgogICAgICAgaW5rc2NhcGU6b3JpZ2luYWwtZD0ibSA1OS41MzY3OTUsMTE2LjE3MDcxIGggOC42MDUyMzciCiAgICAgICB0cmFuc2Zvcm09Im1hdHJpeCgxLjAwOTg0ODYsMCwwLDEsLTAuNjcxMTAyMTMsMCkiIC8+PHBhdGgKICAgICAgIHN0eWxlPSJmaWxsOiMyNWZiMDA7c3Ryb2tlOiMwMDAwMDA7c3Ryb2tlLXdpZHRoOjAuMjY0OTk5O3N0cm9rZS1kYXNoYXJyYXk6bm9uZTtzdHJva2Utb3BhY2l0eToxO2ZpbGwtb3BhY2l0eToxIgogICAgICAgZD0ibSA1OS41ODQ1MTMsMTE2LjI3NDEgMC41NzI2MjEsNDcuODEzOTUiCiAgICAgICBpZD0icGF0aDQ1IgogICAgICAgaW5rc2NhcGU6cGF0aC1lZmZlY3Q9IiNwYXRoLWVmZmVjdDQ1IgogICAgICAgaW5rc2NhcGU6b3JpZ2luYWwtZD0ibSA1OS41ODQ1MTMsMTE2LjI3NDEgMC41NzI2MjEsNDcuODEzOTUiIC8+PHBhdGgKICAgICAgIHN0eWxlPSJmaWxsOiMyNWZiMDA7ZmlsbC1vcGFjaXR5OjE7c3Ryb2tlOiMwMDAwMDA7c3Ryb2tlLXdpZHRoOjAuMjY0OTk5O3N0cm9rZS1kYXNoYXJyYXk6bm9uZTtzdHJva2Utb3BhY2l0eToxIgogICAgICAgZD0iTSA2MC4xODg5NDgsMTYzLjk2MDggSCA3NC4wOTA5MzkiCiAgICAgICBpZD0icGF0aDQ2IgogICAgICAgaW5rc2NhcGU6cGF0aC1lZmZlY3Q9IiNwYXRoLWVmZmVjdDQ2IgogICAgICAgaW5rc2NhcGU6b3JpZ2luYWwtZD0iTSA2MC4xODg5NDgsMTYzLjk2MDggSCA3NC4wOTA5MzkiCiAgICAgICB0cmFuc2Zvcm09Im1hdHJpeCgxLjAxNjgwMTcsMCwwLDEsLTEuMTc4NzEsMCkiIC8+PHBhdGgKICAgICAgIHN0eWxlPSJmaWxsOiMyNWZiMDA7ZmlsbC1vcGFjaXR5OjE7c3Ryb2tlOiMwMDAwMDA7c3Ryb2tlLXdpZHRoOjAuMjY0OTk5O3N0cm9rZS1kYXNoYXJyYXk6bm9uZTtzdHJva2Utb3BhY2l0eToxIgogICAgICAgZD0iTSA3NC4wMjczMTUsMTYzLjk2MDggNzMuNzA5MTksMTQ2LjU1OTQ1IgogICAgICAgaWQ9InBhdGg0NyIKICAgICAgIGlua3NjYXBlOnBhdGgtZWZmZWN0PSIjcGF0aC1lZmZlY3Q0NyIKICAgICAgIGlua3NjYXBlOm9yaWdpbmFsLWQ9Ik0gNzQuMDI3MzE1LDE2My45NjA4IDczLjcwOTE5LDE0Ni41NTk0NSIKICAgICAgIHRyYW5zZm9ybT0ibWF0cml4KDAuOTk5NzYzMTEsMCwwLDEuMDA3NDg5NSwwLjAxNzQ5OTI2LC0xLjA5NzcwNDYpIiAvPjxwYXRoCiAgICAgICBzdHlsZT0iZmlsbDojMjVmYjAwO3N0cm9rZTojMDAwMDAwO3N0cm9rZS13aWR0aDowLjI2NDk5OTtzdHJva2UtZGFzaGFycmF5Om5vbmU7c3Ryb2tlLW9wYWNpdHk6MTtmaWxsLW9wYWNpdHk6MSIKICAgICAgIGQ9Ik0gNTkuNTg0NTEzLDEyMy4yNzI4MiBIIDcyLjkxMzg4MiIKICAgICAgIGlkPSJwYXRoNDgiCiAgICAgICBpbmtzY2FwZTpwYXRoLWVmZmVjdD0iI3BhdGgtZWZmZWN0NDgiCiAgICAgICBpbmtzY2FwZTpvcmlnaW5hbC1kPSJNIDU5LjU4NDUxMywxMjMuMjcyODIgSCA3Mi45MTM4ODIiIC8+PHBhdGgKICAgICAgIHN0eWxlPSJmaWxsOiMyNWZiMDA7c3Ryb2tlOiMwMDAwMDA7c3Ryb2tlLXdpZHRoOjAuMjY0OTk5O3N0cm9rZS1kYXNoYXJyYXk6bm9uZTtzdHJva2Utb3BhY2l0eToxO2ZpbGwtb3BhY2l0eToxIgogICAgICAgZD0ibSA1OS44MDcxOTksMTMzLjgwMjcgMTMuNDI0ODA3LC0wLjQ0NTM3IgogICAgICAgaWQ9InBhdGg0OSIKICAgICAgIGlua3NjYXBlOnBhdGgtZWZmZWN0PSIjcGF0aC1lZmZlY3Q0OSIKICAgICAgIGlua3NjYXBlOm9yaWdpbmFsLWQ9Im0gNTkuODA3MTk5LDEzMy44MDI3IDEzLjQyNDgwNywtMC40NDUzNyIgLz48cGF0aAogICAgICAgc3R5bGU9ImZpbGw6IzI1ZmIwMDtzdHJva2U6IzAwMDAwMDtzdHJva2Utd2lkdGg6MC4yNjQ5OTk7c3Ryb2tlLWRhc2hhcnJheTpub25lO3N0cm9rZS1vcGFjaXR5OjE7ZmlsbC1vcGFjaXR5OjEiCiAgICAgICBkPSJNIDU5LjkzNDQ0OCwxNDUuMzE4NzcgSCA3My4zMjc0NDIiCiAgICAgICBpZD0icGF0aDUwIgogICAgICAgaW5rc2NhcGU6cGF0aC1lZmZlY3Q9IiNwYXRoLWVmZmVjdDUwIgogICAgICAgaW5rc2NhcGU6b3JpZ2luYWwtZD0iTSA1OS45MzQ0NDgsMTQ1LjMxODc3IEggNzMuMzI3NDQyIiAvPjxwYXRoCiAgICAgICBzdHlsZT0iZmlsbDojMjVmYjAwO3N0cm9rZTojMDAwMDAwO3N0cm9rZS13aWR0aDowLjI2NDk5OTtzdHJva2UtZGFzaGFycmF5Om5vbmU7c3Ryb2tlLW9wYWNpdHk6MTtmaWxsLW9wYWNpdHk6MSIKICAgICAgIGQ9Im0gNjAuMDYxNjk2LDE1My42NTM2IGggMTMuODM4MzciCiAgICAgICBpZD0icGF0aDUxIgogICAgICAgaW5rc2NhcGU6cGF0aC1lZmZlY3Q9IiNwYXRoLWVmZmVjdDUxIgogICAgICAgaW5rc2NhcGU6b3JpZ2luYWwtZD0ibSA2MC4wNjE2OTYsMTUzLjY1MzYgaCAxMy44MzgzNyIgLz48cGF0aAogICAgICAgc3R5bGU9ImZpbGw6IzI1ZmIwMDtmaWxsLW9wYWNpdHk6MTtzdHJva2U6IzAwMDAwMDtzdHJva2Utd2lkdGg6MC4yNjQ1ODM7c3Ryb2tlLW9wYWNpdHk6MSIKICAgICAgIGQ9Ik0gOTcuODYzMjgzLDQxLjg1NzA1MSAyMDIuNTk2ODgsNDEuMTQxMzA4IgogICAgICAgaWQ9InBhdGgxIgogICAgICAgaW5rc2NhcGU6cGF0aC1lZmZlY3Q9IiNwYXRoLWVmZmVjdDEiCiAgICAgICBpbmtzY2FwZTpvcmlnaW5hbC1kPSJNIDk3Ljg2MzI4Myw0MS44NTcwNTEgMjAyLjU5Njg4LDQxLjE0MTMwOCIgLz48cGF0aAogICAgICAgc3R5bGU9ImZpbGw6IzI1ZmIwMDtmaWxsLW9wYWNpdHk6MTtzdHJva2U6IzAwMDAwMDtzdHJva2Utd2lkdGg6MC4yNjQ1ODM7c3Ryb2tlLW9wYWNpdHk6MSIKICAgICAgIGQ9Ik0gMjkuNzgzMDEsNDIuNDcwMDMyIDgzLjIzMDQ2OCw0Mi4yMDAwOTciCiAgICAgICBpZD0icGF0aDIiCiAgICAgICBpbmtzY2FwZTpwYXRoLWVmZmVjdD0iI3BhdGgtZWZmZWN0NCIKICAgICAgIGlua3NjYXBlOm9yaWdpbmFsLWQ9Ik0gMjkuNzgzMDEsNDIuNDcwMDMyIDgzLjIzMDQ2OCw0Mi4yMDAwOTciCiAgICAgICB0cmFuc2Zvcm09Im1hdHJpeCgwLjk5OTA5MTAxLDAsMCwxLjAwMDAxNjMsMC4wMjcwNzYyNywtNi44OTEzMTcyZS00KSIgLz48cGF0aAogICAgICAgc3R5bGU9ImZpbGw6IzI1ZmIwMDtmaWxsLW9wYWNpdHk6MTtzdHJva2U6IzAwMDAwMDtzdHJva2Utd2lkdGg6MC4yNjQ1ODM7c3Ryb2tlLW9wYWNpdHk6MSIKICAgICAgIGQ9Ik0gODMuMDUwNTA5LDQyLjE1NTEwNyBWIDE4LjUzNTY1IgogICAgICAgaWQ9InBhdGg1IgogICAgICAgaW5rc2NhcGU6cGF0aC1lZmZlY3Q9IiNwYXRoLWVmZmVjdDUiCiAgICAgICBpbmtzY2FwZTpvcmlnaW5hbC1kPSJNIDgzLjA1MDUwOSw0Mi4xNTUxMDcgViAxOC41MzU2NSIgLz48cGF0aAogICAgICAgc3R5bGU9ImZpbGw6IzI1ZmIwMDtmaWxsLW9wYWNpdHk6MTtzdHJva2U6IzAwMDAwMDtzdHJva2Utd2lkdGg6MC4yNjQ1ODM7c3Ryb2tlLW9wYWNpdHk6MSIKICAgICAgIGQ9Ik0gNDkuOTM4MjgxLDQyLjQ3MDAzMiBWIDE4LjcxNTYwOCIKICAgICAgIGlkPSJwYXRoMTciCiAgICAgICBpbmtzY2FwZTpwYXRoLWVmZmVjdD0iI3BhdGgtZWZmZWN0MTgiCiAgICAgICBpbmtzY2FwZTpvcmlnaW5hbC1kPSJNIDQ5LjkzODI4MSw0Mi40NzAwMzIgViAxOC43MTU2MDgiIC8+PHBhdGgKICAgICAgIHN0eWxlPSJmaWxsOiMyNWZiMDA7ZmlsbC1vcGFjaXR5OjE7c3Ryb2tlOiMwMDAwMDA7c3Ryb2tlLXdpZHRoOjAuMjY0NTgzO3N0cm9rZS1vcGFjaXR5OjEiCiAgICAgICBkPSJNIDYzLjI1NTE1Niw0Mi40MjUwNDMgViAxOC43MTU2MDgiCiAgICAgICBpZD0icGF0aDE4IgogICAgICAgaW5rc2NhcGU6cGF0aC1lZmZlY3Q9IiNwYXRoLWVmZmVjdDE5IgogICAgICAgaW5rc2NhcGU6b3JpZ2luYWwtZD0iTSA2My4yNTUxNTYsNDIuNDI1MDQzIFYgMTguNzE1NjA4IiAvPjxwYXRoCiAgICAgICBzdHlsZT0iZmlsbDojMjVmYjAwO2ZpbGwtb3BhY2l0eToxO3N0cm9rZTojMDAwMDAwO3N0cm9rZS13aWR0aDowLjI2NDU4MztzdHJva2Utb3BhY2l0eToxIgogICAgICAgZD0ibSAxNDYuNzUwMzIsNTQuNDMwOTEzIGggLTYuMDEyNTMiCiAgICAgICBpZD0icGF0aDI0IgogICAgICAgaW5rc2NhcGU6cGF0aC1lZmZlY3Q9IiNwYXRoLWVmZmVjdDI0IgogICAgICAgaW5rc2NhcGU6b3JpZ2luYWwtZD0ibSAxNDYuNzUwMzIsNTQuNDMwOTEzIGggLTYuMDEyNTMiCiAgICAgICB0cmFuc2Zvcm09Im1hdHJpeCgxLjAyNzMzMTQsMCwwLDEsLTQuMDEwODk2NCwwKSIgLz48cGF0aAogICAgICAgc3R5bGU9ImZpbGw6IzI1ZmIwMDtmaWxsLW9wYWNpdHk6MTtzdHJva2U6IzAwMDAwMDtzdHJva2Utd2lkdGg6MC4yNjQ1ODM7c3Ryb2tlLW9wYWNpdHk6MSIKICAgICAgIGQ9Ik0gMTQwLjcwNTk4LDU0LjM5OTEgViA2OC43NzgyNzgiCiAgICAgICBpZD0icGF0aDI3IgogICAgICAgaW5rc2NhcGU6cGF0aC1lZmZlY3Q9IiNwYXRoLWVmZmVjdDI3IgogICAgICAgaW5rc2NhcGU6b3JpZ2luYWwtZD0iTSAxNDAuNzA1OTgsNTQuMzk5MSBWIDY4Ljc3ODI3OCIgLz48cGF0aAogICAgICAgc3R5bGU9ImZpbGw6IzI1ZmIwMDtmaWxsLW9wYWNpdHk6MTtzdHJva2U6IzAwMDAwMDtzdHJva2Utd2lkdGg6MC4yNjQ1ODM7c3Ryb2tlLW9wYWNpdHk6MSIKICAgICAgIGQ9Ik0gMTYzLjMzNDE3LDY0LjQwMjM4NyBWIDQ5LjMwODQyOSIKICAgICAgIGlkPSJwYXRoNTMiCiAgICAgICBpbmtzY2FwZTpwYXRoLWVmZmVjdD0iI3BhdGgtZWZmZWN0NTMiCiAgICAgICBpbmtzY2FwZTpvcmlnaW5hbC1kPSJNIDE2My4zMzQxNyw2NC40MDIzODcgViA0OS4zMDg0MjkiIC8+PHBhdGgKICAgICAgIHN0eWxlPSJmaWxsOiMyNWZiMDA7ZmlsbC1vcGFjaXR5OjE7c3Ryb2tlOiMwMDAwMDA7c3Ryb2tlLXdpZHRoOjAuMjY0NTgzO3N0cm9rZS1vcGFjaXR5OjEiCiAgICAgICBkPSJtIDE5OC41Mzg0MSwxNDUuMDAwOTcgMC4xMzQ5NywxNy40MTA5MSIKICAgICAgIGlkPSJwYXRoNTQiCiAgICAgICBpbmtzY2FwZTpwYXRoLWVmZmVjdD0iI3BhdGgtZWZmZWN0NTQiCiAgICAgICBpbmtzY2FwZTpvcmlnaW5hbC1kPSJtIDE5OC41Mzg0MSwxNDUuMDAwOTcgMC4xMzQ5NywxNy40MTA5MSIKICAgICAgIHRyYW5zZm9ybT0ibWF0cml4KDAuOTk5NjM4MTksMCwwLDEuMDEyMDg4OCwwLjA3MTg1ODI5LC0xLjc1Mjk1MDMpIiAvPjxwYXRoCiAgICAgICBzdHlsZT0iZmlsbDojMjVmYjAwO2ZpbGwtb3BhY2l0eToxO3N0cm9rZTojMDAwMDAwO3N0cm9rZS13aWR0aDowLjI2NDU4MztzdHJva2Utb3BhY2l0eToxIgogICAgICAgZD0iTSAxOTguNjczMzgsMTYyLjQ5MDYyIEggMTk2LjIxMDIiCiAgICAgICBpZD0icGF0aDU1IgogICAgICAgaW5rc2NhcGU6cGF0aC1lZmZlY3Q9IiNwYXRoLWVmZmVjdDU1IgogICAgICAgaW5rc2NhcGU6b3JpZ2luYWwtZD0iTSAxOTguNjczMzgsMTYyLjQ5MDYyIEggMTk2LjIxMDIiIC8+PHBhdGgKICAgICAgIHN0eWxlPSJmaWxsOiMyNWZiMDA7ZmlsbC1vcGFjaXR5OjE7c3Ryb2tlOiMwMDAwMDA7c3Ryb2tlLXdpZHRoOjAuMjY0NTgzO3N0cm9rZS1vcGFjaXR5OjEiCiAgICAgICBkPSJtIDE5Ni4yMDgxMywxNjIuMzU4ODcgMC4wMDIsMzAuODA1NjUiCiAgICAgICBpZD0icGF0aDU3IgogICAgICAgaW5rc2NhcGU6cGF0aC1lZmZlY3Q9IiNwYXRoLWVmZmVjdDU3IgogICAgICAgaW5rc2NhcGU6b3JpZ2luYWwtZD0ibSAxOTYuMjA4MTMsMTYyLjM1ODg3IDAuMDAyLDMwLjgwNTY1IgogICAgICAgc29kaXBvZGk6bm9kZXR5cGVzPSJjYyIgLz48cGF0aAogICAgICAgc3R5bGU9ImZpbGw6IzI1ZmIwMDtmaWxsLW9wYWNpdHk6MTtzdHJva2U6IzAwMDAwMDtzdHJva2Utd2lkdGg6MC4yNjQ1ODM7c3Ryb2tlLW9wYWNpdHk6MSIKICAgICAgIGQ9Ik0gMTk3LjA0NTYzLDY1LjY2MDY2OSBWIDQ5LjE1MDA2NiIKICAgICAgIGlkPSJwYXRoNTgiCiAgICAgICBpbmtzY2FwZTpwYXRoLWVmZmVjdD0iI3BhdGgtZWZmZWN0NTgiCiAgICAgICBpbmtzY2FwZTpvcmlnaW5hbC1kPSJNIDE5Ny4wNDU2Myw2NS42NjA2NjkgViA0OS4xNTAwNjYiIC8+PHBhdGgKICAgICAgIHN0eWxlPSJmaWxsOiMyNWZiMDA7ZmlsbC1vcGFjaXR5OjE7c3Ryb2tlOiMwMDAwMDA7c3Ryb2tlLXdpZHRoOjAuMjY0NTgzO3N0cm9rZS1vcGFjaXR5OjEiCiAgICAgICBkPSJNIDE4OS4yNzA1OCwxNjEuNjAyMDcgViAxNDUuMTgwOTMiCiAgICAgICBpZD0icGF0aDU5IgogICAgICAgaW5rc2NhcGU6cGF0aC1lZmZlY3Q9IiNwYXRoLWVmZmVjdDU5IgogICAgICAgaW5rc2NhcGU6b3JpZ2luYWwtZD0iTSAxODkuMjcwNTgsMTYxLjYwMjA3IFYgMTQ1LjE4MDkzIiAvPjxwYXRoCiAgICAgICBzdHlsZT0iZmlsbDojMjVmYjAwO2ZpbGwtb3BhY2l0eToxO3N0cm9rZTojMDAwMDAwO3N0cm9rZS13aWR0aDowLjI2NDU4MztzdHJva2Utb3BhY2l0eToxIgogICAgICAgZD0iTSAxODkuMzk0NzYsMTYxLjcwMjEyIEggMTc2LjM4MzUyIgogICAgICAgaWQ9InBhdGg2MCIKICAgICAgIGlua3NjYXBlOnBhdGgtZWZmZWN0PSIjcGF0aC1lZmZlY3Q2MCIKICAgICAgIGlua3NjYXBlOm9yaWdpbmFsLWQ9Ik0gMTg5LjM5NDc2LDE2MS43MDIxMiBIIDE3Ni4zODM1MiIKICAgICAgIHRyYW5zZm9ybT0ibWF0cml4KDEuMDAxMzQ4LDAsMCwxLC0wLjI1NTMxMDEyLDApIiAvPjxwYXRoCiAgICAgICBzdHlsZT0iZmlsbDojMjVmYjAwO2ZpbGwtb3BhY2l0eToxO3N0cm9rZTojMDAwMDAwO3N0cm9rZS13aWR0aDowLjI2NDU4MztzdHJva2Utb3BhY2l0eToxIgogICAgICAgZD0ibSAxNzYuNTA0ODMsMTYxLjY5MjA1IHYgLTMuNzQ1MzciCiAgICAgICBpZD0icGF0aDYxIgogICAgICAgaW5rc2NhcGU6cGF0aC1lZmZlY3Q9IiNwYXRoLWVmZmVjdDYxIgogICAgICAgaW5rc2NhcGU6b3JpZ2luYWwtZD0ibSAxNzYuNTA0ODMsMTYxLjY5MjA1IHYgLTMuNzQ1MzciCiAgICAgICB0cmFuc2Zvcm09InRyYW5zbGF0ZSgtMC4wMDg3Njk3OCkiIC8+PHBhdGgKICAgICAgIHN0eWxlPSJmaWxsOiMyNWZiMDA7ZmlsbC1vcGFjaXR5OjE7c3Ryb2tlOiMwMDAwMDA7c3Ryb2tlLXdpZHRoOjAuMjY0NTgzO3N0cm9rZS1vcGFjaXR5OjEiCiAgICAgICBkPSJtIDE3Ni40OTM1OCwxNTguMDQ3OTEgaCAtMTEuMDY3NCIKICAgICAgIGlkPSJwYXRoNjIiCiAgICAgICBpbmtzY2FwZTpwYXRoLWVmZmVjdD0iI3BhdGgtZWZmZWN0NjIiCiAgICAgICBpbmtzY2FwZTpvcmlnaW5hbC1kPSJtIDE3Ni40OTM1OCwxNTguMDQ3OTEgaCAtMTEuMDY3NCIgLz48cGF0aAogICAgICAgc3R5bGU9ImZpbGw6IzI1ZmIwMDtmaWxsLW9wYWNpdHk6MTtzdHJva2U6IzAwMDAwMDtzdHJva2Utd2lkdGg6MC4yNjQ1ODM7c3Ryb2tlLW9wYWNpdHk6MSIKICAgICAgIGQ9Im0gMTY1LjQ5MzY2LDE1Ny45MDE2OSB2IDMuOTM2NTgiCiAgICAgICBpZD0icGF0aDYzIgogICAgICAgaW5rc2NhcGU6cGF0aC1lZmZlY3Q9IiNwYXRoLWVmZmVjdDYzIgogICAgICAgaW5rc2NhcGU6b3JpZ2luYWwtZD0ibSAxNjUuNDkzNjYsMTU3LjkwMTY5IHYgMy45MzY1OCIKICAgICAgIHRyYW5zZm9ybT0ibWF0cml4KDEsMCwwLDAuOTkyNjQ4NzQsMCwxLjE3NTI0NDkpIiAvPjxwYXRoCiAgICAgICBzdHlsZT0iZmlsbDojMjVmYjAwO2ZpbGwtb3BhY2l0eToxO3N0cm9rZTojMDAwMDAwO3N0cm9rZS13aWR0aDowLjI2NDU4MztzdHJva2Utb3BhY2l0eToxIgogICAgICAgZD0iTSAxNjUuNDkzNjYsMTYxLjY5MjA1IEggMTA5LjQzNDQ1IgogICAgICAgaWQ9InBhdGg2NCIKICAgICAgIGlua3NjYXBlOnBhdGgtZWZmZWN0PSIjcGF0aC1lZmZlY3Q2NCIKICAgICAgIGlua3NjYXBlOm9yaWdpbmFsLWQ9Ik0gMTY1LjQ5MzY2LDE2MS42OTIwNSBIIDEwOS40MzQ0NSIgLz48cGF0aAogICAgICAgc3R5bGU9ImZpbGw6IzI1ZmIwMDtmaWxsLW9wYWNpdHk6MTtzdHJva2U6IzAwMDAwMDtzdHJva2Utd2lkdGg6MC4yNjQ1ODM7c3Ryb2tlLW9wYWNpdHk6MSIKICAgICAgIGQ9Im0gODEuMDg5NjUyLDE0Ni4wODIyNiB2IDE4LjQ1MTE2IgogICAgICAgaWQ9InBhdGg2NSIKICAgICAgIGlua3NjYXBlOnBhdGgtZWZmZWN0PSIjcGF0aC1lZmZlY3Q2NSIKICAgICAgIGlua3NjYXBlOm9yaWdpbmFsLWQ9Im0gODEuMDg5NjUyLDE0Ni4wODIyNiB2IDE4LjQ1MTE2IiAvPjxwYXRoCiAgICAgICBzdHlsZT0iZmlsbDojMjVmYjAwO2ZpbGwtb3BhY2l0eToxO3N0cm9rZTojMDAwMDAwO3N0cm9rZS13aWR0aDowLjI2NDU4MztzdHJva2Utb3BhY2l0eToxIgogICAgICAgZD0iTSA4MS4wNDg0ODEsMTY0LjQxMzkxIEggMTAyLjE3MTAyIgogICAgICAgaWQ9InBhdGg2NiIKICAgICAgIGlua3NjYXBlOnBhdGgtZWZmZWN0PSIjcGF0aC1lZmZlY3Q2NiIKICAgICAgIGlua3NjYXBlOm9yaWdpbmFsLWQ9Ik0gODEuMDQ4NDgxLDE2NC40MTM5MSBIIDEwMi4xNzEwMiIKICAgICAgIHRyYW5zZm9ybT0ibWF0cml4KDEuMDA0MzA1OSwwLDAsMSwtMC40Mzk5MzMyNiwwKSIgLz48cGF0aAogICAgICAgc3R5bGU9ImZpbGw6IzI1ZmIwMDtmaWxsLW9wYWNpdHk6MTtzdHJva2U6IzAwMDAwMDtzdHJva2Utd2lkdGg6MC4yNjQ1ODM7c3Ryb2tlLW9wYWNpdHk6MSIKICAgICAgIGQ9Im0gMTAyLjE3MTAyLDE2NC41MjYzOSB2IC02LjUwMDk3IgogICAgICAgaWQ9InBhdGg2NyIKICAgICAgIGlua3NjYXBlOnBhdGgtZWZmZWN0PSIjcGF0aC1lZmZlY3Q2NyIKICAgICAgIGlua3NjYXBlOm9yaWdpbmFsLWQ9Im0gMTAyLjE3MTAyLDE2NC41MjYzOSB2IC02LjUwMDk3IgogICAgICAgdHJhbnNmb3JtPSJtYXRyaXgoMSwwLDAsMS4wMDMwMjA2LDAsLTAuNDc3MzM2NzkpIiAvPjxwYXRoCiAgICAgICBzdHlsZT0iZmlsbDojMjVmYjAwO2ZpbGwtb3BhY2l0eToxO3N0cm9rZTojMDAwMDAwO3N0cm9rZS13aWR0aDowLjI2NDU4MztzdHJva2Utb3BhY2l0eToxIgogICAgICAgZD0ibSAxMDIuMDU4NTUsMTU4LjAwMjkyIGggNy4zMzMyOCIKICAgICAgIGlkPSJwYXRoNjgiCiAgICAgICBpbmtzY2FwZTpwYXRoLWVmZmVjdD0iI3BhdGgtZWZmZWN0NjgiCiAgICAgICBpbmtzY2FwZTpvcmlnaW5hbC1kPSJtIDEwMi4wNTg1NSwxNTguMDAyOTIgaCA3LjMzMzI4IgogICAgICAgdHJhbnNmb3JtPSJtYXRyaXgoMS4wMDI2Nzc4LDAsMCwxLC0wLjI5MjkyOTI1LDApIiAvPjxwYXRoCiAgICAgICBzdHlsZT0iZmlsbDojMjVmYjAwO2ZpbGwtb3BhY2l0eToxO3N0cm9rZTojMDAwMDAwO3N0cm9rZS13aWR0aDowLjI2NDU4MztzdHJva2Utb3BhY2l0eToxIgogICAgICAgZD0ibSAxMDkuMzcwODIsMTU3Ljg3NjY5IHYgMy45NTI2OCIKICAgICAgIGlkPSJwYXRoNjkiCiAgICAgICBpbmtzY2FwZTpwYXRoLWVmZmVjdD0iI3BhdGgtZWZmZWN0NjkiCiAgICAgICBpbmtzY2FwZTpvcmlnaW5hbC1kPSJtIDEwOS4zNzA4MiwxNTcuODc2NjkgdiAzLjk1MjY4IgogICAgICAgdHJhbnNmb3JtPSJtYXRyaXgoMSwwLDAsMS4wMDE1Njg5LDAsLTAuMjUzODg2NDEpIiAvPjxwYXRoCiAgICAgICBzdHlsZT0iZmlsbDojMjVmYjAwO2ZpbGwtb3BhY2l0eToxO3N0cm9rZTojMDAwMDAwO3N0cm9rZS13aWR0aDowLjI2NDU4MztzdHJva2Utb3BhY2l0eToxIgogICAgICAgZD0ibSAxMzQuMzM4NDcsMTMxLjU0OTEzIHYgMzAuMDUyOTQiCiAgICAgICBpZD0icGF0aDcwIgogICAgICAgaW5rc2NhcGU6cGF0aC1lZmZlY3Q9IiNwYXRoLWVmZmVjdDcwIgogICAgICAgaW5rc2NhcGU6b3JpZ2luYWwtZD0ibSAxMzQuMzM4NDcsMTMxLjU0OTEzIHYgMzAuMDUyOTQiIC8+PHBhdGgKICAgICAgIHN0eWxlPSJmaWxsOiMyNWZiMDA7ZmlsbC1vcGFjaXR5OjE7c3Ryb2tlOiMwMDAwMDA7c3Ryb2tlLXdpZHRoOjAuMjY0NTgzO3N0cm9rZS1vcGFjaXR5OjEiCiAgICAgICBkPSJtIDE2NS40MjYxOCwxMzEuNDU5MTUgdiAyMC45NjUwOCIKICAgICAgIGlkPSJwYXRoNzEiCiAgICAgICBpbmtzY2FwZTpwYXRoLWVmZmVjdD0iI3BhdGgtZWZmZWN0NzEiCiAgICAgICBpbmtzY2FwZTpvcmlnaW5hbC1kPSJtIDE2NS40MjYxOCwxMzEuNDU5MTUgdiAyMC45NjUwOCIgLz48cGF0aAogICAgICAgc3R5bGU9ImZpbGw6IzI1ZmIwMDtmaWxsLW9wYWNpdHk6MTtzdHJva2U6IzAwMDAwMDtzdHJva2Utd2lkdGg6MC4yNjQ1ODM7c3Ryb2tlLW9wYWNpdHk6MSIKICAgICAgIGQ9Im0gMTY1LjI5MTIxLDE1Mi4zMTE3NSBoIDExLjIwMjM3IgogICAgICAgaWQ9InBhdGg3MiIKICAgICAgIGlua3NjYXBlOnBhdGgtZWZmZWN0PSIjcGF0aC1lZmZlY3Q3MiIKICAgICAgIGlua3NjYXBlOm9yaWdpbmFsLWQ9Im0gMTY1LjI5MTIxLDE1Mi4zMTE3NSBoIDExLjIwMjM3IgogICAgICAgdHJhbnNmb3JtPSJtYXRyaXgoMC45OTk3MjMyMiwwLDAsMSwwLjA0ODg0OTgsMCkiIC8+PHBhdGgKICAgICAgIHN0eWxlPSJmaWxsOiMyNWZiMDA7ZmlsbC1vcGFjaXR5OjE7c3Ryb2tlOiMwMDAwMDA7c3Ryb2tlLXdpZHRoOjAuMjY0NTgzO3N0cm9rZS1vcGFjaXR5OjEiCiAgICAgICBkPSJtIDE3Ni40OTM1OCwxNTcuOTU3OTMgdiAtNS42OTExNyIKICAgICAgIGlkPSJwYXRoNzMiCiAgICAgICBpbmtzY2FwZTpwYXRoLWVmZmVjdD0iI3BhdGgtZWZmZWN0NzMiCiAgICAgICBpbmtzY2FwZTpvcmlnaW5hbC1kPSJtIDE3Ni40OTM1OCwxNTcuOTU3OTMgdiAtNS42OTExNyIKICAgICAgIHRyYW5zZm9ybT0ibWF0cml4KDEsMCwwLDEuMDE1ODEwMywwLC0yLjQ5NzM1NjEpIiAvPjxwYXRoCiAgICAgICBzdHlsZT0iZmlsbDojMjVmYjAwO2ZpbGwtb3BhY2l0eToxO3N0cm9rZTojMDAwMDAwO3N0cm9rZS13aWR0aDowLjI2NDU4MztzdHJva2Utb3BhY2l0eToxIgogICAgICAgZD0ibSAxMzQuMjU5NSwxNDAuNzE0MDYgaCA5LjgyMjE2IgogICAgICAgaWQ9InBhdGg3NCIKICAgICAgIGlua3NjYXBlOnBhdGgtZWZmZWN0PSIjcGF0aC1lZmZlY3Q3NCIKICAgICAgIGlua3NjYXBlOm9yaWdpbmFsLWQ9Im0gMTM0LjI1OTUsMTQwLjcxNDA2IGggOS44MjIxNiIgLz48cGF0aAogICAgICAgc3R5bGU9ImZpbGw6IzI1ZmIwMDtmaWxsLW9wYWNpdHk6MTtzdHJva2U6IzAwMDAwMDtzdHJva2Utd2lkdGg6MC4yNjQ1ODM7c3Ryb2tlLW9wYWNpdHk6MSIKICAgICAgIGQ9Im0gMTQzLjk4ODEyLDE0MC42NjcyOSB2IDE2LjAxOTQ3IgogICAgICAgaWQ9InBhdGg3NSIKICAgICAgIGlua3NjYXBlOnBhdGgtZWZmZWN0PSIjcGF0aC1lZmZlY3Q3NSIKICAgICAgIGlua3NjYXBlOm9yaWdpbmFsLWQ9Im0gMTQzLjk4ODEyLDE0MC42NjcyOSB2IDE2LjAxOTQ3IiAvPjxwYXRoCiAgICAgICBzdHlsZT0iZmlsbDojMjVmYjAwO2ZpbGwtb3BhY2l0eToxO3N0cm9rZTojMDAwMDAwO3N0cm9rZS13aWR0aDowLjI2NDU4MztzdHJva2Utb3BhY2l0eToxIgogICAgICAgZD0ibSAxNDMuOTE3OTYsMTU2LjU5MzIxIGggNC40MTk5NyIKICAgICAgIGlkPSJwYXRoNzYiCiAgICAgICBpbmtzY2FwZTpwYXRoLWVmZmVjdD0iI3BhdGgtZWZmZWN0NzYiCiAgICAgICBpbmtzY2FwZTpvcmlnaW5hbC1kPSJtIDE0My45MTc5NiwxNTYuNTkzMjEgaCA0LjQxOTk3IgogICAgICAgdHJhbnNmb3JtPSJtYXRyaXgoMS4wMTQwMjk5LDAsMCwxLC0yLjA4MTE2NTcsMCkiIC8+PHBhdGgKICAgICAgIHN0eWxlPSJmaWxsOiMyNWZiMDA7ZmlsbC1vcGFjaXR5OjE7c3Ryb2tlOiMwMDAwMDA7c3Ryb2tlLXdpZHRoOjAuMjY0NTgzO3N0cm9rZS1vcGFjaXR5OjEiCiAgICAgICBkPSJNIDE0OC4yMjEsMTU2LjU0NjQ0IFYgMTQwLjY5MDY4IgogICAgICAgaWQ9InBhdGg3NyIKICAgICAgIGlua3NjYXBlOnBhdGgtZWZmZWN0PSIjcGF0aC1lZmZlY3Q3NyIKICAgICAgIGlua3NjYXBlOm9yaWdpbmFsLWQ9Ik0gMTQ4LjIyMSwxNTYuNTQ2NDQgViAxNDAuNjkwNjgiCiAgICAgICB0cmFuc2Zvcm09Im1hdHJpeCgxLDAsMCwxLjMyMzc0NjQsMCwtNDUuNTQ4MTAyKSIgLz48cGF0aAogICAgICAgc3R5bGU9ImZpbGw6IzI1ZmIwMDtmaWxsLW9wYWNpdHk6MTtzdHJva2U6IzAwMDAwMDtzdHJva2Utd2lkdGg6MC4yNjQ1ODM7c3Ryb2tlLW9wYWNpdHk6MSIKICAgICAgIGQ9Im0gMTQzLjk4ODEyLDE0MC42OTA2OCBoIDQuMDkyNTYiCiAgICAgICBpZD0icGF0aDc4IgogICAgICAgaW5rc2NhcGU6cGF0aC1lZmZlY3Q9IiNwYXRoLWVmZmVjdDc4IgogICAgICAgaW5rc2NhcGU6b3JpZ2luYWwtZD0ibSAxNDMuOTg4MTIsMTQwLjY5MDY4IGggNC4wOTI1NiIKICAgICAgIHRyYW5zZm9ybT0ibWF0cml4KDEuMDY1NzE0NCwwLDAsMSwtOS40NjIwODcyLDAuMDE3NTM5NTYpIiAvPjxwYXRoCiAgICAgICBzdHlsZT0iZmlsbDojMjVmYjAwO2ZpbGwtb3BhY2l0eToxO3N0cm9rZTojMDAwMDAwO3N0cm9rZS13aWR0aDowLjI2NDU4MztzdHJva2Utb3BhY2l0eToxIgogICAgICAgZD0ibSAxNTkuNzczNzIsMTYxLjcxNDc3IHYgLTE3LjgyMDIiCiAgICAgICBpZD0icGF0aDc5IgogICAgICAgaW5rc2NhcGU6cGF0aC1lZmZlY3Q9IiNwYXRoLWVmZmVjdDc5IgogICAgICAgaW5rc2NhcGU6b3JpZ2luYWwtZD0ibSAxNTkuNzczNzIsMTYxLjcxNDc3IHYgLTE3LjgyMDIiIC8+PHBhdGgKICAgICAgIHN0eWxlPSJmaWxsOiMyNWZiMDA7ZmlsbC1vcGFjaXR5OjE7c3Ryb2tlOiMwMDAwMDA7c3Ryb2tlLXdpZHRoOjAuMjY0NTgzO3N0cm9rZS1vcGFjaXR5OjEiCiAgICAgICBkPSJtIDE0OC4yMzI4MSwxNDMuOTgyOTQgaCAxMS42NTgyIgogICAgICAgaWQ9InBhdGg4MCIKICAgICAgIGlua3NjYXBlOnBhdGgtZWZmZWN0PSIjcGF0aC1lZmZlY3Q4MCIKICAgICAgIGlua3NjYXBlOm9yaWdpbmFsLWQ9Im0gMTQ4LjIzMjgxLDE0My45ODI5NCBoIDExLjY1ODIiCiAgICAgICB0cmFuc2Zvcm09Im1hdHJpeCgxLjAwMTMyOTgsMCwwLDEsLTAuMTk3MTE4MTUsMCkiIC8+PHBhdGgKICAgICAgIHN0eWxlPSJmaWxsOiMyNWZiMDA7ZmlsbC1vcGFjaXR5OjE7c3Ryb2tlOiMwMDAwMDA7c3Ryb2tlLXdpZHRoOjAuMjY0NTgzO3N0cm9rZS1vcGFjaXR5OjEiCiAgICAgICBkPSJNIDE1OS43NjY5OSwxNTEuNzc5ODggSCAxNDguMjI0NTQiCiAgICAgICBpZD0icGF0aDgxIgogICAgICAgaW5rc2NhcGU6cGF0aC1lZmZlY3Q9IiNwYXRoLWVmZmVjdDgxIgogICAgICAgaW5rc2NhcGU6b3JpZ2luYWwtZD0iTSAxNTkuNzY2OTksMTUxLjc3OTg4IEggMTQ4LjIyNDU0IiAvPjxwYXRoCiAgICAgICBzdHlsZT0iZmlsbDojMjVmYjAwO3N0cm9rZTojMDAwMDAwO3N0cm9rZS13aWR0aDowLjI2NDU4MyIKICAgICAgIGQ9Ik0gMjM1LjE4OTc4LDE2Mi4wODIwOSAyMzMuMjg3ODcsNDYuNDIxMzc1IgogICAgICAgaWQ9InBhdGgzIgogICAgICAgaW5rc2NhcGU6cGF0aC1lZmZlY3Q9IiNwYXRoLWVmZmVjdDYiCiAgICAgICBpbmtzY2FwZTpvcmlnaW5hbC1kPSJNIDIzNS4xODk3OCwxNjIuMDgyMDkgMjMzLjI4Nzg3LDQ2LjQyMTM3NSIKICAgICAgIHRyYW5zZm9ybT0ibWF0cml4KDAuOTk4OTY1MywwLDAsMS4wMDkyNzY2LDAuMjQxMzMyMjUsLTAuNzExODE5MzMpIiAvPjxwYXRoCiAgICAgICBzdHlsZT0iZmlsbDojMjVmYjAwO3N0cm9rZTojMDAwMDAwO3N0cm9rZS13aWR0aDowLjI2NDU4MyIKICAgICAgIGQ9Im0gMjI0LjA1MjQ3LDE2Mi44Njc1OCAxMS4yNTcxOSwwLjAwNCIKICAgICAgIGlkPSJwYXRoMjgiCiAgICAgICBpbmtzY2FwZTpwYXRoLWVmZmVjdD0iI3BhdGgtZWZmZWN0ODIiCiAgICAgICBpbmtzY2FwZTpvcmlnaW5hbC1kPSJtIDIyNC4wNTI0NywxNjIuODY3NTggMTEuMjU3MTksMC4wMDQiCiAgICAgICB0cmFuc2Zvcm09Im1hdHJpeCgxLjAwMDkxODMsMCwwLDAuOTk5OTkxNCwtMC4yMDU3NDkxOCwwLjAwMTQwMTM0KSIgLz48cGF0aAogICAgICAgc3R5bGU9ImZpbGw6IzI1ZmIwMDtzdHJva2U6IzAwMDAwMDtzdHJva2Utd2lkdGg6MC4yNjQ1ODMiCiAgICAgICBkPSJNIDIzNC44ODM4NSwxNDUuMTQwNDkgSCAyMjMuOTIwMTgiCiAgICAgICBpZD0icGF0aDgyIgogICAgICAgaW5rc2NhcGU6cGF0aC1lZmZlY3Q9IiNwYXRoLWVmZmVjdDgzIgogICAgICAgaW5rc2NhcGU6b3JpZ2luYWwtZD0iTSAyMzQuODgzODUsMTQ1LjE0MDQ5IEggMjIzLjkyMDE4IiAvPjxwYXRoCiAgICAgICBzdHlsZT0iZmlsbDojMjVmYjAwO3N0cm9rZTojMDAwMDAwO3N0cm9rZS13aWR0aDowLjI2NDU4MyIKICAgICAgIGQ9Ik0gMjM0LjY4NTQxLDEzMi4yMjU1MiBIIDIyNC4xNjgyMyIKICAgICAgIGlkPSJwYXRoODMiCiAgICAgICBpbmtzY2FwZTpwYXRoLWVmZmVjdD0iI3BhdGgtZWZmZWN0ODQiCiAgICAgICBpbmtzY2FwZTpvcmlnaW5hbC1kPSJNIDIzNC42ODU0MSwxMzIuMjI1NTIgSCAyMjQuMTY4MjMiIC8+PHBhdGgKICAgICAgIHN0eWxlPSJmaWxsOiMyNWZiMDA7c3Ryb2tlOiMwMDAwMDA7c3Ryb2tlLXdpZHRoOjAuMjY0NTgzIgogICAgICAgZD0ibSAyMzQuNDMzNzksMTE4LjY4NDM3IGggLTUuNDEzODgiCiAgICAgICBpZD0icGF0aDg0IgogICAgICAgaW5rc2NhcGU6cGF0aC1lZmZlY3Q9IiNwYXRoLWVmZmVjdDg1IgogICAgICAgaW5rc2NhcGU6b3JpZ2luYWwtZD0ibSAyMzQuNDMzNzksMTE4LjY4NDM3IGggLTUuNDEzODgiIC8+PHBhdGgKICAgICAgIHN0eWxlPSJmaWxsOiMyNWZiMDA7c3Ryb2tlOiMwMDAwMDA7c3Ryb2tlLXdpZHRoOjAuMjY0NTgzIgogICAgICAgZD0iTSAyMzMuNDEyMSw0Ni4yNjkwMSBIIDIyMi4xMDk0MyIKICAgICAgIGlkPSJwYXRoODYiCiAgICAgICBpbmtzY2FwZTpwYXRoLWVmZmVjdD0iI3BhdGgtZWZmZWN0ODYiCiAgICAgICBpbmtzY2FwZTpvcmlnaW5hbC1kPSJNIDIzMy40MTIxLDQ2LjI2OTAxIEggMjIyLjEwOTQzIgogICAgICAgdHJhbnNmb3JtPSJtYXRyaXgoMS4wMjc2MTUyLDAsMCwxLC02LjQzNzQ1NjksMCkiIC8+PHBhdGgKICAgICAgIHN0eWxlPSJmaWxsOiMyNWZiMDA7c3Ryb2tlOiMwMDAwMDA7c3Ryb2tlLXdpZHRoOjAuMjY0NTgzIgogICAgICAgZD0iTSAyMjEuOTM1OCw0Ni4xMzY3MTggViA2NC45MjIxMzUiCiAgICAgICBpZD0icGF0aDg3IgogICAgICAgaW5rc2NhcGU6cGF0aC1lZmZlY3Q9IiNwYXRoLWVmZmVjdDg3IgogICAgICAgaW5rc2NhcGU6b3JpZ2luYWwtZD0iTSAyMjEuOTM1OCw0Ni4xMzY3MTggViA2NC45MjIxMzUiIC8+PHBhdGgKICAgICAgIHN0eWxlPSJmaWxsOiMyNWZiMDA7c3Ryb2tlOiMwMDAwMDA7c3Ryb2tlLXdpZHRoOjAuMjY0NTgzIgogICAgICAgZD0iTSAyMjAuOTk4NDksMTYuODg0NzUyIFYgNDAuODMyMSIKICAgICAgIGlkPSJwYXRoODgiCiAgICAgICBpbmtzY2FwZTpwYXRoLWVmZmVjdD0iI3BhdGgtZWZmZWN0ODgiCiAgICAgICBpbmtzY2FwZTpvcmlnaW5hbC1kPSJNIDIyMC45OTg0OSwxNi44ODQ3NTIgViA0MC44MzIxIiAvPjxwYXRoCiAgICAgICBzdHlsZT0iZmlsbDojMjVmYjAwO3N0cm9rZTojMDAwMDAwO3N0cm9rZS13aWR0aDowLjI2NDU4MyIKICAgICAgIGQ9Im0gMjIwLjk3NjY5LDQwLjY5NjIyMyBoIDExLjg1NTE2IgogICAgICAgaWQ9InBhdGg4OSIKICAgICAgIGlua3NjYXBlOnBhdGgtZWZmZWN0PSIjcGF0aC1lZmZlY3Q4OSIKICAgICAgIGlua3NjYXBlOm9yaWdpbmFsLWQ9Im0gMjIwLjk3NjY5LDQwLjY5NjIyMyBoIDExLjg1NTE2IgogICAgICAgdHJhbnNmb3JtPSJ0cmFuc2xhdGUoMCwwLjAwMzEwMDU5KSIgLz48cGF0aAogICAgICAgc3R5bGU9ImZpbGw6IzI1ZmIwMDtzdHJva2U6IzAwMDAwMDtzdHJva2Utd2lkdGg6MC4yNjQ1ODMiCiAgICAgICBkPSJtIDIzMy42NTAzNiw2NS4zNDA3MTYgLTExLjcxNjQzLDAuMDQ2NzciCiAgICAgICBpZD0icGF0aDUyIgogICAgICAgaW5rc2NhcGU6cGF0aC1lZmZlY3Q9IiNwYXRoLWVmZmVjdDkwIgogICAgICAgaW5rc2NhcGU6b3JpZ2luYWwtZD0ibSAyMzMuNjUwMzYsNjUuMzQwNzE2IC0xMS43MTY0MywwLjA0Njc3IiAvPjxwYXRoCiAgICAgICBzdHlsZT0iZmlsbDojMjVmYjAwO3N0cm9rZTojMDAwMDAwO3N0cm9rZS13aWR0aDowLjI2NDU4MyIKICAgICAgIGQ9Ik0gMjMzLjgxNDA2LDc4LjYwMDYyNyBIIDIyMy4yOTAzMiIKICAgICAgIGlkPSJwYXRoOTAiCiAgICAgICBpbmtzY2FwZTpwYXRoLWVmZmVjdD0iI3BhdGgtZWZmZWN0OTEiCiAgICAgICBpbmtzY2FwZTpvcmlnaW5hbC1kPSJNIDIzMy44MTQwNiw3OC42MDA2MjcgSCAyMjMuMjkwMzIiIC8+PHBhdGgKICAgICAgIHN0eWxlPSJmaWxsOiMyNWZiMDA7c3Ryb2tlOiMwMDAwMDA7c3Ryb2tlLXdpZHRoOjAuMjY0NTgzIgogICAgICAgZD0ibSAyNDQuMDExOTgsMTI0LjE1NTczIGggMjAuMzA2NzciCiAgICAgICBpZD0icGF0aDkyIgogICAgICAgaW5rc2NhcGU6cGF0aC1lZmZlY3Q9IiNwYXRoLWVmZmVjdDkyIgogICAgICAgaW5rc2NhcGU6b3JpZ2luYWwtZD0ibSAyNDQuMDExOTgsMTI0LjE1NTczIGggMjAuMzA2NzciCiAgICAgICB0cmFuc2Zvcm09Im1hdHJpeCgxLjE1MDkwNDMsMCwwLDEsLTM5Ljg4NjgzLDQuNzYyNTAwMikiIC8+PC9nPjxnCiAgICAgaW5rc2NhcGU6bGFiZWw9ItCh0LvQvtC5IDEiCiAgICAgaW5rc2NhcGU6Z3JvdXBtb2RlPSJsYXllciIKICAgICBpZD0ibGF5ZXIxIgogICAgIHN0eWxlPSJkaXNwbGF5OmlubGluZSI+PHBhdGgKICAgICAgIGlkPSJyZWN0MSIKICAgICAgIHN0eWxlPSJkaXNwbGF5OmlubGluZTtmaWxsOm5vbmU7c3Ryb2tlOiNjOTMxMzA7c3Ryb2tlLXdpZHRoOjEuNDEwNzM7c3Ryb2tlLWRhc2hhcnJheTpub25lO3N0cm9rZS1vcGFjaXR5OjEiCiAgICAgICBkPSJtIDI5LjY1MzIzNCwxOC44MDY3MjcgMjMyLjY4MjQxNiwtMi4zNzQ4MTMgMy42MzUyOSwxNzUuODQ0MzY2IC05MS40Njk5MywxLjMxMTQ3IDAuMDExMiwtMy4xNTQ1IC0yMy42MjI4Niw0LjA3NDkxIC05Ny4xODgwMzEsMC4wOTcgLTIzLjMwMTY2NiwtODQuMTE0MSB6IgogICAgICAgc29kaXBvZGk6bm9kZXR5cGVzPSJjY2NjY2NjY2MiIC8+PHBhdGgKICAgICAgIGlkPSJyZWN0MS01IgogICAgICAgc3R5bGU9ImRpc3BsYXk6aW5saW5lO2ZpbGw6bm9uZTtzdHJva2U6I2M5MzEzMDtzdHJva2Utd2lkdGg6MS40MTE7c3Ryb2tlLWRhc2hhcnJheTpub25lO3N0cm9rZS1vcGFjaXR5OjEiCiAgICAgICBkPSJtIDIyMy4zMTg3NCw5MS42MzA1NjQgNC41NjEyOSwwLjAzNDYgMC42MTAzNywyNi40NDg1OTYgLTQuNjUzNTksMC4wMDQgYyAwLjAyNjgsMTMuNTY0OTQgLTAuMDA5LDE5LjQ1MjExIDAuMDM5OCwyNi45MDMxNyBsIC0zNS4wODAwMywtMC4wMjEyIC0wLjE0Mjk2LC0xMy43NDA0NSAtNzkuODk2ODksMC41MjE4MyAwLjAwOSwxMy42MTY2MyAtMzUuMjM2MDYsMC41OTI5NiAtMC43MjU4ODMsLTI2LjEwNjYxIC00LjUwMTUwNiwtMC4yNzM3NiAtMC42NzYxODEsLTI2LjYzNzAzNiA0Ljk0NjkwNCwtMC4xMTA3NiAtMC4yMTIwNTcsLTI1LjY2Mjk3NiAzNS4wNjEwNzMsLTAuNDc4ODkzIC0wLjAwMiwxMy4xMjYzODcgODAuMTAzMzIsLTAuNjE3NzEzIC0wLjI3NDI3LC0xMy41MjczMTUgMzUuMjE0NzEsLTAuMzE4NTcyIHoiCiAgICAgICBzb2RpcG9kaTpub2RldHlwZXM9ImNjY2NjY2NjY2NjY2NjY2NjY2NjYyIgLz48L2c+PC9zdmc+Cg==
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: amcadmmap
--

COPY public.users (id, username, password_hash, role) FROM stdin;
1	amcadm	$2b$12$ZU/Ulp516Bnxyt.avfpgnOPB/iFL6yYNjHPt1LCVJf8S/8A6RKf8m	admin
2	user	$2b$12$t0ZsEqvuJ6dtWlTzxNL2XOOK5u6Q2uTO/m4N7QzV9vd6GADnU5Vlm	user
\.


--
-- Name: departments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: amcadmmap
--

SELECT pg_catalog.setval('public.departments_id_seq', 61, true);


--
-- Name: desks_id_seq; Type: SEQUENCE SET; Schema: public; Owner: amcadmmap
--

SELECT pg_catalog.setval('public.desks_id_seq', 216, true);


--
-- Name: feedback_reports_id_seq; Type: SEQUENCE SET; Schema: public; Owner: amcadmmap
--

SELECT pg_catalog.setval('public.feedback_reports_id_seq', 3, true);


--
-- Name: labels_id_seq; Type: SEQUENCE SET; Schema: public; Owner: amcadmmap
--

SELECT pg_catalog.setval('public.labels_id_seq', 21, true);


--
-- Name: persons_id_seq; Type: SEQUENCE SET; Schema: public; Owner: amcadmmap
--

SELECT pg_catalog.setval('public.persons_id_seq', 346, true);


--
-- Name: positions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: amcadmmap
--

SELECT pg_catalog.setval('public.positions_id_seq', 74, true);


--
-- Name: printers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: amcadmmap
--

SELECT pg_catalog.setval('public.printers_id_seq', 4, true);


--
-- Name: refresh_token_id_seq; Type: SEQUENCE SET; Schema: public; Owner: amcadmmap
--

SELECT pg_catalog.setval('public.refresh_token_id_seq', 65, true);


--
-- Name: settings_id_seq; Type: SEQUENCE SET; Schema: public; Owner: amcadmmap
--

SELECT pg_catalog.setval('public.settings_id_seq', 1, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: amcadmmap
--

SELECT pg_catalog.setval('public.users_id_seq', 2, true);


--
-- Name: feedback_reports feedback_reports_pkey; Type: CONSTRAINT; Schema: public; Owner: amcadmmap
--

ALTER TABLE ONLY public.feedback_reports
    ADD CONSTRAINT feedback_reports_pkey PRIMARY KEY (id);


--
-- Name: labels labels_pkey; Type: CONSTRAINT; Schema: public; Owner: amcadmmap
--

ALTER TABLE ONLY public.labels
    ADD CONSTRAINT labels_pkey PRIMARY KEY (id);


--
-- Name: printers printers_pkey; Type: CONSTRAINT; Schema: public; Owner: amcadmmap
--

ALTER TABLE ONLY public.printers
    ADD CONSTRAINT printers_pkey PRIMARY KEY (id);


--
-- Name: refresh_token refresh_token_pkey; Type: CONSTRAINT; Schema: public; Owner: amcadmmap
--

ALTER TABLE ONLY public.refresh_token
    ADD CONSTRAINT refresh_token_pkey PRIMARY KEY (id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: amcadmmap
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: ix_feedback_reports_id; Type: INDEX; Schema: public; Owner: amcadmmap
--

CREATE INDEX ix_feedback_reports_id ON public.feedback_reports USING btree (id);


--
-- Name: ix_labels_id; Type: INDEX; Schema: public; Owner: amcadmmap
--

CREATE INDEX ix_labels_id ON public.labels USING btree (id);


--
-- Name: ix_printers_id; Type: INDEX; Schema: public; Owner: amcadmmap
--

CREATE INDEX ix_printers_id ON public.printers USING btree (id);


--
-- Name: ix_refresh_token_id; Type: INDEX; Schema: public; Owner: amcadmmap
--

CREATE INDEX ix_refresh_token_id ON public.refresh_token USING btree (id);


--
-- Name: ix_refresh_token_token; Type: INDEX; Schema: public; Owner: amcadmmap
--

CREATE UNIQUE INDEX ix_refresh_token_token ON public.refresh_token USING btree (token);


--
-- Name: ix_users_id; Type: INDEX; Schema: public; Owner: amcadmmap
--

CREATE INDEX ix_users_id ON public.users USING btree (id);


--
-- Name: ix_users_username; Type: INDEX; Schema: public; Owner: amcadmmap
--

CREATE UNIQUE INDEX ix_users_username ON public.users USING btree (username);


--
-- Name: SCHEMA public; Type: ACL; Schema: -; Owner: amcadmmap
--

REVOKE USAGE ON SCHEMA public FROM PUBLIC;
GRANT ALL ON SCHEMA public TO PUBLIC;


--
-- PostgreSQL database dump complete
--


