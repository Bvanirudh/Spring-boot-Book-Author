-- Insert 10 Authors
INSERT INTO author (name, email, bio) VALUES ('J.K. Rowling', 'jk@example.com', 'British author of Harry Potter');
INSERT INTO author (name, email, bio) VALUES ('George R.R. Martin', 'grrm@example.com', 'American novelist');
INSERT INTO author (name, email, bio) VALUES ('J.R.R. Tolkien', 'jrrt@example.com', 'English writer, poet, and philologist');
INSERT INTO author (name, email, bio) VALUES ('Isaac Asimov', 'isaac@example.com', 'American writer of sci-fi');
INSERT INTO author (name, email, bio) VALUES ('Agatha Christie', 'agatha@example.com', 'English detective novelist');
INSERT INTO author (name, email, bio) VALUES ('Stephen King', 'stephen@example.com', 'American author of horror');
INSERT INTO author (name, email, bio) VALUES ('Jane Austen', 'jane@example.com', 'English novelist');
INSERT INTO author (name, email, bio) VALUES ('Mark Twain', 'mark@example.com', 'American writer and humorist');
INSERT INTO author (name, email, bio) VALUES ('Charles Dickens', 'charles@example.com', 'English writer and social critic');
INSERT INTO author (name, email, bio) VALUES ('Arthur Conan Doyle', 'arthur@example.com', 'British writer, creator of Sherlock Holmes');

-- Insert 10 Books (linked to Authors 1-10)
INSERT INTO book (title, isbn, genre, price, author_id) VALUES ('Harry Potter and the Sorcerer''s Stone', '978-0439708180', 'Fantasy', 9.99, 1);
INSERT INTO book (title, isbn, genre, price, author_id) VALUES ('A Game of Thrones', '978-0553103540', 'Fantasy', 14.99, 2);
INSERT INTO book (title, isbn, genre, price, author_id) VALUES ('The Hobbit', '978-0547928227', 'Fantasy', 10.99, 3);
INSERT INTO book (title, isbn, genre, price, author_id) VALUES ('Foundation', '978-0553293357', 'Science Fiction', 8.99, 4);
INSERT INTO book (title, isbn, genre, price, author_id) VALUES ('Murder on the Orient Express', '978-0062073501', 'Mystery', 12.50, 5);
INSERT INTO book (title, isbn, genre, price, author_id) VALUES ('The Shining', '978-0307743657', 'Horror', 15.00, 6);
INSERT INTO book (title, isbn, genre, price, author_id) VALUES ('Pride and Prejudice', '978-0141439518', 'Romance', 7.99, 7);
INSERT INTO book (title, isbn, genre, price, author_id) VALUES ('The Adventures of Tom Sawyer', '978-0143039563', 'Fiction', 6.99, 8);
INSERT INTO book (title, isbn, genre, price, author_id) VALUES ('A Tale of Two Cities', '978-0486406510', 'Historical Fiction', 5.95, 9);
INSERT INTO book (title, isbn, genre, price, author_id) VALUES ('The Hound of the Baskervilles', '978-0451528018', 'Mystery', 8.50, 10);
