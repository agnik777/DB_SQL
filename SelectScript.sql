/* Задание 2 */

SELECT title, duration_sec 
FROM tracks
WHERE duration_sec = (SELECT MAX(duration_sec) FROM tracks);

SELECT title, duration_sec 
FROM tracks
WHERE duration_sec >= 210;

SELECT title, year 
FROM collections
WHERE year BETWEEN 2018 AND 2020;

SELECT name
FROM artists
WHERE TRIM(name) NOT LIKE '% %';

SELECT title 
FROM tracks
WHERE LOWER(title) LIKE '%мой%' OR LOWER(title) LIKE '%my%';

/* Задание 3 */

SELECT mg.name_genre, COUNT(ag.artist_id) count_artists
FROM musical_genres mg 
JOIN artist_genre ag ON mg.id = ag.genre_id 
GROUP BY mg.name_genre; 

SELECT a.title, COUNT(t.title) count_tracks, a.year
FROM albums a 
JOIN tracks t ON a.id = t.album_id 
WHERE a.year BETWEEN 2019 AND 2020
GROUP BY a.title, a.year; 

SELECT a.title, AVG(t.duration_sec) avg_duration_sec
FROM albums a 
JOIN tracks t ON a.id = t.album_id 
GROUP BY a.title
ORDER BY avg_duration_sec; 

SELECT a.name
FROM artists a
WHERE a.name NOT IN 
(SELECT a.name
FROM artists a 
JOIN artist_album aa ON a.id = aa.artist_id 
JOIN albums al ON aa.album_id = al.id 
WHERE al.year = 2020);

SELECT DISTINCT c.title
FROM collections c 
JOIN track_collection tc ON c.id = tc.collection_id 
JOIN tracks t ON tc.track_id = t.id 
JOIN albums al ON t.album_id = al.id 
JOIN artist_album aa ON al.id = aa.album_id 
JOIN artists a ON aa.artist_id = a.id 
WHERE a.name = 'Даниил'; 

/* Задание 4 */

SELECT al.title, COUNT(DISTINCT a.name) number_of_artists, 
COUNT(DISTINCT mg.name_genre) number_of_genres
FROM albums al
JOIN artist_album aa ON al.id = aa.album_id 
JOIN artists a ON aa.artist_id = a.id 
JOIN artist_genre ag ON a.id = ag.artist_id 
JOIN musical_genres mg ON ag.genre_id = mg.id 
GROUP BY al.title
HAVING COUNT(DISTINCT a.name) > 1 AND COUNT(DISTINCT mg.name_genre) > 1; 

SELECT t.title
FROM tracks t 
LEFT JOIN track_collection tc ON t.id = tc.track_id 
WHERE tc.track_id IS NULL; 

SELECT a.name, MIN(t.duration_sec)
FROM artists a 
JOIN artist_album aa ON a.id = aa.artist_id 
JOIN albums al ON aa.album_id = al.id 
JOIN tracks t ON al.id = t.album_id 
GROUP BY a.name
HAVING MIN(t.duration_sec) = (SELECT MIN(duration_sec) FROM tracks);

WITH counts AS (
    SELECT al.title AS album_title, 
        COUNT(t.album_id) AS track_count
    FROM albums al 
    JOIN tracks t ON al.id = t.album_id 
    GROUP BY al.title
    )
SELECT album_title, track_count
FROM counts 
WHERE track_count = (SELECT MIN(track_count) FROM counts); 

