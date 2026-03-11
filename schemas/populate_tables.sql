-- =====================================================
-- POPULATE TABLES WITH DATA
-- =====================================================

-- 1. COUNTRY (no dependencies - populate first)
INSERT INTO country (country_id, country_name) 
VALUES (country_seq.NEXTVAL, 'USA');

INSERT INTO country (country_id, country_name) 
VALUES (country_seq.NEXTVAL, 'United Kingdom');

-- 2. GENRE (no dependencies)
INSERT INTO genre (genre_id, genre_name) 
VALUES (genre_seq.NEXTVAL, 'Tutorial');

INSERT INTO genre (genre_id, genre_name) 
VALUES (genre_seq.NEXTVAL, 'Popular Science');

-- 3. SUBJECT (no dependencies)
INSERT INTO subject (subject_id, subject_name) 
VALUES (subject_seq.NEXTVAL, 'MySQL');

INSERT INTO subject (subject_id, subject_name) 
VALUES (subject_seq.NEXTVAL, 'Database');

INSERT INTO subject (subject_id, subject_name) 
VALUES (subject_seq.NEXTVAL, 'Design');

-- 4. PUBLISHER (depends on COUNTRY)
INSERT INTO publisher (publisher_id, publisher_name, country_id) 
VALUES (publisher_seq.NEXTVAL, 'Apress', 1);  -- 1 = USA

INSERT INTO publisher (publisher_id, publisher_name, country_id) 
VALUES (publisher_seq.NEXTVAL, 'Addison-Wesley', 1);  -- 1 = USA

-- 5. AUTHOR (depends on COUNTRY)
INSERT INTO author (author_id, author_name, author_nationality_fk) 
VALUES (author_seq.NEXTVAL, 'Chad Russell', 1);  -- 1 = USA

INSERT INTO author (author_id, author_name, author_nationality_fk) 
VALUES (author_seq.NEXTVAL, 'E.F. Codd', 2);  -- 2 = UK

-- 6. BOOK (depends on PUBLISHER and GENRE)
INSERT INTO book (book_id, title, pages, thickness, publisher_id, genre_id) 
VALUES (book_seq.NEXTVAL, 'Beginning MySQL Database Design and Optimization', 
        520, 'Thick', 1, 1);  -- publisher_id=1 (Apress), genre_id=1 (Tutorial)

INSERT INTO book (book_id, title, pages, thickness, publisher_id, genre_id) 
VALUES (book_seq.NEXTVAL, 'The Relational Model for Database Management', 
        538, 'Thick', 2, 2);  -- publisher_id=2 (Addison-Wesley), genre_id=2 (Popular Science)

-- 7. BOOK_AUTHOR (depends on BOOK and AUTHOR)
INSERT INTO book_author (book_id, author_id, author_sequence) 
VALUES (1, 1, 1);  -- Book 1 (Beginning MySQL) by Author 1 (Chad Russell)

INSERT INTO book_author (book_id, author_id, author_sequence) 
VALUES (2, 2, 1);  -- Book 2 (Relational Model) by Author 2 (E.F. Codd)

-- 8. BOOK_SUBJECT (depends on BOOK and SUBJECT)
INSERT INTO book_subject (book_id, subject_id) 
VALUES (1, 1);  -- Book 1 has Subject 1 (MySQL)

INSERT INTO book_subject (book_id, subject_id) 
VALUES (1, 2);  -- Book 1 has Subject 2 (Database)

INSERT INTO book_subject (book_id, subject_id) 
VALUES (1, 3);  -- Book 1 has Subject 3 (Design)

INSERT INTO book_subject (book_id, subject_id) 
VALUES (2, 2);  -- Book 2 has Subject 2 (Database)

-- 9. BOOK_FORMAT_PRICE (depends on BOOK)
INSERT INTO book_format_price (book_id, format, price) 
VALUES (1, 'Hardcover', 49.99);  -- Book 1 Hardcover

INSERT INTO book_format_price (book_id, format, price) 
VALUES (1, 'E-book', 32.50);  -- Book 1 E-book

INSERT INTO book_format_price (book_id, format, price) 
VALUES (2, 'E-book', 13.88);  -- Book 2 E-book

INSERT INTO book_format_price (book_id, format, price) 
VALUES (2, 'Paperback', 39.99);  -- Book 2 Paperback

-- COMMIT all changes
COMMIT;

-- Confirmation message
SELECT 'Data populated successfully!' AS message FROM DUAL;