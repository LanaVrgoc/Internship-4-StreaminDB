CREATE TYPE VIDEO_TYPE AS ENUM ('film', 'show');

CREATE TYPE AGE_RESTRICTION AS ENUM ('U', '12', '15', '18');

CREATE TYPE STATUS AS ENUM (
	'coming soon',
	'available',
	'downloaded'
);

CREATE TYPE PERSON_ROLE AS ENUM (
	'main',
	'side',
	'guest'
);

CREATE TYPE SUBSCRIPTION_TYPE AS ENUM (
	'Basic',
	'Standard',
	'Premium'
);

CREATE TYPE QUALITY AS ENUM ('SD', 'HD', 'UHD');

CREATE TYPE PURCHASE_TYPE AS ENUM (
	'rental',
	'purchase'
);

CREATE TYPE SUB_STATUS AS ENUM (
	'active',
	'cancelled',
	'expired'
);

CREATE TYPE STAFF_ROLE AS ENUM (
	'editor', 
	'moderator', 
	'support', 
	'administrator'
);

CREATE TYPE BADGE_STATUS AS ENUM ('active', 'expired');

CREATE TABLE genre (
	id SERIAL PRIMARY KEY,
	genre_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE video (
	id SERIAL PRIMARY KEY,
	title VARCHAR(1000) NOT NULL,
	type_video VIDEO_TYPE NOT NULL,
	release_year INTEGER NOT NULL,
	country VARCHAR(100) NOT NULL,
	age_restriction AGE_RESTRICTION NOT NULL,
	status STATUS NOT NULL,
	has_trailer BOOLEAN NOT NULL,
	UNIQUE (id, type_video)
);

CREATE TABLE video_genre (
	id_video INTEGER NOT NULL REFERENCES video(id),
	id_genre INTEGER NOT NULL REFERENCES genre(id),
	PRIMARY KEY (id_video, id_genre)	
);

CREATE TABLE season (
	id SERIAL PRIMARY KEY,
	id_video INTEGER NOT NULL,
	type_video VIDEO_TYPE NOT NULL DEFAULT 'show' CHECK (type_video = 'show'),
	number INTEGER NOT NULL,
	release_year INTEGER,
	UNIQUE (id_video, number),
	FOREIGN KEY (id_video, type_video) REFERENCES video (id, type_video)
);

CREATE TABLE episode (
	id SERIAL PRIMARY KEY,
	id_season INTEGER NOT NULL REFERENCES season(id),
	number INTEGER NOT NULL,
	title VARCHAR(1000) NOT NULL,
	minutes INTEGER NOT NULL,
	UNIQUE (id_season, number)
);

CREATE TABLE person (
	id SERIAL PRIMARY KEY,
	first_name VARCHAR(100) NOT NULL,
	last_name VARCHAR(100) NOT NULL,
	country VARCHAR(100),
	birth_date DATE,
	is_active BOOLEAN NOT NULL
);

CREATE TABLE acts (
	id SERIAL PRIMARY KEY,
	id_person INTEGER NOT NULL REFERENCES person(id),
	id_video INTEGER NOT NULL REFERENCES video(id),
	role PERSON_ROLE NOT NULL,
	character_name VARCHAR(100),
	UNIQUE (id_person, id_video, character_name, role)
);

CREATE TABLE subscription_plan (
	id SERIAL PRIMARY KEY,
	sub_type SUBSCRIPTION_TYPE NOT NULL UNIQUE,
	price INTEGER NOT NULL,
	max_screens INTEGER NOT NULL,
	quality QUALITY NOT NULL,
	description TEXT
);

CREATE TABLE app_user (
	id SERIAL PRIMARY KEY,
	first_name VARCHAR(100) NOT NULL,
	last_name VARCHAR(100) NOT NULL,
	birth_date DATE NOT NULL CHECK (birth_date <= (CURRENT_DATE - INTERVAL '16 years')),
	city VARCHAR(100) NOT NULL,
	email VARCHAR(200) NOT NULL UNIQUE,
	country VARCHAR(100) NOT NULL
);


CREATE TABLE subscription (
	id SERIAL PRIMARY KEY,
	id_user INTEGER REFERENCES app_user(id),
	id_plan INTEGER REFERENCES subscription_plan(id),
	start_date DATE NOT NULL,
	end_date DATE NOT NULL,
	status SUB_STATUS NOT NULL,
	total NUMERIC(10,2) NOT NULL CHECK (total >= 0),
	CHECK (end_date >= start_date)
);

CREATE TABLE purchase (
   	id SERIAL PRIMARY KEY,
	id_user INTEGER NOT NULL REFERENCES app_user(id),
	purchased_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	total NUMERIC(10,2) NOT NULL CHECK (total >= 0)
);

CREATE TABLE purchase_item (
	id SERIAL PRIMARY KEY,
	id_purchase INTEGER NOT NULL REFERENCES purchase(id),
	id_video INTEGER NOT NULL REFERENCES video(id),
	purchase_type PURCHASE_TYPE NOT NULL,
	price NUMERIC(10,2) NOT NULL CHECK (price >= 0),
	quantity INTEGER NOT NULL DEFAULT 1 CHECK (quantity > 0),
	UNIQUE (id_purchase, id_video, purchase_type)
);

CREATE TABLE review (
	id SERIAL PRIMARY KEY,
	id_user INTEGER REFERENCES app_user(id),
	id_video INTEGER REFERENCES video(id),
	rating INTEGER NOT NULL CHECK (rating BETWEEN 1 AND 10),
	comment TEXT,
	review_date DATE NOT NULL,
	UNIQUE (id_user, id_video)
);


CREATE TABLE staff (
	id SERIAL PRIMARY KEY,
	first_name VARCHAR(100) NOT NULL,
	last_name VARCHAR(100) NOT NULL,
	birth_date DATE NOT NULL,
	role STAFF_ROLE NOT NULL,
	contact VARCHAR(200) NOT NULL,
	has_nda BOOLEAN NOT NULL DEFAULT FALSE,
	CHECK (role <> 'moderator' OR birth_date <= (CURRENT_DATE - INTERVAL '18 years'))
);

CREATE TABLE premium_badge (
	id SERIAL PRIMARY KEY,
	id_user INTEGER NOT NULL REFERENCES app_user(id),
	activation_date DATE NOT NULL,
	status BADGE_STATUS NOT NULL
);