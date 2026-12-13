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
