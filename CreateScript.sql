CREATE TABLE IF NOT EXISTS musical_genres (
    id serial PRIMARY KEY,
    name_genre VARCHAR(60) NOT NULL
);

CREATE TABLE IF NOT EXISTS artists (
    id serial PRIMARY KEY,
    name VARCHAR(60) NOT NULL
);

CREATE TABLE IF NOT EXISTS artist_genre (
    genre_id INTEGER REFERENCES musical_genres(id),
    artist_id INTEGER REFERENCES artists(id),
    CONSTRAINT pk PRIMARY KEY (genre_id, artist_id)
);

CREATE TABLE IF NOT EXISTS albums (
    id serial PRIMARY KEY,
    title VARCHAR(60) NOT NULL,
    year INT CHECK (year BETWEEN 1900 AND 2100)
);

CREATE TABLE IF NOT EXISTS artist_album (
    artist_id INTEGER REFERENCES artists(id),
    album_id INTEGER REFERENCES albums(id),
    CONSTRAINT pk2 PRIMARY KEY (artist_id, album_id)
);

CREATE TABLE IF NOT EXISTS tracks (
    id serial PRIMARY KEY,
    title VARCHAR(60) NOT NULL,
    duration_sec INT CHECK (duration_sec > 0),
    album_id INTEGER REFERENCES albums(id)
);

CREATE TABLE IF NOT EXISTS collections (
    id serial PRIMARY KEY,
    title VARCHAR(60) NOT NULL,
    year INT CHECK (year BETWEEN 1900 AND 2100)
);

CREATE TABLE IF NOT EXISTS track_collection (
    collection_id INTEGER REFERENCES collections(id),
    track_id INTEGER REFERENCES tracks(id),
    CONSTRAINT pk3 PRIMARY KEY (collection_id, track_id)
);

