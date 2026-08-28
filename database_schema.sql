CREATE TABLE IF NOT EXISTS Artists (
	id integer PRIMARY KEY,
	first_name text NOT NULL,
	last_name text NOT NULL,
	birth_date text,
	death_date text,
	nationality text,
	FOREIGN KEY (id) REFERENCES Performers (id)
);

CREATE TABLE IF NOT EXISTS ChamberEnsembles (
	id integer PRIMARY KEY,
	name text NOT NULL,
	FOREIGN KEY (id) REFERENCES Performers (id)
);

CREATE TABLE IF NOT EXISTS ChamberEnsembleArtists (
	chamber_ensemble integer,
	artist integer,
	PRIMARY KEY (chamber_ensemble, artist),
	FOREIGN KEY (chamber_ensemble) REFERENCES ChamberEnsembles (id),
	FOREIGN KEY (artist) REFERENCES Artists (id)
);

CREATE TABLE IF NOT EXISTS Orchestras (
	id integer PRIMARY KEY,
	name text NOT NULL,
	FOREIGN KEY (id) REFERENCES Performers (id)
);

CREATE TABLE IF NOT EXISTS Performers (
	id integer PRIMARY KEY
);

CREATE TABLE IF NOT EXISTS Pieces (
	id integer PRIMARY KEY,
	composer integer NOT NULL,
	name text NOT NULL,
	year integer,
	FOREIGN KEY (composer) REFERENCES Artists (id)
);

CREATE TABLE IF NOT EXISTS Recordings (
	id integer PRIMARY KEY,
	piece integer NOT NULL,
	year integer,
	FOREIGN KEY (piece) REFERENCES Pieces (id)
);

CREATE TABLE IF NOT EXISTS RecordingPerformers (
	recording integer,
	performer integer,
	is_soloist boolean,
	performing text,
	PRIMARY KEY (recording, performer),
	FOREIGN KEY (recording) REFERENCES Recordings (id),
	FOREIGN KEY (performer) REFERENCES Performer (id)	
);

CREATE VIEW IF NOT EXISTS 
	ComposerPieces(composer_first_name, composer_last_name, piece, year)
AS
	SELECT 
		a.first_name,
		a.last_name,
		p.name,
		p.year
	FROM
		Pieces p
	JOIN
		Artists a
		ON p.composer = a.id;
