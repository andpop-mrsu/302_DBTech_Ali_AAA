PRAGMA foreign_keys = ON;
BEGIN TRANSACTION;

INSERT INTO users (last_name, first_name, email, gender_id) VALUES
  ('Amir',      'Ali',         'ali.amir@mail.ru',          (SELECT id FROM genders WHERE code='M')),
  ('Arikov',    'Evinir',      'evinir.arikov@mail.ru',     (SELECT id FROM genders WHERE code='M')),
  ('Botikov',   'Stanislav',   'stanislav.botikov@mail.ru', (SELECT id FROM genders WHERE code='M')),
  ('Butyakina', 'Olesya',      'olesya.butyakina@mail.ru',  (SELECT id FROM genders WHERE code='F')),
  ('Верочкин',  'Дмитрий',     'dmitry.verochkin@mail.ru',  (SELECT id FROM genders WHERE code='M'));

INSERT OR IGNORE INTO genres (name) VALUES ('Action'), ('Fantasy'), ('Sci-Fi');

INSERT INTO movies (title, year) VALUES
  ('The Dark Knight',  2008),
  ('The Lord of the Rings: The Fellowship of the Ring', 2001),
  ('Tenet',            2020);

INSERT INTO movie_genres (movie_id, genre_id)
SELECT m.id, g.id
FROM movies m, genres g
WHERE (m.title='The Dark Knight'      AND g.name='Action')
   OR (m.title='The Lord of the Rings: The Fellowship of the Ring' AND g.name='Fantasy')
   OR (m.title='Tenet'                AND g.name='Sci-Fi');

INSERT INTO ratings (user_id, movie_id, rating) VALUES
  ((SELECT id FROM users  WHERE email='ali.amir@mail.ru'),
   (SELECT id FROM movies WHERE title='The Dark Knight'), 5),
  ((SELECT id FROM users  WHERE email='ali.amir@mail.ru'),
   (SELECT id FROM movies WHERE title='The Lord of the Rings: The Fellowship of the Ring'), 5),
  ((SELECT id FROM users  WHERE email='ali.amir@mail.ru'),
   (SELECT id FROM movies WHERE title='Tenet'), 4);

COMMIT;
