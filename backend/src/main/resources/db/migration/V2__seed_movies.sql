-- Seed data: popular movies, exported once from TMDB (themoviedb.org).
-- Images are still served from TMDB's public image CDN (image.tmdb.org).

INSERT INTO genres (id, name) VALUES
  (1, 'Action'),
  (2, 'Adventure'),
  (3, 'Animation'),
  (4, 'Comedy'),
  (5, 'Crime'),
  (6, 'Documentary'),
  (7, 'Drama'),
  (8, 'Family'),
  (9, 'Fantasy'),
  (10, 'History'),
  (11, 'Horror'),
  (12, 'Music'),
  (13, 'Mystery'),
  (14, 'Romance'),
  (15, 'Science Fiction'),
  (16, 'Thriller'),
  (17, 'War');

-- 1. Avengers: Doomsday
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (1, 'Avengers: Doomsday', 'Beloved heroes from three distinct universes are set on a deadly collision course and face an existential threat unlike anything they''ve ever encountered.', 'Meet your doom.', 'https://image.tmdb.org/t/p/w500/jzPwsojjFStf5lR5Nm07w2hH56G.jpg', 'https://image.tmdb.org/t/p/w1280/tXNt66khUBZcusc22INKCeGRr4l.jpg', '2026-12-16', 152, 6.6, 1801.81, 'Wb8Tq_HD4E8');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (1, 15), (1, 1), (1, 2);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (1, 'Robert Downey Jr.', 'Victor von Doom', 'https://image.tmdb.org/t/p/w185/5qHNjhtjMD4YWH3UP0rm4tKwxCL.jpg', 0),
  (1, 'Chris Evans', 'Steve Rogers', 'https://image.tmdb.org/t/p/w185/3bOGNsHlrswhyW79uvIHH1V43JI.jpg', 1),
  (1, 'Chris Hemsworth', 'Thor', 'https://image.tmdb.org/t/p/w185/piQGdoIQOF3C1EI5cbYZLAW1gfj.jpg', 2),
  (1, 'Pedro Pascal', 'Reed Richards / Mr. Fantastic', 'https://image.tmdb.org/t/p/w185/oKcMbVn0NJTNzQt0ClKKvVXkm60.jpg', 3),
  (1, 'Paul Rudd', 'Scott Lang / Ant-Man', 'https://image.tmdb.org/t/p/w185/6jtwNOLKy0LdsRAKwZqgYMAfd5n.jpg', 4),
  (1, 'Anthony Mackie', 'Sam Wilson / Captain America', 'https://image.tmdb.org/t/p/w185/vecvTm7SimizluJkyIwBxeLbvRm.jpg', 5),
  (1, 'Florence Pugh', 'Yelena Belova', 'https://image.tmdb.org/t/p/w185/qqDsryavx9rwSMhDAxW6OC7oNQg.jpg', 6),
  (1, 'Vanessa Kirby', 'Sue Storm / Invisible Woman', 'https://image.tmdb.org/t/p/w185/a8a9U00KL2JJkkekzhNnueIGKKF.jpg', 7),
  (1, 'Ebon Moss-Bachrach', 'Ben Grimm / The Thing', 'https://image.tmdb.org/t/p/w185/bpynXAyo75U5c3nkPHAEGv37OXK.jpg', 8),
  (1, 'Wyatt Russell', 'John Walker', 'https://image.tmdb.org/t/p/w185/zIldBzXdBWskPZB7x35G2hYEVDo.jpg', 9);

-- 2. Recep Ivedik 8 - Part 1: On Tab
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (2, 'Recep Ivedik 8 - Part 1: On Tab', 'Nurullah’s coffeehouse is on the verge of closing under mounting unpaid tabs. When Recep learns that one of its biggest debtors, Hulusi, was fired and denied his retirement payment, he decides to step in. Taking Hulusi’s place, Recep becomes a security guard for the first time. His new job soon leads him into a string of funny, unexpected, and increasingly complicated adventures in every new role.', NULL, 'https://image.tmdb.org/t/p/w500/ceBi43r8lBssQ59hFqWxzN1tJ0s.jpg', 'https://image.tmdb.org/t/p/w1280/6IY6Ok90VrBR4Xnr9DIeCeeCYP2.jpg', '2026-12-11', 88, 5, 355.35, NULL);
INSERT INTO movie_genres (movie_id, genre_id) VALUES (2, 4);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (2, 'Şahan Gökbakar', 'Recep İvedik', 'https://image.tmdb.org/t/p/w185/gCNAAe0irKuZpbI1yfEbbWMJteE.jpg', 0),
  (2, 'Nurullah Çelebi', 'Nurullah', 'https://image.tmdb.org/t/p/w185/9q9wQnAuGfjTqOm80Sb68bE6c06.jpg', 1),
  (2, 'İrfan Kangı', 'Vedat Amir', 'https://image.tmdb.org/t/p/w185/18IJOT6KaWgUbJWxJfWL2Vg3SMT.jpg', 2),
  (2, 'Kerem Poyraz Kayaalp', 'Serkan', 'https://image.tmdb.org/t/p/w185/owYGOsaZpYRhtal9hSvDY5G2TVU.jpg', 3),
  (2, 'Eray Türk', 'Sinan', 'https://image.tmdb.org/t/p/w185/cJzZjIDBKbiGXg91tFFsiPw2h6t.jpg', 4),
  (2, 'Bülent Özgen', 'İbrahim', NULL, 5),
  (2, 'Fatma Tezcan', 'Zeynep', 'https://image.tmdb.org/t/p/w185/2BWO7tJkAFWf9qKMpFPsiGxc4fZ.jpg', 6),
  (2, 'Sonat Tokuç', NULL, 'https://image.tmdb.org/t/p/w185/8hP94JhhEmSXcnA94YqK1qVGGT0.jpg', 7),
  (2, 'Anıl Yıldız', 'Halil', NULL, 8),
  (2, 'İbrahim Korkunç', 'Hulusi', NULL, 9);

-- 3. Dune: Part Three
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (3, 'Dune: Part Three', 'Nearly two decades after he seized control of the Imperium, Paul Atreides is now a ruthless Emperor, and must face the consequences of his reign as old allies return, terrifying new threats emerge, and betrayal lurks in every shadow. Haunted by visions of Imperial collapse and the reappearance of his long-lost love, Paul is drawn into a sweeping conspiracy, with Chani at the heart of its unfolding mystery. As enemies close in, Paul must confront the true cost of power and the fate of those he loves the most.', 'The epic conclusion.', 'https://image.tmdb.org/t/p/w500/d43fvHQsIMa4kpyhKXw0haEJIvI.jpg', 'https://image.tmdb.org/t/p/w1280/Ab0xvjvnZIbqKUItfX08jf1qH17.jpg', '2026-12-15', 151, 7.4, 429.73, 'uJqaGLmZpGo');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (3, 15), (3, 7), (3, 1);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (3, 'Timothée Chalamet', 'Paul Atreides', 'https://image.tmdb.org/t/p/w185/dFxpwRpmzpVfP1zjluH68DeQhyj.jpg', 0),
  (3, 'Zendaya', 'Chani', 'https://image.tmdb.org/t/p/w185/cc5gOrkI2vO1sAWynTjCJ1S9qIn.jpg', 1),
  (3, 'Jason Momoa', 'Hayt / Duncan Idaho', 'https://image.tmdb.org/t/p/w185/rsdpJXHtKDq4oAlWQyF01N4neBV.jpg', 2),
  (3, 'Florence Pugh', 'Princess Irulan', 'https://image.tmdb.org/t/p/w185/qqDsryavx9rwSMhDAxW6OC7oNQg.jpg', 3),
  (3, 'Rebecca Ferguson', 'Lady Jessica', 'https://image.tmdb.org/t/p/w185/lJloTOheuQSirSLXNA3JHsrMNfH.jpg', 4),
  (3, 'Isaach de Bankolé', 'Farok', 'https://image.tmdb.org/t/p/w185/aGjABQBgTA3tduuh54hzWx0aQ44.jpg', 5),
  (3, 'Charlotte Rampling', 'Reverend Mother Mohiam', 'https://image.tmdb.org/t/p/w185/7fhg5FCcl0VfYERP5D0unpybqgx.jpg', 6),
  (3, 'Anya Taylor-Joy', 'Alia Atreides', 'https://image.tmdb.org/t/p/w185/qYNofOjlRke2MlJVihmJmEdQI4v.jpg', 7),
  (3, 'Robert Pattinson', 'Scytale', 'https://image.tmdb.org/t/p/w185/aQr7LOIBe15krp0SMbtKAEVUGrT.jpg', 8),
  (3, 'Javier Bardem', 'Stilgar', 'https://image.tmdb.org/t/p/w185/zfRID0jx8DKBluPGU9xtk9sZWUt.jpg', 9);

-- 4. Spider-Man: Brand New Day
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (4, 'Spider-Man: Brand New Day', 'Fighting crime full-time as Spider-Man in a world that doesn''t remember him—and the pressure of seeing his old friends move on without him—sparks a change in Peter Parker he may not have the power to control. But that transformation might also be the only thing that can stop a shocking new threat to the city and those he loves - a powerful villain no one can even see.', 'A brand new day starts now.', 'https://image.tmdb.org/t/p/w500/bjiS5ipwxb9JFy3XRRN4OAilSeX.jpg', 'https://image.tmdb.org/t/p/w1280/dzeCorl61ZdxbzfnciUkrc8JSZj.jpg', '2026-07-29', 145, 8.4, 257.6, 'P3uI5sLosKU');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (4, 15), (4, 1), (4, 2);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (4, 'Tom Holland', 'Peter Parker / Spider-Man', 'https://image.tmdb.org/t/p/w185/5OK84Wn1bIEIThFKcVoaN087mLj.jpg', 0),
  (4, 'Sadie Sink', 'Jean Grey', 'https://image.tmdb.org/t/p/w185/k7rP0YqnZfOy2UUDHfAsretHBnk.jpg', 1),
  (4, 'Tramell Tillman', 'William ''Bill'' Metzger', 'https://image.tmdb.org/t/p/w185/bEA15zMnkcXlRroYjKrFUWiiK7y.jpg', 2),
  (4, 'Zendaya', 'MJ', 'https://image.tmdb.org/t/p/w185/cc5gOrkI2vO1sAWynTjCJ1S9qIn.jpg', 3),
  (4, 'Jacob Batalon', 'Ned Leeds', 'https://image.tmdb.org/t/p/w185/53YhaL4xw4Sb1ssoHkeSSBaO29c.jpg', 4),
  (4, 'Jon Bernthal', 'Frank Castle / Punisher', 'https://image.tmdb.org/t/p/w185/aSH27tGD4PJoCO54RQnARSSSIQy.jpg', 5),
  (4, 'Mark Ruffalo', 'Bruce Banner / Hulk', 'https://image.tmdb.org/t/p/w185/iYzEb3Aaz294F9QwXjqwNfXjLiG.jpg', 6),
  (4, 'Florence Pugh', 'Yelena Belova / Black Widow', 'https://image.tmdb.org/t/p/w185/qqDsryavx9rwSMhDAxW6OC7oNQg.jpg', 7),
  (4, 'Liza Colón-Zayas', 'Detective Jean DeWolff', 'https://image.tmdb.org/t/p/w185/q2gHcef0wckji0AS8ZEO6cYx065.jpg', 8),
  (4, 'Marisa Tomei', 'May Parker', 'https://image.tmdb.org/t/p/w185/fj6t3XEXFTfA3mxicQAK3uZDdow.jpg', 9);

-- 5. Proxies
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (5, 'Proxies', 'A man walks into a police station with a confession, but soon reveals a larger scheme that sets off a twisted game connected to an impossible murder.', NULL, 'https://image.tmdb.org/t/p/w500/3WZXLIvgxsz2S9DcGEgsg4mYa5l.jpg', 'https://image.tmdb.org/t/p/w1280/o8lwVSOsDpSrnxPi3C10lx1bPj3.jpg', '2026-12-11', 126, 7.9, 195.29, 'drVqSxPSa6w');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (5, 13), (5, 16), (5, 5);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (5, 'Eduard Fernández', 'Ezequiel Quiroga Garcia', 'https://image.tmdb.org/t/p/w185/1oBOegVHnzjNAU3PFsulfYApEb8.jpg', 0),
  (5, 'Mario Casas', 'Víctor Varela', 'https://image.tmdb.org/t/p/w185/y0H8jDiOZqYKZkamv2z4cV9FLsl.jpg', 1),
  (5, 'Blanca Suárez', 'Mirna Koleff', 'https://image.tmdb.org/t/p/w185/otfekDB4sJbZeXavqyC0CKadSkQ.jpg', 2),
  (5, 'Nicolás Francella', 'Sergio Luján', 'https://image.tmdb.org/t/p/w185/tlWkiXvp97e7g23L2OQi79QyVMB.jpg', 3),
  (5, 'Alexandra Jiménez', 'Paula Griñán', 'https://image.tmdb.org/t/p/w185/wkVjpWajYRV1Bj7OyJmmFcb5ixF.jpg', 4),
  (5, 'Blanca Parés', 'Peque', 'https://image.tmdb.org/t/p/w185/rYxbnL5YuT4hA1gCdWvy9ON1w1R.jpg', 5),
  (5, 'Javier Beltrán', 'Oficial Sanz', 'https://image.tmdb.org/t/p/w185/9vR2zuPUu4qUmM5pAJ4T8BjS6G8.jpg', 6),
  (5, 'Ana Wagener', 'Samantha Goodrich', 'https://image.tmdb.org/t/p/w185/bDXE4wrVChAw0Sb6n1UPl2M6vat.jpg', 7),
  (5, 'Cristina Plazas', 'Jueza Velasco', 'https://image.tmdb.org/t/p/w185/bAX2sTh4hMJiqiNDZraAqUFtaOu.jpg', 8),
  (5, 'Carolina Román', 'Martina', 'https://image.tmdb.org/t/p/w185/cpsEqNbxVWCiwbk9PEIqya2WaoE.jpg', 9);

-- 6. The Odyssey
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (6, 'The Odyssey', 'Odysseus, the legendary King of Ithaca, embarks on a long and perilous journey home following the Trojan War. Throughout his voyage, he is forced to confront the whims of gods, mythological monsters, and trials that stretch both his cunning and his humanity to the breaking point.', 'Defy the gods.', 'https://image.tmdb.org/t/p/w500/5rhTDKUhPYvpdQIijFIs5VoWsON.jpg', 'https://image.tmdb.org/t/p/w1280/CB00q3rBf09v8OC0FVNPlBtwmN.jpg', '2026-07-15', 173, 8, 145.49, 'AyIZ9tiiN8I');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (6, 2), (6, 1), (6, 9);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (6, 'Matt Damon', 'Odysseus', 'https://image.tmdb.org/t/p/w185/aCvBXTAR9B1qRjIRzMBYhhbm1fR.jpg', 0),
  (6, 'Tom Holland', 'Telemachus', 'https://image.tmdb.org/t/p/w185/5OK84Wn1bIEIThFKcVoaN087mLj.jpg', 1),
  (6, 'Anne Hathaway', 'Penelope', 'https://image.tmdb.org/t/p/w185/s6tflSD20MGz04ZR2R1lZvhmC4Y.jpg', 2),
  (6, 'Robert Pattinson', 'Antinous', 'https://image.tmdb.org/t/p/w185/aQr7LOIBe15krp0SMbtKAEVUGrT.jpg', 3),
  (6, 'Himesh Patel', 'Eurylochus', 'https://image.tmdb.org/t/p/w185/icqsXLmU0FxBGTv63kkA0GcrecO.jpg', 4),
  (6, 'Charlize Theron', 'Calypso', 'https://image.tmdb.org/t/p/w185/gd7ShD0yt4bsR2STeQ19KQ6hvXL.jpg', 5),
  (6, 'John Leguizamo', 'Eumaeus', 'https://image.tmdb.org/t/p/w185/kwYCdxTlDh9zauUCg4mp2XTCQTw.jpg', 6),
  (6, 'Travis Scott', 'Bard', 'https://image.tmdb.org/t/p/w185/eBdm7HQS6lLGg4BocgfoJ5qB9yp.jpg', 7),
  (6, 'Corey Hawkins', 'Polybus', 'https://image.tmdb.org/t/p/w185/habqxQgt2ouTrrrjpbTfL6YVH7C.jpg', 8),
  (6, 'Jarreth J. Merz', 'Leodes', 'https://image.tmdb.org/t/p/w185/ze8WDEujZmTXdCLcUy0IaymwlcS.jpg', 9);

-- 7. The Hunger Games: Sunrise on the Reaping
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (7, 'The Hunger Games: Sunrise on the Reaping', 'Return to the world of Panem 24 years before Katniss Everdeen volunteers in her sister''s place, commencing on the morning of the reaping of the 50th Hunger Games, also known as the Second Quarter Quell.', 'Welcome to the Second Quarter Quell.', 'https://image.tmdb.org/t/p/w500/5ffVOGY3x3Sn3jovzvycJeizpks.jpg', 'https://image.tmdb.org/t/p/w1280/aqFZcr2dxSZ2UwWSo1WC6C0rwDf.jpg', '2026-11-18', 159, 7.6, 131.11, 'Dr060OLTodE');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (7, 15), (7, 1), (7, 2);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (7, 'Joseph Zada', 'Haymitch Abernathy', 'https://image.tmdb.org/t/p/w185/9im3Kn4J41tK2j90E3YhKbjd8qg.jpg', 0),
  (7, 'Jesse Plemons', 'Plutarch Heavensbee', 'https://image.tmdb.org/t/p/w185/v6WBJbm02mfzLhs8zeUzFRDtoly.jpg', 1),
  (7, 'Mckenna Grace', 'Maysilee Donner / Merrilee Donner', 'https://image.tmdb.org/t/p/w185/xDu93HDRDCKuzotH1Ojz2gXPjmc.jpg', 2),
  (7, 'Ralph Fiennes', 'President Snow', 'https://image.tmdb.org/t/p/w185/tJr9GcmGNHhLVVEH3i7QYbj6hBi.jpg', 3),
  (7, 'Glenn Close', 'Drusilla Sickle', 'https://image.tmdb.org/t/p/w185/4VHZ1GfLwN7MUgApy0LCBzdDF9L.jpg', 4),
  (7, 'Whitney Peak', 'Lenore Dove', 'https://image.tmdb.org/t/p/w185/AmfuOBQkvTmSvYNdtWDjfflkgmj.jpg', 5),
  (7, 'Elle Fanning', 'Effie Trinket', 'https://image.tmdb.org/t/p/w185/hGL46Q5bkVkQbKAT0SrXcV6ZvRg.jpg', 6),
  (7, 'Kieran Culkin', 'Caesar Flickerman', 'https://image.tmdb.org/t/p/w185/4TiNEWVb5R0E62H9ljkY9RU4PoK.jpg', 7),
  (7, 'Kelvin Harrison Jr.', 'Beetee Latier', 'https://image.tmdb.org/t/p/w185/eZzlQfYpvDc649h17tXpKKQusnt.jpg', 8),
  (7, 'Maya Hawke', 'Wiress', 'https://image.tmdb.org/t/p/w185/7oihORN6wlSC9qKULcpVq7Kqv1l.jpg', 9);

-- 8. Ray Gunn
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (8, 'Ray Gunn', 'In Metropia, a gigantic city in an alternate future as seen from 1939, private eye Raymond Gunn is drawn into a case involving aliens, murder and a multimedia star named Venus Nova.', 'Detectives for hire. Seriously, please hire them.', 'https://image.tmdb.org/t/p/w500/rpP29aOKpHy1FhX8OZQdUICEs2j.jpg', 'https://image.tmdb.org/t/p/w1280/un5fEbM3dDqe4V5i0z7VjKX6kmA.jpg', '2026-12-02', 120, 7.9, 156.58, 'oAmCTknTA6I');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (8, 3), (8, 15), (8, 5), (8, 13);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (8, 'Sam Rockwell', 'Ray Gunn (voice)', 'https://image.tmdb.org/t/p/w185/afYhNpLwpa65Yy0Q0g00FNFhzx5.jpg', 0),
  (8, 'Scarlett Johansson', 'Venus Nova (voice)', 'https://image.tmdb.org/t/p/w185/mjReG6rR7NPMEIWb1T4YWtV11ty.jpg', 1),
  (8, 'Tom Waits', 'Eye-Ra Kadok (voice)', 'https://image.tmdb.org/t/p/w185/uxDkURjzHnaglIH2YRWUMJjoDx.jpg', 2),
  (8, 'Bobby Cannavale', 'Arnold Dom (voice)', 'https://image.tmdb.org/t/p/w185/wlp20ggyNI7x0xGUtTjC2Xl2XmD.jpg', 3),
  (8, 'Alan Tudyk', 'Barry Vogel (voice)', 'https://image.tmdb.org/t/p/w185/jUuUbPuMGonFT5E2pcs4alfqaCN.jpg', 4),
  (8, 'Matt Berry', 'Francis Xavier (voice)', 'https://image.tmdb.org/t/p/w185/1UCAuXgzQfeANlLnZFVSuq0OFhR.jpg', 5),
  (8, 'Michelle Rodriguez', 'Roz Dexler (voice)', 'https://image.tmdb.org/t/p/w185/wVcbrae4eRqGMFZz8Eh52Dl1biP.jpg', 6),
  (8, 'Michael Chernus', 'Sam Stelfreeze (voice)', 'https://image.tmdb.org/t/p/w185/tqtVxv36oQf4LlHpR3nlfUCm6M4.jpg', 7),
  (8, 'Buck Chavez', 'Floyd Merkerson (voice)', NULL, 8),
  (8, 'Brad Bird', 'Gunsel / Musker (voice)', 'https://image.tmdb.org/t/p/w185/uk7cGqV5MYnbXmR6KDpN8iJ3O1x.jpg', 9);

-- 9. Dune: Part Two
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (9, 'Dune: Part Two', 'Follow the mythic journey of Paul Atreides as he unites with Chani and the Fremen while on a path of revenge against the conspirators who destroyed his family. Facing a choice between the love of his life and the fate of the known universe, Paul endeavors to prevent a terrible future only he can foresee.', 'Long live the fighters.', 'https://image.tmdb.org/t/p/w500/6izwz7rsy95ARzTR3poZ8H6c5pp.jpg', 'https://image.tmdb.org/t/p/w1280/24Ov8wnusgnzXwjV1eDm0Lzo5da.jpg', '2024-02-27', 167, 8.1, 128.86, 'U2Qp5pL3ovA');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (9, 15), (9, 2);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (9, 'Timothée Chalamet', 'Paul Atreides', 'https://image.tmdb.org/t/p/w185/dFxpwRpmzpVfP1zjluH68DeQhyj.jpg', 0),
  (9, 'Zendaya', 'Chani', 'https://image.tmdb.org/t/p/w185/cc5gOrkI2vO1sAWynTjCJ1S9qIn.jpg', 1),
  (9, 'Rebecca Ferguson', 'Jessica', 'https://image.tmdb.org/t/p/w185/lJloTOheuQSirSLXNA3JHsrMNfH.jpg', 2),
  (9, 'Javier Bardem', 'Stilgar', 'https://image.tmdb.org/t/p/w185/zfRID0jx8DKBluPGU9xtk9sZWUt.jpg', 3),
  (9, 'Josh Brolin', 'Gurney Halleck', 'https://image.tmdb.org/t/p/w185/7QpneI3HoZCCDVPyWx3p3t7yeo7.jpg', 4),
  (9, 'Austin Butler', 'Feyd-Rautha', 'https://image.tmdb.org/t/p/w185/atdAs4pFGjUQ4m2W8kJYly7N6cC.jpg', 5),
  (9, 'Florence Pugh', 'Princess Irulan', 'https://image.tmdb.org/t/p/w185/qqDsryavx9rwSMhDAxW6OC7oNQg.jpg', 6),
  (9, 'Dave Bautista', 'Beast Rabban', 'https://image.tmdb.org/t/p/w185/snk6JiXOOoRjPtHU5VMoy6qbd32.jpg', 7),
  (9, 'Christopher Walken', 'Emperor', 'https://image.tmdb.org/t/p/w185/ApgDL7nudR9T2GpjCG4vESgymO2.jpg', 8),
  (9, 'Léa Seydoux', 'Lady Margot Fenring', 'https://image.tmdb.org/t/p/w185/xcYZOScYqziWjPcf3xIfQUMBYlZ.jpg', 9);

-- 10. Clayface
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (10, 'Clayface', 'Matt Hagen''s meteoric rise from Gotham street kid to Hollywood leading man is tragically cut short when a local crime boss''s actions leave him horribly disfigured. Abandoned by his team and with nothing left, Matt seeks out a cutting edge treatment that miraculously returns him to his former self… but also unexpectedly affects his grip on reality, spiraling him down a destructive path of all-consuming revenge.', 'Look fear in the face.', 'https://image.tmdb.org/t/p/w500/9l1NuFjel2j89hiuiJbsxfblqjy.jpg', 'https://image.tmdb.org/t/p/w1280/egKlexikp6Gty2xgd7TacPnS3oF.jpg', '2026-10-19', 109, 7.7, 111.16, 'f7jlCqdtwdM');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (10, 11), (10, 16), (10, 15);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (10, 'Tom Rhys Harries', 'Matt Hagen', 'https://image.tmdb.org/t/p/w185/rSmdo0YnGHUL5sua6jg3YlWWGL4.jpg', 0),
  (10, 'Naomi Ackie', 'Caitlyn Corr', 'https://image.tmdb.org/t/p/w185/1MhRVn6xlShHhftRdK24HuO3TNR.jpg', 1),
  (10, 'Eddie Marsan', 'Frank Fitzpatrick', 'https://image.tmdb.org/t/p/w185/9atfOgIxhfOKvv2be8HEp6SzOct.jpg', 2),
  (10, 'Max Minghella', 'John Borrelli', 'https://image.tmdb.org/t/p/w185/AhVDxsOOoAnwwVBL7ZY8W0mGsYJ.jpg', 3),
  (10, 'David Dencik', 'Markos Szabo', 'https://image.tmdb.org/t/p/w185/q5wLADc6yYd3owxSEG8VKbf7YWV.jpg', 4),
  (10, 'Tim Faraday', 'Limo Driver', 'https://image.tmdb.org/t/p/w185/rsvGQ50FcCJg2yfcZV3mTbgXoYL.jpg', 5),
  (10, 'Naomi Joy Todd', 'Dialogue Coach', 'https://image.tmdb.org/t/p/w185/A2u5l32wi29OHh4htJL7tbDN8C3.jpg', 6),
  (10, 'Melanie-Joyce Bermudez', 'Makeup Artist', 'https://image.tmdb.org/t/p/w185/1oqOgAxWmrCVKi72fyBOQFsSoWg.jpg', 7),
  (10, 'Emma Monnickendam', 'Makeup Trainee', 'https://image.tmdb.org/t/p/w185/t7qh6nWz8Xz9uFPiKJXXy7eHpZ9.jpg', 8),
  (10, 'Joshua James', 'Corey Bowery', 'https://image.tmdb.org/t/p/w185/jw1n2Pzi2LJvyu6OkXTHMXPV7Q4.jpg', 9);

-- 11. Bad Day
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (11, 'Bad Day', 'On one of the worst and wildest days of her life, single mom Joy fights to keep one little promise to her daughter.', NULL, 'https://image.tmdb.org/t/p/w500/73tLeWhmuXxpLvAIkhvy94h5HQ.jpg', 'https://image.tmdb.org/t/p/w1280/rjZyftXMGmrMMxvbULQpacqhkSi.jpg', '2026-12-11', 103, 6.2, 97.96, 'zHSYXDLH4io');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (11, 4);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (11, 'Cameron Diaz', 'Joy', 'https://image.tmdb.org/t/p/w185/tIWUyvmJayu8gtbrzCWC0L3H8kH.jpg', 0),
  (11, 'Rhenzy Feliz', 'Casey', 'https://image.tmdb.org/t/p/w185/b2Ba7MLybozIRdvZquimRGOHE0V.jpg', 1),
  (11, 'Danielle Brooks', 'Detective Jackson', 'https://image.tmdb.org/t/p/w185/hwrMFbcALcqrV7S2pRP9C5BXrU0.jpg', 2),
  (11, 'Jessica Belkin', 'Bella', 'https://image.tmdb.org/t/p/w185/9pc0dsKKRJ8CzHB6aA5WVAP8cwT.jpg', 3),
  (11, 'Ed O''Neill', 'Henry', 'https://image.tmdb.org/t/p/w185/4RrxSno3UEtGWuMm4yJoaFzckpL.jpg', 4),
  (11, 'John Higgins', 'Detective Madewell', 'https://image.tmdb.org/t/p/w185/nr8XrAlXP9yaQyFJaZ7E8VdnFE5.jpg', 5),
  (11, 'Emma Pearson', 'Katie', 'https://image.tmdb.org/t/p/w185/rBo4zxPzSHlyv9Yu92soZWFpOxb.jpg', 6),
  (11, 'Ben Schwartz', 'Ed Crombie', 'https://image.tmdb.org/t/p/w185/hWEQe66jXUAGVhbU5dy8s0IrrAQ.jpg', 7),
  (11, 'Ayden Mayeri', 'Brianna', 'https://image.tmdb.org/t/p/w185/flGkyVFmK5HFFuk7PBCmbavZtLl.jpg', 8),
  (11, 'Rob Corddry', 'Miles Thomas', 'https://image.tmdb.org/t/p/w185/AjCLr5ZjP6iiP8D6SHQVCZ720nA.jpg', 9);

-- 12. Home Alone
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (12, 'Home Alone', 'Eight-year-old Kevin McCallister makes the most of the situation after his family unwittingly leaves him behind when they go on Christmas vacation. When thieves try to break into his home, he puts up a fight like no other.', 'A family comedy without the family.', 'https://image.tmdb.org/t/p/w500/onTSipZ8R3bliBdKfPtsDuHTdlL.jpg', 'https://image.tmdb.org/t/p/w1280/ih2xVgeMS8R5WUetYE8Mr9hVTlB.jpg', '1990-11-16', 103, 7.5, 119.68, 'dzdpqRGA1qc');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (12, 4), (12, 8);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (12, 'Macaulay Culkin', 'Kevin', 'https://image.tmdb.org/t/p/w185/5We9Y4zUJ5TUnRgfmkzWQx0mLIF.jpg', 0),
  (12, 'Joe Pesci', 'Harry', 'https://image.tmdb.org/t/p/w185/1WHLXwT0TDZDWFVRcFve1B0EjNK.jpg', 1),
  (12, 'Daniel Stern', 'Marv', 'https://image.tmdb.org/t/p/w185/939oerf8bJPrqT2a0N0oGuM1bjn.jpg', 2),
  (12, 'John Heard', 'Peter', 'https://image.tmdb.org/t/p/w185/zjhcxrCFK4q0C1gtVmeN8FeqCw0.jpg', 3),
  (12, 'Roberts Blossom', 'Marley', 'https://image.tmdb.org/t/p/w185/CP19Dvjvx2xSrkyJQEdmAC4wug.jpg', 4),
  (12, 'Catherine O''Hara', 'Kate', 'https://image.tmdb.org/t/p/w185/gI2RyymLJ9ZrhEyJSD5EqSvFpCX.jpg', 5),
  (12, 'Angela Goethals', 'Linnie', 'https://image.tmdb.org/t/p/w185/uX0ZLfklHtIk4IHZqduEvlOiNBL.jpg', 6),
  (12, 'Devin Ratray', 'Buzz', 'https://image.tmdb.org/t/p/w185/uQAINK3xU0SdJXupMtdxzwGc4CS.jpg', 7),
  (12, 'Gerry Bamman', 'Uncle Frank', 'https://image.tmdb.org/t/p/w185/hiMgT6OYvmdgz758vbw4y9iEAns.jpg', 8),
  (12, 'Hillary Wolf', 'Megan', 'https://image.tmdb.org/t/p/w185/80kzfDHcFnolZaX08MTkdxVGrm9.jpg', 9);

-- 13. Avengers: Secret Wars
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (13, 'Avengers: Secret Wars', 'An upcoming film in Phase Six of the Marvel Cinematic Universe (MCU) and the finale of The Multiverse Saga. TBA.', NULL, 'https://image.tmdb.org/t/p/w500/f0YBuh4hyiAheXhh4JnJWoKi9g5.jpg', 'https://image.tmdb.org/t/p/w1280/rytc6Lf4447C0CDncwFa4gxe0vY.jpg', '2027-12-15', NULL, 0, 113.22, NULL);
INSERT INTO movie_genres (movie_id, genre_id) VALUES (13, 15), (13, 1), (13, 2);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (13, 'Robert Downey Jr.', 'Victor von Doom', 'https://image.tmdb.org/t/p/w185/5qHNjhtjMD4YWH3UP0rm4tKwxCL.jpg', 0),
  (13, 'Pedro Pascal', 'Reed Richards / Mr. Fantastic', 'https://image.tmdb.org/t/p/w185/oKcMbVn0NJTNzQt0ClKKvVXkm60.jpg', 1),
  (13, 'Vanessa Kirby', 'Sue Storm / Invisible Woman', 'https://image.tmdb.org/t/p/w185/a8a9U00KL2JJkkekzhNnueIGKKF.jpg', 2),
  (13, 'Ebon Moss-Bachrach', 'Ben Grimm / The Thing', 'https://image.tmdb.org/t/p/w185/bpynXAyo75U5c3nkPHAEGv37OXK.jpg', 3),
  (13, 'Joseph Quinn', 'Johnny Storm / Human Torch', 'https://image.tmdb.org/t/p/w185/zshhuioZaH8S5ZKdMcojzWi1ntl.jpg', 4),
  (13, 'Sebastian Stan', 'Bucky Barnes / Winter Soldier', 'https://image.tmdb.org/t/p/w185/v20RLWst39klatsqUgSrwHxhwee.jpg', 5),
  (13, 'Florence Pugh', 'Yelena Belova', 'https://image.tmdb.org/t/p/w185/qqDsryavx9rwSMhDAxW6OC7oNQg.jpg', 6),
  (13, 'David Harbour', 'Alexei Shostakov / Red Guardian', 'https://image.tmdb.org/t/p/w185/qMFtMWlYVtFVyBoBhX5IoA5sN5a.jpg', 7),
  (13, 'Wyatt Russell', 'John Walker', 'https://image.tmdb.org/t/p/w185/zIldBzXdBWskPZB7x35G2hYEVDo.jpg', 8),
  (13, 'Hannah John-Kamen', 'Ava Starr / Ghost', 'https://image.tmdb.org/t/p/w185/2fqNQQW3B7upH4rBubhxXkIIoGk.jpg', 9);

-- 14. Ramayana: Rise of a Legend
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (14, 'Ramayana: Rise of a Legend', 'An ancient epic follows a young prince and princess whose marriage and subsequent exile mark the beginning of a legendary journey. Their story of love, duty and destiny sets the stage for greater challenges ahead.', 'Our truth. Our history', 'https://image.tmdb.org/t/p/w500/vBQ7wks68OhJKlb3RnXSl2yXBXK.jpg', 'https://image.tmdb.org/t/p/w1280/prbMZ3DPf8taS6JYQd6igPnm2mA.jpg', '2026-11-05', 195, 7.4, 110.79, 'AYkPRN874m8');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (14, 1), (14, 2), (14, 9);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (14, 'Ranbir Kapoor', 'Rama / Parashurama', 'https://image.tmdb.org/t/p/w185/ymYNHV9luwgyrw17NXHqbOWTQkg.jpg', 0),
  (14, 'Yash', 'Dashanan Ravana', 'https://image.tmdb.org/t/p/w185/es8St0vl9otL1XAAZJKYmNpL3Wy.jpg', 1),
  (14, 'Sai Pallavi', 'Sita', 'https://image.tmdb.org/t/p/w185/qAPdGKUIUEzLibdgVCey7oKvvME.jpg', 2),
  (14, 'Ravi Dubey', 'Lakshmana', 'https://image.tmdb.org/t/p/w185/dUhZ0E8nchBkjYV0okWfj4BLxy2.jpg', 3),
  (14, 'Arun Govil', 'King Dashrath', 'https://image.tmdb.org/t/p/w185/xgefRNWurCiwyLSlpnDGgfMIF7H.jpg', 4),
  (14, 'Shobana', 'Kaikesi', 'https://image.tmdb.org/t/p/w185/t6niRFC3xCV6hJSuyC9ACWLSVXu.jpg', 5),
  (14, 'Lara Dutta', 'Kaikeyi', 'https://image.tmdb.org/t/p/w185/tt0qUlMx7tlDa8XyhBm6OQPurG0.jpg', 6),
  (14, 'Rakul Preet Singh', 'Surpanakha', 'https://image.tmdb.org/t/p/w185/4n4MmOFNyxKc4qMfzyapglvDDlF.jpg', 7),
  (14, 'Vivek Oberoi', 'Vidyutjihva', 'https://image.tmdb.org/t/p/w185/60T3Q8CsxF4kF6RIHZ1yis2Q0wA.jpg', 8),
  (14, 'Adinath Kothare', 'Bharata', 'https://image.tmdb.org/t/p/w185/mqvDNAFiy2kkFZZUJCyIgM46nm1.jpg', 9);

-- 15. Dune
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (15, 'Dune', 'Paul Atreides, a brilliant and gifted young man born into a great destiny beyond his understanding, must travel to the most dangerous planet in the universe to ensure the future of his family and his people. As malevolent forces explode into conflict over the planet''s exclusive supply of the most precious resource in existence - a commodity capable of unlocking humanity''s greatest potential - only those who can conquer their fear will survive.', 'It begins.', 'https://image.tmdb.org/t/p/w500/v1tRXZ4JtD2Iv6fjkPvT4GiwslV.jpg', 'https://image.tmdb.org/t/p/w1280/fAccm71iLrz8MTZ5ite2hgWV7I4.jpg', '2021-09-15', 155, 7.8, 116.36, 'w0HgHet0sxg');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (15, 15), (15, 2);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (15, 'Timothée Chalamet', 'Paul Atreides', 'https://image.tmdb.org/t/p/w185/dFxpwRpmzpVfP1zjluH68DeQhyj.jpg', 0),
  (15, 'Rebecca Ferguson', 'Lady Jessica Atreides', 'https://image.tmdb.org/t/p/w185/lJloTOheuQSirSLXNA3JHsrMNfH.jpg', 1),
  (15, 'Oscar Isaac', 'Duke Leto Atreides', 'https://image.tmdb.org/t/p/w185/dW5U5yrIIPmMjRThR9KT2xH6nTz.jpg', 2),
  (15, 'Jason Momoa', 'Duncan Idaho', 'https://image.tmdb.org/t/p/w185/rsdpJXHtKDq4oAlWQyF01N4neBV.jpg', 3),
  (15, 'Stellan Skarsgård', 'Baron Vladimir Harkonnen', 'https://image.tmdb.org/t/p/w185/mW7xmtGV4y79kQGn0zkKVGDMAmw.jpg', 4),
  (15, 'Stephen McKinley Henderson', 'Thufir Hawat', 'https://image.tmdb.org/t/p/w185/z2weSPo4sdMNj47tP5o0me41r2z.jpg', 5),
  (15, 'Josh Brolin', 'Gurney Halleck', 'https://image.tmdb.org/t/p/w185/7QpneI3HoZCCDVPyWx3p3t7yeo7.jpg', 6),
  (15, 'Javier Bardem', 'Stilgar', 'https://image.tmdb.org/t/p/w185/zfRID0jx8DKBluPGU9xtk9sZWUt.jpg', 7),
  (15, 'Sharon Duncan-Brewster', 'Dr. Liet Kynes', 'https://image.tmdb.org/t/p/w185/gp5h6rOrqBrIGgID4AMd58O6Ow6.jpg', 8),
  (15, 'Chang Chen', 'Dr. Wellington Yueh', 'https://image.tmdb.org/t/p/w185/tkROVkn6yoqF3AcQ4hneOursHXR.jpg', 9);

-- 16. I Play Rocky
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (16, 'I Play Rocky', 'A struggling actor with a partially paralyzed face and a speech impediment writes a script that a big movie studio wants to buy, but he refuses to sell it unless he gets to play the lead. Turning down an offer of life-changing money, he instead works for pennies to get the movie made with himself in the starring role.', 'The true underdog story.', 'https://image.tmdb.org/t/p/w500/xE5tY3lppZUyG7WKKThsuYHuAHr.jpg', 'https://image.tmdb.org/t/p/w1280/1lnnjBCRLZzKRhQipK5zm61YkPe.jpg', '2026-11-06', 128, 8.1, 97.84, 'jq5oCjhQtIc');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (16, 7), (16, 10);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (16, 'Anthony Ippolito', 'Sylvester Stallone', 'https://image.tmdb.org/t/p/w185/a5wHhLA0HwOHnoajmFGpMRtY6OT.jpg', 0),
  (16, 'AnnaSophia Robb', 'Sasha Czack', 'https://image.tmdb.org/t/p/w185/okjWYbypCkPWvTxdKrv0Kyh3atX.jpg', 1),
  (16, 'P.J. Byrne', 'Irwin Winkler', 'https://image.tmdb.org/t/p/w185/1JVBaxRy3OxkHymD3nwBd5kVWWL.jpg', 2),
  (16, 'Toby Kebbell', 'Robert Chartoff', 'https://image.tmdb.org/t/p/w185/mlYytYJvoEHmhDH2enLtES1098Q.jpg', 3),
  (16, 'Jay Duplass', 'John Avildsen', 'https://image.tmdb.org/t/p/w185/eUY0JDlqzf5pE9pmdvv4IPU3NYn.jpg', 4),
  (16, 'Tracy Letts', 'Sandy Maddox', 'https://image.tmdb.org/t/p/w185/x318yEddF10ASORC5U958C2kowf.jpg', 5),
  (16, 'Matt Dillon', 'Frank Stallone Sr.', 'https://image.tmdb.org/t/p/w185/wVoSUexYH79igPgxIXKWRlV2uBk.jpg', 6),
  (16, 'Stephan James', 'Carl Weathers', 'https://image.tmdb.org/t/p/w185/itWiVFI7uE8s4QQjcQBbVO0hY7K.jpg', 7),
  (16, 'Kiki Seto', 'Talia Shire', 'https://image.tmdb.org/t/p/w185/wqxzo5bQWbgRmldWhJu4abmepbV.jpg', 8),
  (16, 'Robert Morgan', 'Burgess Meredith', 'https://image.tmdb.org/t/p/w185/tRrpXOQOtKxNz702BGJ5KJhNtfL.jpg', 9);

-- 17. War of the Worlds
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (17, 'War of the Worlds', 'Will Radford is a top analyst for Homeland Security who tracks potential threats through a mass surveillance program, until one day an attack by an unknown entity leads him to question whether the government is hiding something from him... and from the rest of the world.', 'Your data is deadly.', 'https://image.tmdb.org/t/p/w500/yvirUYrva23IudARHn3mMGVxWqM.jpg', 'https://image.tmdb.org/t/p/w1280/iZLqwEwUViJdSkGVjePGhxYzbDb.jpg', '2025-07-29', 91, 4, 96.95, 'd9erkpdh5o0');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (17, 15), (17, 16);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (17, 'Ice Cube', 'William Radford', 'https://image.tmdb.org/t/p/w185/9EghwabQ1wIQT4oN69qtPlzqGn4.jpg', 0),
  (17, 'Eva Longoria', 'NASA Scientist Sandra Salas', 'https://image.tmdb.org/t/p/w185/1u26GLWK1DE7gBugyI9P3OMFq4A.jpg', 1),
  (17, 'Clark Gregg', 'NSA Director Donald Briggs', 'https://image.tmdb.org/t/p/w185/7t2uHG5m4CN2lyYnGfZO54Hn3O0.jpg', 2),
  (17, 'Iman Benson', 'Faith Radford', 'https://image.tmdb.org/t/p/w185/6s8Cyc4rxDRpX1vYnczU52RM4IM.jpg', 3),
  (17, 'Henry Hunter Hall', 'David Radford', 'https://image.tmdb.org/t/p/w185/qZEv8RIGC9yLwY29Vo4KQzpO9Dt.jpg', 4),
  (17, 'Devon Bostick', 'Mark Goodman', 'https://image.tmdb.org/t/p/w185/fO1LaBwXX0AIy5JOCdvA1DAJfnK.jpg', 5),
  (17, 'Andrea Savage', 'FBI Field Agent Sheila Jeffries', 'https://image.tmdb.org/t/p/w185/dh2prcwPU9U1PBdCNu5SSd4Of9j.jpg', 6),
  (17, 'Nicole Pulliam', 'News Reporter', 'https://image.tmdb.org/t/p/w185/XcJAw0P7bPE9ET52P4fZ2hdokk.jpg', 7),
  (17, 'Michael O''Neill', 'Secretary of Defense Walter Crystal', 'https://image.tmdb.org/t/p/w185/u9Ejl9iS4ZJ36Y653UCe8huLaOn.jpg', 8),
  (17, 'Jim Meskimen', 'POTUS', 'https://image.tmdb.org/t/p/w185/18eXUo8DfTwannhq8FOwgVdFs9Y.jpg', 9);

-- 18. Avengers: Infinity War
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (18, 'Avengers: Infinity War', 'As the Avengers and their allies have continued to protect the world from threats too large for any one hero to handle, a new danger has emerged from the cosmic shadows: Thanos. A despot of intergalactic infamy, his goal is to collect all six Infinity Stones, artifacts of unimaginable power, and use them to inflict his twisted will on all of reality. Everything the Avengers have fought for has led up to this moment - the fate of Earth and existence itself has never been more uncertain.', 'An entire universe. Once and for all.', 'https://image.tmdb.org/t/p/w500/7WsyChQLEftFiDOVTGkv3hFpyyt.jpg', 'https://image.tmdb.org/t/p/w1280/mDfJG3LC3Dqb67AZ52x3Z0jU0uB.jpg', '2018-04-25', 149, 8.2, 88.36, 'QwievZ1Tx-8');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (18, 2), (18, 1), (18, 15);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (18, 'Robert Downey Jr.', 'Tony Stark / Iron Man', 'https://image.tmdb.org/t/p/w185/5qHNjhtjMD4YWH3UP0rm4tKwxCL.jpg', 0),
  (18, 'Chris Evans', 'Steve Rogers / Captain America', 'https://image.tmdb.org/t/p/w185/3bOGNsHlrswhyW79uvIHH1V43JI.jpg', 1),
  (18, 'Chris Hemsworth', 'Thor', 'https://image.tmdb.org/t/p/w185/piQGdoIQOF3C1EI5cbYZLAW1gfj.jpg', 2),
  (18, 'Josh Brolin', 'Thanos', 'https://image.tmdb.org/t/p/w185/7QpneI3HoZCCDVPyWx3p3t7yeo7.jpg', 3),
  (18, 'Mark Ruffalo', 'Bruce Banner / Hulk', 'https://image.tmdb.org/t/p/w185/iYzEb3Aaz294F9QwXjqwNfXjLiG.jpg', 4),
  (18, 'Scarlett Johansson', 'Natasha Romanoff / Black Widow', 'https://image.tmdb.org/t/p/w185/mjReG6rR7NPMEIWb1T4YWtV11ty.jpg', 5),
  (18, 'Don Cheadle', 'James Rhodes / War Machine', 'https://image.tmdb.org/t/p/w185/umhTmcVF26qZKEpSfG1ZNpcbs9D.jpg', 6),
  (18, 'Benedict Cumberbatch', 'Doctor Strange', 'https://image.tmdb.org/t/p/w185/wz3MRiMmoz6b5X3oSzMRC9nLxY1.jpg', 7),
  (18, 'Tom Holland', 'Peter Parker / Spider-Man', 'https://image.tmdb.org/t/p/w185/5OK84Wn1bIEIThFKcVoaN087mLj.jpg', 8),
  (18, 'Chadwick Boseman', 'T''Challa / Black Panther', 'https://image.tmdb.org/t/p/w185/nL16SKfyP1b7Hk6LsuWiqMfbdb8.jpg', 9);

-- 19. Interstellar
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (19, 'Interstellar', 'The adventures of a group of explorers who make use of a newly discovered wormhole to surpass the limitations on human space travel and conquer the vast distances involved in an interstellar voyage.', 'Mankind was born on Earth. It was never meant to die here.', 'https://image.tmdb.org/t/p/w500/yQvGrMoipbRoddT0ZR8tPoR7NfX.jpg', 'https://image.tmdb.org/t/p/w1280/8sNiAPPYU14PUepFNeSNGUTiHW.jpg', '2014-11-04', 169, 8.5, 76.55, 'LY19rHKAaAg');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (19, 2), (19, 7), (19, 15);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (19, 'Matthew McConaughey', 'Cooper', 'https://image.tmdb.org/t/p/w185/lCySuYjhXix3FzQdS4oceDDrXKI.jpg', 0),
  (19, 'Anne Hathaway', 'Brand', 'https://image.tmdb.org/t/p/w185/s6tflSD20MGz04ZR2R1lZvhmC4Y.jpg', 1),
  (19, 'Michael Caine', 'Professor Brand', 'https://image.tmdb.org/t/p/w185/hFyjoAH6Lxcc0nZo3w1fZe1uf1X.jpg', 2),
  (19, 'Jessica Chastain', 'Murph', 'https://image.tmdb.org/t/p/w185/lodMzLKSdrPcBry6TdoDsMN3Vge.jpg', 3),
  (19, 'Casey Affleck', 'Tom', 'https://image.tmdb.org/t/p/w185/304ilSygaCRWykoBWAL67TOw8g9.jpg', 4),
  (19, 'Wes Bentley', 'Doyle', 'https://image.tmdb.org/t/p/w185/voD93lzFZrr9xfAggwFcPRBi84i.jpg', 5),
  (19, 'Topher Grace', 'Getty', 'https://image.tmdb.org/t/p/w185/89sF57Br5lq8nrepS7HLzJ41QD1.jpg', 6),
  (19, 'Mackenzie Foy', 'Murph (10 Yrs.)', 'https://image.tmdb.org/t/p/w185/gW9BdiA9eooBWa5bzHWkV7rbTa8.jpg', 7),
  (19, 'Ellen Burstyn', 'Murph (older)', 'https://image.tmdb.org/t/p/w185/zGihSIVRzwmCqilnA4PmNM4C2RT.jpg', 8),
  (19, 'John Lithgow', 'Donald', 'https://image.tmdb.org/t/p/w185/ajfuBSm1HuVqFJlbTmAlza62Xxr.jpg', 9);

-- 20. Batman: Knightfall Part 2: Knightquest
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (20, 'Batman: Knightfall Part 2: Knightquest', 'Batman lies broken at the hands of the villainous mastermind Bane. With Bruce Wayne paralyzed from the waist down and unable to continue as Batman, a new successor must be chosen to defend Gotham City. Jean-Paul Valley, the man also known as Azrael, must take up the mantle of the Batman. But will his more violent methods be enough to stop Bane?', NULL, 'https://image.tmdb.org/t/p/w500/rS1v2H1q78oW5Q4oyudbvFmTWxx.jpg', 'https://image.tmdb.org/t/p/w1280/3yyo3GsKNYKoQ0MHYZGjsLTZyur.jpg', '2026-12-15', 76, 7.9, 73.49, 'zG8TU7GTaoo');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (20, 3), (20, 1), (20, 2);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (20, 'Anson Mount', 'Batman / Bruce Wayne (voice)', 'https://image.tmdb.org/t/p/w185/A4YBdwnzJKRcZXfodjT4UalHOK9.jpg', 0),
  (20, 'Michael Mando', 'Bane (voice)', 'https://image.tmdb.org/t/p/w185/gvM2wG66bjEpiirdeQdyG9EzUfv.jpg', 1),
  (20, 'Pablo Schreiber', 'Azrael / Jean-Paul Valley (voice)', 'https://image.tmdb.org/t/p/w185/trKW3kwhwx4UeCNZg43A1x1h4Uv.jpg', 2),
  (20, 'Bruce Boxleitner', 'Commissioner Jim Gordon (voice)', 'https://image.tmdb.org/t/p/w185/fff4NtuRhJbKUrIHCo96X9XAh4z.jpg', 3),
  (20, 'Jessica Camacho', 'Renee Montoya (voice)', 'https://image.tmdb.org/t/p/w185/rmms55MpLdBWRDX8LLDTctgXUuA.jpg', 4),
  (20, 'Darin De Paul', 'Two-Face / William Clay / Cab Driver (voice)', 'https://image.tmdb.org/t/p/w185/vGzewVsLWtXyEU7X3iNdjWEd6y9.jpg', 5),
  (20, 'Alex Désert', 'Akumu / Lucius Fox / Paramedic (voice)', 'https://image.tmdb.org/t/p/w185/iz5fLxrOTKYUkpUmGXgVfCfIZxn.jpg', 6),
  (20, 'Jason Flemyng', 'Saint Dumas (voice)', 'https://image.tmdb.org/t/p/w185/nYl0180ACnLzVlGbaAfuPtdGr9K.jpg', 7),
  (20, 'Jack Griffo', 'Robin / Tim Drake (voice)', 'https://image.tmdb.org/t/p/w185/tPXgQ7FRoN2SOxkDncLOjwSiPdH.jpg', 8),
  (20, 'Paul Guyet', 'Anarky / Mayor Krol / Bartender (voice)', 'https://image.tmdb.org/t/p/w185/fPIagPjIFfv16VpgPK0521G0zip.jpg', 9);

-- 21. Between 2 Families
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (21, 'Between 2 Families', 'Two families who first crossed paths amid the chaos of a wedding years ago find themselves caught up in chaos once again.', NULL, 'https://image.tmdb.org/t/p/w500/IBJ6cot7bAAsq1TTnJmKMDffBT.jpg', 'https://image.tmdb.org/t/p/w1280/5WKLqciaXe14emAGZR8WESRQIr7.jpg', '2026-12-03', 137, 6.8, 67.23, NULL);
INSERT INTO movie_genres (movie_id, genre_id) VALUES (21, 4);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (21, 'Engin Günaydın', 'Fikret (Fiko)', 'https://image.tmdb.org/t/p/w185/2bGZiJP55f6SMyGKQqPhhvJb3Hm.jpg', 0),
  (21, 'Demet Evgar', 'Solmaz', 'https://image.tmdb.org/t/p/w185/gFsCR7xYkYYDikR0hWF3cujGi6i.jpg', 1),
  (21, 'Erdal Özyağcılar', 'Haşmet Kurt', 'https://image.tmdb.org/t/p/w185/7CAOCf5bqld6VPD9Wci4RU6y5rK.jpg', 2),
  (21, 'Devrim Yakut', 'Mükerrem Kurt', 'https://image.tmdb.org/t/p/w185/i7WGKyvlDluHkXx4Tkqn3WsILZi.jpg', 3),
  (21, 'Fatih Artman', 'Emirhan Kurt', 'https://image.tmdb.org/t/p/w185/xCzXSuy7JZ418Yb0x6FR6pf2p3J.jpg', 4),
  (21, 'Su Kutlu', 'Zeynep', 'https://image.tmdb.org/t/p/w185/yctwX2joMBqA8T6ciMSJJGJcVVC.jpg', 5),
  (21, 'Ayta Sözeri', 'Behiye Hala', 'https://image.tmdb.org/t/p/w185/eyxuntUbCWf0N73u73R313ILPkw.jpg', 6),
  (21, 'Derya Karadaş', 'Leyla', 'https://image.tmdb.org/t/p/w185/2vZBpphsn1Z5jySCTkJsnSFE9EE.jpg', 7),
  (21, 'Gülse Birsel', 'Mihriban', 'https://image.tmdb.org/t/p/w185/il8ZwsSSEBz0VQyrJoIpgt9ZVKv.jpg', 8),
  (21, 'Şevket Çoruh', 'Necdet (Neco)', 'https://image.tmdb.org/t/p/w185/ntFpsS7mt628MWFVBDTxzq3V28n.jpg', 9);

-- 22. Resident Evil
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (22, 'Resident Evil', 'Medical courier Bryan unwittingly finds himself fighting for survival as one fateful, horrifying night collapses around him in chaos.', 'A new era of evil.', 'https://image.tmdb.org/t/p/w500/gAgWJhUSQWCgtKR8170nMkYlBda.jpg', 'https://image.tmdb.org/t/p/w1280/3icyRAqgakNcQn6aDVz9libFmBA.jpg', '2026-09-16', 94, 7.5, 72.19, 'mNd1gb19A-c');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (22, 11), (22, 15), (22, 2);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (22, 'Austin Abrams', 'Bryan', 'https://image.tmdb.org/t/p/w185/nvbJNwyhIICUFcS4lhxj9mGvL5z.jpg', 0),
  (22, 'Zach Cherry', 'Carl', 'https://image.tmdb.org/t/p/w185/fT3Wv8ef0Vn0daHWAObCp2Bd4Y.jpg', 1),
  (22, 'Kali Reis', 'Maxine', 'https://image.tmdb.org/t/p/w185/ruLDXHnKA4aHEQCcFGDAJ7bLTdt.jpg', 2),
  (22, 'Paul Walter Hauser', 'Paul', 'https://image.tmdb.org/t/p/w185/hXjjbYg1Ah8mFf5ZcaakyXzDKMx.jpg', 3),
  (22, 'Will Merrick', 'Dave', 'https://image.tmdb.org/t/p/w185/zqyH01TJ9WW6TaAULCG2ChSbNwI.jpg', 4),
  (22, 'Andrea Miltner', 'Pedestrian', 'https://image.tmdb.org/t/p/w185/oBdyio9RROvtUgauXJH6kE2dWEY.jpg', 5),
  (22, 'Karel Dobrý', 'Farmer', 'https://image.tmdb.org/t/p/w185/mcvTqsqIPTVZiT4saALPljNUQ5B.jpg', 6),
  (22, 'Zoé Bellas', 'Birdie', 'https://image.tmdb.org/t/p/w185/3nw4EhStA4IcJQxz4Yevm25u5ov.jpg', 7),
  (22, 'Chris Lew Kum Hoi', 'Stanley', 'https://image.tmdb.org/t/p/w185/7kHYxjhnRErXDRNYaSRemLCx9J7.jpg', 8),
  (22, 'Griffin Newman', 'Wade', 'https://image.tmdb.org/t/p/w185/vRnjx2UGdMhvFn5coYZJLKHVWbq.jpg', 9);

-- 23. Inception
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (23, 'Inception', 'Cobb, a skilled thief who commits corporate espionage by infiltrating the subconscious of his targets is offered a chance to regain his old life as payment for a task considered to be impossible: "inception", the implantation of another person''s idea into a target''s subconscious.', 'Your mind is the scene of the crime.', 'https://image.tmdb.org/t/p/w500/ljsZTbVsrQSqZgWeep2B1QiDKuh.jpg', 'https://image.tmdb.org/t/p/w1280/8ZTVqvKDQ8emSGUEMjsS4yHAwrp.jpg', '2010-07-15', 148, 8.4, 73.66, 'JE9z-gy4De4');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (23, 1), (23, 15), (23, 5);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (23, 'Leonardo DiCaprio', 'Dom Cobb', 'https://image.tmdb.org/t/p/w185/wo2hJpn04vbtmh0B9utCFdsQhxM.jpg', 0),
  (23, 'Joseph Gordon-Levitt', 'Arthur', 'https://image.tmdb.org/t/p/w185/dhv9f3AaozOjpvjAwVzOWlmmT2V.jpg', 1),
  (23, 'Ken Watanabe', 'Saito', 'https://image.tmdb.org/t/p/w185/AqK1DSCibb8VuMO6t5qH1LVMIYG.jpg', 2),
  (23, 'Tom Hardy', 'Eames', 'https://image.tmdb.org/t/p/w185/d81K0RH8UX7tZj49tZaQhZ9ewH.jpg', 3),
  (23, 'Elliot Page', 'Ariadne', 'https://image.tmdb.org/t/p/w185/nXO8DE4biVXY4UDYP0NdIY1zvXS.jpg', 4),
  (23, 'Dileep Rao', 'Yusuf', 'https://image.tmdb.org/t/p/w185/jRNn8SZqFXuI5wOOlHwYsWh0hXs.jpg', 5),
  (23, 'Cillian Murphy', 'Robert Fischer, Jr.', 'https://image.tmdb.org/t/p/w185/llkbyWKwpfowZ6C8peBjIV9jj99.jpg', 6),
  (23, 'Tom Berenger', 'Peter Browning', 'https://image.tmdb.org/t/p/w185/8PSsSsFI1EpEvxifq8rPe3412iv.jpg', 7),
  (23, 'Marion Cotillard', 'Mal Cobb', 'https://image.tmdb.org/t/p/w185/biitzOF0GffIqFYLyOPkoiaOngQ.jpg', 8),
  (23, 'Pete Postlethwaite', 'Maurice Fischer', 'https://image.tmdb.org/t/p/w185/2gpa75Ci4y2OKmOc8WXnaeGgyKF.jpg', 9);

-- 24. Oppenheimer
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (24, 'Oppenheimer', 'The story of J. Robert Oppenheimer''s role in the development of the atomic bomb during World War II.', 'The world forever changes.', 'https://image.tmdb.org/t/p/w500/8Gxv8gSFCU0XGDykEGv7zR1n2ua.jpg', 'https://image.tmdb.org/t/p/w1280/neeNHeXjMF5fXoCJRsOmkNGC7q.jpg', '2023-07-19', 181, 8, 72.16, 'qiuSBWVdgLI');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (24, 7), (24, 10), (24, 17);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (24, 'Cillian Murphy', 'J. Robert Oppenheimer', 'https://image.tmdb.org/t/p/w185/llkbyWKwpfowZ6C8peBjIV9jj99.jpg', 0),
  (24, 'Emily Blunt', 'Kitty Oppenheimer', 'https://image.tmdb.org/t/p/w185/5nCSG5TL1bP1geD8aaBfaLnLLCD.jpg', 1),
  (24, 'Matt Damon', 'Leslie Groves', 'https://image.tmdb.org/t/p/w185/aCvBXTAR9B1qRjIRzMBYhhbm1fR.jpg', 2),
  (24, 'Robert Downey Jr.', 'Lewis Strauss', 'https://image.tmdb.org/t/p/w185/5qHNjhtjMD4YWH3UP0rm4tKwxCL.jpg', 3),
  (24, 'Florence Pugh', 'Jean Tatlock', 'https://image.tmdb.org/t/p/w185/qqDsryavx9rwSMhDAxW6OC7oNQg.jpg', 4),
  (24, 'Josh Hartnett', 'Ernest Lawrence', 'https://image.tmdb.org/t/p/w185/5eMo8D7h1XrSu6ZN4UXhPcS6YNG.jpg', 5),
  (24, 'Casey Affleck', 'Boris Pash', 'https://image.tmdb.org/t/p/w185/304ilSygaCRWykoBWAL67TOw8g9.jpg', 6),
  (24, 'Rami Malek', 'David Hill', 'https://image.tmdb.org/t/p/w185/8ykTeTRSYd2MKF5uLBvD93X5KMJ.jpg', 7),
  (24, 'Kenneth Branagh', 'Niels Bohr', 'https://image.tmdb.org/t/p/w185/AbCqqFxNi5w3nDUFdQt0DGMFh5H.jpg', 8),
  (24, 'Benny Safdie', 'Edward Teller', 'https://image.tmdb.org/t/p/w185/u10A5DpUYRB1zMF7YoGYcyvhois.jpg', 9);

-- 25. Paper Tiger
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (25, 'Paper Tiger', 'Two brothers become entangled in a scheme that turns out to be too good to be true. As they try to navigate their way through the dangerous world of the Russian mafia, family bonds begin to fray with life-altering consequences.', 'All debts are paid in blood.', 'https://image.tmdb.org/t/p/w500/p6oLmq5KmuWY6uRXBQBL2q30jia.jpg', 'https://image.tmdb.org/t/p/w1280/7QshsnWS3NIZp60qMgcYm1C6dxm.jpg', '2026-11-13', 115, 7.1, 70.59, 'dUxQ3ltEEwU');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (25, 5), (25, 7), (25, 16);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (25, 'Adam Driver', 'Gary Pearl', 'https://image.tmdb.org/t/p/w185/b5w381C8Z33D1iF30KT4k8tJNsk.jpg', 0),
  (25, 'Miles Teller', 'Irwin Pearl', 'https://image.tmdb.org/t/p/w185/aNXCuzvek1uLhI7TzCFNQ4E1MYJ.jpg', 1),
  (25, 'Scarlett Johansson', 'Hester Pearl', 'https://image.tmdb.org/t/p/w185/mjReG6rR7NPMEIWb1T4YWtV11ty.jpg', 2),
  (25, 'Gavin Goudey', 'Scott Pearl', 'https://image.tmdb.org/t/p/w185/bMLs3rapyMb6QRfSQmONbxOBBoQ.jpg', 3),
  (25, 'Roman Engel', 'Benjamin Pearl', 'https://image.tmdb.org/t/p/w185/1aeMaHeWCABGCmCo4xQjOZkGMK7.jpg', 4),
  (25, 'Cindy Katz', 'Iris Belfer', 'https://image.tmdb.org/t/p/w185/eJL5cVTyvGd62CN1rtVml1uSxA1.jpg', 5),
  (25, 'Yavor Vesselinov', 'Alexei Yunov', 'https://image.tmdb.org/t/p/w185/4OerAYwRyXDeWD4UiPQvU8J1v4d.jpg', 6),
  (25, 'Victor Ptak', 'Semion Bogoyavich', 'https://image.tmdb.org/t/p/w185/89laHqO4cHbbUe8pRAMdzy1mMAz.jpg', 7),
  (25, 'Dimiter D. Marinov', 'Daniil', 'https://image.tmdb.org/t/p/w185/3djKYzu3AEFeEpEO3O4Vp0lyFVU.jpg', 8),
  (25, 'Raphael Corkhill', 'Vasily', 'https://image.tmdb.org/t/p/w185/6sfg9VpLXzJpMFrPVsrnvCWRzW8.jpg', 9);

-- 26. The Avengers
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (26, 'The Avengers', 'When an unexpected enemy emerges and threatens global safety and security, Nick Fury, director of the international peacekeeping agency known as S.H.I.E.L.D., finds himself in need of a team to pull the world back from the brink of disaster. Spanning the globe, a daring recruitment effort begins!', 'Some assembly required.', 'https://image.tmdb.org/t/p/w500/RYMX2wcKCBAr24UyPD7xwmjaTn.jpg', 'https://image.tmdb.org/t/p/w1280/9BBTo63ANSmhC4e6r62OJFuK2GL.jpg', '2012-04-25', 143, 8.1, 71.07, 'hIR8Ar-Z4hw');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (26, 15), (26, 1), (26, 2);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (26, 'Robert Downey Jr.', 'Tony Stark / Iron Man', 'https://image.tmdb.org/t/p/w185/5qHNjhtjMD4YWH3UP0rm4tKwxCL.jpg', 0),
  (26, 'Chris Evans', 'Steve Rogers / Captain America', 'https://image.tmdb.org/t/p/w185/3bOGNsHlrswhyW79uvIHH1V43JI.jpg', 1),
  (26, 'Mark Ruffalo', 'Bruce Banner / The Hulk', 'https://image.tmdb.org/t/p/w185/iYzEb3Aaz294F9QwXjqwNfXjLiG.jpg', 2),
  (26, 'Chris Hemsworth', 'Thor', 'https://image.tmdb.org/t/p/w185/piQGdoIQOF3C1EI5cbYZLAW1gfj.jpg', 3),
  (26, 'Scarlett Johansson', 'Natasha Romanoff / Black Widow', 'https://image.tmdb.org/t/p/w185/mjReG6rR7NPMEIWb1T4YWtV11ty.jpg', 4),
  (26, 'Jeremy Renner', 'Clint Barton / Hawkeye', 'https://image.tmdb.org/t/p/w185/yB84D1neTYXfWBaV0QOE9RF2VCu.jpg', 5),
  (26, 'Tom Hiddleston', 'Loki', 'https://image.tmdb.org/t/p/w185/mclHxMm8aPlCPKptP67257F5GPo.jpg', 6),
  (26, 'Clark Gregg', 'Agent Phil Coulson', 'https://image.tmdb.org/t/p/w185/7t2uHG5m4CN2lyYnGfZO54Hn3O0.jpg', 7),
  (26, 'Cobie Smulders', 'Agent Maria Hill', 'https://image.tmdb.org/t/p/w185/1b0mYokcGsfFRge4bjXlS5ihtek.jpg', 8),
  (26, 'Stellan Skarsgård', 'Selvig', 'https://image.tmdb.org/t/p/w185/mW7xmtGV4y79kQGn0zkKVGDMAmw.jpg', 9);

-- 27. Wildwood
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (27, 'Wildwood', 'Prue and her classmate Curtis are drawn into a magical forest filled with enchanted creatures, loyal allies, and formidable adversaries as they embark on a desperate quest to rescue Prue''s abducted baby brother from a murder of crows led by a mysterious woman named Alexandra.', 'How far would you go for those you love?', 'https://image.tmdb.org/t/p/w500/snFM00mpNAfUzUtkdEW0uDEvXA0.jpg', 'https://image.tmdb.org/t/p/w1280/cf7cL3raEGYTGa3qT8LOas7QWgN.jpg', '2026-10-22', 132, 8.3, 65.17, 'bJQGtSeLPII');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (27, 3), (27, 9), (27, 2);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (27, 'Peyton Elizabeth Lee', 'Prue McKeel (voice)', 'https://image.tmdb.org/t/p/w185/ligDkFcgi5dE5SQpiaPX67FU1wy.jpg', 0),
  (27, 'Jacob Tremblay', 'Curtis Mehlberg (voice)', 'https://image.tmdb.org/t/p/w185/h8CXDp86Y36CUENF4SXJq5ZRTsf.jpg', 1),
  (27, 'Carey Mulligan', 'Alexandra (voice)', 'https://image.tmdb.org/t/p/w185/iwVHhqoz5b62FR0SDpZ7wfsuTBI.jpg', 2),
  (27, 'Mahershala Ali', 'Brenden (voice)', 'https://image.tmdb.org/t/p/w185/j0c8X3ieYolm9UgOMDV4Ty5kf5M.jpg', 3),
  (27, 'Richard E. Grant', 'Owl Rex (voice)', 'https://image.tmdb.org/t/p/w185/92oaBntIXhndCxUXaGywUyILIIE.jpg', 4),
  (27, 'Angela Bassett', 'The General (voice)', 'https://image.tmdb.org/t/p/w185/tKnuviliyeKNGlo26IU5gIrJAtd.jpg', 5),
  (27, 'Awkwafina', 'Septima (voice)', 'https://image.tmdb.org/t/p/w185/l5AKkg3H1QhMuXmTTmq1EyjyiRb.jpg', 6),
  (27, 'Amandla Stenberg', 'Niamh (voice)', 'https://image.tmdb.org/t/p/w185/r6aPdJnGV2ZZkg6G55WOCicR39f.jpg', 7),
  (27, 'Tom Waits', 'Maksim (voice)', 'https://image.tmdb.org/t/p/w185/uxDkURjzHnaglIH2YRWUMJjoDx.jpg', 8),
  (27, 'Charlie Day', 'Dmitri (voice)', 'https://image.tmdb.org/t/p/w185/c0HNhjChGybnHa4eoLyqO4dDu1j.jpg', 9);

-- 28. Avengers: Endgame
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (28, 'Avengers: Endgame', 'After the devastating events of Avengers: Infinity War, the universe is in ruins due to the efforts of the Mad Titan, Thanos. With the help of remaining allies, the Avengers must assemble once more in order to undo Thanos'' actions and restore order to the universe once and for all, no matter what consequences may be in store.', 'Avenge the fallen.', 'https://image.tmdb.org/t/p/w500/jtDv3lCnST0fZRvdYFwR5CVwK2x.jpg', 'https://image.tmdb.org/t/p/w1280/7RyHsO4yDXtBv1zUU3mTpHeQ0d5.jpg', '2019-04-24', 181, 8.2, 67.91, 'L2NAh3CIdig');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (28, 2), (28, 15), (28, 1);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (28, 'Robert Downey Jr.', 'Tony Stark / Iron Man', 'https://image.tmdb.org/t/p/w185/5qHNjhtjMD4YWH3UP0rm4tKwxCL.jpg', 0),
  (28, 'Chris Evans', 'Steve Rogers / Captain America', 'https://image.tmdb.org/t/p/w185/3bOGNsHlrswhyW79uvIHH1V43JI.jpg', 1),
  (28, 'Mark Ruffalo', 'Bruce Banner / Hulk', 'https://image.tmdb.org/t/p/w185/iYzEb3Aaz294F9QwXjqwNfXjLiG.jpg', 2),
  (28, 'Chris Hemsworth', 'Thor', 'https://image.tmdb.org/t/p/w185/piQGdoIQOF3C1EI5cbYZLAW1gfj.jpg', 3),
  (28, 'Scarlett Johansson', 'Natasha Romanoff / Black Widow', 'https://image.tmdb.org/t/p/w185/mjReG6rR7NPMEIWb1T4YWtV11ty.jpg', 4),
  (28, 'Jeremy Renner', 'Clint Barton / Hawkeye', 'https://image.tmdb.org/t/p/w185/yB84D1neTYXfWBaV0QOE9RF2VCu.jpg', 5),
  (28, 'Josh Brolin', 'Thanos', 'https://image.tmdb.org/t/p/w185/7QpneI3HoZCCDVPyWx3p3t7yeo7.jpg', 6),
  (28, 'Don Cheadle', 'James Rhodes / War Machine', 'https://image.tmdb.org/t/p/w185/umhTmcVF26qZKEpSfG1ZNpcbs9D.jpg', 7),
  (28, 'Paul Rudd', 'Scott Lang / Ant-Man', 'https://image.tmdb.org/t/p/w185/6jtwNOLKy0LdsRAKwZqgYMAfd5n.jpg', 8),
  (28, 'Benedict Cumberbatch', 'Doctor Strange', 'https://image.tmdb.org/t/p/w185/wz3MRiMmoz6b5X3oSzMRC9nLxY1.jpg', 9);

-- 29. Project Hail Mary
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (29, 'Project Hail Mary', 'Science teacher Ryland Grace wakes up on a spaceship light years from home with no recollection of who he is or how he got there. As his memory returns, he begins to uncover his mission: solve the riddle of the mysterious substance causing the sun to die out. He must call on his scientific knowledge and unorthodox ideas to save everything on Earth from extinction.', 'Believe in the Hail Mary.', 'https://image.tmdb.org/t/p/w500/kWZ7RkvFqxjgmSzveIF4NwOG9qW.jpg', 'https://image.tmdb.org/t/p/w1280/2I1OFQJ0L9T0dpU6FobKFWV2PxX.jpg', '2026-03-15', 157, 8.6, 66.96, 'Q2UjkMU_ZWQ');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (29, 15), (29, 2), (29, 4);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (29, 'Ryan Gosling', 'Ryland Grace', 'https://image.tmdb.org/t/p/w185/9VNFtyuhEe1yx2uG5ZIjF4EFbLS.jpg', 0),
  (29, 'Sandra Hüller', 'Eva Stratt', 'https://image.tmdb.org/t/p/w185/eytKTAVD9fP8kklbW4dMilbceig.jpg', 1),
  (29, 'James Ortiz', 'Rocky (voice)', 'https://image.tmdb.org/t/p/w185/unzBwVsoq8rAH8BAYlPR1zsWQ4E.jpg', 2),
  (29, 'Lionel Boyce', 'Carl', 'https://image.tmdb.org/t/p/w185/hpIxX5nkfA3pWCW8rYkEUCSBVyS.jpg', 3),
  (29, 'Milana Vayntrub', 'Olesya Ilyukhina', 'https://image.tmdb.org/t/p/w185/i5Cou9ExwTZvRRtl79V75CsI7oC.jpg', 4),
  (29, 'Ken Leung', 'Yao', 'https://image.tmdb.org/t/p/w185/hpatUP6u74gkpDRmn9voNY9V43O.jpg', 5),
  (29, 'Priya Kansara', 'Mary (voice)', 'https://image.tmdb.org/t/p/w185/uW3HD0tbOSZD0UtudHGKeQilWy5.jpg', 6),
  (29, 'Mia Soteriou', 'Dr. Browne', 'https://image.tmdb.org/t/p/w185/bU4Twfk4as290gPFouByj7Wjd2.jpg', 7),
  (29, 'Annelle Olaleye', 'Olivia', 'https://image.tmdb.org/t/p/w185/V0UqW30EQaHjGhwDnb6dT0AWmz.jpg', 8),
  (29, 'Maya Eva Hosein', 'Rekha', 'https://image.tmdb.org/t/p/w185/lDHbsnyUoBzmtbMevNl4F2n8B8B.jpg', 9);

-- 30. You Can See Everything
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (30, 'You Can See Everything', 'Thirty-four days before she''s sent to prison, notorious Silicon Valley founder Elizabeth Holmes invites a skeptical film crew to document her every move. What begins as an intimate portrait of an enigmatic felon becomes a mind-bending three-year journey into the abyss.', 'See it to believe it.', 'https://image.tmdb.org/t/p/w500/mVh3qkw2NUFxWWyF0G1hg2Wh0K5.jpg', 'https://image.tmdb.org/t/p/w1280/fnIcdPVaO4JAzfLhv8OVEqFK6a7.jpg', '2026-10-16', 175, 8.3, 61.17, 'IEx8D1Wb__U');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (30, 6);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (30, 'Elizabeth Holmes', 'Self', 'https://image.tmdb.org/t/p/w185/s7ej8dZ7zncd4nPBrkBUbArnTJl.jpg', 0),
  (30, 'Nathan Fielder', 'Self', 'https://image.tmdb.org/t/p/w185/x0UOcjml8WnBfnb89QOh0iXM0w0.jpg', 1),
  (30, 'Billy Evans', 'Self', 'https://image.tmdb.org/t/p/w185/tLOCcMkylvIES7ZKFv6Dks6XmD.jpg', 2),
  (30, 'Amanda Seyfried', 'Self / Elizabeth Holmes', 'https://image.tmdb.org/t/p/w185/gtBUIpZ3dvLpOMIVORxE6sHSyZj.jpg', 3),
  (30, 'Christopher Abbott', 'Billy Evans', 'https://image.tmdb.org/t/p/w185/bE7zzh60RXydH3p632ZZSmsTlcn.jpg', 4),
  (30, 'Lance Oppenheim', 'Self', 'https://image.tmdb.org/t/p/w185/h12zgCaZ24imkZlw0nry9T9mjGD.jpg', 5),
  (30, 'Christian Rasmus Holmes IV', 'Self', 'https://image.tmdb.org/t/p/w185/m27JLpdojcJXaRM9gGUaomSUz0a.jpg', 6),
  (30, 'Noel Anne Holmes', 'Self', 'https://image.tmdb.org/t/p/w185/ja5uFBObNtfDTCq8ETefkoxoV47.jpg', 7),
  (30, 'Gary Wilmes', 'A24 Executive', 'https://image.tmdb.org/t/p/w185/6HdPMSnldhYWdJiH3yvWDUNDFGs.jpg', 8),
  (30, 'Phillip Andre Botello', 'A24 Executive', 'https://image.tmdb.org/t/p/w185/wzLtwcPc8VGYwBqeHl9d7gMVixL.jpg', 9);

-- 31. Inherit
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (31, 'Inherit', 'Follows a wealthy family whose polished exterior begins to crack when an ancient centipede spirit infiltrates their bloodline.', 'I''ve chosen you.', 'https://image.tmdb.org/t/p/w500/mcHtO8g68IESEsoAwg4kJzztMlV.jpg', 'https://image.tmdb.org/t/p/w1280/hLVFiEzMDsYk6CW5kpPE1T7f4WL.jpg', '2026-11-19', 128, 7.3, 59.71, 'Iho_Pe9VqkM');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (31, 11), (31, 16), (31, 13);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (31, 'Davika Hoorne', 'Woranart', 'https://image.tmdb.org/t/p/w185/dAPMDffwxEgGT2DQnVH493JaB8T.jpg', 0),
  (31, 'Thitiya Jirapornsilp', 'Oui', 'https://image.tmdb.org/t/p/w185/oyfkz9HkhnrEN1kUqHCK8Wf5YZQ.jpg', 1),
  (31, 'Sinjai Plengpanich', 'Sudaduang', 'https://image.tmdb.org/t/p/w185/aKhbILxNLfWjSUa2WPMU5Jjd7yA.jpg', 2),
  (31, 'Warattaya Nilkuha', 'Saengboon', 'https://image.tmdb.org/t/p/w185/jku3SbQJ5vGN3vVi16EYgvZV8tI.jpg', 3),
  (31, 'Trin Settachoke', 'Olarn', 'https://image.tmdb.org/t/p/w185/x1uwpXmISKVbaEEpy0WFe3IFJg2.jpg', 4),
  (31, 'Pongsatorn Jongwilas', 'Roj', 'https://image.tmdb.org/t/p/w185/yNatemxogO9JJ8pFXLLMMbBZxGE.jpg', 5),
  (31, 'Pakin Kuna-anuwit', 'Rangsan', 'https://image.tmdb.org/t/p/w185/r4kRZrX9E6Dwu574iewgCys3jwW.jpg', 6),
  (31, 'Chayanon Phakthin', 'Tat', 'https://image.tmdb.org/t/p/w185/v80iWio1Gr8ApjLv9itZnIyqiX0.jpg', 7),
  (31, 'Kowit Wattanakul', 'Master Tien', 'https://image.tmdb.org/t/p/w185/fXGb1ZlKVf2RM9U8qd4STuVYK8u.jpg', 8),
  (31, 'Kanjanaporn Plodpai', 'Watchareewal', 'https://image.tmdb.org/t/p/w185/hXEXmZrbJl6Gd1iB3NhyYXdaxN3.jpg', 9);

-- 32. The Only Living Pickpocket in New York
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (32, 'The Only Living Pickpocket in New York', 'Harry Lehman is an aging pickpocket who plies his trade with ever-diminishing returns in a drastically changed New York. Wallets stuffed with cash have been replaced by easily cancelled credit cards, and Harry struggles to make ends meet as he cares for his disabled wife, Rosie. When he unwittingly purloins and fences a valuable USB stick, Harry finds himself in a race against time to return the loot or face the rage of a vengeful crime family.', NULL, 'https://image.tmdb.org/t/p/w500/zNh3rksFBTAGC426LBTwQlhehdB.jpg', 'https://image.tmdb.org/t/p/w1280/oahXjJ0UxnkJthITntGMrXVXQsJ.jpg', '2026-10-16', 89, 7.1, 59.72, 'Q2Yl1GxxjgE');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (32, 7), (32, 16), (32, 5);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (32, 'John Turturro', 'Harry', 'https://image.tmdb.org/t/p/w185/6O9W9cJW0kCqMzYeLupV9oH0ftn.jpg', 0),
  (32, 'Will Price', 'Dylan', 'https://image.tmdb.org/t/p/w185/2pch3OS2G4zkpCaASDmWGCXnKR1.jpg', 1),
  (32, 'Steve Buscemi', 'Ben', 'https://image.tmdb.org/t/p/w185/n0pZumkrcZrAPMoPq684RhYnjPV.jpg', 2),
  (32, 'Giancarlo Esposito', 'Detective Warren', 'https://image.tmdb.org/t/p/w185/MJOo4QZgMAb3y8QzOUDVFQusQZ.jpg', 3),
  (32, 'Jamie Lee Curtis', 'Moira, The Boss', 'https://image.tmdb.org/t/p/w185/eb0lIt32WwrjtCULe5z6l9eBf06.jpg', 4),
  (32, 'Tatiana Maslany', 'Kelly', 'https://image.tmdb.org/t/p/w185/mVdss3kBhKiWYWFFcrdOSAAfwC0.jpg', 5),
  (32, 'Karina Arroyave', 'Rosie', 'https://image.tmdb.org/t/p/w185/dsMtfSCLeL6xAQF1XHNH3QF0E97.jpg', 6),
  (32, 'Victoria Moroles', 'Eve', 'https://image.tmdb.org/t/p/w185/ihnzexDHpbzBToHbT3U5LHckTcK.jpg', 7),
  (32, 'Delaney Grace Coyle', 'Rhoda, A Receptionist', 'https://image.tmdb.org/t/p/w185/8yEQVYqi5UlKo64kUeSj93aodb2.jpg', 8),
  (32, 'Rob Brown', 'Sammy, An Orderly', 'https://image.tmdb.org/t/p/w185/jVevsp9OsdImQ8YxNjdG3KLYket.jpg', 9);

-- 33. The Cat in the Hat
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (33, 'The Cat in the Hat', 'Assigned his toughest mission yet, the Cat must cheer up siblings Gabby and Sebastian as they adjust to life in a new town. Known for pushing boundaries, this agent of chaos must prove himself or risk losing his magical hat forever.', 'The cat''s out of the bag.', 'https://image.tmdb.org/t/p/w500/mWN6knIVJ2o7eGwSm7mOgSCwNUc.jpg', 'https://image.tmdb.org/t/p/w1280/9y9o686DsQg0KzPtERzcW7Cf8IE.jpg', '2026-10-31', 108, 7, 59.53, 'tkZpcypT8Z4');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (33, 3), (33, 9), (33, 2), (33, 8), (33, 4);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (33, 'Bill Hader', 'Cat in the Hat (voice)', 'https://image.tmdb.org/t/p/w185/qyT50vQ9PQIEctE1IxDTEsBKstU.jpg', 0),
  (33, 'Xochitl Gomez', 'Gabby (voice)', 'https://image.tmdb.org/t/p/w185/q39DOx44YHrGF1h88R9HxRNZS3.jpg', 1),
  (33, 'Tiago Martinez', 'Sebastian (voice)', 'https://image.tmdb.org/t/p/w185/hqbi17NIqvNmBhI2KiazHtdpS8j.jpg', 2),
  (33, 'Matt Berry', 'Waffles (voice)', 'https://image.tmdb.org/t/p/w185/1UCAuXgzQfeANlLnZFVSuq0OFhR.jpg', 3),
  (33, 'Quinta Brunson', 'Sherrie from HR (voice)', 'https://image.tmdb.org/t/p/w185/1oEdBc88XAN3Z9n2pdNvH1XIT71.jpg', 4),
  (33, 'Bowen Yang', 'Gary (voice)', 'https://image.tmdb.org/t/p/w185/qzjyaEe7jjLaKSmzQ2dmtcjyCpe.jpg', 5),
  (33, 'America Ferrera', 'Mom (Carmen) (voice)', 'https://image.tmdb.org/t/p/w185/wbh7DIXy2ZOPcufeK2HUlYXP3YT.jpg', 6),
  (33, 'Paula Pell', 'Patty (voice)', 'https://image.tmdb.org/t/p/w185/aQZsAcaac2zzLBMhb15O2mrSrpx.jpg', 7),
  (33, 'Tituss Burgess', 'The Psychic Narwhal (voice)', 'https://image.tmdb.org/t/p/w185/aSgNPpLPp8Ou1X6qHdSP6Sq7Gju.jpg', 8),
  (33, 'Giancarlo Esposito', 'Mr. Hoogeboom (voice)', 'https://image.tmdb.org/t/p/w185/MJOo4QZgMAb3y8QzOUDVFQusQZ.jpg', 9);

-- 34. The Man with the Bag
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (34, 'The Man with the Bag', 'When Santa''s iconic red bag is stolen by a rogue elf with a grudge, Christmas is suddenly at risk. With his biggest night of the year fast-approaching, Santa recruits a thief from his ''Naughty List'' who quickly assembles a crew of criminally skilled misfits - with a little help from elves and reindeer - to pull off the most unexpected heist of their lives.', 'Naughty, meet nice.', 'https://image.tmdb.org/t/p/w500/s5nq2q5tB9N0nUYsZE9LR1BuQw6.jpg', 'https://image.tmdb.org/t/p/w1280/7SGz2lSS2JC2vIsoyfjX9ubYntD.jpg', '2026-12-02', 114, 6.5, 57.29, 'PEVkJHLq4rQ');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (34, 8), (34, 4), (34, 1), (34, 9);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (34, 'Alan Ritchson', 'Vance', 'https://image.tmdb.org/t/p/w185/92YNEEpCyugkTzPprJwZpvVtvuK.jpg', 0),
  (34, 'Arnold Schwarzenegger', 'Kris / Santa', 'https://image.tmdb.org/t/p/w185/4jM3vsHIEQVeNFifiTAUDVAmiUo.jpg', 1),
  (34, 'Awkwafina', 'Swizzle', 'https://image.tmdb.org/t/p/w185/l5AKkg3H1QhMuXmTTmq1EyjyiRb.jpg', 2),
  (34, 'Michael Cyril Creighton', 'Tinker', 'https://image.tmdb.org/t/p/w185/nQ5CDkwEpLoscUNKq2xbu0u1UvD.jpg', 3),
  (34, 'Liza Koshy', 'JJ', 'https://image.tmdb.org/t/p/w185/1Xs1DqpZTUCPyhHdjFhyFQaajg1.jpg', 4),
  (34, 'Kyle Mooney', 'Vinny', 'https://image.tmdb.org/t/p/w185/xywmFOt1OkUGa2Ex2YnmjI6gyd7.jpg', 5),
  (34, 'Berkeley James', 'Emma', 'https://image.tmdb.org/t/p/w185/9zbstt5C8lEMq148SutkTunxCDn.jpg', 6),
  (34, 'Jesmille Darbouze', 'Penelope', 'https://image.tmdb.org/t/p/w185/aGcliJHApiHwYkAH2pDTrwYldqE.jpg', 7),
  (34, 'Jane Krakowski', 'Jane Krakowski', 'https://image.tmdb.org/t/p/w185/hT9IGSgsE8VoWllOTtxR9JAoiK.jpg', 8),
  (34, 'Ken Jeong', 'Tommy Choi', 'https://image.tmdb.org/t/p/w185/dfuDZ2m2A8nBb0TdyeqmlPOobJA.jpg', 9);

-- 35. Operation Kabul
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (35, 'Operation Kabul', 'A Hungarian doctor''s story intertwines with soldiers'' sacrificial fight and desperate refugees'' escape from a war-torn city.', 'Bound by loyalty.', 'https://image.tmdb.org/t/p/w500/p7OeCkNKNjaTvQud5YV1jdIqiwK.jpg', 'https://image.tmdb.org/t/p/w1280/vrc2qeRHFI4MHQ9AdiBjZtNLdxj.jpg', '2025-11-20', 97, 6.7, 51.7, 'N7Gu6GUfazA');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (35, 1), (35, 10), (35, 7), (35, 17);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (35, 'Gábor Jászberényi', 'Second Lieutenant Bálint Kerekes', 'https://image.tmdb.org/t/p/w185/pdz8TH37K5cLGRAk65QdFbYJ3Om.jpg', 0),
  (35, 'Blanka Mészáros', 'dr. Eszter Takács', 'https://image.tmdb.org/t/p/w185/hvmfrYvoigjmQlGormzogNjgZPI.jpg', 1),
  (35, 'Tamás Borovics', 'Lieutenant Colonel Péter Herceg', 'https://image.tmdb.org/t/p/w185/7jyfqKgbyH6hwccllnn2lRrS4Lg.jpg', 2),
  (35, 'Dávid Hajmási', 'Sergeant Petrov', 'https://image.tmdb.org/t/p/w185/lFKBapEpRMj7BAWhOHY9FEe7wxt.jpg', 3),
  (35, 'Gusztáv Dietz', 'Staff Sergeant Berti', 'https://image.tmdb.org/t/p/w185/cMx6xFt3rKPEIvfUVd0f9zG3f7x.jpg', 4),
  (35, 'Nóra Trokán', 'Sergeant Zsuzsa Székely', 'https://image.tmdb.org/t/p/w185/7PcFzlPQZVXRRz40slgpMtV4uPm.jpg', 5),
  (35, 'Marton Mathe', 'Erik', 'https://image.tmdb.org/t/p/w185/cscm8NcMoF9inStGqASFX2lKMjJ.jpg', 6),
  (35, 'Zsombor Ertl', 'TBA', 'https://image.tmdb.org/t/p/w185/oeGr1CKXK8OoHYoYXkj2X26y9qu.jpg', 7),
  (35, 'András Stohl', 'Colonel Bodó', 'https://image.tmdb.org/t/p/w185/q3CCmNFHblL0SzkEChY7AbPB9aH.jpg', 8),
  (35, 'Szilveszter Pálinkás', 'TBA', 'https://image.tmdb.org/t/p/w185/7aJAhJsai1FQTDh71rV8NJfKTWn.jpg', 9);

-- 36. The Fantastic 4: First Steps
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (36, 'The Fantastic 4: First Steps', 'Against the vibrant backdrop of a 1960s-inspired, retro-futuristic world, Marvel''s First Family is forced to balance their roles as heroes with the strength of their family bond, while defending Earth from a ravenous space god called Galactus and his enigmatic Herald, Silver Surfer.', 'Welcome to the family.', 'https://image.tmdb.org/t/p/w500/nf5qaSEvyYSNeFH0YhSs5EsBLX9.jpg', 'https://image.tmdb.org/t/p/w1280/s94NjfKkcSczZ1FembwmQZwsuwY.jpg', '2025-07-23', 115, 6.9, 60.67, 'LJa5wv93YGM');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (36, 15), (36, 2), (36, 1);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (36, 'Pedro Pascal', 'Reed Richards / Mister Fantastic', 'https://image.tmdb.org/t/p/w185/oKcMbVn0NJTNzQt0ClKKvVXkm60.jpg', 0),
  (36, 'Vanessa Kirby', 'Sue Storm / Invisible Woman', 'https://image.tmdb.org/t/p/w185/a8a9U00KL2JJkkekzhNnueIGKKF.jpg', 1),
  (36, 'Ebon Moss-Bachrach', 'Ben Grimm / The Thing', 'https://image.tmdb.org/t/p/w185/bpynXAyo75U5c3nkPHAEGv37OXK.jpg', 2),
  (36, 'Joseph Quinn', 'Johnny Storm / Human Torch', 'https://image.tmdb.org/t/p/w185/zshhuioZaH8S5ZKdMcojzWi1ntl.jpg', 3),
  (36, 'Ralph Ineson', 'Galactus', 'https://image.tmdb.org/t/p/w185/sn3ONJw2pJxMHiCqPwvkaiWr5mc.jpg', 4),
  (36, 'Julia Garner', 'Shalla-Bal / Silver Surfer', 'https://image.tmdb.org/t/p/w185/ud1RXbvW70J89iqeic7no8olxvb.jpg', 5),
  (36, 'Paul Walter Hauser', 'Harvey Elder / Mole Man', 'https://image.tmdb.org/t/p/w185/hXjjbYg1Ah8mFf5ZcaakyXzDKMx.jpg', 6),
  (36, 'Natasha Lyonne', 'Rachel Rozman', 'https://image.tmdb.org/t/p/w185/2QJoTBEIeYyjGSDot9qxv2ayPH3.jpg', 7),
  (36, 'Sarah Niles', 'Lynne Nichols / F4 Chief of Staff', 'https://image.tmdb.org/t/p/w185/ySelhnmCCX9VnlPvceO9c5XOelK.jpg', 8),
  (36, 'Mark Gatiss', 'Ted Gilbert', 'https://image.tmdb.org/t/p/w185/rkZKKDRbnGqqg2fjd5iPYDS4syy.jpg', 9);

-- 37. The Shawshank Redemption
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (37, 'The Shawshank Redemption', 'Imprisoned in the 1940s for the double murder of his wife and her lover, upstanding banker Andy Dufresne begins a new life at the Shawshank prison, where he puts his accounting skills to work for an amoral warden. During his long stretch in prison, Dufresne comes to be admired by the other inmates -- including an older prisoner named Red -- for his integrity and unquenchable sense of hope.', 'Fear can hold you prisoner. Hope can set you free.', 'https://image.tmdb.org/t/p/w500/9cqNxx0GxF0bflZmeSMuL5tnGzr.jpg', 'https://image.tmdb.org/t/p/w1280/v8xVDqt8uCul3c3mgx4VpGCwxJC.jpg', '1994-09-23', 142, 8.7, 56.33, 'PLl99DlL6b4');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (37, 7), (37, 5);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (37, 'Tim Robbins', 'Andy Dufresne', 'https://image.tmdb.org/t/p/w185/djLVFETFTvPyVUdrd7aLVykobof.jpg', 0),
  (37, 'Morgan Freeman', 'Ellis Boyd ''Red'' Redding', 'https://image.tmdb.org/t/p/w185/jPsLqiYGSofU4s6BjrxnefMfabb.jpg', 1),
  (37, 'Bob Gunton', 'Warden Norton', 'https://image.tmdb.org/t/p/w185/ulbVvuBToBN3aCGcV028hwO0MOP.jpg', 2),
  (37, 'William Sadler', 'Heywood', 'https://image.tmdb.org/t/p/w185/rWeb2kjYCA7V9MC9kRwRpm57YoY.jpg', 3),
  (37, 'Clancy Brown', 'Captain Byron T. Hadley', 'https://image.tmdb.org/t/p/w185/1JeBRNG7VS7r64V9lOvej9bZXW5.jpg', 4),
  (37, 'Gil Bellows', 'Tommy', 'https://image.tmdb.org/t/p/w185/eCOIv2nSGnWTHdn88NoMyNOKWyR.jpg', 5),
  (37, 'James Whitmore', 'Brooks Hatlen', 'https://image.tmdb.org/t/p/w185/nYMAbkfwFIgKK84vnLoQctI6vHg.jpg', 6),
  (37, 'Mark Rolston', 'Bogs Diamond', 'https://image.tmdb.org/t/p/w185/hcrNRIptYMRXgkJ9k76BlQu6DQp.jpg', 7),
  (37, 'Jeffrey DeMunn', '1946 D.A.', 'https://image.tmdb.org/t/p/w185/eSouAAduXaziFpqLw59AG55jtGY.jpg', 8),
  (37, 'Larry Brandenburg', 'Skeet', 'https://image.tmdb.org/t/p/w185/y13c1a4keaLnoTbi3dERwolQXWP.jpg', 9);

-- 38. The Dark Knight
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (38, 'The Dark Knight', 'Batman raises the stakes in his war on crime. With the help of Lt. Jim Gordon and District Attorney Harvey Dent, Batman sets out to dismantle the remaining criminal organizations that plague the streets. The partnership proves to be effective, but they soon find themselves prey to a reign of chaos unleashed by a rising criminal mastermind known to the terrified citizens of Gotham as the Joker.', 'Welcome to a world without rules.', 'https://image.tmdb.org/t/p/w500/qJ2tW6WMUDux911r6m7haRef0WH.jpg', 'https://image.tmdb.org/t/p/w1280/cfT29Im5VDvjE0RpyKOSdCKZal7.jpg', '2008-07-16', 152, 8.5, 55.7, '_PZpmTj1Q8Q');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (38, 1), (38, 16), (38, 5);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (38, 'Christian Bale', 'Bruce Wayne', 'https://image.tmdb.org/t/p/w185/7Pxez9J8fuPd2Mn9kex13YALrCQ.jpg', 0),
  (38, 'Heath Ledger', 'Joker', 'https://image.tmdb.org/t/p/w185/p2z2bURSg7nuMsN9P2s61e2RvNz.jpg', 1),
  (38, 'Aaron Eckhart', 'Harvey Dent', 'https://image.tmdb.org/t/p/w185/5EFQvRHlpP1Iaw2e6vjOaBny6DV.jpg', 2),
  (38, 'Michael Caine', 'Alfred', 'https://image.tmdb.org/t/p/w185/hFyjoAH6Lxcc0nZo3w1fZe1uf1X.jpg', 3),
  (38, 'Maggie Gyllenhaal', 'Rachel', 'https://image.tmdb.org/t/p/w185/vsfkWdYWmA9CpzMHTJzrFxlDnEZ.jpg', 4),
  (38, 'Gary Oldman', 'Gordon', 'https://image.tmdb.org/t/p/w185/yhaSM5habNNI1Tf4ALRwRk3VvSZ.jpg', 5),
  (38, 'Morgan Freeman', 'Lucius Fox', 'https://image.tmdb.org/t/p/w185/jPsLqiYGSofU4s6BjrxnefMfabb.jpg', 6),
  (38, 'Monique Gabriela Curnen', 'Ramirez', 'https://image.tmdb.org/t/p/w185/lJgLQs7cfM49m8VzVviwxIByz76.jpg', 7),
  (38, 'Ron Dean', 'Wuertz', 'https://image.tmdb.org/t/p/w185/mgqdr4VFrTVZatkki2suNLYxeDG.jpg', 8),
  (38, 'Cillian Murphy', 'Scarecrow', 'https://image.tmdb.org/t/p/w185/llkbyWKwpfowZ6C8peBjIV9jj99.jpg', 9);

-- 39. Obsession
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (39, 'Obsession', 'After breaking the mysterious "One Wish Willow" to win his crush''s heart, a hopeless romantic finds himself getting exactly what he asked for but soon discovers that some desires come at a dark, sinister price.', 'Be careful who you wish for…', 'https://image.tmdb.org/t/p/w500/bRwnj8WEKBCvmfeUNOukJPwB43K.jpg', 'https://image.tmdb.org/t/p/w1280/5lTZyuBTNOfawsfPT8Q0cIg6qAF.jpg', '2026-05-13', 109, 8.1, 54.81, 'gMC8kkwbIQQ');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (39, 11), (39, 16);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (39, 'Michael Johnston', 'Bear', 'https://image.tmdb.org/t/p/w185/fbpcCkBzu43kMdlXxEAMuLhseL8.jpg', 0),
  (39, 'Inde Navarrette', 'Nikki', 'https://image.tmdb.org/t/p/w185/jy8owIkbSUNpDLFp6CFgdqXw2vw.jpg', 1),
  (39, 'Cooper Tomlinson', 'Ian', 'https://image.tmdb.org/t/p/w185/vBMQbYT1DyWPCUp11dIiqZR9zhd.jpg', 2),
  (39, 'Megan Lawless', 'Sarah', 'https://image.tmdb.org/t/p/w185/6qW63YEgB1qro01sM7T2HvhtFkh.jpg', 3),
  (39, 'Andy Richter', 'Carter', 'https://image.tmdb.org/t/p/w185/5Qr7N6TzC8cI0ULxDm6EC5GpZ4C.jpg', 4),
  (39, 'Haley Fitzgerald', 'Viola', 'https://image.tmdb.org/t/p/w185/xbKqZ5Epz0IaSCPLXDnByDACw2X.jpg', 5),
  (39, 'Darin Toonder', 'Harry', 'https://image.tmdb.org/t/p/w185/bD7Y9T7Y6XwDXjGJ8Suabyt1ZGo.jpg', 6),
  (39, 'Anthony Pavone', 'Reggie', 'https://image.tmdb.org/t/p/w185/hxiqY9gHgwXGYnXSD11Wacm5Nmi.jpg', 7),
  (39, 'Justice', 'Joe', 'https://image.tmdb.org/t/p/w185/YFxKf2HHJvyavQf54NO5wXFOJX.jpg', 8),
  (39, 'Anthony Casabianca', 'Chris', 'https://image.tmdb.org/t/p/w185/xNJUKqKQhMeyZ74erQvETr3AqV0.jpg', 9);

-- 40. Ghost Soldier
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (40, 'Ghost Soldier', 'Henry “Fitz” Fitzgerald has spent years living quietly off the grid, hiding from a past few people know anything about. But when a powerful foreign corporation moves into his hometown to seize his neighbors’ land for a massive payday, Fitz is forced to reveal who he really is: a former Special Forces soldier and advanced weapons developer. Armed with experimental technology, lethal combat skills, and an unwavering code of justice, Fitz wages a one-man war against an enemy that never saw him coming.', 'Heaven sent. Hell to pay.', 'https://image.tmdb.org/t/p/w500/8Y4oJ5iUs3hgPcDB3SIEmsNYjZk.jpg', 'https://image.tmdb.org/t/p/w1280/3yBbNsYEvhpC5IFTOie4muljvsI.jpg', '2026-11-04', 90, 8.4, 51.34, 'UKaWzMf9Ybc');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (40, 1), (40, 16);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (40, 'Jim Caviezel', 'Fitz', 'https://image.tmdb.org/t/p/w185/3dwavYsGYA6zzzipfdLIHbudIZW.jpg', 0),
  (40, 'Cameron Gayden', 'Jack Hernandez', 'https://image.tmdb.org/t/p/w185/isDyNqUb8e2EflIxvQ1z7ebwfev.jpg', 1),
  (40, 'Olivia Thirlby', 'Heidi', 'https://image.tmdb.org/t/p/w185/x9ZlUX617wi9li2TJ5UuYpHzPfN.jpg', 2),
  (40, 'Shea Whigham', 'Scott Peary', 'https://image.tmdb.org/t/p/w185/d3caK3l4UfbnzOxv95wLoFLZzMO.jpg', 3),
  (40, 'Beau Knapp', 'Mirko', 'https://image.tmdb.org/t/p/w185/6OWe75RIFETlY3iqvTjswcXRc33.jpg', 4),
  (40, 'Michael Ironside', 'Garry', 'https://image.tmdb.org/t/p/w185/mzHmxtKcMJjDqWxKd67mKQJFW1B.jpg', 5),
  (40, 'Garret Dillahunt', 'Graves', 'https://image.tmdb.org/t/p/w185/7wHWTkIhre0j9L9CY2t5VVwg630.jpg', 6),
  (40, 'Carlos Gómez', 'Javier Hernandez', NULL, 7),
  (40, 'Ricky Whittle', 'McNeil', 'https://image.tmdb.org/t/p/w185/cjeDbVfBp6Qvb3C74Dfy7BKDTQN.jpg', 8),
  (40, 'Alexej Manvelov', 'Ty Bell', 'https://image.tmdb.org/t/p/w185/trZRsEMAdaMnGwYvy7j0P8l7jpL.jpg', 9);

-- 41. Ebenezer
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (41, 'Ebenezer', 'An elderly miser embarks on a supernatural journey after visits from the ghost of his former business partner and the Spirits of Christmas Past, Present, and Yet to Come force him to confront his past and fight for a second chance at happiness.', 'Before he was Scrooge, he was…', 'https://image.tmdb.org/t/p/w500/dW6CyAIlQTsvdJ3bLrCxY2SSchn.jpg', 'https://image.tmdb.org/t/p/w1280/274ahmbkJSzdmcWrWSTu9DFv5rp.jpg', '2026-11-11', 115, 7.5, 50.42, 'D-n-lqKVr78');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (41, 9), (41, 4);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (41, 'Johnny Depp', 'Ebenezer Scrooge', 'https://image.tmdb.org/t/p/w185/k2xt6EUxQDwYRKIyI4IBdZxfs8n.jpg', 0),
  (41, 'Rupert Grint', 'Bob Cratchit', 'https://image.tmdb.org/t/p/w185/hYSX3RIxe2nA6A9EBfEDYZ36mYF.jpg', 1),
  (41, 'Daisy Ridley', 'Clara', 'https://image.tmdb.org/t/p/w185/9XO1HIKhefHCn7t1D568XcAlHyS.jpg', 2),
  (41, 'Ian McKellen', 'Jacob Marley', 'https://image.tmdb.org/t/p/w185/5cnnnpnJG6TiYUSS7qgJheUZgnv.jpg', 3),
  (41, 'Andrea Riseborough', 'Ghost of Christmas Past', 'https://image.tmdb.org/t/p/w185/9f975GWIWksWQrSgKaaBQlxBKoh.jpg', 4),
  (41, 'Sam Claflin', 'Fred', 'https://image.tmdb.org/t/p/w185/e5CU4tjCNZFfm7ITmZfzjZse2Bb.jpg', 5),
  (41, 'Tramell Tillman', 'Ghost of Christmas Present', 'https://image.tmdb.org/t/p/w185/bEA15zMnkcXlRroYjKrFUWiiK7y.jpg', 6),
  (41, 'Arthur Conti', 'Young Ebenezer', 'https://image.tmdb.org/t/p/w185/pnO8qBwvLJfN54UaKsy0QQlAc8u.jpg', 7),
  (41, 'Ellie Bamber', 'Belle', 'https://image.tmdb.org/t/p/w185/9j6D1LH5C0CLtKXfmKo34T6G63.jpg', 8),
  (41, 'Henry Lloyd-Hughes', 'Topper', 'https://image.tmdb.org/t/p/w185/m8zSYF7KmQS0x0o7wnWSuWLc0LW.jpg', 9);

-- 42. Harry Potter and the Philosopher's Stone
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (42, 'Harry Potter and the Philosopher''s Stone', 'Harry Potter has lived under the stairs at his aunt and uncle''s house his whole life. But on his 11th birthday, he learns he''s a powerful wizard—with a place waiting for him at the Hogwarts School of Witchcraft and Wizardry. As he learns to harness his newfound powers with the help of the school''s kindly headmaster, Harry uncovers the truth about his parents'' deaths—and about the villain who''s to blame.', 'Let the magic begin.', 'https://image.tmdb.org/t/p/w500/wuMc08IPKEatf9rnMNXvIDxqP4W.jpg', 'https://image.tmdb.org/t/p/w1280/lvOLivVeX3DVVcwfVkxKf0R22D8.jpg', '2001-11-16', 152, 7.9, 50.18, 'l91Km49W9qI');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (42, 2), (42, 9);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (42, 'Daniel Radcliffe', 'Harry Potter', 'https://image.tmdb.org/t/p/w185/uUFfo8RANo7tuckB6AZAnESne55.jpg', 0),
  (42, 'Rupert Grint', 'Ron Weasley', 'https://image.tmdb.org/t/p/w185/hYSX3RIxe2nA6A9EBfEDYZ36mYF.jpg', 1),
  (42, 'Emma Watson', 'Hermione Granger', 'https://image.tmdb.org/t/p/w185/mf0OANvWYSzU1d8yggrhyw8IbIz.jpg', 2),
  (42, 'Richard Harris', 'Albus Dumbledore', 'https://image.tmdb.org/t/p/w185/oJIS8QUOCfLUhsfK7kROkLHVyJh.jpg', 3),
  (42, 'Tom Felton', 'Draco Malfoy', 'https://image.tmdb.org/t/p/w185/etmtUBzJ1i1XJTLS6MkotJFE1se.jpg', 4),
  (42, 'Alan Rickman', 'Severus Snape', 'https://image.tmdb.org/t/p/w185/1EearzPgXkmYFKvECfWNrctIFT9.jpg', 5),
  (42, 'Robbie Coltrane', 'Hagrid', 'https://image.tmdb.org/t/p/w185/kK4YIz7SUdhbPndApdi12CsZ43K.jpg', 6),
  (42, 'Maggie Smith', 'Professor McGonagall', 'https://image.tmdb.org/t/p/w185/i7vcF4KzJTgH6kO0TqURuEEfoU3.jpg', 7),
  (42, 'Richard Griffiths', 'Uncle Vernon Dursley', 'https://image.tmdb.org/t/p/w185/j4dwpPT91cRkx0yMGu76jORKNfX.jpg', 8),
  (42, 'Ian Hart', 'Professor Quirrell / Voldemort (voice)', 'https://image.tmdb.org/t/p/w185/xMC8aPDwhEZcjRHEFcgytSr3BzM.jpg', 9);

-- 43. Heart of the Beast
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (43, 'Heart of the Beast', 'After a harrowing plane crash, Special Forces officer James Belmont and his combat dog, Odin, find themselves stranded deep in the Alaskan wilderness. Together, they are forced into a brutal fight for survival against the elements.', 'Survival depends on their bond.', 'https://image.tmdb.org/t/p/w500/6sYemVUn79UPKz1ZsSG6kPU4RVy.jpg', 'https://image.tmdb.org/t/p/w1280/yE766yhgg98tKwTKd8CyNvAtmn6.jpg', '2026-09-23', 102, 7.9, 50.04, 'UkMuGKqAux4');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (43, 2), (43, 16);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (43, 'Brad Pitt', 'James Belmont', 'https://image.tmdb.org/t/p/w185/ajNaPmXVVMJFg9GWmu6MJzTaXdV.jpg', 0),
  (43, 'J.K. Simmons', 'Watkins', 'https://image.tmdb.org/t/p/w185/ScmKoJ9eiSUOthAt1PDNLi8Fkw.jpg', 1),
  (43, 'Anna Lambe', 'Amber', 'https://image.tmdb.org/t/p/w185/cKm5ZnAOVc6nD8KAgSDMJdZclYH.jpg', 2),
  (43, 'Justin Melnick', 'Military Soldier', 'https://image.tmdb.org/t/p/w185/sE5W8tononGWHKH2Z6GLeUHXeyP.jpg', 3),
  (43, 'Shaun DeZern', 'Military Soldier', 'https://image.tmdb.org/t/p/w185/iORM61n9AM6ldFm7C4t8dm9pRLq.jpg', 4);

-- 44. Home Alone 2: Lost in New York
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (44, 'Home Alone 2: Lost in New York', 'Instead of flying to Florida with his folks, Kevin ends up alone in New York, where he gets a hotel room with his dad''s credit card—despite problems from a clerk and meddling bellboy. But when Kevin runs into his old nemeses, the Wet Bandits, he''s determined to foil their plans to rob a toy store on Christmas Eve.', 'He''s up past his bedtime in the city that never sleeps.', 'https://image.tmdb.org/t/p/w500/uuitWHpJwxD1wruFl2nZHIb4UGN.jpg', 'https://image.tmdb.org/t/p/w1280/8fnYJPoXxwAN4valDLgz2whMGTH.jpg', '1992-11-15', 120, 6.8, 49.57, 'k0kJieJ1k6k');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (44, 4), (44, 8), (44, 2);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (44, 'Macaulay Culkin', 'Kevin', 'https://image.tmdb.org/t/p/w185/5We9Y4zUJ5TUnRgfmkzWQx0mLIF.jpg', 0),
  (44, 'Joe Pesci', 'Harry', 'https://image.tmdb.org/t/p/w185/1WHLXwT0TDZDWFVRcFve1B0EjNK.jpg', 1),
  (44, 'Daniel Stern', 'Marv', 'https://image.tmdb.org/t/p/w185/939oerf8bJPrqT2a0N0oGuM1bjn.jpg', 2),
  (44, 'Catherine O''Hara', 'Kate', 'https://image.tmdb.org/t/p/w185/gI2RyymLJ9ZrhEyJSD5EqSvFpCX.jpg', 3),
  (44, 'John Heard', 'Peter', 'https://image.tmdb.org/t/p/w185/zjhcxrCFK4q0C1gtVmeN8FeqCw0.jpg', 4),
  (44, 'Brenda Fricker', 'Pigeon Lady', 'https://image.tmdb.org/t/p/w185/qE1d7gjcH0dvrS5RViNmagCjb85.jpg', 5),
  (44, 'Tim Curry', 'Concierge', 'https://image.tmdb.org/t/p/w185/8ZsGg3N3OZgxshqLOtA2kl5ckOP.jpg', 6),
  (44, 'Devin Ratray', 'Buzz', 'https://image.tmdb.org/t/p/w185/uQAINK3xU0SdJXupMtdxzwGc4CS.jpg', 7),
  (44, 'Gerry Bamman', 'Uncle Frank', 'https://image.tmdb.org/t/p/w185/hiMgT6OYvmdgz758vbw4y9iEAns.jpg', 8),
  (44, 'Rob Schneider', 'Cedric', 'https://image.tmdb.org/t/p/w185/nGHHon86e0rxVV1GVMRuKheqf6L.jpg', 9);

-- 45. The Matrix
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (45, 'The Matrix', 'The Matrix tells the story of a computer hacker who joins a group of underground insurgents fighting the vast and powerful computers who now rule the earth.', 'Believe the unbelievable.', 'https://image.tmdb.org/t/p/w500/dXNAPwY7VrqMAo51EKhhCJfaGb5.jpg', 'https://image.tmdb.org/t/p/w1280/bFrAd2tAgmuS81EOSrNobqZ0eks.jpg', '1999-03-31', 136, 8.3, 49.32, 'FVI84Dfx2-I');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (45, 1), (45, 15);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (45, 'Keanu Reeves', 'Neo', 'https://image.tmdb.org/t/p/w185/8RZLOyYGsoRe9p44q3xin9QkMHv.jpg', 0),
  (45, 'Laurence Fishburne', 'Morpheus', 'https://image.tmdb.org/t/p/w185/2GbXERENPpl5MmlqOLlPVaVtifD.jpg', 1),
  (45, 'Carrie-Anne Moss', 'Trinity', 'https://image.tmdb.org/t/p/w185/9zya72vRZYBQILfetACsnmCBgdj.jpg', 2),
  (45, 'Hugo Weaving', 'Agent Smith', 'https://image.tmdb.org/t/p/w185/lSC8Et0PYi5zeQb3IpPkFje7hgR.jpg', 3),
  (45, 'Gloria Foster', 'Oracle', 'https://image.tmdb.org/t/p/w185/AriGXtC9fjBOia9Zr8CZjn4o3rx.jpg', 4),
  (45, 'Joe Pantoliano', 'Cypher', 'https://image.tmdb.org/t/p/w185/3OHUI3nX4SYGGItDk3xqeIvWtIf.jpg', 5),
  (45, 'Marcus Chong', 'Tank', 'https://image.tmdb.org/t/p/w185/q9HQttibTj2MoXVtLjq2kKqmPrE.jpg', 6),
  (45, 'Julian Arahanga', 'Apoc', 'https://image.tmdb.org/t/p/w185/g2YkF3PWSJU1vTKuURBH0DOMblm.jpg', 7),
  (45, 'Matt Doran', 'Mouse', 'https://image.tmdb.org/t/p/w185/4HtMShAbsZ2AyFtq5z3bOVrvw2s.jpg', 8),
  (45, 'Belinda McClory', 'Switch', 'https://image.tmdb.org/t/p/w185/wfTCwkIDJjH5k5DtuvcjP52PrLc.jpg', 9);

-- 46. The Lord of the Rings: The Fellowship of the Ring
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (46, 'The Lord of the Rings: The Fellowship of the Ring', 'Young hobbit Frodo Baggins, after inheriting a mysterious ring from his uncle Bilbo, must leave his home in order to keep it from falling into the hands of its evil creator. Along the way, a fellowship is formed to protect the ringbearer and make sure that the ring arrives at its final destination: Mt. Doom, the only place where it can be destroyed.', 'One ring to rule them all.', 'https://image.tmdb.org/t/p/w500/6oom5QYQ2yQTMJIbnvbkBL9cHo6.jpg', 'https://image.tmdb.org/t/p/w1280/z51Wzj94hvAIsWfknifKTqKJRwp.jpg', '2001-12-18', 179, 8.5, 48.72, '_nZdmwHrcnw');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (46, 2), (46, 9), (46, 1);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (46, 'Elijah Wood', 'Frodo', 'https://image.tmdb.org/t/p/w185/7UKRbJBNG7mxBl2QQc5XsAh6F8B.jpg', 0),
  (46, 'Ian McKellen', 'Gandalf', 'https://image.tmdb.org/t/p/w185/5cnnnpnJG6TiYUSS7qgJheUZgnv.jpg', 1),
  (46, 'Viggo Mortensen', 'Aragorn', 'https://image.tmdb.org/t/p/w185/vH5gVSpHAMhDaFWfh0Q7BG61O1y.jpg', 2),
  (46, 'Sean Astin', 'Sam', 'https://image.tmdb.org/t/p/w185/As3ctGUtBYmG4zj4Ifyrcqd71HP.jpg', 3),
  (46, 'Ian Holm', 'Bilbo', 'https://image.tmdb.org/t/p/w185/cOJDgvgj4nMec6Inzj1H5nugTO5.jpg', 4),
  (46, 'Liv Tyler', 'Arwen', 'https://image.tmdb.org/t/p/w185/hXFKqlOPVjtfBSPlmQwFnJvhvmU.jpg', 5),
  (46, 'Christopher Lee', 'Saruman', 'https://image.tmdb.org/t/p/w185/dA26fBr3t7mKqjn3OYW6kbD1LXM.jpg', 6),
  (46, 'Sean Bean', 'Boromir', 'https://image.tmdb.org/t/p/w185/kTjiABk3TJ3yI0Cto5RsvyT6V3o.jpg', 7),
  (46, 'Billy Boyd', 'Pippin', 'https://image.tmdb.org/t/p/w185/jluumxuDr7rm2f97NFf9LydBdaZ.jpg', 8),
  (46, 'Dominic Monaghan', 'Merry', 'https://image.tmdb.org/t/p/w185/h3VEhi6cMaEdmmvoH3keWTv4vEb.jpg', 9);

-- 47. Hope
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (47, 'Hope', 'In the remote South Korean village of Hope Harbor, police chief Bum-seok and officer Sung-ae are called to investigate a mysterious creature wreaking havoc on the community. But all is not as it seems, and perceptions can be misleading. What begins as ignorance plants the seed of disaster, escalating through human conflict into a tragedy of cosmic proportions.', 'Is this how it ends?', 'https://image.tmdb.org/t/p/w500/6VY1ZKgpsc8CfGsQcCGiYEgHdH0.jpg', 'https://image.tmdb.org/t/p/w1280/qqHFLg90IUSoTmSMpKOOW5RyqN3.jpg', '2026-07-15', 157, 7.1, 47.88, 'OFaJzL83y0Q');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (47, 15), (47, 13), (47, 1);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (47, 'Hwang Jung-min', 'Go Bum-seok', 'https://image.tmdb.org/t/p/w185/hKF1uh0iEfuZlBE79CXPw415qyn.jpg', 0),
  (47, 'Zo In-sung', 'Go Sung-ki', 'https://image.tmdb.org/t/p/w185/69gbyFI0ET0l0dyjKChlx1Zx269.jpg', 1),
  (47, 'Hoyeon', 'Lim Sung-ae', 'https://image.tmdb.org/t/p/w185/AfQFFyGeG9xOQnEJb1Ash1RomkP.jpg', 2),
  (47, 'Alicia Vikander', 'J''aur', 'https://image.tmdb.org/t/p/w185/9pmHTbXeRxUF51jJKthmHI49u9z.jpg', 3),
  (47, 'Michael Fassbender', 'Ma''veyyo', 'https://image.tmdb.org/t/p/w185/xvbnUiB2ZBR3QIt595OzNy657Vw.jpg', 4),
  (47, 'Taylor Russell', 'Ai''dovor', 'https://image.tmdb.org/t/p/w185/wxY9vztrc69MolSJ1LDNg7sEADU.jpg', 5),
  (47, 'Cameron Britton', 'Va''migere', 'https://image.tmdb.org/t/p/w185/9HFxi8ZnBiby3AQ7tBOPDxXFkCT.jpg', 6),
  (47, 'Lee Sang-hee', 'Nak-yeon', 'https://image.tmdb.org/t/p/w185/wOYFSg20yGe48VFALqGAlrLjFHV.jpg', 7),
  (47, 'Um Mun-suk', 'Yang-bae', 'https://image.tmdb.org/t/p/w185/niV5OXu1cgKnlIU1Iamp1BVeCdT.jpg', 8),
  (47, 'Im Hyun-sik', 'Hae-sul', 'https://image.tmdb.org/t/p/w185/syQMfT7qchOwKDMXc3vQB57v1ZL.jpg', 9);

-- 48. Iron Man
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (48, 'Iron Man', 'After being held captive in an Afghan cave, billionaire engineer Tony Stark creates a unique weaponized suit of armor to fight evil.', 'Heroes aren''t born. They''re built.', 'https://image.tmdb.org/t/p/w500/78lPtwv72eTNqFW9COBYI0dWDJa.jpg', 'https://image.tmdb.org/t/p/w1280/cKvDv2LpwVEqbdXWoQl4XgGN6le.jpg', '2008-04-30', 126, 7.7, 47.25, '8ugaeA-nMTc');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (48, 1), (48, 15), (48, 2);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (48, 'Robert Downey Jr.', 'Tony Stark', 'https://image.tmdb.org/t/p/w185/5qHNjhtjMD4YWH3UP0rm4tKwxCL.jpg', 0),
  (48, 'Terrence Howard', 'Rhodey', 'https://image.tmdb.org/t/p/w185/eZ6uRZOYWZAyjNmWpDKGdLL6WUC.jpg', 1),
  (48, 'Jeff Bridges', 'Obadiah Stane', 'https://image.tmdb.org/t/p/w185/xms1RAY6q7Lzp7wNeRCB0kzhucn.jpg', 2),
  (48, 'Gwyneth Paltrow', 'Pepper Potts', 'https://image.tmdb.org/t/p/w185/r4wbWWEEjmtRFZ0GU10XbLTgp47.jpg', 3),
  (48, 'Leslie Bibb', 'Christine Everhart', 'https://image.tmdb.org/t/p/w185/g3a1O9lOTZvrwQupUtg4Fc3CdTd.jpg', 4),
  (48, 'Shaun Toub', 'Yinsen', 'https://image.tmdb.org/t/p/w185/6fuJ9D50bYuMAhrlEgVqzgqF0LU.jpg', 5),
  (48, 'Faran Tahir', 'Raza', 'https://image.tmdb.org/t/p/w185/eVYiHKj9OGRn3MeRqJuwROFqIkg.jpg', 6),
  (48, 'Clark Gregg', 'Agent Coulson', 'https://image.tmdb.org/t/p/w185/7t2uHG5m4CN2lyYnGfZO54Hn3O0.jpg', 7),
  (48, 'Bill Smitrovich', 'General Gabriel', 'https://image.tmdb.org/t/p/w185/dtLvDK5Z4PHzRj8ngtGake8YDsU.jpg', 8),
  (48, 'Sayed Badreya', 'Abu Bakaar', 'https://image.tmdb.org/t/p/w185/sVvwmMsjXd5YqyZEfWcWQEkBScu.jpg', 9);

-- 49. Jumanji: Open World
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (49, 'Jumanji: Open World', 'Our heroes have escaped the ever-changing jungles of Jumanji before, but this time, the game comes home—as Jumanji breaks free of its console, unleashing its chaos into our world.', 'Two worlds collide. One final game.', 'https://image.tmdb.org/t/p/w500/qGFuvcXqQdXS5ZNblDlVTOmK6mq.jpg', 'https://image.tmdb.org/t/p/w1280/v6WWebk9e4wu9Ft8y623eDVgiYw.jpg', '2026-12-23', 121, 8.5, 46.94, 'SLiWA0DIMQw');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (49, 2), (49, 4), (49, 9);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (49, 'Dwayne Johnson', 'Dr. Smolder Bravestone', 'https://image.tmdb.org/t/p/w185/5QApZVV8FUFlVxQpIK3Ew6cqotq.jpg', 0),
  (49, 'Kevin Hart', 'Franklin ''Mouse'' Finbar', 'https://image.tmdb.org/t/p/w185/byiNydUlM6oP8diA7WMvYbNM7a1.jpg', 1),
  (49, 'Jack Black', 'Professor Sheldon ''Shelly'' Oberon', 'https://image.tmdb.org/t/p/w185/rtCx0fiYxJVhzXXdwZE2XRTfIKE.jpg', 2),
  (49, 'Karen Gillan', 'Ruby Roundhouse', 'https://image.tmdb.org/t/p/w185/qYx8CflXVq48nGKX1IJsDrAj0sT.jpg', 3),
  (49, 'Alex Wolff', 'Spencer Gilpin', 'https://image.tmdb.org/t/p/w185/7PMu5zFOEH7PqFDzrKThgKD4Ndf.jpg', 4),
  (49, 'Morgan Turner', 'Martha Kaply', 'https://image.tmdb.org/t/p/w185/oIpJr6lOOwixCGfpcTT42n7VKsO.jpg', 5),
  (49, 'Madison Iseman', 'Bethany', 'https://image.tmdb.org/t/p/w185/AfFSYlXXbcXnRj6k8Mheffw7HiF.jpg', 6),
  (49, 'Ser''Darius Blain', 'Anthony ''Fridge'' Johnson', 'https://image.tmdb.org/t/p/w185/4INvD4RYdjGCznboNgdyfWA6dpG.jpg', 7),
  (49, 'Brittany O''Grady', NULL, 'https://image.tmdb.org/t/p/w185/bNuz4XvSbvYw229j9gkO24qzsQm.jpg', 8),
  (49, 'Burn Gorman', NULL, 'https://image.tmdb.org/t/p/w185/hGmVCoFhe6FfOEvOQdQFuvEQibg.jpg', 9);

-- 50. Chor Nikal Ke Bhaga 2
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (50, 'Chor Nikal Ke Bhaga 2', 'Cornered and on the run, master thief Neha faces vengeful enemies who blackmail her into pulling off an impossible cruise heist: swiping a royal crown.', NULL, 'https://image.tmdb.org/t/p/w500/9SmqfBuxlnybVeeV0IziY4N2rCv.jpg', 'https://image.tmdb.org/t/p/w1280/hflmFzOxsxxBrHifrGfMiohqJEw.jpg', '2026-12-16', 113, 3.9, 46.9, '-ETeqJjZlKs');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (50, 1), (50, 7);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (50, 'Yami Gautam Dhar', 'Neha Grover', 'https://image.tmdb.org/t/p/w185/wQwYuofypdW7JnglmyFbeWKu33j.jpg', 0),
  (50, 'Sunny Kaushal', 'Ankit Sethi', 'https://image.tmdb.org/t/p/w185/joZ9wth0ize3hZonqv7zuSmF8gZ.jpg', 1),
  (50, 'Shreyaa Chaudhry', 'Farah Bin Rosnah', 'https://image.tmdb.org/t/p/w185/ciPWWyNxfqw5rkO7t5YxqbwVWNO.jpg', 2),
  (50, 'Sharad Kelkar', 'Parvez Shaikh', 'https://image.tmdb.org/t/p/w185/9UWI0fQUW5JRCS4tOb2w4ugmgJ2.jpg', 3),
  (50, 'Indraneil Sengupta', 'Sudhanshu Roy', 'https://image.tmdb.org/t/p/w185/vjigFQVRuIHMd6ztGsR0jeDAT92.jpg', 4),
  (50, 'Shruti Pandey', 'Sreeja Roy', 'https://image.tmdb.org/t/p/w185/dYFACuRuX8840LIXRdZj4JJhcoh.jpg', 5),
  (50, 'Mark Bennington', 'ICB Chief Ridlock', 'https://image.tmdb.org/t/p/w185/kr1Nv0Q2cZEO4wVRFrUzdoXtM01.jpg', 6),
  (50, 'Dhanisha Bhavsar', 'Nupur Roy', NULL, 7),
  (50, 'Alex Reece', 'Carl', 'https://image.tmdb.org/t/p/w185/zuuKa4sTDSUAxB4m1Q3mcTDezlC.jpg', 8),
  (50, 'Edward Apeagyei', 'Idris Mysa', 'https://image.tmdb.org/t/p/w185/t483hjO25E194jFaNjhNudrl7B7.jpg', 9);

-- 51. Spirited Away
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (51, 'Spirited Away', 'A young girl, Chihiro, becomes trapped in a strange new world of spirits. When her parents undergo a mysterious transformation, she must call upon the courage she never knew she had to free her family.', 'Prepare to be spirited away.', 'https://image.tmdb.org/t/p/w500/jUo8cNmU400WtZiJss45HNXlQ2e.jpg', 'https://image.tmdb.org/t/p/w1280/mSDsSDwaP3E7dEfUPWy4J0djt4O.jpg', '2001-07-20', 125, 8.5, 46.79, 'GAp2_0JJskk');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (51, 3), (51, 8), (51, 9), (51, 2);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (51, 'Rumi Hiiragi', 'Chihiro (voice)', 'https://image.tmdb.org/t/p/w185/nTKM4GgfkrZvAOFL55uhEuckt7M.jpg', 0),
  (51, 'Miyu Irino', 'Haku (voice)', 'https://image.tmdb.org/t/p/w185/8qEEhHUObNvGQr4e6eqLu5z4qTz.jpg', 1),
  (51, 'Mari Natsuki', 'Yubaba / Zeniba (voice)', 'https://image.tmdb.org/t/p/w185/MIFzUc77Sx57FQOZsoiGWEbpH2.jpg', 2),
  (51, 'Takashi Naito', 'Father (voice)', 'https://image.tmdb.org/t/p/w185/xwsm0ygjG79jLIogutwo6r64igy.jpg', 3),
  (51, 'Yasuko Sawaguchi', 'Mother (voice)', 'https://image.tmdb.org/t/p/w185/rWspusb13VeJowmctnniXYYTcqq.jpg', 4),
  (51, 'Tatsuya Gashuin', 'Aogaeru (voice)', 'https://image.tmdb.org/t/p/w185/fLqIdkShknsJmZy4EfBWuWyHN4C.jpg', 5),
  (51, 'Ryunosuke Kamiki', 'Boh (voice)', 'https://image.tmdb.org/t/p/w185/ut7ewXjdgUmgkhJ1EtbOo9tbc7s.jpg', 6),
  (51, 'Yumi Tamai', 'Rin (voice)', 'https://image.tmdb.org/t/p/w185/x9Td7e5F21cK9S1FCkobfqiJZ1c.jpg', 7),
  (51, 'Yo Oizumi', 'Bandai Frog (voice)', 'https://image.tmdb.org/t/p/w185/qw5KLuww2AEAk6JEssEkJY3wBn1.jpg', 8),
  (51, 'Koba Hayashi', 'River Spirit (voice)', 'https://image.tmdb.org/t/p/w185/ceQ58tRgqMZ9gePHg8xkKarZm0M.jpg', 9);

-- 52. Street Fighter
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (52, 'Street Fighter', 'In 1993, estranged Street Fighters Ryu and Ken Masters are thrown back into combat when the mysterious Chun-Li recruits them for the next World Warrior Tournament: a brutal clash of fists, fate, and fury. But behind this battle royale lies a deadly conspiracy that forces them to face off against each other and the demons of their past. And if they don''t, it''s GAME OVER!', 'Ready. Set. Fight.', 'https://image.tmdb.org/t/p/w500/dJPT2Uf12X6aFg8i5N67NTpIZ9t.jpg', 'https://image.tmdb.org/t/p/w1280/3BBjkQmdGacKYZtpmK2vIfuDmON.jpg', '2026-10-13', 120, 6.6, 46.49, 'U6sbm1OaJb8');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (52, 1), (52, 9);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (52, 'Andrew Koji', 'Ryu', 'https://image.tmdb.org/t/p/w185/oU53nWLQ6wFHzERwSi1fD53LxZB.jpg', 0),
  (52, 'Noah Centineo', 'Ken Masters', 'https://image.tmdb.org/t/p/w185/p1bcst401RyxfDGykx2iQLI7CV5.jpg', 1),
  (52, 'Callina Liang', 'Chun-Li', 'https://image.tmdb.org/t/p/w185/kEJw8CSNyH3PTGVPOEhDJ1BIMB6.jpg', 2),
  (52, 'David Dastmalchian', 'M. Bison', 'https://image.tmdb.org/t/p/w185/eLafwcpL64CqzwjjSgKpO7Rv4ae.jpg', 3),
  (52, 'Andrew Schulz', 'Dan Hibiki', 'https://image.tmdb.org/t/p/w185/ioK3vQ8JkL9lqzXKUCua64ixuEm.jpg', 4),
  (52, 'Cody Rhodes', 'Guile', 'https://image.tmdb.org/t/p/w185/m9hfLcsQuESprcb7dJUj5lQLWCv.jpg', 5),
  (52, 'Mel Jarnson', 'Cammy', 'https://image.tmdb.org/t/p/w185/8m0gnlADmLXkMkvSzDR2OhBfsCB.jpg', 6),
  (52, 'Joe Anoa''i', 'Akuma', 'https://image.tmdb.org/t/p/w185/6BKc77eAUBQdL9MmgBorBc4SMdE.jpg', 7),
  (52, 'Jason Momoa', 'Blanka', 'https://image.tmdb.org/t/p/w185/rsdpJXHtKDq4oAlWQyF01N4neBV.jpg', 8),
  (52, 'Eric André', 'Don Sauvage', 'https://image.tmdb.org/t/p/w185/e9XlcFnZQiBSQ1vISQVyTOrkIaq.jpg', 9);

-- 53. Thunderbolts*
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (53, 'Thunderbolts*', 'After finding themselves ensnared in a death trap, seven disillusioned castoffs must embark on a dangerous mission that will force them to confront the darkest corners of their pasts.', 'Everyone deserves a second shot.', 'https://image.tmdb.org/t/p/w500/hqcexYHbiTBfDIdDWxrxPtVndBX.jpg', 'https://image.tmdb.org/t/p/w1280/rthMuZfFv4fqEU4JVbgSW9wQ8rs.jpg', '2025-04-30', 127, 7.3, 46.28, '7rs_HhSA7XY');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (53, 1), (53, 15), (53, 2);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (53, 'Florence Pugh', 'Yelena Belova', 'https://image.tmdb.org/t/p/w185/qqDsryavx9rwSMhDAxW6OC7oNQg.jpg', 0),
  (53, 'Sebastian Stan', 'Bucky Barnes', 'https://image.tmdb.org/t/p/w185/v20RLWst39klatsqUgSrwHxhwee.jpg', 1),
  (53, 'Julia Louis-Dreyfus', 'Valentina Allegra de Fontaine', 'https://image.tmdb.org/t/p/w185/iEfHQNrVbVFesDPjdySom9nqsFg.jpg', 2),
  (53, 'Lewis Pullman', 'Robert Reynolds', 'https://image.tmdb.org/t/p/w185/ws3WR1F2DfjtLLbK8XOGHEZbX1A.jpg', 3),
  (53, 'David Harbour', 'Alexei Shostakov', 'https://image.tmdb.org/t/p/w185/qMFtMWlYVtFVyBoBhX5IoA5sN5a.jpg', 4),
  (53, 'Wyatt Russell', 'John Walker', 'https://image.tmdb.org/t/p/w185/zIldBzXdBWskPZB7x35G2hYEVDo.jpg', 5),
  (53, 'Hannah John-Kamen', 'Ava Starr', 'https://image.tmdb.org/t/p/w185/2fqNQQW3B7upH4rBubhxXkIIoGk.jpg', 6),
  (53, 'Olga Kurylenko', 'Antonia Dreykov', 'https://image.tmdb.org/t/p/w185/ei6eYUhQFw2AaV6U5fyPptBaPF0.jpg', 7),
  (53, 'Geraldine Viswanathan', 'Mel', 'https://image.tmdb.org/t/p/w185/mZ1dKqL2ymRipGEudzr8TQliB52.jpg', 8),
  (53, 'Wendell Pierce', 'Congressman Gary', 'https://image.tmdb.org/t/p/w185/r6yKahL6Z8l9aUX5qvWxTmWl8Nm.jpg', 9);

-- 54. Spider-Man: No Way Home
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (54, 'Spider-Man: No Way Home', 'Peter Parker is unmasked and no longer able to separate his normal life from the high-stakes of being a super-hero. When he asks for help from Doctor Strange the stakes become even more dangerous, forcing him to discover what it truly means to be Spider-Man.', 'Enter the Multiverse.', 'https://image.tmdb.org/t/p/w500/1g0dhYtq4irTY1GPXvft6k4YLjm.jpg', 'https://image.tmdb.org/t/p/w1280/iQFcwSGbZXMkeyKrxbPnwnRo5fl.jpg', '2021-12-15', 148, 7.9, 46.14, '1mTjfMFyPi8');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (54, 1), (54, 2), (54, 15);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (54, 'Tom Holland', 'Peter Parker / Spider-Man', 'https://image.tmdb.org/t/p/w185/5OK84Wn1bIEIThFKcVoaN087mLj.jpg', 0),
  (54, 'Zendaya', 'MJ', 'https://image.tmdb.org/t/p/w185/cc5gOrkI2vO1sAWynTjCJ1S9qIn.jpg', 1),
  (54, 'Benedict Cumberbatch', 'Doctor Strange', 'https://image.tmdb.org/t/p/w185/wz3MRiMmoz6b5X3oSzMRC9nLxY1.jpg', 2),
  (54, 'Jacob Batalon', 'Ned Leeds', 'https://image.tmdb.org/t/p/w185/53YhaL4xw4Sb1ssoHkeSSBaO29c.jpg', 3),
  (54, 'Jon Favreau', 'Happy Hogan', 'https://image.tmdb.org/t/p/w185/8MtRRnEHaBSw8Ztdl8saXiw1egP.jpg', 4),
  (54, 'Jamie Foxx', 'Max Dillon / Electro', 'https://image.tmdb.org/t/p/w185/zD8Nsy4Xrghp7WunwpCj5JKBPeU.jpg', 5),
  (54, 'Willem Dafoe', 'Norman Osborn / Green Goblin', 'https://image.tmdb.org/t/p/w185/ui8e4sgZAwMPi3hzEO53jyBJF9B.jpg', 6),
  (54, 'Alfred Molina', 'Dr. Otto Octavius / Doc Ock', 'https://image.tmdb.org/t/p/w185/nJo91Czesn6z0d0pkfbDoVZY3sg.jpg', 7),
  (54, 'Benedict Wong', 'Wong', 'https://image.tmdb.org/t/p/w185/yYfLyrC2CE6vBWSJfkpuVKL2POM.jpg', 8),
  (54, 'Tony Revolori', 'Flash Thompson', 'https://image.tmdb.org/t/p/w185/tSF6XmXDikrKZbFUeoDnafXxKjT.jpg', 9);

-- 55. Parasite
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (55, 'Parasite', 'All unemployed, Ki-taek''s family takes peculiar interest in the wealthy and glamorous Parks for their livelihood until they get entangled in an unexpected incident.', 'Act like you own the place.', 'https://image.tmdb.org/t/p/w500/7IiTTgloJzvGI1TAYymCfbfl3vT.jpg', 'https://image.tmdb.org/t/p/w1280/hiKmpZMGZsrkA3cdce8a7Dpos1j.jpg', '2019-05-30', 133, 8.5, 44.82, 'bM9QabAojCg');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (55, 4), (55, 16), (55, 7);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (55, 'Song Kang-ho', 'Kim Ki-taek', 'https://image.tmdb.org/t/p/w185/kBM9UTPYXUA2RNk210DXhztLFns.jpg', 0),
  (55, 'Lee Sun-kyun', 'Park Dong-ik', 'https://image.tmdb.org/t/p/w185/nHFBbSFohzOUOvMxPVwe3Es2nJw.jpg', 1),
  (55, 'Cho Yeo-jeong', 'Yeon-kyo', 'https://image.tmdb.org/t/p/w185/5MgWM8pkUiYkj9MEaEpO0Ir1FD9.jpg', 2),
  (55, 'Choi Woo-shik', 'Ki-woo', 'https://image.tmdb.org/t/p/w185/9mZ9DNopxpCLUjXd0rLd42TLamw.jpg', 3),
  (55, 'Park So-dam', 'Ki-jung', 'https://image.tmdb.org/t/p/w185/fGVOikpvivopeATDy6ZzLdKYXDu.jpg', 4),
  (55, 'Lee Jung-eun', 'Moon-gwang', 'https://image.tmdb.org/t/p/w185/4r3K47UpSmzZ5t9cyTRRqRl9rdz.jpg', 5),
  (55, 'Jang Hye-jin', 'Chung-sook', 'https://image.tmdb.org/t/p/w185/pZiQXSWwo9F4gncHfa1yw0CQjxk.jpg', 6),
  (55, 'Park Myung-hoon', 'Geun-se', 'https://image.tmdb.org/t/p/w185/5SucrxkigHss7UuJKrkfAZX5MXz.jpg', 7),
  (55, 'Jung Zi-so', 'Da-hye', 'https://image.tmdb.org/t/p/w185/jsUPFmY1HlML92ubVtSE8L8ovz6.jpg', 8),
  (55, 'Jung Hyeon-jun', 'Da-song', 'https://image.tmdb.org/t/p/w185/vZadA6ip6V2kh0VZW9RwnLcYFgW.jpg', 9);

-- 56. Give Me Some Sugah
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (56, 'Give Me Some Sugah', 'A Chicago bakery owner is stunned by a miraculous discovery that challenges her to reclaim lost time, heal old wounds, and find purpose in the unexpected.', 'Based on the inspiring true story.', 'https://image.tmdb.org/t/p/w500/vMKcxhnR9ZLpJZLADFsFA7D6TP8.jpg', 'https://image.tmdb.org/t/p/w1280/5XVXXqwh4hTQuumWzALn3R3Yf89.jpg', '2026-12-16', 99, 7.8, 44.77, 'tLdpJLVaVRQ');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (56, 7);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (56, 'Taraji P. Henson', 'Lenore Lindsey', 'https://image.tmdb.org/t/p/w185/jUU2X9mDwJaAniEmJOfvImBS9qb.jpg', 0),
  (56, 'Joey Bada$$', 'Vamarr Hunter', 'https://image.tmdb.org/t/p/w185/uwT51NJL2Dnx03p7wGKlkzdsUkp.jpg', 1),
  (56, 'Aunjanue Ellis-Taylor', 'Angie', 'https://image.tmdb.org/t/p/w185/e54DfgDyS67xdtomYODFule6Ofa.jpg', 2),
  (56, 'Russell Hornsby', 'Robert', 'https://image.tmdb.org/t/p/w185/lA2XCK2GgwVoboX3NskkKp5rxOF.jpg', 3),
  (56, 'Tasha Smith', 'Toni', 'https://image.tmdb.org/t/p/w185/viJnHL3BjQ5oqisXklQWGlh29Hx.jpg', 4),
  (56, 'DeVon Franklin', 'Eric Johnson', 'https://image.tmdb.org/t/p/w185/4thAI3Sz2vVcLvryCBFTbfQspOH.jpg', 5),
  (56, 'Alexis Louder', 'Monique', 'https://image.tmdb.org/t/p/w185/fCLuN1yyzMYPIuw7WndyYQ02cfv.jpg', 6),
  (56, 'Semaj Prather', 'Mayson', NULL, 7),
  (56, 'Arischa Conner', 'Vera', 'https://image.tmdb.org/t/p/w185/63Vqb2q4Gwv0jZMPSkGspGmn1NB.jpg', 8),
  (56, 'Angela Davis', 'Yvette', 'https://image.tmdb.org/t/p/w185/wgVbQQMJywbIhVIOZ3fGYb3tg9w.jpg', 9);

-- 57. Avengers: Age of Ultron
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (57, 'Avengers: Age of Ultron', 'When Tony Stark tries to jumpstart a dormant peacekeeping program, things go awry and Earth’s Mightiest Heroes are put to the ultimate test as the fate of the planet hangs in the balance. As the villainous Ultron emerges, it is up to The Avengers to stop him from enacting his terrible plans, and soon uneasy alliances and unexpected action pave the way for an epic and unique global adventure.', 'A new age has come.', 'https://image.tmdb.org/t/p/w500/4ssDuvEDkSArWEdyBl2X5EHvYKU.jpg', 'https://image.tmdb.org/t/p/w1280/kIBK5SKwgqIIuRKhhWrJn3XkbPq.jpg', '2015-04-22', 141, 7.3, 44.39, 'JAUoeqvedMo');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (57, 1), (57, 2), (57, 15);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (57, 'Robert Downey Jr.', 'Tony Stark / Iron Man', 'https://image.tmdb.org/t/p/w185/5qHNjhtjMD4YWH3UP0rm4tKwxCL.jpg', 0),
  (57, 'Chris Hemsworth', 'Thor', 'https://image.tmdb.org/t/p/w185/piQGdoIQOF3C1EI5cbYZLAW1gfj.jpg', 1),
  (57, 'Mark Ruffalo', 'Bruce Banner / Hulk', 'https://image.tmdb.org/t/p/w185/iYzEb3Aaz294F9QwXjqwNfXjLiG.jpg', 2),
  (57, 'Chris Evans', 'Steve Rogers / Captain America', 'https://image.tmdb.org/t/p/w185/3bOGNsHlrswhyW79uvIHH1V43JI.jpg', 3),
  (57, 'Scarlett Johansson', 'Natasha Romanoff / Black Widow', 'https://image.tmdb.org/t/p/w185/mjReG6rR7NPMEIWb1T4YWtV11ty.jpg', 4),
  (57, 'Jeremy Renner', 'Clint Barton / Hawkeye', 'https://image.tmdb.org/t/p/w185/yB84D1neTYXfWBaV0QOE9RF2VCu.jpg', 5),
  (57, 'James Spader', 'Ultron (voice)', 'https://image.tmdb.org/t/p/w185/3gurW3OgDOD4hcqDfgcqUnoNg34.jpg', 6),
  (57, 'Samuel L. Jackson', 'Nick Fury', 'https://image.tmdb.org/t/p/w185/qdfRtvPCj51C9Uy5VEgjgj69JyV.jpg', 7),
  (57, 'Don Cheadle', 'James Rhodes / War Machine', 'https://image.tmdb.org/t/p/w185/umhTmcVF26qZKEpSfG1ZNpcbs9D.jpg', 8),
  (57, 'Aaron Taylor-Johnson', 'Pietro Maximoff / Quicksilver', 'https://image.tmdb.org/t/p/w185/pFtHhih2XEaFaD3qOFyQW6q83br.jpg', 9);

-- 58. Deadpool & Wolverine
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (58, 'Deadpool & Wolverine', 'A listless Wade Wilson toils away in civilian life with his days as the morally flexible mercenary, Deadpool, behind him. But when his homeworld faces an existential threat, Wade must reluctantly suit-up again with an even more reluctant Wolverine.', 'Come together.', 'https://image.tmdb.org/t/p/w500/8cdWjvZQUExUUTzyp4t6EDMubfO.jpg', 'https://image.tmdb.org/t/p/w1280/by8z9Fe8y7p4jo2YlW2SZDnptyT.jpg', '2024-07-24', 128, 7.6, 44.09, 'Idh8n5XuYIA');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (58, 1), (58, 4), (58, 15);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (58, 'Ryan Reynolds', 'Wade Wilson / Deadpool / Nicepool', 'https://image.tmdb.org/t/p/w185/trzgptffGvAlAT6MEu01fz47cLW.jpg', 0),
  (58, 'Hugh Jackman', 'Logan / Wolverine', 'https://image.tmdb.org/t/p/w185/4Xujtewxqt6aU0Y81tsS9gkjizk.jpg', 1),
  (58, 'Emma Corrin', 'Cassandra Nova', 'https://image.tmdb.org/t/p/w185/koUh8fZvl8g4Q3zm7OiHSpvzq6f.jpg', 2),
  (58, 'Matthew Macfadyen', 'Mr. Paradox', 'https://image.tmdb.org/t/p/w185/sFaIfkykJdftwrc3BdEfpdg2mYW.jpg', 3),
  (58, 'Dafne Keen', 'Laura / X-23', 'https://image.tmdb.org/t/p/w185/34BhddK5z2YHjfppOleezVrQ7Jt.jpg', 4),
  (58, 'Jon Favreau', 'Happy Hogan', 'https://image.tmdb.org/t/p/w185/8MtRRnEHaBSw8Ztdl8saXiw1egP.jpg', 5),
  (58, 'Morena Baccarin', 'Vanessa', 'https://image.tmdb.org/t/p/w185/4gyHyg6FJ1oFczOm5pmMkdEEo2J.jpg', 6),
  (58, 'Rob Delaney', 'Peter', 'https://image.tmdb.org/t/p/w185/xirfT1znRkkughLiPemKu3NhkKQ.jpg', 7),
  (58, 'Leslie Uggams', 'Blind Al', 'https://image.tmdb.org/t/p/w185/8zQO5GNWQwJG4we5AYfjopblRFe.jpg', 8),
  (58, 'Jennifer Garner', 'Elektra', 'https://image.tmdb.org/t/p/w185/eiX083VOa0RCGSgwENZgVi5MgDi.jpg', 9);

-- 59. How to Rob a Bank
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (59, 'How to Rob a Bank', 'A crew of social media-savvy bank robbers broadcasts their daring heists, unaware that their growing viral fame has put them in the crosshairs of a veteran FBI agent and a brilliant software engineer. Despite the unlikely duo closing in, the crime ring pushes past their limits, putting everything on the line for their most ambitious heist yet.', 'Who''s robbing who?', 'https://image.tmdb.org/t/p/w500/8sMzu56Nok5WlEXCRdflEgshYQO.jpg', 'https://image.tmdb.org/t/p/w1280/u8pxIGImNTfTFscsBuAxru7HMSF.jpg', '2026-11-10', 126, 6.7, 44.08, 'MVvWKh336m4');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (59, 1), (59, 5), (59, 16);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (59, 'Nicholas Hoult', 'Ryan', 'https://image.tmdb.org/t/p/w185/pXm8GWTm9eIA8pUGOjvmYjlxamu.jpg', 0),
  (59, 'Zoë Kravitz', 'Reagan Gardner', 'https://image.tmdb.org/t/p/w185/n0mhAgmY6eJQmA7kaugsTZEJgHo.jpg', 1),
  (59, 'Pete Davidson', 'Vince', 'https://image.tmdb.org/t/p/w185/f3kubnZu3KgMniExcq9nJy8RwjW.jpg', 2),
  (59, 'John C. Reilly', 'Agent West', 'https://image.tmdb.org/t/p/w185/iDQ8w4qcxU3le5ZWoCKpHs1QNok.jpg', 3),
  (59, 'Anna Sawai', 'Emi', 'https://image.tmdb.org/t/p/w185/6uFaCOupDTPRnTiedveTUvjOikC.jpg', 4),
  (59, 'Rhenzy Feliz', 'Hugo', 'https://image.tmdb.org/t/p/w185/b2Ba7MLybozIRdvZquimRGOHE0V.jpg', 5),
  (59, 'Christian Slater', 'Walton', 'https://image.tmdb.org/t/p/w185/6ww3uweEEXMlvtNjTlgBHxLErPF.jpg', 6),
  (59, 'Tati Gabrielle', 'Skyler', 'https://image.tmdb.org/t/p/w185/txZTL1HkPVxliTilbjlwR51VIt6.jpg', 7),
  (59, 'Paul Sparks', 'Agent Roberts', 'https://image.tmdb.org/t/p/w185/cQnCJI94lje55gZ7kEQ7YZUQPDb.jpg', 8),
  (59, 'Young Mazino', 'Marquis Collins', 'https://image.tmdb.org/t/p/w185/cRuVRx1DMe2hBkz5pssVqdpCtaQ.jpg', 9);

-- 60. Fight Club
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (60, 'Fight Club', 'A ticking-time-bomb insomniac and a slippery soap salesman channel primal male aggression into a shocking new form of therapy. Their concept catches on, with underground "fight clubs" forming in every town, until an eccentric gets in the way and ignites an out-of-control spiral toward oblivion.', 'Mischief. Mayhem. Soap.', 'https://image.tmdb.org/t/p/w500/jSziioSwPVrOy9Yow3XhWIBDjq1.jpg', 'https://image.tmdb.org/t/p/w1280/c6OLXfKAk5BKeR6broC8pYiCquX.jpg', '1999-10-15', 139, 8.4, 43.63, 'dfeUzm6KF4g');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (60, 7), (60, 16);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (60, 'Edward Norton', 'Narrator', 'https://image.tmdb.org/t/p/w185/8nytsqL59SFJTVYVrN72k6qkGgJ.jpg', 0),
  (60, 'Brad Pitt', 'Tyler Durden', 'https://image.tmdb.org/t/p/w185/ajNaPmXVVMJFg9GWmu6MJzTaXdV.jpg', 1),
  (60, 'Helena Bonham Carter', 'Marla Singer', 'https://image.tmdb.org/t/p/w185/hJMbNSPJ2PCahsP3rNEU39C8GWU.jpg', 2),
  (60, 'Meat Loaf', 'Robert Paulson', 'https://image.tmdb.org/t/p/w185/1zkohpaG3my4qQAZGVgzgPuXwZ6.jpg', 3),
  (60, 'Jared Leto', 'Angel Face', 'https://image.tmdb.org/t/p/w185/ca3x0OfIKbJppZh8S1Alx3GfUZO.jpg', 4),
  (60, 'Zach Grenier', 'Richard Chesler (Regional Manager)', 'https://image.tmdb.org/t/p/w185/fSyQKZO39sUsqY283GXiScOg3Hi.jpg', 5),
  (60, 'Holt McCallany', 'The Mechanic', 'https://image.tmdb.org/t/p/w185/b1FEXFQ8ZnvXhVrMqCv5mTJ8aW3.jpg', 6),
  (60, 'Eion Bailey', 'Ricky', 'https://image.tmdb.org/t/p/w185/3DW13W47cKk4LQZwS4EvRaNBoVu.jpg', 7),
  (60, 'Richmond Arquette', 'Intern at Hospital', 'https://image.tmdb.org/t/p/w185/7byGiVac0GjBSVD1h6ylZlVXZK6.jpg', 8),
  (60, 'David Andrews', 'Thomas at Remaining Men Together', 'https://image.tmdb.org/t/p/w185/s5jEvhtGrYptw3Mmv7bejvcAKLv.jpg', 9);

-- 61. Prasert
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (61, 'Prasert', 'A car rental company owner accidentally witnesses a murder, making him and his family targets of a ruthless gang.', 'Cross the line survive the chase.', 'https://image.tmdb.org/t/p/w500/2iWR5FvZtEElfHsAbCe0RO4NViW.jpg', 'https://image.tmdb.org/t/p/w1280/3xuYPJ9y8lYc7W0J5x5Np1rCrmM.jpg', '2026-11-26', 150, 2, 43.31, 'KFuJJrASAGc');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (61, 1), (61, 7), (61, 5), (61, 4);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (61, 'Kanchai Kamnerdploy', 'Prasert', 'https://image.tmdb.org/t/p/w185/fw6z4kDzpz6KdwfE16HbmtmAH71.jpg', 0),
  (61, 'Sukollawat Kanarot', 'Dong', 'https://image.tmdb.org/t/p/w185/v0tNea70dRSyOqC6OtIL8MuWEIq.jpg', 1),
  (61, 'Popetorn Soonthornyanakij', 'Banjop', 'https://image.tmdb.org/t/p/w185/zc1GcZeQSIjqkLHi6ejgD12HR3.jpg', 2),
  (61, 'Chayanan Manomaisantiphap', 'Nid', 'https://image.tmdb.org/t/p/w185/3YlKYu3D8irImGFhNC1nXthVnfX.jpg', 3),
  (61, 'Apichai Tragoolpadetgrai', 'Tee', 'https://image.tmdb.org/t/p/w185/9t2TR7MNStjEaEvi7n9LFBG8TjE.jpg', 4),
  (61, 'Aritach Poltan', 'Sak', NULL, 5),
  (61, 'Nantawut Boonrubsub', 'Lek', 'https://image.tmdb.org/t/p/w185/5BwZ1y4AfpfqNxEfU2EXzkhuESL.jpg', 6),
  (61, 'Nakharin Jaroonvittaya', 'Tawee', NULL, 7),
  (61, 'Thananont Ranron', 'Pluem', NULL, 8),
  (61, 'Surasee Ithikul', 'Leng', NULL, 9);

-- 62. Shang-Chi and the Legend of the Ten Rings
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (62, 'Shang-Chi and the Legend of the Ten Rings', 'Shang-Chi must confront the past he thought he left behind when he is drawn into the web of the mysterious Ten Rings organization.', 'You can''t outrun your destiny.', 'https://image.tmdb.org/t/p/w500/9f2Q0U3IOsLgrI2HkvldwSABZy5.jpg', 'https://image.tmdb.org/t/p/w1280/zxWAv1A34kdYslBi4ekMDtgIGUt.jpg', '2021-09-01', 132, 7.5, 42.27, '8YjFbMbfXaQ');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (62, 1), (62, 2), (62, 9);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (62, 'Simu Liu', 'Shaun / Shang-Chi', 'https://image.tmdb.org/t/p/w185/cCx2OghLj9KN73oyRZe92i2p3Ih.jpg', 0),
  (62, 'Tony Leung Chiu-wai', 'Xu Wenwu', 'https://image.tmdb.org/t/p/w185/idGzkwbm0BiLdrrKfcXecFNXbDu.jpg', 1),
  (62, 'Awkwafina', 'Katy', 'https://image.tmdb.org/t/p/w185/l5AKkg3H1QhMuXmTTmq1EyjyiRb.jpg', 2),
  (62, 'Ben Kingsley', 'Trevor Slattery', 'https://image.tmdb.org/t/p/w185/vQtBqpF2HDdzbfXHDzR4u37i1Ac.jpg', 3),
  (62, 'Zhang Meng''er', 'Xialing', 'https://image.tmdb.org/t/p/w185/lOJ0EIjNybCDT6J3ZLMDnqpoDXD.jpg', 4),
  (62, 'Fala Chen', 'Li', 'https://image.tmdb.org/t/p/w185/nsucfzPlPHeYVXhIS2b8ZtKr4wJ.jpg', 5),
  (62, 'Michelle Yeoh', 'Ying Nan', 'https://image.tmdb.org/t/p/w185/klATAW2KEfV2Glm5uhWAhJWt2ip.jpg', 6),
  (62, 'Yuen Wah', 'Master Guang Bo', 'https://image.tmdb.org/t/p/w185/yMkMgs0tWlJXdTjYkiMcjvhYnRw.jpg', 7),
  (62, 'Florian Munteanu', 'Razor Fist', 'https://image.tmdb.org/t/p/w185/lE26A169mjuwW5x0zx2wW9Q9o2w.jpg', 8),
  (62, 'Andy Le', 'Death Dealer', 'https://image.tmdb.org/t/p/w185/46hI8q3ufjUsYZ3rSTYP8AnOvRc.jpg', 9);

-- 63. Sex and the Single Girl
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (63, 'Sex and the Single Girl', 'A womanizing reporter for a sleazy tabloid magazine impersonates his hen-pecked neighbor in order to get an expose on renowned psychologist Helen Gurley Brown.', 'She wrote the book on love!', 'https://image.tmdb.org/t/p/w500/eGGj9foBY4jonHskGq7ysgf2ESR.jpg', 'https://image.tmdb.org/t/p/w1280/rPHvIqO4KuVPxlfwbsnROFbCzQB.jpg', '1964-12-25', 110, 6.5, 40.64, 'qdNdZoRu8wA');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (63, 4), (63, 14);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (63, 'Tony Curtis', 'Bob Weston', 'https://image.tmdb.org/t/p/w185/6Pj1XkYdI5Wc40Jl0UxJk8PPwlY.jpg', 0),
  (63, 'Natalie Wood', 'Helen Gurley Brown', 'https://image.tmdb.org/t/p/w185/6me9oS7GV1VjejWV61XD6y7fVA1.jpg', 1),
  (63, 'Henry Fonda', 'Frank Broderick', 'https://image.tmdb.org/t/p/w185/6wXWsqSXF3wCsGcwVqiszy6RX9X.jpg', 2),
  (63, 'Lauren Bacall', 'Sylvia Broderick', 'https://image.tmdb.org/t/p/w185/iCOzbSzCSUC6D9EcyXtVb2FRNu0.jpg', 3),
  (63, 'Mel Ferrer', 'Rudy DeMeyer', 'https://image.tmdb.org/t/p/w185/hZ26k2hpOlqmWs4c9lkqGFfGW27.jpg', 4),
  (63, 'Fran Jeffries', 'Gretchen', 'https://image.tmdb.org/t/p/w185/cE2sb5e61mLCEjWpl5r559s3kLm.jpg', 5),
  (63, 'Leslie Parrish', 'Susan', 'https://image.tmdb.org/t/p/w185/nvmsCxlXv6D7tfinM2FCD8iaqo4.jpg', 6),
  (63, 'Edward Everett Horton', 'The Chief', 'https://image.tmdb.org/t/p/w185/wtoC3cXLStuYmiEUVQavdvbh5Js.jpg', 7),
  (63, 'Larry Storch', 'Motorcycle Cop', 'https://image.tmdb.org/t/p/w185/jg4W842FpPMgYe6bO5TtiB59Ebp.jpg', 8),
  (63, 'Stubby Kaye', 'Helen''s Cabbie', 'https://image.tmdb.org/t/p/w185/wGFkSBPHkGWz2uLrTLfC9vAbd2Z.jpg', 9);

-- 64. Hexed
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (64, 'Hexed', 'An impulsive and unconventional teenage girl named Billie discovers secret magical abilities which, once unleashed, hurtle her into a spectacle-filled journey out of suburbia and into a vast witch realm called Hexe. Forced to team up with her cautious mother, Alice, they uncover family mysteries that could change the world of witches forever.', 'Something is happening to Billie...', 'https://image.tmdb.org/t/p/w500/yykeYKbDBM9eUMJUucaaDo2mi1p.jpg', 'https://image.tmdb.org/t/p/w1280/wdjW11Tp4w9EfDBxbjyBJvDVHDA.jpg', '2026-11-25', 103, 6.5, 40.35, '9ke5KSOUl-U');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (64, 3), (64, 2), (64, 9), (64, 8), (64, 4);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (64, 'Hailee Steinfeld', 'Billie Doe (voice)', 'https://image.tmdb.org/t/p/w185/qDInsG0cxWNxS1X4t59TBZ5S6x5.jpg', 0),
  (64, 'Rashida Jones', 'Alice Doe (voice)', 'https://image.tmdb.org/t/p/w185/cgWGm9eYCretBWeljPVtpRV7n6V.jpg', 1),
  (64, 'Jodie Foster', 'Queen Celeste (voice)', 'https://image.tmdb.org/t/p/w185/5emVgsLFlU6SmeBIFsF2Y7aqwtG.jpg', 2),
  (64, 'Walton Goggins', 'Beef Roger Crummchuk (voice)', 'https://image.tmdb.org/t/p/w185/5lcVMJbWrNDFiWa1WxK4oR8zwev.jpg', 3),
  (64, 'Henry Winkler', 'Nigel (voice)', 'https://image.tmdb.org/t/p/w185/c35LVOjB1gbY5iYzhN9PGIXUHWt.jpg', 4),
  (64, 'Dan Stevens', 'Hieronymous / Crystal Ball Greeter (voice)', 'https://image.tmdb.org/t/p/w185/fFsgginZKH527o38ZfdDxuzx7Ew.jpg', 5),
  (64, 'Brett Gelman', 'Principal Huggins (voice)', 'https://image.tmdb.org/t/p/w185/ub2IuMWFNQGYghHTPq0lpmn2Ue0.jpg', 6),
  (64, 'Tracey Ullman', 'Quill (voice)', 'https://image.tmdb.org/t/p/w185/cmug3uUXKBo9fhCcJk3pkgt1nvM.jpg', 7),
  (64, 'Stephen Fry', 'Quire (voice)', 'https://image.tmdb.org/t/p/w185/dH7GuUZ8QPM9RN99ak9KKOkSkdS.jpg', 8),
  (64, 'Samson Kayo', 'Constable Beans (voice)', 'https://image.tmdb.org/t/p/w185/jyGT8cgl6MEANOpRKoHgXaC1yp6.jpg', 9);

-- 65. How the Grinch Stole Christmas
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (65, 'How the Grinch Stole Christmas', 'The Grinch decides to rob Whoville of Christmas - but a dash of kindness from little Cindy Lou Who and her family may be enough to melt his heart...', 'You better watch out!', 'https://image.tmdb.org/t/p/w500/1WZbbPApEivA421gCOluuzMMKCk.jpg', 'https://image.tmdb.org/t/p/w1280/sy0vo1cmpKqwPRiMUiJ45jyLsX7.jpg', '2000-11-17', 105, 6.8, 40.12, 'UnyPPS1Z-Vs');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (65, 8), (65, 4), (65, 9);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (65, 'Jim Carrey', 'Grinch', 'https://image.tmdb.org/t/p/w185/y3U9QfPN6sJaGl6l68xjwWj28ig.jpg', 0),
  (65, 'Taylor Momsen', 'Cindy Lou Who', 'https://image.tmdb.org/t/p/w185/u0RWIWMVaUNFYnDflWIJGJ3fzWt.jpg', 1),
  (65, 'Jeffrey Tambor', 'Mayor Augustus Maywho', 'https://image.tmdb.org/t/p/w185/e4IkxsEo5O4oUWrIpXlEhWa6lqB.jpg', 2),
  (65, 'Christine Baranski', 'Martha May Whovier', 'https://image.tmdb.org/t/p/w185/q6Zi3BYlmoim1JXXMGgRVS5C87x.jpg', 3),
  (65, 'Bill Irwin', 'Lou Lou Who', 'https://image.tmdb.org/t/p/w185/bAV5qsljgiHQkn3QluB5clVYC13.jpg', 4),
  (65, 'Molly Shannon', 'Betty Lou Who', 'https://image.tmdb.org/t/p/w185/5ZTbNpJtDRU4ZCH24nJvFRxaqAD.jpg', 5),
  (65, 'Clint Howard', 'Whobris', 'https://image.tmdb.org/t/p/w185/qC7AgKmcBFk76ojTYELeirw1viQ.jpg', 6),
  (65, 'Josh Ryan Evans', '8-Year-Old Grinch', 'https://image.tmdb.org/t/p/w185/7SkVfNV2kKKWOzd9kTOENMvb1uj.jpg', 7),
  (65, 'Mindy Sterling', 'Clarnella', 'https://image.tmdb.org/t/p/w185/hX99KTTCFxB4a2rB1SpDbr8imrK.jpg', 8),
  (65, 'Bryce Dallas Howard', 'Surprised Who', 'https://image.tmdb.org/t/p/w185/6yhDkPXythZavS6Wk57XQ2sg5AW.jpg', 9);

-- 66. The Lord of the Rings: The Return of the King
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (66, 'The Lord of the Rings: The Return of the King', 'As armies mass for a final battle that will decide the fate of the world--and powerful, ancient forces of Light and Dark compete to determine the outcome--one member of the Fellowship of the Ring is revealed as the noble heir to the throne of the Kings of Men. Yet, the sole hope for triumph over evil lies with a brave hobbit, Frodo, who, accompanied by his loyal friend Sam and the hideous, wretched Gollum, ventures deep into the very dark heart of Mordor on his seemingly impossible quest to destroy the Ring of Power.​', 'There can be no triumph without loss. No victory without suffering. No freedom without sacrifice.', 'https://image.tmdb.org/t/p/w500/rCzpDGLbOoPwLjy3OAm5NUPOTrC.jpg', 'https://image.tmdb.org/t/p/w1280/ctiw6FZK4N36LmkjSklWEbuvlq9.jpg', '2003-12-17', 201, 8.5, 39.37, 'zckJCxYxn1g');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (66, 2), (66, 9), (66, 1);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (66, 'Elijah Wood', 'Frodo', 'https://image.tmdb.org/t/p/w185/7UKRbJBNG7mxBl2QQc5XsAh6F8B.jpg', 0),
  (66, 'Ian McKellen', 'Gandalf', 'https://image.tmdb.org/t/p/w185/5cnnnpnJG6TiYUSS7qgJheUZgnv.jpg', 1),
  (66, 'Viggo Mortensen', 'Aragorn', 'https://image.tmdb.org/t/p/w185/vH5gVSpHAMhDaFWfh0Q7BG61O1y.jpg', 2),
  (66, 'Sean Astin', 'Sam', 'https://image.tmdb.org/t/p/w185/As3ctGUtBYmG4zj4Ifyrcqd71HP.jpg', 3),
  (66, 'Andy Serkis', 'Gollum / Smeagol', 'https://image.tmdb.org/t/p/w185/eNGqhebQ4cDssjVeNFrKtUvweV5.jpg', 4),
  (66, 'Dominic Monaghan', 'Merry', 'https://image.tmdb.org/t/p/w185/h3VEhi6cMaEdmmvoH3keWTv4vEb.jpg', 5),
  (66, 'Billy Boyd', 'Pippin', 'https://image.tmdb.org/t/p/w185/jluumxuDr7rm2f97NFf9LydBdaZ.jpg', 6),
  (66, 'John Noble', 'Denethor', 'https://image.tmdb.org/t/p/w185/t9dB8uU27sQDaEEFMiQvp5sbrXU.jpg', 7),
  (66, 'David Wenham', 'Faramir', 'https://image.tmdb.org/t/p/w185/F7CWSqUE75HtrcdqIQ7UMZ9aTX.jpg', 8),
  (66, 'Miranda Otto', 'Éowyn', 'https://image.tmdb.org/t/p/w185/szME1IBVTLgiKrO5D5wvOGnvUDW.jpg', 9);

-- 67. Blade Runner 2049
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (67, 'Blade Runner 2049', 'Thirty years after the events of the first film, a new blade runner, LAPD Officer K, unearths a long-buried secret that has the potential to plunge what''s left of society into chaos. K''s discovery leads him on a quest to find Rick Deckard, a former LAPD blade runner who has been missing for 30 years.', 'The key to the future is finally unearthed.', 'https://image.tmdb.org/t/p/w500/gajva2L0rPYkEWjzgFlBXCAVBE5.jpg', 'https://image.tmdb.org/t/p/w1280/gNdLJU9TxrpGx4dkZidjys3fyy0.jpg', '2017-10-04', 164, 7.6, 39.26, 'geFtxCSz8xI');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (67, 15), (67, 7);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (67, 'Ryan Gosling', '''K''', 'https://image.tmdb.org/t/p/w185/9VNFtyuhEe1yx2uG5ZIjF4EFbLS.jpg', 0),
  (67, 'Harrison Ford', 'Rick Deckard', 'https://image.tmdb.org/t/p/w185/pjBMJVPpcZK23Vt1nzr1zEBTWrP.jpg', 1),
  (67, 'Ana de Armas', 'Joi', 'https://image.tmdb.org/t/p/w185/ngHnBOofQzCO3AvMyuW3UMRWg1B.jpg', 2),
  (67, 'Dave Bautista', 'Sapper Morton', 'https://image.tmdb.org/t/p/w185/snk6JiXOOoRjPtHU5VMoy6qbd32.jpg', 3),
  (67, 'Robin Wright', 'Lieutenant Joshi', 'https://image.tmdb.org/t/p/w185/d3rIv0y2p0jMsQ7ViR7O1606NZa.jpg', 4),
  (67, 'Sylvia Hoeks', 'Luv', 'https://image.tmdb.org/t/p/w185/wKC9LgqgJRCXuzs1kUKaK7Uicv.jpg', 5),
  (67, 'Mackenzie Davis', 'Mariette', 'https://image.tmdb.org/t/p/w185/ekQbEIKh26jbz17P0wwLbo6uNs9.jpg', 6),
  (67, 'Jared Leto', 'Niander Wallace', 'https://image.tmdb.org/t/p/w185/ca3x0OfIKbJppZh8S1Alx3GfUZO.jpg', 7),
  (67, 'Carla Juri', 'Dr. Ana Stelline', 'https://image.tmdb.org/t/p/w185/7Tu9PCmTyLD1wWP8PGCzZpuImre.jpg', 8),
  (67, 'Hiam Abbass', 'Freysa', 'https://image.tmdb.org/t/p/w185/2cz9mO3qhUQeGdVHzWkS2Pwx94l.jpg', 9);

-- 68. Omega
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (68, 'Omega', 'After surviving a catastrophic tsunami, Raven is exiled to a remote prison island inhabited by colossal creatures known as Omegas. But when a new terror emerges, she must stop history from repeating itself - even if it costs her freedom.', NULL, 'https://image.tmdb.org/t/p/w500/cr6tn46uLEk5WgNBUcn6S87TJUF.jpg', 'https://image.tmdb.org/t/p/w1280/cVXhhqmeZ9xIQTJ2PGsz8XB0BwT.jpg', '2026-10-29', 85, 6, 38.74, 'ulQODeZSZoI');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (68, 2), (68, 1);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (68, 'Franzi Schissler', 'Raven', 'https://image.tmdb.org/t/p/w185/7H7XkPh0Epj5bdKE4AU1t2OKH3c.jpg', 0),
  (68, 'Shereen Walker', 'Luna', 'https://image.tmdb.org/t/p/w185/d1Mp8qAkNW9jZEdqMm8VVURH4xt.jpg', 1),
  (68, 'Justin Price', 'Kayden', 'https://image.tmdb.org/t/p/w185/s91eT9WHNKqETZ7CbYQTJi3kLlu.jpg', 2),
  (68, 'Carolina Hilderbrand', 'Chloe', NULL, 3),
  (68, 'Jan Bjornsdottir', 'Gary', NULL, 4),
  (68, 'Iris Brueck', 'General Hilde', NULL, 5);

-- 69. Spider-Man: Across the Spider-Verse
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (69, 'Spider-Man: Across the Spider-Verse', 'After reuniting with Gwen Stacy, Brooklyn’s full-time, friendly neighborhood Spider-Man is catapulted across the Multiverse, where he encounters the Spider Society, a team of Spider-People charged with protecting the Multiverse''s very existence. But when the heroes clash on how to handle a new threat, Miles finds himself pitted against the other Spiders and must set out on his own to save those he loves most.', 'It''s how you wear the mask that matters.', 'https://image.tmdb.org/t/p/w500/8Vt6mWEReuy4Of61Lnj5Xj704m8.jpg', 'https://image.tmdb.org/t/p/w1280/kVd3a9YeLGkoeR50jGEXM6EqseS.jpg', '2023-05-31', 140, 8.3, 38.71, 'yFrxzaBLDQM');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (69, 3), (69, 1), (69, 2), (69, 15);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (69, 'Shameik Moore', 'Miles Morales (voice)', 'https://image.tmdb.org/t/p/w185/ovUKfVOwJ7CadEHaG3NDsfA5xRq.jpg', 0),
  (69, 'Hailee Steinfeld', 'Gwen Stacy (voice)', 'https://image.tmdb.org/t/p/w185/qDInsG0cxWNxS1X4t59TBZ5S6x5.jpg', 1),
  (69, 'Oscar Isaac', 'Miguel O''Hara (voice)', 'https://image.tmdb.org/t/p/w185/dW5U5yrIIPmMjRThR9KT2xH6nTz.jpg', 2),
  (69, 'Brian Tyree Henry', 'Jeff Morales (voice)', 'https://image.tmdb.org/t/p/w185/2MsJh0bpyzwvOUnXOltHp3j85Pb.jpg', 3),
  (69, 'Luna Lauren Vélez', 'Rio Morales (voice)', 'https://image.tmdb.org/t/p/w185/sMCBQuPULvbTg7NN5qKGtbqIori.jpg', 4),
  (69, 'Jake Johnson', 'Peter B. Parker (voice)', 'https://image.tmdb.org/t/p/w185/3UNfW2qZgRkW81neNVfQvaRC92K.jpg', 5),
  (69, 'Jason Schwartzman', 'Spot (voice)', 'https://image.tmdb.org/t/p/w185/gCjMdmW1DiPAClHVl4zHEIffIsE.jpg', 6),
  (69, 'Issa Rae', 'Jessica Drew (voice)', 'https://image.tmdb.org/t/p/w185/uFjimuDgBv8kckApr19t8DykxPH.jpg', 7),
  (69, 'Daniel Kaluuya', 'Hobie Brown (voice)', 'https://image.tmdb.org/t/p/w185/jj2kZqJobjom36wlhlYhc38nTwN.jpg', 8),
  (69, 'Karan Soni', 'Pavitr Prabhakar (voice)', 'https://image.tmdb.org/t/p/w185/t3eNrzRKy3wTVCUiEp002UXbjxX.jpg', 9);

-- 70. Recep Ivedik 8 - Part 2: The Mole
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (70, 'Recep Ivedik 8 - Part 2: The Mole', 'The sequel to the film "Recep Ivedik 8: On Tab." Plot TBA.', NULL, 'https://image.tmdb.org/t/p/w500/hviAvNTKn8T9EiL7UfHmWRHICHj.jpg', 'https://image.tmdb.org/t/p/w1280/8GhhH7IS0HdaQacz0RB8LJPSiXE.jpg', NULL, NULL, 0, 38.7, NULL);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (70, 'Şahan Gökbakar', 'Recep İvedik', 'https://image.tmdb.org/t/p/w185/gCNAAe0irKuZpbI1yfEbbWMJteE.jpg', 0),
  (70, 'Nurullah Çelebi', 'Nurullah', 'https://image.tmdb.org/t/p/w185/9q9wQnAuGfjTqOm80Sb68bE6c06.jpg', 1);

-- 71. Titanic
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (71, 'Titanic', '101-year-old Rose DeWitt Bukater tells the story of her life aboard the Titanic, 84 years later. A young Rose boards the ship with her mother and fiancé. Meanwhile, Jack Dawson and Fabrizio De Rossi win third-class tickets aboard the ship. Rose tells the whole story from Titanic''s departure through to its death—on its first and last voyage—on April 15, 1912.', 'Nothing on earth could come between them.', 'https://image.tmdb.org/t/p/w500/9xjZS2rlVxm8SFx8kPC3aIGCOYQ.jpg', 'https://image.tmdb.org/t/p/w1280/sCzcYW9h55WcesOqA12cgEr9Exw.jpg', '1997-12-18', 194, 7.9, 38.35, 'wO44qBPBG4c');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (71, 7), (71, 14);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (71, 'Leonardo DiCaprio', 'Jack Dawson', 'https://image.tmdb.org/t/p/w185/wo2hJpn04vbtmh0B9utCFdsQhxM.jpg', 0),
  (71, 'Kate Winslet', 'Rose DeWitt Bukater', 'https://image.tmdb.org/t/p/w185/cPRq7uH3PIFcHilP15BrMKunink.jpg', 1),
  (71, 'Billy Zane', 'Cal Hockley', 'https://image.tmdb.org/t/p/w185/wr4fuwLzQvW1G0MS7cmQ3ObFjvL.jpg', 2),
  (71, 'Kathy Bates', 'Molly Brown', 'https://image.tmdb.org/t/p/w185/3MsayDvY73uXGVbCFHyy1ABTacV.jpg', 3),
  (71, 'Frances Fisher', 'Ruth DeWitt Bukater', 'https://image.tmdb.org/t/p/w185/3iNDgd54IIj8g8hGqhhUjM6TeWd.jpg', 4),
  (71, 'Gloria Stuart', 'Old Rose', 'https://image.tmdb.org/t/p/w185/9aG7UUX3PWIGGf1KRY5TsBSoNz9.jpg', 5),
  (71, 'Bill Paxton', 'Brock Lovett', 'https://image.tmdb.org/t/p/w185/aLdNe6mt1cSi2zWlUYRregzfis5.jpg', 6),
  (71, 'Bernard Hill', 'Captain Smith', 'https://image.tmdb.org/t/p/w185/5i8bj2nsTrFU2ddSynleOjapxor.jpg', 7),
  (71, 'David Warner', 'Spicer Lovejoy', 'https://image.tmdb.org/t/p/w185/sJ5NyKkTmFGyiTrpCnZ1v0DSnQG.jpg', 8),
  (71, 'Victor Garber', 'Thomas Andrews', 'https://image.tmdb.org/t/p/w185/FdhXl8qxsKgj22Ip99SRM9jUx1.jpg', 9);

-- 72. LA BOLA NEGRA
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (72, 'LA BOLA NEGRA', 'The intertwined lives of three men in three different eras, three lives intimately linked by sexuality and desire, pain, and legacy.', 'Love leaves a legacy.', 'https://image.tmdb.org/t/p/w500/jT5SR5qc9KvVg7HUEmjMWEUYMce.jpg', 'https://image.tmdb.org/t/p/w1280/wM4LLukeBIfhjn7LcVP6VIced4p.jpg', '2026-09-25', 159, 7.8, 37.91, 'lBVxKt0gKDY');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (72, 7), (72, 17);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (72, 'Guitarricadelafuente', 'Sebastián', 'https://image.tmdb.org/t/p/w185/pawgiLDdntzzkbIua8kZVR7Styn.jpg', 0),
  (72, 'Miguel Bernardeau', 'Rafael', 'https://image.tmdb.org/t/p/w185/7Hs5wRB9RnDniCRY8EXiH491FlC.jpg', 1),
  (72, 'Carlos González', 'Alberto', 'https://image.tmdb.org/t/p/w185/78Ufexf1EsfFrrexfFkEN5aPkYb.jpg', 2),
  (72, 'Milo Quifes', 'Carlos', 'https://image.tmdb.org/t/p/w185/cdRaJG0WZklQSPmTMkUnKMkJGqj.jpg', 3),
  (72, 'Lola Dueñas', 'Teresa', 'https://image.tmdb.org/t/p/w185/i0jGxljHTZ9PzWGhwsrBtvkcJ7f.jpg', 4),
  (72, 'Penélope Cruz', 'Nené Romero', 'https://image.tmdb.org/t/p/w185/n5SFgmvJSENQt8poE4qYacUnKOi.jpg', 5),
  (72, 'Glenn Close', 'Isabelle Durand', 'https://image.tmdb.org/t/p/w185/4VHZ1GfLwN7MUgApy0LCBzdDF9L.jpg', 6),
  (72, 'Julio Torres', 'Juan Pablo', 'https://image.tmdb.org/t/p/w185/oveoXN7fZFIeL5G1fJ7Dk5SJeNc.jpg', 7),
  (72, 'Yenesi', 'Goyita', 'https://image.tmdb.org/t/p/w185/dQd6cPTCqFYnBpITjvjiS92Lywb.jpg', 8),
  (72, 'Lorenzo Zurzolo', 'Riccardo', 'https://image.tmdb.org/t/p/w185/aZCIOFckGuxHXbYSQAlgavwOxPU.jpg', 9);

-- 73. Godzilla Minus Zero
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (73, 'Godzilla Minus Zero', 'War reduced Japan to zero, and Godzilla plunged it into minus. Two years have passed since then, and the country has faced agonizing struggles to achieve recovery and finally reclaim its daily life. Just as humanity managed to cling to a hard-won peace, a new threat strikes, crushing hope in an instant. There is no third time. Everything ends here.', 'There is no third time. Everything ends here.', 'https://image.tmdb.org/t/p/w500/hSmIJluOJmTWvJs4d7kHRxjc8s8.jpg', 'https://image.tmdb.org/t/p/w1280/rV6aarXKIRU5Nk5RfJdbrOLw05a.jpg', '2026-11-03', 135, 7.6, 37.69, 'XbWoyfA44qA');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (73, 15), (73, 11), (73, 1);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (73, 'Ryunosuke Kamiki', 'Kōichi Shikishima', 'https://image.tmdb.org/t/p/w185/ut7ewXjdgUmgkhJ1EtbOo9tbc7s.jpg', 0),
  (73, 'Minami Hamabe', 'Noriko Shikishima', 'https://image.tmdb.org/t/p/w185/eQN8N2chINckvQDiNqzDXI0v9vN.jpg', 1),
  (73, 'Hidetaka Yoshioka', 'Kenji Noda', 'https://image.tmdb.org/t/p/w185/xWNS6qStVthhWoxmKDfNS729BjJ.jpg', 2),
  (73, 'Min Tanaka', 'Kanji Murakami', 'https://image.tmdb.org/t/p/w185/bXmBnejA48Da7LzLdJqTKSVPCwd.jpg', 3),
  (73, 'Masami Nagasawa', 'Makoto Aoyama', 'https://image.tmdb.org/t/p/w185/yvHhfDOral1DeyBRSzpxsoHz60t.jpg', 4),
  (73, 'Yuki Yamada', 'Shiro Mizushima', 'https://image.tmdb.org/t/p/w185/1oRe8UYddBYzyqAjlSwMTIFgg4K.jpg', 5),
  (73, 'Kuranosuke Sasaki', 'Seiji Akitsu', 'https://image.tmdb.org/t/p/w185/lPDKfLKIKDCBdqig3uhYnPjwY5h.jpg', 6),
  (73, 'Sakura Ando', 'Sumiko Ōta', 'https://image.tmdb.org/t/p/w185/k2R2ryEFEuUe2f3Dsd5yH8aRdqV.jpg', 7),
  (73, 'Jun Kunimura', 'Dr. Ogata', 'https://image.tmdb.org/t/p/w185/zC0GbuXQGPur7i8AkdPUWedmDKz.jpg', 8),
  (73, 'Miou Tanaka', 'Captain Tatsuo Hotta', 'https://image.tmdb.org/t/p/w185/4dXKZqcF1K6n6yVAGVVRlsc1RU0.jpg', 9);

-- 74. Whiplash
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (74, 'Whiplash', 'Under the direction of a ruthless instructor, a talented young drummer begins to pursue perfection at any cost, even his humanity.', 'Do your best, he said…', 'https://image.tmdb.org/t/p/w500/7fn624j5lj3xTme2SgiLCeuedmO.jpg', 'https://image.tmdb.org/t/p/w1280/fRGxZuo7jJUWQsVg9PREb98Aclp.jpg', '2014-10-10', 107, 8.4, 37.32, 'Q7kZy3T6vRM');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (74, 7), (74, 12), (74, 16);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (74, 'Miles Teller', 'Andrew', 'https://image.tmdb.org/t/p/w185/aNXCuzvek1uLhI7TzCFNQ4E1MYJ.jpg', 0),
  (74, 'J.K. Simmons', 'Fletcher', 'https://image.tmdb.org/t/p/w185/ScmKoJ9eiSUOthAt1PDNLi8Fkw.jpg', 1),
  (74, 'Paul Reiser', 'Jim', 'https://image.tmdb.org/t/p/w185/rGryzG00uSk8LsidacSBXVgo3iv.jpg', 2),
  (74, 'Melissa Benoist', 'Nicole', 'https://image.tmdb.org/t/p/w185/fUPIkDDVmyZPejPu67HyfdDar9W.jpg', 3),
  (74, 'Austin Stowell', 'Ryan', 'https://image.tmdb.org/t/p/w185/At09XQpVXnChgedNsxu4ceR5W9i.jpg', 4),
  (74, 'Nate Lang', 'Carl', 'https://image.tmdb.org/t/p/w185/6TC0gKxJIttIhXLnCttANV9gd1G.jpg', 5),
  (74, 'Chris Mulkey', 'Uncle Frank', 'https://image.tmdb.org/t/p/w185/51SbuIbzmpbDYtv5gvcqB9Ysu91.jpg', 6),
  (74, 'Damon Gupton', 'Mr. Kramer', 'https://image.tmdb.org/t/p/w185/cGLo2i8ghhq5wVkKDlAw3o4Pa36.jpg', 7),
  (74, 'Suanne Spoke', 'Aunt Emma', 'https://image.tmdb.org/t/p/w185/c3eHskplBRwuORgUWSwnsi6KZpV.jpg', 8),
  (74, 'Max Kasch', 'Dorm Neighbor', 'https://image.tmdb.org/t/p/w185/7BvCZldRpYB4UxJv5IxNSMSYgoe.jpg', 9);

-- 75. Scene
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (75, 'Scene', 'Inbaraj, a police officer, is forced to come back from retirement when a new case resembles one he closed years ago. This time, he must solve it with a chaotic and troublesome team. As they struggle to work together and deal with the twists and turns of the case, the investigation takes them on a chaotic and unpredictable ride.', NULL, 'https://image.tmdb.org/t/p/w500/kfc4w3OX8QsFm8f9MPUdmGheNl3.jpg', 'https://image.tmdb.org/t/p/w1280/uCWVDfnITA1vemQ3WlPAafg4F5n.jpg', '2026-11-05', 149, 7.8, 37.12, '1Zydh3CSMYA');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (75, 4), (75, 16);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (75, 'Suriya', 'Inbaraj', 'https://image.tmdb.org/t/p/w185/tgHFBhOfaV0Wck48y8BFhAlVvQx.jpg', 0),
  (75, 'Nazriya Nazim', 'Maya', 'https://image.tmdb.org/t/p/w185/lCOt0IeB7AeTrJqRZA66x29dScl.jpg', 1),
  (75, 'Naslen', 'Eeswaran', 'https://image.tmdb.org/t/p/w185/8cAVtELGh2ZL5DhyijYBiAQF2Zt.jpg', 2),
  (75, 'Anandaraj', 'Hridyaraj', 'https://image.tmdb.org/t/p/w185/gZxzckfurzV0oQOME8b1ATNoMHD.jpg', 3),
  (75, 'Suresh Mathiyalagan', 'Vinoth', 'https://image.tmdb.org/t/p/w185/mVyXRlH7XAKDtkKde0ehiUy0MQi.jpg', 4),
  (75, 'Lal', 'Stephen', 'https://image.tmdb.org/t/p/w185/ds3eeWA56YFeeuWP6WUs1ok58FK.jpg', 5),
  (75, 'Raj Priyan', 'Sibi', 'https://image.tmdb.org/t/p/w185/ss6VaBehRdfWYbELImrxynCXfcF.jpg', 6),
  (75, 'Thilagavathi', 'Mami', 'https://image.tmdb.org/t/p/w185/t8A0HWJMmkF8dwwAN0NhO0jqDFJ.jpg', 7),
  (75, 'Rajalakshmi', 'Selvi Hridyaraj', 'https://image.tmdb.org/t/p/w185/l6wHHyCDzidwBApyBAlGC7ZRjMY.jpg', 8),
  (75, 'Gajaraj', 'Manohar', 'https://image.tmdb.org/t/p/w185/gCne3VndSODoFuqAfmW4xxizSty.jpg', 9);

-- 76. The Holiday
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (76, 'The Holiday', 'Two women, one American and one British, swap homes at Christmastime following bad breakups. Each woman finds romance with a local man but realizes that the imminent return home may end the relationship.', 'It''s Christmas Eve and we are going to go celebrate being young and being alive.', 'https://image.tmdb.org/t/p/w500/h1ITOpvJN3Tw4Sy60w2QTfYMvdd.jpg', 'https://image.tmdb.org/t/p/w1280/9Ebn8atCcGk5OZrx4xmoTobAxoh.jpg', '2006-12-05', 136, 7.1, 37.02, 'NLVLsyE4uUA');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (76, 4), (76, 14);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (76, 'Cameron Diaz', 'Amanda', 'https://image.tmdb.org/t/p/w185/tIWUyvmJayu8gtbrzCWC0L3H8kH.jpg', 0),
  (76, 'Kate Winslet', 'Iris', 'https://image.tmdb.org/t/p/w185/cPRq7uH3PIFcHilP15BrMKunink.jpg', 1),
  (76, 'Jude Law', 'Graham', 'https://image.tmdb.org/t/p/w185/6UadpSbfC39WMChAcdnNunzwDxv.jpg', 2),
  (76, 'Jack Black', 'Miles', 'https://image.tmdb.org/t/p/w185/rtCx0fiYxJVhzXXdwZE2XRTfIKE.jpg', 3),
  (76, 'Eli Wallach', 'Arthur', 'https://image.tmdb.org/t/p/w185/tX1kYpW1K8XjEA3i9FXrgFqNAaw.jpg', 4),
  (76, 'Edward Burns', 'Ethan', 'https://image.tmdb.org/t/p/w185/pTLdPUSxDUcdmvy91LGCF3pk0AM.jpg', 5),
  (76, 'Rufus Sewell', 'Jasper', 'https://image.tmdb.org/t/p/w185/yc2EWyg45GO03YqDttaEhjvegiE.jpg', 6),
  (76, 'Miffy Englefield', 'Sophie', 'https://image.tmdb.org/t/p/w185/bE1hlUbNbaCSjioRPqg5TbLlfUS.jpg', 7),
  (76, 'Emma Pritchard', 'Olivia', NULL, 8),
  (76, 'Sarah Parish', 'Hannah', 'https://image.tmdb.org/t/p/w185/5GmD0kvvZH6TOEoIxkzj0U1ItUP.jpg', 9);

-- 77. Doctor Strange in the Multiverse of Madness
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (77, 'Doctor Strange in the Multiverse of Madness', 'Doctor Strange, with the help of mystical allies both old and new, traverses the mind-bending and dangerous alternate realities of the Multiverse to confront a mysterious new adversary.', 'Enter a new dimension of Strange.', 'https://image.tmdb.org/t/p/w500/dS7WNjAy8kD3Ad096IlpmKFxzN5.jpg', 'https://image.tmdb.org/t/p/w1280/AdyJH8kDm8xT8IKTlgpEC15ny4u.jpg', '2022-05-04', 126, 7.2, 36.89, 'Rf8LAYJSOL8');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (77, 9), (77, 1), (77, 2);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (77, 'Benedict Cumberbatch', 'Doctor Stephen Strange', 'https://image.tmdb.org/t/p/w185/wz3MRiMmoz6b5X3oSzMRC9nLxY1.jpg', 0),
  (77, 'Xochitl Gomez', 'America Chavez', 'https://image.tmdb.org/t/p/w185/zCkrJ1bOPyO0Az3M5rp428lTrgN.jpg', 1),
  (77, 'Elizabeth Olsen', 'Wanda Maximoff / The Scarlet Witch', 'https://image.tmdb.org/t/p/w185/vXz0E5lQKZS1RnlmcHSGbdR0CzG.jpg', 2),
  (77, 'Chiwetel Ejiofor', 'Baron Mordo', 'https://image.tmdb.org/t/p/w185/kq5DDnqqofoRI0t6ddtRlsJnNPT.jpg', 3),
  (77, 'Benedict Wong', 'Wong', 'https://image.tmdb.org/t/p/w185/yYfLyrC2CE6vBWSJfkpuVKL2POM.jpg', 4),
  (77, 'Rachel McAdams', 'Dr. Christine Palmer', 'https://image.tmdb.org/t/p/w185/2zyOjda95OfAAsJvuwTV0UaznPZ.jpg', 5),
  (77, 'Jett Klyne', 'Tommy Maximoff', 'https://image.tmdb.org/t/p/w185/6F7fGR6iQFzKNFfHCCYZbg82Alk.jpg', 6),
  (77, 'Julian Hilliard', 'Billy Maximoff', 'https://image.tmdb.org/t/p/w185/lp1IJliBZb9OFP5KK09HjSGOsau.jpg', 7),
  (77, 'Michael Stuhlbarg', 'Dr. Nic West', 'https://image.tmdb.org/t/p/w185/aYB3SQm3h6ZyAdlbGyiNfakjx56.jpg', 8),
  (77, 'Hayley Atwell', 'Captain Carter', 'https://image.tmdb.org/t/p/w185/nFgUcsA4j2NnMRLLtOLPahSXtPo.jpg', 9);

-- 78. The Grinch
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (78, 'The Grinch', 'The Grinch hatches a scheme to ruin Christmas when the residents of Whoville plan their annual holiday celebration. But a certain little who might change things.', 'It was the heist before Christmas.', 'https://image.tmdb.org/t/p/w500/Al7DMUp8bqUN4JwXVNxfJYyv5cH.jpg', 'https://image.tmdb.org/t/p/w1280/5lWIYxYEqWi8j3ZloxXntw3ImBo.jpg', '2018-11-08', 85, 6.9, 36.85, '_UOh0UX3alI');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (78, 3), (78, 4), (78, 8), (78, 9);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (78, 'Benedict Cumberbatch', 'The Grinch (voice)', 'https://image.tmdb.org/t/p/w185/wz3MRiMmoz6b5X3oSzMRC9nLxY1.jpg', 0),
  (78, 'Cameron Seely', 'Cindy-Lou Who (voice)', 'https://image.tmdb.org/t/p/w185/btT8UCFUlhDR1NE4bFc2kj9gYWF.jpg', 1),
  (78, 'Rashida Jones', 'Donna Who (voice)', 'https://image.tmdb.org/t/p/w185/cgWGm9eYCretBWeljPVtpRV7n6V.jpg', 2),
  (78, 'Kenan Thompson', 'Bricklebaum (voice)', 'https://image.tmdb.org/t/p/w185/vHPhDGc1om91TzoIQ4zMscpNmxF.jpg', 3),
  (78, 'Tristan O''Hare', 'Groopert (voice)', 'https://image.tmdb.org/t/p/w185/jyC9EWzQRpevwqBsgMFTrF7TbDB.jpg', 4),
  (78, 'Angela Lansbury', 'Mayor McGerkle (voice)', 'https://image.tmdb.org/t/p/w185/gGAWbfMqhJnXzC8dRLeOSXOo9vO.jpg', 5),
  (78, 'Pharrell Williams', 'Narrator (voice)', 'https://image.tmdb.org/t/p/w185/vbgFf9k1VE0WLWqQFOQ2nohJlLz.jpg', 6),
  (78, 'Ramone Hamilton', 'Axl (voice)', 'https://image.tmdb.org/t/p/w185/lmys7pUzYvdX1IsHRpr9OjH1U5A.jpg', 7),
  (78, 'Scarlett Estevez', 'Izzy (voice)', 'https://image.tmdb.org/t/p/w185/eGZsZRPJ0aUBGaght37a3pQXEjs.jpg', 8),
  (78, 'Sam Lavagnino', 'Ozzy (voice)', 'https://image.tmdb.org/t/p/w185/tfzwa6S8h8GYeNts1x5wQz66eTs.jpg', 9);

-- 79. Batman: Knightfall Part 1: Knightfall
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (79, 'Batman: Knightfall Part 1: Knightfall', 'Arkham Asylum has been destroyed, and all its inmates have been unleashed upon Gotham City. As Batman races to round up some of his greatest enemies, he is pushed to his physical and mental limits and into a final confrontation with a new threat: the man called Bane!', NULL, 'https://image.tmdb.org/t/p/w500/360qdtu2hLnqMu8SVHMywn420w1.jpg', 'https://image.tmdb.org/t/p/w1280/caBIySpwuFi2i7ynvHIlnxJLOdN.jpg', '2026-06-23', 79, 9, 36.26, '90HAqMk7qv0');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (79, 3), (79, 1), (79, 2), (79, 7);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (79, 'Anson Mount', 'Batman / Bruce Wayne (voice)', 'https://image.tmdb.org/t/p/w185/A4YBdwnzJKRcZXfodjT4UalHOK9.jpg', 0),
  (79, 'Michael Mando', 'Bane (voice)', 'https://image.tmdb.org/t/p/w185/gvM2wG66bjEpiirdeQdyG9EzUfv.jpg', 1),
  (79, 'Pablo Schreiber', 'Jean-Paul Valley / Azrael (voice)', 'https://image.tmdb.org/t/p/w185/trKW3kwhwx4UeCNZg43A1x1h4Uv.jpg', 2),
  (79, 'Jeff Bennett', 'Ventriloquist / Scarface / Vincent (voice)', 'https://image.tmdb.org/t/p/w185/6Fq3Q1e0Oz0j2J2fnFSl7fKCHd9.jpg', 3),
  (79, 'Luis Bermudez', 'Catman / Doctor / Guard (voice)', 'https://image.tmdb.org/t/p/w185/cn1yzMsCrUatAqjDEIxTb8h38X9.jpg', 4),
  (79, 'Bruce Boxleitner', 'Commissioner Jim Gordon (voice)', 'https://image.tmdb.org/t/p/w185/fff4NtuRhJbKUrIHCo96X9XAh4z.jpg', 5),
  (79, 'Jessica Camacho', 'Renee Montoya (voice)', 'https://image.tmdb.org/t/p/w185/rmms55MpLdBWRDX8LLDTctgXUuA.jpg', 6),
  (79, 'Anthony Crivello', 'Franco Bertinelli / Priest / Prisoner (voice)', 'https://image.tmdb.org/t/p/w185/AmeKWIanHlHYEDXpDfySEk95Myo.jpg', 7),
  (79, 'David Dastmalchian', 'The Riddler (voice)', 'https://image.tmdb.org/t/p/w185/eLafwcpL64CqzwjjSgKpO7Rv4ae.jpg', 8),
  (79, 'Jason Flemyng', 'Mad Hatter (voice)', 'https://image.tmdb.org/t/p/w185/nYl0180ACnLzVlGbaAfuPtdGr9K.jpg', 9);

-- 80. Toy Story 5
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (80, 'Toy Story 5', 'When Bonnie receives a Lilypad tablet as a gift and becomes obsessed, Buzz, Woody, Jessie and the rest of the gang''s jobs become exponentially harder when they have to go head to head with the all-new threat to playtime.', 'It''s on.', 'https://image.tmdb.org/t/p/w500/sfQtVlIHljToOwYjhe21KPGzZWK.jpg', 'https://image.tmdb.org/t/p/w1280/qjTqY5coNiz6sVtPng40IzltsoN.jpg', '2026-06-17', 102, 8.2, 36.19, 'QftAW9TTmuQ');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (80, 3), (80, 8), (80, 4), (80, 2);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (80, 'Joan Cusack', 'Jessie (voice)', 'https://image.tmdb.org/t/p/w185/59UIeHZFYrKyP20lXqijtfTXglO.jpg', 0),
  (80, 'Tom Hanks', 'Woody (voice)', 'https://image.tmdb.org/t/p/w185/oFvZoKI6lvU03n4YoNGAll9rkas.jpg', 1),
  (80, 'Tim Allen', 'Buzz Lightyear (voice)', 'https://image.tmdb.org/t/p/w185/k8XPNHBO459FaqkqqM4tfX5GMKk.jpg', 2),
  (80, 'Conan O''Brien', 'Smarty Pants (voice)', 'https://image.tmdb.org/t/p/w185/deRbViPut0t80miscBpP2DhBJU5.jpg', 3),
  (80, 'Scarlett Spears', 'Bonnie (voice)', 'https://image.tmdb.org/t/p/w185/h0loJ4v3wbUfUA6dxUYv7B6fET1.jpg', 4),
  (80, 'Greta Lee', 'Lilypad (voice)', 'https://image.tmdb.org/t/p/w185/6SydTis4XUcovlwIGskT59JowLX.jpg', 5),
  (80, 'Shelby Rabara', 'Snappy (voice)', 'https://image.tmdb.org/t/p/w185/ouMiEKlhCj2LFKEQtI6fGRMDemF.jpg', 6),
  (80, 'Mykal-Michelle Harris', 'Blaze (voice)', 'https://image.tmdb.org/t/p/w185/4TvVJYo8gEks8cegfNoZogXJgp2.jpg', 7),
  (80, 'Craig Robinson', 'Atlas (voice)', 'https://image.tmdb.org/t/p/w185/mTyTrOWUSOBJMOlDpnd4OYx7FlJ.jpg', 8),
  (80, 'Jay Hernandez', 'Bonnie’s Dad (voice)', 'https://image.tmdb.org/t/p/w185/86mlhxglLYYCac1CWWj4s9uR9U9.jpg', 9);

-- 81. O.M: Operation Mole
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (81, 'O.M: Operation Mole', 'Set across the temple corridors of Tirupati and Tiruvannamalai, an elite undercover operative infiltrates a sprawling transnational red sanders syndicate. As criminal politics escalate, a covert task force launches Operation Mole to dismantle the cartel from within.', NULL, 'https://image.tmdb.org/t/p/w500/gWWedXJXLrEaKCTrC4nMPPumDSb.jpg', 'https://image.tmdb.org/t/p/w1280/j5jCctDZAN1uV0NJGnikQ9O38kr.jpg', '2026-11-19', 178, 7.5, 35.66, NULL);
INSERT INTO movie_genres (movie_id, genre_id) VALUES (81, 5), (81, 1), (81, 16);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (81, 'Dhanush', 'S. Pazhanivel ''Pazhani'' / Thirukumaran ''Thiru''', 'https://image.tmdb.org/t/p/w185/xnGKntkTDURY5mJ0sOVRI3VIDsY.jpg', 0),
  (81, 'Mammootty', 'Burma ''Siya'' Karthikeyan', 'https://image.tmdb.org/t/p/w185/c5ewp9XtDIOwK5QWhwA7TD0GzqO.jpg', 1),
  (81, 'Sai Pallavi', 'ASP Nithya Reddy IPS', 'https://image.tmdb.org/t/p/w185/qAPdGKUIUEzLibdgVCey7oKvvME.jpg', 2),
  (81, 'Sreeleela', 'Roja', 'https://image.tmdb.org/t/p/w185/fHrQFHy9GPII2rGsImbpBg83N3p.jpg', 3),
  (81, 'Indrans', 'M. Shanmugam', 'https://image.tmdb.org/t/p/w185/vs5Acy2hJ4dWoM3xRGdnFKdVXzw.jpg', 4),
  (81, 'Naseeruddin Shah', 'Abdul Hameed', 'https://image.tmdb.org/t/p/w185/lFvGfKypi5NNyUjrsT8Y7ebWc7G.jpg', 5),
  (81, 'Renu Desai', 'Amala', 'https://image.tmdb.org/t/p/w185/jP99Q1Mc6QbdlAiiIy9781XRkvG.jpg', 6),
  (81, 'Sanjay Swaroop', 'Krishnaiah', 'https://image.tmdb.org/t/p/w185/zVErh5DAZyNbyGoaD5ZLHsKcdal.jpg', 7),
  (81, 'Prasanna Ramkumar', 'Ganesha', 'https://image.tmdb.org/t/p/w185/8NZH2yJB3qvnbUckiQvEgJ8KPAN.jpg', 8),
  (81, 'Saravana Kumar', 'Thandiyappan', 'https://image.tmdb.org/t/p/w185/av08nng0vpXte2aTzjBbmwHUGrf.jpg', 9);

-- 82. Mad Max: Fury Road
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (82, 'Mad Max: Fury Road', 'An apocalyptic story set in the furthest reaches of our planet, in a stark desert landscape where humanity is broken, and most everyone is crazed fighting for the necessities of life. Within this world exist two rebels on the run who just might be able to restore order.', 'The future belongs to the mad.', 'https://image.tmdb.org/t/p/w500/ulcAi4dKpAjHwYGS08vNyx9H6I9.jpg', 'https://image.tmdb.org/t/p/w1280/uT895WNwm0aIJRtGizcQhrejWUo.jpg', '2015-05-13', 121, 7.6, 35.66, 'MonFNCgK4WE');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (82, 1), (82, 2), (82, 15);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (82, 'Tom Hardy', 'Max Rockatansky', 'https://image.tmdb.org/t/p/w185/d81K0RH8UX7tZj49tZaQhZ9ewH.jpg', 0),
  (82, 'Charlize Theron', 'Imperator Furiosa', 'https://image.tmdb.org/t/p/w185/gd7ShD0yt4bsR2STeQ19KQ6hvXL.jpg', 1),
  (82, 'Nicholas Hoult', 'Nux', 'https://image.tmdb.org/t/p/w185/pXm8GWTm9eIA8pUGOjvmYjlxamu.jpg', 2),
  (82, 'Hugh Keays-Byrne', 'Immortan Joe', 'https://image.tmdb.org/t/p/w185/7XSPjKNwmyEPMnmoVSQ42ykMz6M.jpg', 3),
  (82, 'Josh Helman', 'Slit', 'https://image.tmdb.org/t/p/w185/1thwLjrgvFv7ifjyVtTKQh23OCh.jpg', 4),
  (82, 'Nathan Jones', 'Rictus Erectus', 'https://image.tmdb.org/t/p/w185/hlu4qYy9JGPxGn0wT8Ea6mTWR8R.jpg', 5),
  (82, 'Zoë Kravitz', 'Toast the Knowing', 'https://image.tmdb.org/t/p/w185/n0mhAgmY6eJQmA7kaugsTZEJgHo.jpg', 6),
  (82, 'Rosie Huntington-Whiteley', 'The Splendid Angharad', 'https://image.tmdb.org/t/p/w185/8CutB9jkotpcGfTy7qpD5rQHLwt.jpg', 7),
  (82, 'Riley Keough', 'Capable', 'https://image.tmdb.org/t/p/w185/du1FYr5dTQL6gCMX6ISnQBOxz2F.jpg', 8),
  (82, 'Abbey Lee', 'The Dag', 'https://image.tmdb.org/t/p/w185/y4ZIuFjtglTjSLxhGTkzsCPFMQZ.jpg', 9);

-- 83. The Batman
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (83, 'The Batman', 'In his second year of fighting crime, Batman uncovers corruption in Gotham City that connects to his own family while facing a serial killer known as the Riddler.', 'Unmask the truth.', 'https://image.tmdb.org/t/p/w500/74xTEgt7R36Fpooo50r9T25onhq.jpg', 'https://image.tmdb.org/t/p/w1280/rvtdN5XkWAfGX6xDuPL6yYS2seK.jpg', '2022-03-01', 177, 7.7, 35.22, 'vc7_mH2PWHs');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (83, 5), (83, 13), (83, 16);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (83, 'Robert Pattinson', 'Bruce Wayne / The Batman', 'https://image.tmdb.org/t/p/w185/aQr7LOIBe15krp0SMbtKAEVUGrT.jpg', 0),
  (83, 'Zoë Kravitz', 'Selina Kyle', 'https://image.tmdb.org/t/p/w185/n0mhAgmY6eJQmA7kaugsTZEJgHo.jpg', 1),
  (83, 'Jeffrey Wright', 'Lt. James Gordon', 'https://image.tmdb.org/t/p/w185/yGcuHGW4glqRpOPxgiCvjcren7F.jpg', 2),
  (83, 'Colin Farrell', 'Oz / The Penguin', 'https://image.tmdb.org/t/p/w185/5FdalJbrbZ5UCsED5rFrXpvbqJa.jpg', 3),
  (83, 'Paul Dano', 'The Riddler', 'https://image.tmdb.org/t/p/w185/hGWZBC5dNrQJkcJ0JuhGp07eG6n.jpg', 4),
  (83, 'John Turturro', 'Carmine Falcone', 'https://image.tmdb.org/t/p/w185/6O9W9cJW0kCqMzYeLupV9oH0ftn.jpg', 5),
  (83, 'Andy Serkis', 'Alfred', 'https://image.tmdb.org/t/p/w185/eNGqhebQ4cDssjVeNFrKtUvweV5.jpg', 6),
  (83, 'Peter Sarsgaard', 'District Attorney Gil Colson', 'https://image.tmdb.org/t/p/w185/5UANyM4co2nwYPgSEmGeNlZRm7V.jpg', 7),
  (83, 'Barry Keoghan', 'Unseen Arkham Prisoner', 'https://image.tmdb.org/t/p/w185/ngoitknM6hw8fffLywyvjzy6Iti.jpg', 8),
  (83, 'Jayme Lawson', 'Bella Reál', 'https://image.tmdb.org/t/p/w185/1PQmquJ3LRnTnUnut0UZBLZuBuO.jpg', 9);

-- 84. Pulp Fiction
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (84, 'Pulp Fiction', 'A burger-loving hit man, his philosophical partner, a drug-addled gangster''s moll and a washed-up boxer converge in this sprawling, comedic crime caper. Their adventures unfurl in three stories that ingeniously trip back and forth in time.', 'You won’t know the facts until you’ve seen the fiction.', 'https://image.tmdb.org/t/p/w500/vQWk5YBFWF4bZaofAbv0tShwBvQ.jpg', 'https://image.tmdb.org/t/p/w1280/suaEOtk1N1sgg2MTM7oZd2cfVp3.jpg', '1994-09-10', 154, 8.5, 35.05, 'tGpTpVyI_OQ');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (84, 16), (84, 5), (84, 4);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (84, 'John Travolta', 'Vincent Vega', 'https://image.tmdb.org/t/p/w185/ap8eEYfBKTLixmVVpRlq4NslDD5.jpg', 0),
  (84, 'Samuel L. Jackson', 'Jules Winnfield', 'https://image.tmdb.org/t/p/w185/qdfRtvPCj51C9Uy5VEgjgj69JyV.jpg', 1),
  (84, 'Uma Thurman', 'Mia Wallace', 'https://image.tmdb.org/t/p/w185/sBgAZWi3o4FsnaTvnTNtK6jpQcF.jpg', 2),
  (84, 'Bruce Willis', 'Butch Coolidge', 'https://image.tmdb.org/t/p/w185/w3aXr1e7gQCn8MSp1vW4sXHn99P.jpg', 3),
  (84, 'Ving Rhames', 'Marsellus Wallace', 'https://image.tmdb.org/t/p/w185/tOVDvu1EQP78AwaUw6uh1wN818E.jpg', 4),
  (84, 'Harvey Keitel', 'The Wolf', 'https://image.tmdb.org/t/p/w185/7P30hza1neYWW3r7rSQOC736K2Z.jpg', 5),
  (84, 'Eric Stoltz', 'Lance', 'https://image.tmdb.org/t/p/w185/idFuM00MeVmwGAiqvDaJcBiLAmD.jpg', 6),
  (84, 'Tim Roth', 'Pumpkin', 'https://image.tmdb.org/t/p/w185/qSizF2i9gz6c6DbAC5RoIq8sVqX.jpg', 7),
  (84, 'Amanda Plummer', 'Honey Bunny', 'https://image.tmdb.org/t/p/w185/wEwyajjePFVVn2wFdH1NH7z9Qn5.jpg', 8),
  (84, 'Maria de Medeiros', 'Fabienne', 'https://image.tmdb.org/t/p/w185/v53G55qSYaVRvbgUZ2uch4gVHT6.jpg', 9);

-- 85. Forrest Gump
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (85, 'Forrest Gump', 'A man with a low IQ has accomplished great things in his life and been present during significant historic events—in each case, far exceeding what anyone imagined he could do. But despite all he has achieved, his one true love eludes him.', 'The world will never be the same once you''ve seen it through the eyes of Forrest Gump.', 'https://image.tmdb.org/t/p/w500/Cw4hIUIAmSYfK9QfaUW5igp9La.jpg', 'https://image.tmdb.org/t/p/w1280/66Kn4XWhkuPkJxOJyPEx4U2CUfN.jpg', '1994-06-23', 142, 8.5, 33.8, 'Mj9IA9tTfio');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (85, 4), (85, 7), (85, 14);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (85, 'Tom Hanks', 'Forrest Gump', 'https://image.tmdb.org/t/p/w185/oFvZoKI6lvU03n4YoNGAll9rkas.jpg', 0),
  (85, 'Robin Wright', 'Jenny Curran', 'https://image.tmdb.org/t/p/w185/d3rIv0y2p0jMsQ7ViR7O1606NZa.jpg', 1),
  (85, 'Gary Sinise', 'Lieutenant Dan Taylor', 'https://image.tmdb.org/t/p/w185/olRjiV8ZhBixQiTvrGwXhpVXxsV.jpg', 2),
  (85, 'Mykelti Williamson', 'Bubba Blue', 'https://image.tmdb.org/t/p/w185/dR16zD9AjnHWbeN5OVmJWE0vSax.jpg', 3),
  (85, 'Sally Field', 'Mrs. Gump', 'https://image.tmdb.org/t/p/w185/iMeq1j9Xwvaf6PbTJ0FQz69fpuA.jpg', 4),
  (85, 'Sam Anderson', 'Principal Hancock', 'https://image.tmdb.org/t/p/w185/AnSyGuhjALUwUzMfQFhYMSJp4ra.jpg', 5),
  (85, 'Geoffrey Blake', 'Wesley', 'https://image.tmdb.org/t/p/w185/uKdiO6QagiT0mZ7tf9Xrl8OZUKy.jpg', 6),
  (85, 'Peter Dobson', 'Young Elvis Presley', 'https://image.tmdb.org/t/p/w185/hvBUOf3hLnjUGbZuSwZWG5m76ur.jpg', 7),
  (85, 'Haley Joel Osment', 'Forrest Junior', 'https://image.tmdb.org/t/p/w185/2rnMTQB9Q3vLtmRyyUaenVwSgfY.jpg', 8),
  (85, 'Siobhan Fallon Hogan', 'School Bus Driver', 'https://image.tmdb.org/t/p/w185/5OExagnRsUcOYLMPTSrv4x2G95R.jpg', 9);

-- 86. Die Hard
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (86, 'Die Hard', 'High above the city of L.A. a team of terrorists has seized a building, taken hostages, and declared war. One man has manages to escape... An off-duty cop hiding somewhere inside. He''s alone, tired... and the only chance anyone has got.', '40 stories of sheer adventure!', 'https://image.tmdb.org/t/p/w500/7Bjd8kfmDSOzpmhySpEhkUyK2oH.jpg', 'https://image.tmdb.org/t/p/w1280/bvk2AAH64lP2YZs02Q3jskfHT8j.jpg', '1988-07-15', 132, 7.8, 33.5, '4Wi28Vsi_ZU');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (86, 1), (86, 16);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (86, 'Bruce Willis', 'John McClane', 'https://image.tmdb.org/t/p/w185/w3aXr1e7gQCn8MSp1vW4sXHn99P.jpg', 0),
  (86, 'Alan Rickman', 'Hans Gruber', 'https://image.tmdb.org/t/p/w185/1EearzPgXkmYFKvECfWNrctIFT9.jpg', 1),
  (86, 'Alexander Godunov', 'Karl', 'https://image.tmdb.org/t/p/w185/ubA1t1Rj3dpDZkgli5D17Py0OPh.jpg', 2),
  (86, 'Bonnie Bedelia', 'Holly Gennaro McClane', 'https://image.tmdb.org/t/p/w185/cIouTc75H6VRTXkt3IH1agMScWh.jpg', 3),
  (86, 'Reginald VelJohnson', 'Al Powell', 'https://image.tmdb.org/t/p/w185/dZtIIOI0PpD3dmTVfUOWiQzOY28.jpg', 4),
  (86, 'Paul Gleason', 'Dwayne Robinson', 'https://image.tmdb.org/t/p/w185/a7PJofFcVpDxw2wAak1d56J7L4k.jpg', 5),
  (86, 'De''voreaux White', 'Argyle', 'https://image.tmdb.org/t/p/w185/g6B4hHY69xN3mpAORwVi307vfR0.jpg', 6),
  (86, 'William Atherton', 'Richard Thornburg', 'https://image.tmdb.org/t/p/w185/d4ArFBoywyW3yZ3RuD1KAC0fXiA.jpg', 7),
  (86, 'Hart Bochner', 'Harry Ellis', 'https://image.tmdb.org/t/p/w185/nfC2ByTNS3xoygwYVbUYsx2Zae6.jpg', 8),
  (86, 'James Shigeta', 'Joseph Yoshinobu Takagi', 'https://image.tmdb.org/t/p/w185/HtXVBHBPPHaNpQ8FVefB3AB9Rn.jpg', 9);

-- 87. Zero A.D.: The Birth of Christ
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (87, 'Zero A.D.: The Birth of Christ', 'A star rises over Bethlehem as Christ is born. But when Herod orders the slaughter of the innocents, Mary and Joseph must protect the child promised to save the world.', 'The beginning was nearly the end.', 'https://image.tmdb.org/t/p/w500/dUeEofJFpp04OjRr2hatZGCFrlR.jpg', 'https://image.tmdb.org/t/p/w1280/mH4RXqdkpOzdV3730HDfssPUQvb.jpg', '2026-12-03', 115, 7.8, 33.33, 'lRF1Etsd4wo');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (87, 7), (87, 16);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (87, 'Deva Cassel', 'Mary', 'https://image.tmdb.org/t/p/w185/h7ZrTLkgZKbo4bHqtTWEE0vvFmR.jpg', 0),
  (87, 'Jamie Ward', 'Joseph', 'https://image.tmdb.org/t/p/w185/pQU2FMStrAkV7Eh3NxwgUs2ApQ9.jpg', 1),
  (87, 'Jim Caviezel', 'King Herod', 'https://image.tmdb.org/t/p/w185/3dwavYsGYA6zzzipfdLIHbudIZW.jpg', 2),
  (87, 'Sam Worthington', 'Antipater', 'https://image.tmdb.org/t/p/w185/vM1WIfYQ1HUBtlVPwB9Hp9fLcn8.jpg', 3),
  (87, 'Ben Mendelsohn', 'Nahash', 'https://image.tmdb.org/t/p/w185/uRB2ufOpCNun8G1LPsZJPnfhavb.jpg', 4),
  (87, 'Gael García Bernal', 'Joachim', 'https://image.tmdb.org/t/p/w185/7uEO29wtdyY9bjt2JN43gVpE6vt.jpg', 5),
  (87, 'James Oliver Wheatley', 'Dismas', 'https://image.tmdb.org/t/p/w185/9h2uhnNzfQZEPKkFR0vDNGZnurU.jpg', 6),
  (87, 'Yahya Mahayni', 'Mordecai', 'https://image.tmdb.org/t/p/w185/kC4BC6BI3eR1Cn73tatConv28l.jpg', 7),
  (87, 'Marco Khan', 'Melchior / Astrologer', 'https://image.tmdb.org/t/p/w185/mZhRtwJinLGh7a6R0qcwK7sBeEs.jpg', 8),
  (87, 'Valentina Kamenova', 'Mother', NULL, 9);

-- 88. Hansel & Gretel's Halloween
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (88, 'Hansel & Gretel''s Halloween', 'On Halloween night, six teens enter a candy-coated labyrinth from the tale of Hansel and Gretel, where a deadly Witch turns temptation into traps-and resisting the sweetest lure is their only way out.', NULL, 'https://image.tmdb.org/t/p/w500/taNnBPN5FrJqYxsiJIqAL0KhqZ.jpg', 'https://image.tmdb.org/t/p/w1280/mX6cdV5VOddthRJGmpengU9Wsjo.jpg', '2026-08-01', 94, 6.8, 33.32, 'ix27wcPrFw4');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (88, 11), (88, 9);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (88, 'Christy Tate', 'Amelia', 'https://image.tmdb.org/t/p/w185/kAsGL6164ee4SwSENFpka7IsQ8t.jpg', 0),
  (88, 'Griffin Edge', 'Hansel', 'https://image.tmdb.org/t/p/w185/jUaLScfnxviuojD4CeRtB67gcjv.jpg', 1),
  (88, 'Alexia Berry', 'Gretel', 'https://image.tmdb.org/t/p/w185/6oPpGjiBMYoMYvlzLX5jbdnZ8Qf.jpg', 2),
  (88, 'Aubree Payne', 'Madison', 'https://image.tmdb.org/t/p/w185/eWjuwj5JpHIs1PjMSXbwPPKOu5E.jpg', 3),
  (88, 'Nehemiah Auxer', 'Jacob', NULL, 4),
  (88, 'Madison Sein', 'Taylor', NULL, 5),
  (88, 'Tate Skelton', 'Michael', NULL, 6),
  (88, 'Amanda Stump', 'Jacob''s Mom', NULL, 7),
  (88, 'Caroline Kelly', 'Allison Cooper', NULL, 8),
  (88, 'Kensington Jolie Jones', 'Chloe', NULL, 9);

-- 89. Spider-Man
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (89, 'Spider-Man', 'After being bitten by a genetically altered spider at Oscorp, nerdy but endearing high school student Peter Parker is endowed with amazing powers to become the superhero known as Spider-Man.', 'Go for the ultimate spin.', 'https://image.tmdb.org/t/p/w500/or6XJBVpcEbIkma0V9zshnbEtx4.jpg', 'https://image.tmdb.org/t/p/w1280/jHxCeXnSchAuwHnmVatTgqMYdX8.jpg', '2002-05-01', 121, 7.4, 33.07, 't06RUxPbp_c');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (89, 1), (89, 15);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (89, 'Tobey Maguire', 'Spider-Man / Peter Parker', 'https://image.tmdb.org/t/p/w185/s6PwSvq6gC7PGEjIku69tPbvR8M.jpg', 0),
  (89, 'Willem Dafoe', 'Green Goblin / Norman Osborn', 'https://image.tmdb.org/t/p/w185/ui8e4sgZAwMPi3hzEO53jyBJF9B.jpg', 1),
  (89, 'Kirsten Dunst', 'Mary Jane Watson', 'https://image.tmdb.org/t/p/w185/yhLKGjuiMMdbGnFrR8AREkCZcVF.jpg', 2),
  (89, 'James Franco', 'Harry Osborn', 'https://image.tmdb.org/t/p/w185/bjmAntHGiibLZixH8nTNVBzaFQn.jpg', 3),
  (89, 'Cliff Robertson', 'Ben Parker', 'https://image.tmdb.org/t/p/w185/8pH2RWCPtXKzT9P33MbzgnzPlF0.jpg', 4),
  (89, 'Rosemary Harris', 'May Parker', 'https://image.tmdb.org/t/p/w185/3Mu02enwaF8dFuT195f7esILXns.jpg', 5),
  (89, 'J.K. Simmons', 'J. Jonah Jameson', 'https://image.tmdb.org/t/p/w185/ScmKoJ9eiSUOthAt1PDNLi8Fkw.jpg', 6),
  (89, 'Joe Manganiello', 'Flash Thompson', 'https://image.tmdb.org/t/p/w185/mTdACmitdrwor0Nrv5sr0u123vZ.jpg', 7),
  (89, 'Gerry Becker', 'Maximilian Fargas', 'https://image.tmdb.org/t/p/w185/qU9Zh8AFTgAIx623j5bFb3Lba7L.jpg', 8),
  (89, 'Bill Nunn', 'Joseph ''Robbie'' Robertson', 'https://image.tmdb.org/t/p/w185/trxNvS6g5yvwbXzx2LK6JqutE5z.jpg', 9);

-- 90. Disclosure Day
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (90, 'Disclosure Day', 'A cybersecurity expert becomes a whistleblower after uncovering secrets about aliens, putting him on the run from a corporation. Meanwhile, a meteorologist experiencing strange phenomena joins forces with him to prove there''s life beyond our understanding.', 'We deserve to know.', 'https://image.tmdb.org/t/p/w500/AnJ8IQJI23hNpYXVNaythu061Ru.jpg', 'https://image.tmdb.org/t/p/w1280/1e0KDRYKRPHiVNj8yQKYuU2jVyQ.jpg', '2026-06-10', 146, 7.4, 32.61, 'icDuEHSxE-w');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (90, 15), (90, 16);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (90, 'Emily Blunt', 'Margaret Fairchild', 'https://image.tmdb.org/t/p/w185/5nCSG5TL1bP1geD8aaBfaLnLLCD.jpg', 0),
  (90, 'Josh O''Connor', 'Dr. Daniel Kellner', 'https://image.tmdb.org/t/p/w185/iFGxCv7wMaComYR40Mt7fwbfY1k.jpg', 1),
  (90, 'Colin Firth', 'Noah Scanlon', 'https://image.tmdb.org/t/p/w185/z6wxnkqSTnzO1tcBui0ss7ehdm9.jpg', 2),
  (90, 'Eve Hewson', 'Jane Blakenship', 'https://image.tmdb.org/t/p/w185/1OlMfQrXEujIPTBUWt3AM0J0hJa.jpg', 3),
  (90, 'Colman Domingo', 'Hugo Wakefield', 'https://image.tmdb.org/t/p/w185/t0cgfvtA7Thxnrtj5baRi656zlc.jpg', 4),
  (90, 'Wyatt Russell', 'Jackson', 'https://image.tmdb.org/t/p/w185/zIldBzXdBWskPZB7x35G2hYEVDo.jpg', 5),
  (90, 'Henry Lloyd-Hughes', 'Casper Boyd', 'https://image.tmdb.org/t/p/w185/m8zSYF7KmQS0x0o7wnWSuWLc0LW.jpg', 6),
  (90, 'Elizabeth Marvel', 'Sister Maura', 'https://image.tmdb.org/t/p/w185/zJaDO2YI0XHeUDB5onVSgAVrvg2.jpg', 7),
  (90, 'Hettienne Park', 'Serena', 'https://image.tmdb.org/t/p/w185/c5fZeiKZ6magmPWbLJkSjKm5oUX.jpg', 8),
  (90, 'Tommy Martinez', 'Santiago', 'https://image.tmdb.org/t/p/w185/hPPWLxCSoehYnDaOrC6O0HxXPjT.jpg', 9);

-- 91. Victorian Psycho
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (91, 'Victorian Psycho', 'When eccentric young governess Winifred Notty arrives at a remote Gothic manor, a string of unsettling events leads the household to suspect she isn''t who she claims to be—but the truth may be far more dangerous than they imagine.', 'You shan''t forget her.', 'https://image.tmdb.org/t/p/w500/9LHVZevgdsdbjJdkFr6bk9EwX7q.jpg', 'https://image.tmdb.org/t/p/w1280/84Sh7J9uvMjqEqEyRsKXaiSBcjP.jpg', '2026-11-11', 102, 6.5, 32.58, 'sDiFol_2j2I');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (91, 11), (91, 16);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (91, 'Maika Monroe', 'Winifred Notty', 'https://image.tmdb.org/t/p/w185/xyWS5RyykP68FyXF8EOhrVxifyx.jpg', 0),
  (91, 'Thomasin McKenzie', 'Miss Lamb', 'https://image.tmdb.org/t/p/w185/WOpnEFG5Q8LWxP81MtUrskmVox.jpg', 1),
  (91, 'Ruth Wilson', 'Mrs. Pounds', 'https://image.tmdb.org/t/p/w185/fdFVatb9pt5dfT9tDK8tikKWafS.jpg', 2),
  (91, 'Jason Isaacs', 'Mr. Pounds', 'https://image.tmdb.org/t/p/w185/s6XRFjqUsrDJfDQuXPOoExAYPmb.jpg', 3),
  (91, 'Evie Templeton', 'Drusilla Pounds', 'https://image.tmdb.org/t/p/w185/kowwVLBpMVdGsmnscwWHr8uiTvC.jpg', 4),
  (91, 'Jacobi Jupe', 'Andrew Pounds', 'https://image.tmdb.org/t/p/w185/wVpax8MOwdelnQILiDNoDkTzebU.jpg', 5),
  (91, 'Amy De Bhrún', 'Mrs. Fancey', 'https://image.tmdb.org/t/p/w185/cN5ep9TcNHmJcK6uO0wMUtvgIOx.jpg', 6),
  (91, 'Katherine Moran', 'Marigold', NULL, 7),
  (91, 'Dagmar Döring', 'Mrs. Prim', 'https://image.tmdb.org/t/p/w185/rqr5R0q0Gfh5pXoDW2wZFb4Sqpl.jpg', 8),
  (91, 'Kate Brady', 'Amelia', 'https://image.tmdb.org/t/p/w185/kIXzWZKdrzqrD0p1cUjs0OZTQg2.jpg', 9);

-- 92. The End of Oak Street
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (92, 'The End of Oak Street', 'After a mysterious cosmic event rips Oak Street from suburbia and transports their neighborhood to someplace unknown, the Platt family soon discovers that their very survival depends on them sticking together as they navigate their now unrecognizable surroundings.', 'Where goes the neighborhood.', 'https://image.tmdb.org/t/p/w500/7DmtuAK5gYGlMFA45Oxkl1bEpIC.jpg', 'https://image.tmdb.org/t/p/w1280/w9AiymbmQGt3jdtsm78HdfKkChy.jpg', '2026-08-12', 100, 6.9, 32.57, 'u4tgctWuHc0');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (92, 15), (92, 13), (92, 16);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (92, 'Anne Hathaway', 'Denise Platt', 'https://image.tmdb.org/t/p/w185/s6tflSD20MGz04ZR2R1lZvhmC4Y.jpg', 0),
  (92, 'Ewan McGregor', 'Greg Platt', 'https://image.tmdb.org/t/p/w185/q2UDxfwWnmXTB7khOUF3J9puBVP.jpg', 1),
  (92, 'Maisy Stella', 'Audrey Platt', 'https://image.tmdb.org/t/p/w185/dlnP0Yzbr9EEbVg6M0PQVQ7pwUF.jpg', 2),
  (92, 'Christian Convery', 'Brian Platt', 'https://image.tmdb.org/t/p/w185/tOR2tSrvHPVDltE4jBDEva3GNqY.jpg', 3),
  (92, 'Jordan Alexa Davis', 'Jeannette Christiansen', 'https://image.tmdb.org/t/p/w185/itz31u3sG9hAlwuFZ6FWz1KhY1R.jpg', 4),
  (92, 'P.J. Byrne', 'Mel Jacobs', 'https://image.tmdb.org/t/p/w185/1JVBaxRy3OxkHymD3nwBd5kVWWL.jpg', 5),
  (92, 'Hudson Meek', 'Kaden Tucker', 'https://image.tmdb.org/t/p/w185/29S5mIoO18vNbOs0qrLC2XRVNlV.jpg', 6),
  (92, 'Anne Gee Byrd', 'Mrs. Huddleston', 'https://image.tmdb.org/t/p/w185/yNqUNepmVQ462yoTnZOWVbudKeG.jpg', 7),
  (92, 'Emily Kuroda', 'Mrs. Valcourt', 'https://image.tmdb.org/t/p/w185/yaZhAxSsElEaX0az2U6FUBN38ET.jpg', 8),
  (92, 'Simms May', 'Zachary', 'https://image.tmdb.org/t/p/w185/jfOkBcfi07i4xl9ayjwcOZgerhe.jpg', 9);

-- 93. The Wolf of Wall Street
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (93, 'The Wolf of Wall Street', 'A New York stockbroker refuses to cooperate in a large securities fraud case involving corruption on Wall Street, corporate banking world and mob infiltration. Based on Jordan Belfort''s autobiography.', 'Earn. Spend. Party.', 'https://image.tmdb.org/t/p/w500/kW9LmvYHAaS9iA0tHmZVq8hQYoq.jpg', 'https://image.tmdb.org/t/p/w1280/7Nwnmyzrtd0FkcRyPqmdzTPppQa.jpg', '2013-12-25', 180, 8, 32.44, 'Slj4-Sv-YNA');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (93, 5), (93, 7), (93, 4);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (93, 'Leonardo DiCaprio', 'Jordan Belfort', 'https://image.tmdb.org/t/p/w185/wo2hJpn04vbtmh0B9utCFdsQhxM.jpg', 0),
  (93, 'Jonah Hill', 'Donnie Azoff', 'https://image.tmdb.org/t/p/w185/cymlWttB83MsAGR2EkTgANtjeRH.jpg', 1),
  (93, 'Margot Robbie', 'Naomi Lapaglia', 'https://image.tmdb.org/t/p/w185/rvkpaosyMm5tyVIs7mkmBNT0xx2.jpg', 2),
  (93, 'Matthew McConaughey', 'Mark Hanna', 'https://image.tmdb.org/t/p/w185/lCySuYjhXix3FzQdS4oceDDrXKI.jpg', 3),
  (93, 'Kyle Chandler', 'Agent Patrick Denham', 'https://image.tmdb.org/t/p/w185/66n7XNj1dyYkzCBWR3Lq8Vz4PJ1.jpg', 4),
  (93, 'Rob Reiner', 'Max Belfort', 'https://image.tmdb.org/t/p/w185/2nxxxj3aIU35eCOUEFBD0ireEhZ.jpg', 5),
  (93, 'Jon Bernthal', 'Brad', 'https://image.tmdb.org/t/p/w185/aSH27tGD4PJoCO54RQnARSSSIQy.jpg', 6),
  (93, 'Jon Favreau', 'Manny Riskin', 'https://image.tmdb.org/t/p/w185/8MtRRnEHaBSw8Ztdl8saXiw1egP.jpg', 7),
  (93, 'Jean Dujardin', 'Jean Jacques Saurel', 'https://image.tmdb.org/t/p/w185/iPtSWWoO8vajj6fIUQLQeuGOCsk.jpg', 8),
  (93, 'Joanna Lumley', 'Aunt Emma', 'https://image.tmdb.org/t/p/w185/omQvLqkQf9yemMroaj6MJbf37sf.jpg', 9);

-- 94. Runner
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (94, 'Runner', 'A former soldier is thrown into a brutal race against time when a critical medical delivery makes him and his unlikely partner the targets of a ruthless cartel. As the mission spirals into a deadly manhunt, every detour, delay, and bullet pushes them closer to failure. With betrayal closing in from every side, they must survive the chase and deliver their cargo to save the life of a little girl.', 'Next-day delivery isn''t an option.', 'https://image.tmdb.org/t/p/w500/vJk2TW1QZAmBiD7oj9ZF9EPTYY1.jpg', 'https://image.tmdb.org/t/p/w1280/npXZNWjOEYrqdMDPQ11SGBrXqAG.jpg', '2026-09-07', 98, 8.1, 32.29, 'B6Z9MM1LhEA');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (94, 1), (94, 4), (94, 16);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (94, 'Alan Ritchson', 'Hank Malone', 'https://image.tmdb.org/t/p/w185/92YNEEpCyugkTzPprJwZpvVtvuK.jpg', 0),
  (94, 'Owen Wilson', 'Ben Bishop', 'https://image.tmdb.org/t/p/w185/5A46lNOwmpX77jAdhyKxU7e2Hub.jpg', 1),
  (94, 'Rodrigo Santoro', 'Damian Zaldivar', 'https://image.tmdb.org/t/p/w185/d3MaF9SPHDn2PMYHuqdnO0Csik6.jpg', 2),
  (94, 'Leila George', 'Kate Baker', 'https://image.tmdb.org/t/p/w185/s46DMiPDGSMq6qad5TL8mG5qfdy.jpg', 3),
  (94, 'Kate Box', 'Dr. Ainsley', 'https://image.tmdb.org/t/p/w185/zv4NckgNBn6Tc2xhCdNFFx9o9EZ.jpg', 4),
  (94, 'Peta Sergeant', 'Nurse Julie', 'https://image.tmdb.org/t/p/w185/owkSN29t7P6hpazZKsUMt7FybrP.jpg', 5),
  (94, 'Cecilia Toussaint', 'Donna Zaldivar', 'https://image.tmdb.org/t/p/w185/2dZRblt3alR4ihcBNasYDI1gwc0.jpg', 6),
  (94, 'Geraldine Hakewill', 'Monica', 'https://image.tmdb.org/t/p/w185/cMzkT78ZH4qluKg2VumKkF3eTia.jpg', 7),
  (94, 'Goran D. Kleut', 'Luke', 'https://image.tmdb.org/t/p/w185/vsN8BI3t4c8JHLoLznCZxO9gZ6r.jpg', 8),
  (94, 'Scarlett Crabtree', 'Ellie Baker', 'https://image.tmdb.org/t/p/w185/3377x3ADVhE5kuPV7JpCByqvF5r.jpg', 9);

-- 95. It's a Wonderful Life
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (95, 'It''s a Wonderful Life', 'George Bailey has spent his entire life giving to the people of Bedford Falls.  All that prevents rich skinflint Mr. Potter from taking over the entire town is George''s modest building and loan company.  But on Christmas Eve the business''s $8,000 is lost and George''s troubles begin.', 'It''s a wonderful laugh! It''s a wonderful love!', 'https://image.tmdb.org/t/p/w500/bSqt9rhDZx1Q7UZ86dBPKdNomp2.jpg', 'https://image.tmdb.org/t/p/w1280/ch3lDc4xQ9MpsNEpnRhvR8PIxxK.jpg', '1946-12-20', 131, 8.3, 32.23, 'iLR3gZrU2Xo');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (95, 7), (95, 8), (95, 9);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (95, 'James Stewart', 'George Bailey', 'https://image.tmdb.org/t/p/w185/3CU3yG3rCTlG3SwxI9iUOzfHtfX.jpg', 0),
  (95, 'Donna Reed', 'Mary Hatch', 'https://image.tmdb.org/t/p/w185/gO2sb3qfGWn9beecguFErp0tlv9.jpg', 1),
  (95, 'Lionel Barrymore', 'Mr. Potter', 'https://image.tmdb.org/t/p/w185/1Tp5aKxF8n6iwTpviwLrxe1krm3.jpg', 2),
  (95, 'Thomas Mitchell', 'Uncle Billy', 'https://image.tmdb.org/t/p/w185/uOhcftGVj7tPrCKBYHYtYPlQKUP.jpg', 3),
  (95, 'Henry Travers', 'Clarence', 'https://image.tmdb.org/t/p/w185/cfIfjkovcHOUyLW25eVAr8NvuvG.jpg', 4),
  (95, 'Beulah Bondi', 'Mrs. Bailey', 'https://image.tmdb.org/t/p/w185/eMBdRplrMZfv7xC5FjzfOiOOb3E.jpg', 5),
  (95, 'Frank Faylen', 'Ernie', 'https://image.tmdb.org/t/p/w185/zmPkR8mUFDNGYNl3iTLh9uehNTn.jpg', 6),
  (95, 'Ward Bond', 'Bert', 'https://image.tmdb.org/t/p/w185/6F8pPEwBHWDpX04R8LkARFejwtC.jpg', 7),
  (95, 'Gloria Grahame', 'Violet', 'https://image.tmdb.org/t/p/w185/xmFkXMemsrKZkveOXXU4mxgBxD7.jpg', 8),
  (95, 'H.B. Warner', 'Mr. Gower', 'https://image.tmdb.org/t/p/w185/be4wXVyhbvdbViK0gOZSrdbfie8.jpg', 9);

-- 96. Focker In-Law
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (96, 'Focker In-Law', 'Henry, son of Greg and Pam Focker, aims to marry Olivia, a strong-willed former hostage negotiator who appears to be his complete mismatch. To Greg''s shock, father-in-law Jack Byrnes takes a liking to Olivia, and her unprecedented rise into his Circle of Trust sparks chaos in the family before Jack''s 80th birthday party.', 'Every family has its traditions.', 'https://image.tmdb.org/t/p/w500/bZhYdECsSuCrmbfYhKAc2bgsNz.jpg', 'https://image.tmdb.org/t/p/w1280/6IfsmHoVWwgJwzxA9DLim2XZbSn.jpg', '2026-11-21', 105, 7, 31.86, '9CKu3WoMYCg');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (96, 4), (96, 14);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (96, 'Ben Stiller', 'Greg Focker', 'https://image.tmdb.org/t/p/w185/scgpxhI05JpdNXXfmpK6z0rPOWN.jpg', 0),
  (96, 'Robert De Niro', 'Jack Byrnes', 'https://image.tmdb.org/t/p/w185/cT8htcckIuyI1Lqwt1CvD02ynTh.jpg', 1),
  (96, 'Ariana Grande', 'Olivia Jones', 'https://image.tmdb.org/t/p/w185/d4HtCXm58GuqVJVGgDKFn0dEj8M.jpg', 2),
  (96, 'Skyler Gisondo', 'Henry Focker', 'https://image.tmdb.org/t/p/w185/vyalCuJUUP7Ht1vMWZQzhOrscXV.jpg', 3),
  (96, 'Teri Polo', 'Pam Byrnes-Focker', 'https://image.tmdb.org/t/p/w185/5Po9bp4DqDHRAPKMaZg1ycidjy3.jpg', 4),
  (96, 'Beanie Feldstein', 'Samantha Focker', 'https://image.tmdb.org/t/p/w185/lyK1s3TcUKQidfVDnNPt3TAc6mI.jpg', 5),
  (96, 'Eduardo Franco', 'Eduardo Villalobos', 'https://image.tmdb.org/t/p/w185/FOnx5Rg8L7xvEWkBhNoXwhELd6.jpg', 6),
  (96, 'Owen Wilson', 'Kevin Rawley', 'https://image.tmdb.org/t/p/w185/5A46lNOwmpX77jAdhyKxU7e2Hub.jpg', 7),
  (96, 'Blythe Danner', 'Dina Byrnes', 'https://image.tmdb.org/t/p/w185/5fJM6RZXYKAd0ayRwB7osEAQ8YR.jpg', 8),
  (96, 'Liza Koshy', 'Flight Attendant Paige', 'https://image.tmdb.org/t/p/w185/1Xs1DqpZTUCPyhHdjFhyFQaajg1.jpg', 9);

-- 97. Mutiny
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (97, 'Mutiny', 'After witnessing his billionaire boss'' murder and being framed for the crime, Cole Reed boards a cargo ship on a one-man crusade to avenge his boss'' death only to discover an international conspiracy.', 'There''s blood in the water.', 'https://image.tmdb.org/t/p/w500/pu2VxGlpGwffOx292w18b1tv96j.jpg', 'https://image.tmdb.org/t/p/w1280/qDa0fqDqIBCovRp975RvtGPcuN3.jpg', '2026-08-19', 96, 7.5, 31.82, '2Iqvbe98Gb4');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (97, 1), (97, 16);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (97, 'Jason Statham', 'Cole Reed', 'https://image.tmdb.org/t/p/w185/8l6lmrmKFDvhDjMJPj6tBpJdhaA.jpg', 0),
  (97, 'Annabelle Wallis', 'Angie Ellis', 'https://image.tmdb.org/t/p/w185/2ZmO2Zz9TcR0rmSJHOkivcu0heR.jpg', 1),
  (97, 'Roland Møller', 'Captain Marko Madsen', 'https://image.tmdb.org/t/p/w185/bF7wrJ5mrIhSwyi6ylhyQWj9BoN.jpg', 2),
  (97, 'Ramon Tikaram', 'Tibu Campallo', 'https://image.tmdb.org/t/p/w185/wtBLiI8tzeqPLMB9uswkyFhChva.jpg', 3),
  (97, 'Arnas Fedaravičius', 'Mateo Pineda', 'https://image.tmdb.org/t/p/w185/7WfcGugvkuPqEzu0cUJBeJPt1lD.jpg', 4),
  (97, 'Jason Wong', 'Taran', 'https://image.tmdb.org/t/p/w185/tt3D1PAoB8Yf4jPCovnhlP4pvL3.jpg', 5),
  (97, 'Adrian Lester', 'Captain Adam Spencer', 'https://image.tmdb.org/t/p/w185/xyRB9aykTFtI42Ce8xFKZDCsHYd.jpg', 6),
  (97, 'Chaneil Kular', 'Kameron Campallo', 'https://image.tmdb.org/t/p/w185/b6TmM2wcVntDMJGZWQM3ftshhIi.jpg', 7),
  (97, 'Andrew John Tait', 'BK Lobby Businessman', 'https://image.tmdb.org/t/p/w185/zwRwArmNyMTjXTJQopegK0kL439.jpg', 8),
  (97, 'Simon Kluth', 'Jaran Daniles', 'https://image.tmdb.org/t/p/w185/tk4Iwjm5z3G4bQRebSOpGopx6f0.jpg', 9);

-- 98. Whalefall
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (98, 'Whalefall', 'Following the death of his father, Jay Gardiner goes diving off the central Coast of California in search of his remains, but is swallowed by a massive sperm whale. While trapped inside its belly with only one hour of oxygen left, Jay comes to realize that the hard-earned lessons his father imparted may be the key to his escape.', 'Hold your breath.', 'https://image.tmdb.org/t/p/w500/vjTYUTgh9nO88i6HZ4YPRhiFL05.jpg', 'https://image.tmdb.org/t/p/w1280/uCA9Uz9Iq7PxCc21S5cRrjyEn2x.jpg', '2026-10-14', 106, 7.2, 31.68, '1dyCLoB0-nA');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (98, 16);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (98, 'Austin Abrams', 'Jay Gardiner', 'https://image.tmdb.org/t/p/w185/nvbJNwyhIICUFcS4lhxj9mGvL5z.jpg', 0),
  (98, 'Josh Brolin', 'Mitt Gardiner', 'https://image.tmdb.org/t/p/w185/7QpneI3HoZCCDVPyWx3p3t7yeo7.jpg', 1),
  (98, 'Elisabeth Shue', 'Zara Gardiner', 'https://image.tmdb.org/t/p/w185/1pmjDSLvOuqKW1P2KRPlpFMeUFe.jpg', 2),
  (98, 'John Ortiz', 'Hewey', 'https://image.tmdb.org/t/p/w185/o2SOFI53N6Gv5S3fDEBNbeimbzY.jpg', 3),
  (98, 'Jane Levy', 'Eva Gardiner', 'https://image.tmdb.org/t/p/w185/iYyWPOOpZgAqZK6IddSaD4R9QW3.jpg', 4),
  (98, 'Emily Rudd', 'Nan Gardiner', 'https://image.tmdb.org/t/p/w185/vVl4ABlqUuh5n1M2B9AOOa9r6kV.jpg', 5),
  (98, 'Kamy D. Bruder', 'Whale Watcher Man', 'https://image.tmdb.org/t/p/w185/zClbeBZWyCogpRZz9zRQnBSl5X9.jpg', 6),
  (98, 'Mark Meloro Jr.', 'Whale Watcher Man', NULL, 7),
  (98, 'Sam Franich', 'Jay at 10', NULL, 8),
  (98, 'Nicholas Gould', 'US Coast Guard Petty Officer Third Class Whaley', NULL, 9);

-- 99. Love Actually
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (99, 'Love Actually', 'Eight very different London couples deal with their romantic lives in various loosely interrelated tales all set during a frantic month before Christmas.', 'Love actually is all around.', 'https://image.tmdb.org/t/p/w500/7QPeVsr9rcFU9Gl90yg0gTOTpVv.jpg', 'https://image.tmdb.org/t/p/w1280/xUWf5xX0AnZgAnYXAMk03zTbsef.jpg', '2003-09-07', 135, 7.1, 31.6, 'r3mJrSA1x5s');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (99, 4), (99, 14), (99, 7);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (99, 'Hugh Grant', 'The Prime Minister', 'https://image.tmdb.org/t/p/w185/dvV843fOuzsEPXHtFvdzsHpy1rC.jpg', 0),
  (99, 'Alan Rickman', 'Harry', 'https://image.tmdb.org/t/p/w185/1EearzPgXkmYFKvECfWNrctIFT9.jpg', 1),
  (99, 'Emma Thompson', 'Karen', 'https://image.tmdb.org/t/p/w185/zQ0hWHh3tzaOOziPbABQI8s9WCu.jpg', 2),
  (99, 'Liam Neeson', 'Daniel', 'https://image.tmdb.org/t/p/w185/sRLev3wJioBgun3ZoeAUFpkLy0D.jpg', 3),
  (99, 'Martine McCutcheon', 'Natalie', 'https://image.tmdb.org/t/p/w185/tKn7haEIq0jUJoR4JHKYA660B9h.jpg', 4),
  (99, 'Colin Firth', 'Jamie Bennett', 'https://image.tmdb.org/t/p/w185/z6wxnkqSTnzO1tcBui0ss7ehdm9.jpg', 5),
  (99, 'Bill Nighy', 'Billy Mack', 'https://image.tmdb.org/t/p/w185/ixFI2YCGNGJfwlpI8iyhvVZRg8C.jpg', 6),
  (99, 'Laura Linney', 'Sarah', 'https://image.tmdb.org/t/p/w185/6I31xZxo9Hq6T0OhSwCUjHd8jkB.jpg', 7),
  (99, 'Lúcia Moniz', 'Aurelia', 'https://image.tmdb.org/t/p/w185/2K3RbWjvCTSsZ7CWu2k9fZxMFSX.jpg', 8),
  (99, 'Andrew Lincoln', 'Mark', 'https://image.tmdb.org/t/p/w185/gR4RzQTDsMfVv8oEh2VRbO8LkFz.jpg', 9);

-- 100. Spider-Man: Into the Spider-Verse
INSERT INTO movies (id, title, overview, tagline, poster_url, backdrop_url, release_date, runtime, vote_average, popularity, trailer_key) VALUES (100, 'Spider-Man: Into the Spider-Verse', 'Struggling to find his place in the world while juggling school and family, Brooklyn teenager Miles Morales is unexpectedly bitten by a radioactive spider and develops unfathomable powers just like the one and only Spider-Man. While wrestling with the implications of his new abilities, Miles discovers a super collider created by the madman Wilson "Kingpin" Fisk, causing others from across the Spider-Verse to be inadvertently transported to his dimension.', 'Enter a universe where more than one wears the mask.', 'https://image.tmdb.org/t/p/w500/iiZZdoQBEYBv6id8su7ImL0oCbD.jpg', 'https://image.tmdb.org/t/p/w1280/1ntePsIqeklfmrQJqZPncCydsqY.jpg', '2018-12-06', 117, 8.4, 31.49, 'tg52up16eq0');
INSERT INTO movie_genres (movie_id, genre_id) VALUES (100, 3), (100, 1), (100, 2), (100, 15);
INSERT INTO movie_cast (movie_id, name, character_name, profile_url, cast_order) VALUES
  (100, 'Shameik Moore', 'Miles Morales (voice)', 'https://image.tmdb.org/t/p/w185/ovUKfVOwJ7CadEHaG3NDsfA5xRq.jpg', 0),
  (100, 'Jake Johnson', 'Peter B. Parker (voice)', 'https://image.tmdb.org/t/p/w185/3UNfW2qZgRkW81neNVfQvaRC92K.jpg', 1),
  (100, 'Hailee Steinfeld', 'Gwen Stacy (voice)', 'https://image.tmdb.org/t/p/w185/qDInsG0cxWNxS1X4t59TBZ5S6x5.jpg', 2),
  (100, 'Mahershala Ali', 'Uncle Aaron (voice)', 'https://image.tmdb.org/t/p/w185/j0c8X3ieYolm9UgOMDV4Ty5kf5M.jpg', 3),
  (100, 'Brian Tyree Henry', 'Jefferson Davis (voice)', 'https://image.tmdb.org/t/p/w185/2MsJh0bpyzwvOUnXOltHp3j85Pb.jpg', 4),
  (100, 'Lily Tomlin', 'Aunt May (voice)', 'https://image.tmdb.org/t/p/w185/eoFMSqRykiaXMGCiz7Kxehfqy1W.jpg', 5),
  (100, 'Luna Lauren Vélez', 'Rio Morales (voice)', 'https://image.tmdb.org/t/p/w185/sMCBQuPULvbTg7NN5qKGtbqIori.jpg', 6),
  (100, 'Zoë Kravitz', 'Mary Jane (voice)', 'https://image.tmdb.org/t/p/w185/n0mhAgmY6eJQmA7kaugsTZEJgHo.jpg', 7),
  (100, 'John Mulaney', 'Spider-Ham (voice)', 'https://image.tmdb.org/t/p/w185/i3dGv3WoIONVLSlOpW4NIaT8Fs2.jpg', 8),
  (100, 'Kimiko Glenn', 'Peni Parker (voice)', 'https://image.tmdb.org/t/p/w185/6QnVIyHKbzx0ZsUr3BmIwnZxujL.jpg', 9);
