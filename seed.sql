-- Seed data for CineVault

-- Genres
INSERT INTO "Genre" (id, name) VALUES
  (gen_random_uuid(), 'Action'),
  (gen_random_uuid(), 'Drama'),
  (gen_random_uuid(), 'Thriller'),
  (gen_random_uuid(), 'Romance'),
  (gen_random_uuid(), 'Comedy'),
  (gen_random_uuid(), 'Sci-Fi'),
  (gen_random_uuid(), 'Adventure'),
  (gen_random_uuid(), 'Fantasy'),
  (gen_random_uuid(), 'Family'),
  (gen_random_uuid(), 'Mystery');

-- Languages
INSERT INTO "Language" (id, name) VALUES
  (gen_random_uuid(), 'English'),
  (gen_random_uuid(), 'Hindi'),
  (gen_random_uuid(), 'Tamil'),
  (gen_random_uuid(), 'Telugu'),
  (gen_random_uuid(), 'Kannada');

-- Movies
INSERT INTO "Movie" (id, title, slug, synopsis, "durationMins", "releaseYear", rating, popularity, "trailerUrl", "posterUrl") VALUES
  (gen_random_uuid(), 'Neon Eclipse', 'neon-eclipse', 'A tactical pilot must lead a last-minute evacuation when orbital satellites begin collapsing into the city core.', 146, 2026, 9.1, 98, 'https://www.youtube.com/embed/example1', 'https://images.unsplash.com/photo-1489599849927-2ee91cede3ba'),
  (gen_random_uuid(), 'Velvet Harbor', 'velvet-harbor', 'An architect and a journalist revisit the same harbor over three seasons as they rebuild what was lost.', 129, 2025, 8.7, 81, 'https://www.youtube.com/embed/example2', 'https://images.unsplash.com/photo-1517604931442-7e0c8ed2963c'),
  (gen_random_uuid(), 'Frame Zero', 'frame-zero', 'A forensic editor uncovers a pattern inside a series of missing-person clips delivered anonymously to the newsroom.', 133, 2024, 8.9, 93, 'https://www.youtube.com/embed/example3', 'https://images.unsplash.com/photo-1505685296765-3a2736de412f'),
  (gen_random_uuid(), 'Solar District', 'solar-district', 'A neighborhood defense unit discovers the solar grid powering their district is also training a surveillance mesh.', 138, 2026, 8.4, 86, 'https://www.youtube.com/embed/example4', 'https://images.unsplash.com/photo-1489599849927-2ee91cede3ba'),
  (gen_random_uuid(), 'Garden of Glass', 'garden-of-glass', 'A child learns that every mirrored flower in the old garden opens a memory passage to one family secret.', 121, 2023, 8.2, 77, 'https://www.youtube.com/embed/example5', 'https://images.unsplash.com/photo-1518725522904-4b39b5b68154'),
  (gen_random_uuid(), 'After Credits', 'after-credits', 'A failed filmmaker accidentally screens the wrong reel and triggers the confession night everyone has been avoiding.', 118, 2025, 7.9, 72, 'https://www.youtube.com/embed/example6', 'https://images.unsplash.com/photo-1497032628192-86f99bcd76bc');

-- Theaters
INSERT INTO "Theater" (id, name, city, address) VALUES
  (gen_random_uuid(), 'CineMax Downtown', 'Mumbai', '123 Main Street, Mumbai'),
  (gen_random_uuid(), 'Premiere Plaza', 'Bangalore', '456 Tech Avenue, Bangalore'),
  (gen_random_uuid(), 'Galaxy Cinema', 'Delhi', '789 Central Road, Delhi');

-- Screens (3 theaters, 4 screens each, 100 seats per screen)
INSERT INTO "Screen" (id, "theaterId", name, capacity) VALUES
  (gen_random_uuid(), (SELECT id FROM "Theater" LIMIT 1), 'Screen 1', 100),
  (gen_random_uuid(), (SELECT id FROM "Theater" LIMIT 1), 'Screen 2', 100),
  (gen_random_uuid(), (SELECT id FROM "Theater" LIMIT 1), 'Screen 3', 100),
  (gen_random_uuid(), (SELECT id FROM "Theater" LIMIT 1), 'Screen 4', 100);
