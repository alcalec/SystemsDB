-- Query 1
-- This inserts all the data into the producers table
INSERT INTO producers (producer_id, producer_name, nationality)
VALUES
(1, 'George Michael', 'British'),
(2, 'Frank Ocean', 'American'),
(3, 'Noah Kahan', 'American'),
(4, 'Jordan Evans', 'American'),
(5, 'Sir Nolan', 'American'),
(6, 'Simon On The Moon', 'American'),
(7, 'Daniel Caesar', 'Canadian'),
(8, 'DJ Dahi', 'American'),
(9, 'Sounwave', 'American'),
(10, 'Larrance Dopson', 'American'),
(11, 'Flying Lotus', 'American'),
(12, 'James Ford', 'British'),
(13, 'Nigel Godrich', 'British'),
(14, 'Kevin Parker', 'Australian'),
(15, 'Pink Floyd', 'British'),
(16, 'Marvin Gaye', 'American'),
(17, 'Bart Butler', 'American');

-- Query 2 --
-- This shows the artist and their albums with the release year
SELECT
    albums.album_name,
    artists.artist_name,
    albums.release_year
FROM albums
JOIN artists
    ON albums.artist_name = artists.artist_name
ORDER BY artists.artist_name;

-- Query 3 --
-- This shows each song with its associated album and how long in seconds it is
SELECT
    songs.song_name,
    albums.album_name,
    songs.duration
FROM songs
JOIN albums
    ON songs.album_id = albums.id
ORDER BY albums.album_name;

-- Query 4 --
-- This counts how many albums each artist has
SELECT
    artist_name,
    COUNT(*) AS total_albums
FROM albums
GROUP BY artist_name
ORDER BY total_albums DESC;

-- Query 5 --
-- This shows grammy awards 2010 or later
SELECT
    category,
    award_year,
    album_id,
    song_id
FROM grammy_wins
WHERE award_year >= 2010
ORDER BY award_year;
