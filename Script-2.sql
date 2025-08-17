CREATE TABLE IF NOT EXISTS MusicalGenres (
	id serial PRIMARY KEY,
	name_genre VARCHAR(60) NOT NULL
);

CREATE TABLE IF NOT EXISTS Artists (
	id serial PRIMARY KEY,
	name VARCHAR(60) NOT NULL
);

CREATE TABLE IF NOT EXISTS ArtistsGenres (
	genre_id INTEGER REFERENCES MusicalGenres(id),
	artist_id INTEGER REFERENCES Artists(id),
	CONSTRAINT pk PRIMARY KEY (genre_id, artist_id)
);

CREATE TABLE IF NOT EXISTS Albums (
	id serial PRIMARY KEY,
	title VARCHAR(60) NOT NULL,
	year INT CHECK (year BETWEEN 1900 AND 2100)
);

CREATE TABLE IF NOT EXISTS ArtistsAlbums (
	artist_id INTEGER REFERENCES Artists(id),
	album_id INTEGER REFERENCES Albums(id),
	CONSTRAINT pk2 PRIMARY KEY (artist_id, album_id)
);

CREATE TABLE IF NOT EXISTS Tracks (
	id serial PRIMARY KEY,
	title VARCHAR(60) NOT NULL,
	duration INTERVAL NOT NULL,
	album_id INTEGER REFERENCES Albums(id)
);

CREATE TABLE IF NOT EXISTS Collections (
	id serial PRIMARY KEY,
	title VARCHAR(60) NOT NULL,
	year INT CHECK (year BETWEEN 1900 AND 2100)
);

CREATE TABLE IF NOT EXISTS TracksCollections (
	collection_id INTEGER REFERENCES Collections(id),
	track_id INTEGER REFERENCES Tracks(id),
	CONSTRAINT pk3 PRIMARY KEY (collection_id, track_id)
);


