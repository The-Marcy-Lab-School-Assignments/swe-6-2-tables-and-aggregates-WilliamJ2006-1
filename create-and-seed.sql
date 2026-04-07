-- create-and-seed.sql
-- Design and seed a table for ONE of the following scenarios:
--
--   A. A restaurant menu
--      Suggested columns: name, cuisine, price, vegetarian, calories, available
--
--   B. A music library
--      Suggested columns: title, artist, genre, year, duration_seconds, streams
--
--   C. A gym class schedule
--      Suggested columns: class_name, instructor, day_of_week, capacity, enrolled, difficulty
--
--   D. A movie collection
--      Suggested columns: title, director, genre, year, runtime_minutes, rating
--
--   E. A bookstore inventory
--      Suggested columns: title, author, genre, price, pages, in_stock
--
-- Requirements:
--   [ ] Creates a new database with an appropriate name
--   [ ] Connects to the database after creating it
--   [ ] Creates a new table with an appropriate name
--   [ ] The seed file can be executed multiple times without causing errors related to the database and/or table already existing
--   [ ] The table has a primary key column with unique, auto-generated, and sequential values
--   [ ] The table has at least 5 additional columns beyond the primary key
--   [ ] The table has at least 3 different data types used
--   [ ] The table has at least one `NOT NULL` constraint
--   [ ] The table has at least one `DEFAULT` value
--   [ ] The table has at least one `UNIQUE` constraint
--   [ ] The table has at least 8 rows of seed data inserted

-- ============================================================
-- Step 1: Create the database
-- ============================================================
DROP DATABASE IF EXISTS bookstore_db;
CREATE DATABASE bookstore_db;
\c bookstore_db


-- ============================================================
-- Step 2: Create the table
-- ============================================================
CREATE TABLE bookstore (
  book_id  SERIAL        PRIMARY KEY,
  title       TEXT          NOT NULL,
  author    TEXT          NOT NULL,
  genre       TEXT          NOT NULL,
  price       NUMERIC(6,2)  NOT NULL,
  pages       INT           NOT NULL,
  in_stock      INT  NOT NULL
  UNIQUE(title, author);
);



-- ============================================================
-- Step 3: Insert seed data (at least 8 rows)
-- ============================================================
INSERT INTO bookstore(title, author, genre, price, pages, in_stock) 
VALUES ('The Silent Forest', 'Elena Marquez', 'mystery', 12.99, 320, 7),
('Galactic Drift', 'Marcus Chen', 'sci-fi', 15.50, 410, 5),
('Broken Symphony', 'Liam O’Connor', 'drama', 9.75, 280, 12),
('The Last Kingdom', 'Ava Thompson', 'fantasy', 18.20, 520, 4),
('Deep Blue Secrets', 'Noah Patel', 'thriller', 11.40, 350, 9),
('Echoes of Yesterday', 'Sophia Rossi', 'romance', 8.99, 260, 15),
('Code of Shadows', 'Ethan Brooks', 'tech', 14.60, 390, 6),
('Winds of Eternity', 'Isabella Nguyen', 'fantasy', 16.80, 470, 3);