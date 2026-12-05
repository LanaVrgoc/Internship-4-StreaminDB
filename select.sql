SELECT v.id, v.title, v.release_year
FROM video v
JOIN video_genre vg ON vg.id_video = v.id
JOIN genre g ON g.id = vg.id_genre
WHERE g.genre_name ILIKE 'horror'
  AND v.release_year = 2025;


SELECT p.first_name, p.last_name, v.title, a.character_name
FROM acts a
JOIN person p ON p.id = a.id_person
JOIN video v ON v.id = a.id_video
WHERE v.type_video = 'film';

SELECT id, title, type_video, release_year
FROM video
WHERE release_year = 2025;


SELECT id, title, type_video, age_restriction
FROM video
WHERE age_restriction = '18';

SELECT e.id, e.title, e.number, e.minutes
FROM episode e
WHERE e.minutes > 60;

SELECT id, title, type_video, release_year
FROM video
WHERE has_trailer = TRUE;

SELECT id, first_name, last_name, birth_date
FROM person
WHERE birth_date < DATE '1985-01-01';

SELECT id, first_name, last_name, is_active
FROM person
WHERE is_active = TRUE;

SELECT id, first_name, last_name, city
FROM app_user
WHERE city = 'Split';

SELECT id, first_name, last_name, email
FROM app_user
WHERE email LIKE '%@gmail.com';

SELECT id, first_name, last_name, birth_date
FROM app_user
WHERE birth_date > CURRENT_DATE - INTERVAL '25 years';

SELECT id, sub_type, price, max_screens, quality
FROM subscription_plan
WHERE price > 12;

SELECT s.id, s.id_user, s.start_date, s.end_date, s.status, s.total
FROM subscription s
JOIN subscription_plan sp ON sp.id = s.id_plan
WHERE sp.sub_type = 'Premium';

SELECT id, id_user, id_plan, start_date, end_date, status
FROM subscription
WHERE status = 'active';

SELECT id, first_name, last_name, role, contact
FROM staff
WHERE has_nda = TRUE;

SELECT id, title, type_video, release_year, country
FROM video
WHERE country = 'Croatia'
ORDER BY title;

SELECT v.title, COUNT(e.id) AS episode_count
FROM video v
LEFT JOIN season s ON s.id_video = v.id
LEFT JOIN episode e ON e.id_season = s.id
GROUP BY v.id, v.title
ORDER BY v.title;
