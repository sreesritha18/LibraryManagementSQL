DROP TABLE IF EXISTS Fines;
DROP TABLE IF EXISTS BorrowedBooks;
DROP TABLE IF EXISTS Members;
DROP TABLE IF EXISTS Books;


CREATE TABLE Books (
    book_id INTEGER PRIMARY KEY,
    title TEXT NOT NULL,
    author TEXT,
    available_copies INTEGER
);

CREATE TABLE Members (
    member_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    join_date DATE
);

CREATE TABLE BorrowedBooks (
    borrow_id INTEGER PRIMARY KEY,
    book_id INTEGER,
    member_id INTEGER,
    borrow_date DATE,
    return_date DATE,
    FOREIGN KEY (book_id) REFERENCES Books(book_id),
    FOREIGN KEY (member_id) REFERENCES Members(member_id)
);

CREATE TABLE Fines (
    fine_id INTEGER PRIMARY KEY,
    borrow_id INTEGER,
    fine_amount REAL,
    FOREIGN KEY (borrow_id) REFERENCES BorrowedBooks(borrow_id)
);


INSERT INTO Books VALUES
(1, 'The Alchemist', 'Paulo Coelho', 3),
(2, 'Harry Potter', 'J.K. Rowling', 5),
(3, 'Atomic Habits', 'James Clear', 2),
(4, 'Ikigai', 'Héctor García', 4);

INSERT INTO Members VALUES
(101, 'Sree', '2024-01-10'),
(102, 'Ravi', '2024-02-05'),
(103, 'Meena', '2024-03-01'),
(104, 'Arjun', '2024-04-15');

INSERT INTO BorrowedBooks VALUES
(201, 1, 101, '2024-04-01', '2024-04-10'),
(202, 2, 102, '2024-04-03', NULL),
(203, 3, 103, '2024-04-05', '2024-04-12'),
(204, 2, 104, '2024-04-20', '2024-04-28');

INSERT INTO Fines VALUES
(301, 201, 0),
(302, 202, 50),
(303, 203, 0),
(304, 204, 0);


SELECT * FROM Books;

SELECT * FROM Members;

SELECT * FROM BorrowedBooks;

SELECT m.name AS Member, b.title AS 'Book Borrowed'
FROM BorrowedBooks bb
JOIN Members m ON bb.member_id = m.member_id
JOIN Books b ON bb.book_id = b.book_id
WHERE bb.return_date IS NULL;

SELECT m.name, COUNT(bb.book_id) AS borrowed_books
FROM Members m
LEFT JOIN BorrowedBooks bb ON m.member_id = bb.member_id
GROUP BY m.name;

SELECT b.title, COUNT(bb.book_id) AS times_borrowed
FROM Books b
JOIN BorrowedBooks bb ON b.book_id = bb.book_id
GROUP BY b.title
ORDER BY times_borrowed DESC
LIMIT 1;

SELECT SUM(available_copies) AS total_available_books FROM Books;

SELECT m.name, f.fine_amount
FROM Fines f
JOIN BorrowedBooks bb ON f.borrow_id = bb.borrow_id
JOIN Members m ON bb.member_id = m.member_id
WHERE f.fine_amount > 0;

SELECT m.name, b.title, bb.borrow_date, bb.return_date
FROM Members m
JOIN BorrowedBooks bb ON m.member_id = bb.member_id
JOIN Books b ON bb.book_id = b.book_id
ORDER BY m.name;

SELECT m.name, COUNT(bb.borrow_id) AS total_borrowed
FROM Members m
JOIN BorrowedBooks bb ON m.member_id = bb.member_id
GROUP BY m.name
HAVING COUNT(bb.borrow_id) > 1;



