DROP TABLE IF EXISTS Song_Musician;
DROP TABLE IF EXISTS Musician_Instrument;
DROP TABLE IF EXISTS Song;
DROP TABLE IF EXISTS Album;
DROP TABLE IF EXISTS Instrument;
DROP TABLE IF EXISTS Musician;

CREATE TABLE Musician (
    musician_id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    street VARCHAR(255),
    city VARCHAR(255),
    phone_number VARCHAR(20)
);

CREATE TABLE Instrument (
    instrument_name VARCHAR(100) PRIMARY KEY,
    musical_key VARCHAR(20) NOT NULL
);

CREATE TABLE Album (
    album_id INT PRIMARY KEY,
    title VARCHAR(255) NOT NULL UNIQUE,
    copyright_date DATE,
    producer_id INT NOT NULL,
    FOREIGN KEY (producer_id) REFERENCES Musician(musician_id)
);

CREATE TABLE Song (
    song_id INT PRIMARY KEY,
    title VARCHAR(255) NOT NULL UNIQUE,
    author VARCHAR(255),
    album_id INT NOT NULL,
    FOREIGN KEY (album_id) REFERENCES Album(album_id)
);

CREATE TABLE Musician_Instrument (
    musician_id INT NOT NULL,
    instrument_name VARCHAR(100) NOT NULL,
    PRIMARY KEY (musician_id, instrument_name),
    FOREIGN KEY (musician_id) REFERENCES Musician(musician_id),
    FOREIGN KEY (instrument_name) REFERENCES Instrument(instrument_name)
);

CREATE TABLE Song_Musician (
    song_id INT NOT NULL,
    musician_id INT NOT NULL,
    PRIMARY KEY (song_id, musician_id),
    FOREIGN KEY (song_id) REFERENCES Song(song_id),
    FOREIGN KEY (musician_id) REFERENCES Musician(musician_id)
);

CREATE INDEX idx_album_producer ON Album(producer_id);
CREATE INDEX idx_song_album ON Song(album_id);
CREATE INDEX idx_musician_instrument_musician ON Musician_Instrument(musician_id);
CREATE INDEX idx_musician_instrument_instrument ON Musician_Instrument(instrument_name);
CREATE INDEX idx_song_musician_song ON Song_Musician(song_id);
CREATE INDEX idx_song_musician_musician ON Song_Musician(musician_id);
