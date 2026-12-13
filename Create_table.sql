CREATE TABLE authors (
    author_id SERIAL PRIMARY KEY,
    last_name VARCHAR(50) NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    middle_name VARCHAR(50),
    birth_date DATE NOT NULL,
    nationality VARCHAR(50),
    occupation TEXT
);

CREATE TABLE books (
    book_id SERIAL PRIMARY KEY,
    author_id INT NOT NULL,
    title VARCHAR(150) NOT NULL,
    publish_year INT NOT NULL,
    page_count INT NOT NULL,
    publisher VARCHAR(100) NOT NULL,
    FOREIGN KEY (author_id) REFERENCES authors(author_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);
