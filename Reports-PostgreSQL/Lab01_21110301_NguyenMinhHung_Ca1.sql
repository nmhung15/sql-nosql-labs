--Nguyen Minh Hung - 21110301
-- Cau 1
CREATE TABLE myemployees (
	employee_id		SERIAL PRIMARY KEY,
	firstname 		VARCHAR(20),  
	lastname 		VARCHAR(20), 
	title 			VARCHAR(40) DEFAULT '' NOT NULL, 
	age 			INTEGER CHECK (age >= 0),
	salary 			INTEGER CHECK (salary <= 100000)
);

-- Cau 2
INSERT INTO myemployees (employee_id, firstname, lastname, title, age, salary) VALUES
(1, 'Jonie', 'Weber', 'Secretary', 28, 19500),
(2, 'Potsy', 'Weber', 'Programmer', 32, 45300),
(3, 'Dirk', 'Smith', 'Programmer II', 45, 75020),
(4, 'Mike', 'Nicols', 'Programmer', 25, 35000),
(5, 'Jim', 'Smith', 'Secretary', 24, 17000),
(6, 'Dean', 'Yeager', 'Programmer II', 39, 73000);
INSERT INTO myemployees (employee_id, firstname, lastname, age, salary) VALUES
(7, 'Mark', 'Middleton', 21, 10000);

-- Cau 3
SELECT * FROM myemployees;

-- Cau 4
SELECT * FROM myemployees WHERE salary < 30000;

-- Cau 5
SELECT firstname, lastname FROM myemployees WHERE age > 30;

-- Cau 6 
SELECT firstname, lastname, salary FROM myemployees WHERE title = 'Programmer';

-- Cau 7
SELECT * FROM myemployees WHERE lastname LIKE '%ebe%';

-- Cau 8
SELECT * FROM myemployees WHERE firstname = 'Potsy';

-- Cau 9
SELECT * FROM myemployees WHERE lastname LIKE '%ith';

-- Cau 10
UPDATE myemployees SET lastname = 'Williams' WHERE firstname = 'Jonie' AND lastname = 'Weber';

-- Cau 11
UPDATE myemployees SET age = age+1 WHERE firstname = 'Dirk' AND lastname = 'Smith';

-- Cau 12
UPDATE myemployees SET title = 'Administrative Assistant' WHERE title = 'Secretary';

-- Cau 13
UPDATE myemployees SET salary = salary + 3500 WHERE salary < 30000;

-- Cau 14
UPDATE myemployees SET salary = salary + 4500 WHERE salary > 33500;

-- Cau 15
UPDATE myemployees SET title = 'Programmer III' WHERE title = 'Programmer II';
UPDATE myemployees SET title = 'Programmer II' WHERE title = 'Programmer';

-- Cau 16
DELETE FROM myemployees WHERE firstname = 'Jonie' AND lastname = 'Williams';

-- Cau 17
DELETE FROM myemployees WHERE salary > 70000;

-- Cau 18
CREATE DATABASE music WITH OWNER = 'nguyenhung' ENCODING = 'UTF8';

-- Cau 19
CREATE TABLE artist(
	id 		SERIAL PRIMARY KEY,
	name 	VARCHAR(40) NOT NULL
);

CREATE TABLE album(
	id 			SERIAL PRIMARY KEY,
	title 		VARCHAR(100) NOT NULL
);

CREATE TABLE track(
	id 			SERIAL PRIMARY KEY,
	title 		VARCHAR(100) NOT NULL,
	len 		INTEGER,
	rating		INTEGER,
	count		INTEGER DEFAULT 0,
	album_id	INTEGER REFERENCES album(id) ON DELETE CASCADE,
	artist_id	INTEGER REFERENCES artist(id) ON DELETE CASCADE
);

-- Cau 20
COPY artist FROM 'D:\DataPostgreSQL\artist.csv' DELIMITER ',' CSV HEADER;
COPY album FROM 'D:\DataPostgreSQL\album.csv' DELIMITER ',' CSV HEADER;
COPY track FROM 'D:\DataPostgreSQL\track.csv' DELIMITER ',' CSV HEADER;

-- Cau 21
CREATE TEMP TABLE temp_track (
    title 		VARCHAR(100),
    artist_name VARCHAR(100),
    album_title VARCHAR(100),
    count 		INTEGER,
    rating 		INTEGER,
    len 		INTEGER
);

COPY temp_track FROM 'D:/DataPostgreSQL/track_raw.csv' DELIMITER ',' CSV;

INSERT INTO artist (name)
SELECT ttr.artist_name
FROM temp_track ttr
LEFT JOIN artist a ON ttr.artist_name = a.name
WHERE a.id IS NULL;

INSERT INTO album (title)
SELECT ttr.album_title
FROM temp_track ttr
LEFT JOIN album a ON ttr.album_title = a.title
WHERE a.id IS NULL;

INSERT INTO track (title, len, rating, count, album_id, artist_id)
SELECT 
    ttr.title, ttr.len, ttr.rating, ttr.count,
    alb.id AS album_id, art.id AS artist_id
FROM temp_track ttr
INNER JOIN album alb ON ttr.album_title = alb.title
INNER JOIN artist art ON ttr.artist_name = art.name
ON CONFLICT (id) DO NOTHING;

--Sua cau 21
'''
CREATE TEMP TABLE track_raw....

COPY track_raw(title, artist_name, album_name, count, rating, len) FROM 'D:...' DELIMITER ',' CSV;
INSERT INTO artist(name) SELECT DISTINCT artist_name FROM track_raw;
INSERT INTO album(title) SLECT DISTINCT album_title FROM track_raw;

- Cach 1:
INSERT INTO track(title, count, rating, len, album_id, artist_id)
SELECT t.title, t.rating, t.len, a.id AS album_id, ar.td AS artist.id
FROM track_Raw t
JOIN album a ON t.album_title = a.title
JOIN artist ar on t.artist_name = ar.name

-Cach 2:
INSERT INTO ....
SELECT t.title, t.len, t.raing, 
	(SELECT id FROM album a WHERE a.title = t.album.title),
	(...)
from track_raw t;
'''