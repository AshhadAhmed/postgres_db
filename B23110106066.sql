CREATE DATABASE library_db;

CREATE TABLE IF NOT EXISTS books (
    book_id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    author VARCHAR(255),
    year_published INTEGER,
    is_available BOOLEAN DEFAULT TRUE,
    price DECIMAL(10, 2) CHECK (price > 0),
    publication DATE DEFAULT CURRENT_DATE
);

INSERT INTO books (title, author, year_published, is_available, price, publication)
VALUES
  ('To Kill a Mockingbird', 'Harper Lee', 1960, TRUE, 12.99, '1960-07-11'),
  ('1984', 'George Orwell', 1949, TRUE, 15.50, '1949-06-08'),
  ('The Great Gatsby', 'F. Scott Fitzgerald', 1925, FALSE, 10.99, '1925-04-10'),
  ('Pride and Prejudice', 'Jane Austen', 1813, FALSE, 9.99, '1813-01-28'),
  ('The Catcher in the Rye', 'J.D. Salinger', 1951, TRUE, 14.00, '1951-07-16'),
  ('The Midnight Library', 'Matt Haig', 2020, TRUE, 14.99, '2020-08-13'),
  ('War and Peace', 'Leo Tolstoy', 1869, TRUE, 20.00, '1869-01-01'),
  ('The Hobbit', 'J.R.R. Tolkien', 1937, TRUE, 25.00, '1937-09-21'),
  ('Normal People', 'Sally Rooney', 2018, FALSE, 14.50, '2018-08-28'),
  ('The Testaments', 'Margaret Atwood', 2019, TRUE, 18.99, '2019-09-10'),
  ('Brave New World', 'Aldous Huxley', 1932, FALSE, 11.25, '1932-08-18'),
  ('The Overstory', 'Richard Powers', 2018, TRUE, 19.50, '2018-04-03'),
  ('Jane Eyre', 'Charlotte Brontë', 1847, TRUE, 14.99, '1847-10-16'),
  ('The Goldfinch', 'Donna Tartt', 2013, FALSE, 18.75, '2013-10-22'),
  ('Fahrenheit 451', 'Ray Bradbury', 1953, TRUE, 16.00, '1953-10-19');

SELECT * FROM books WHERE year_published > 2000;

SELECT * FROM books WHERE price < 599.00 ORDER BY price DESC;

SELECT * FROM books ORDER BY price DESC LIMIT 3;

SELECT * FROM books ORDER BY publication DESC OFFSET 2 LIMIT 2;

SELECT * FROM books ORDER BY title ASC;