-- create the database 
CREATE DATABASE library_db;

-- use the databse 
USE library_db;

-- create the table (books, Members, Staff, loans)
-- members table 

CREATE TABLE Members (
	member_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20)
);
CREATE TABLE Books (
	book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    author VARCHAR(100),
    published_year YEAR,
    isbn VARCHAR(20) UNIQUE  
       
);
CREATE TABLE Staff (
	staff_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    role VARCHAR(50) NOT NULL
);
CREATE TABLE Loan(
	loan_id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    book_id INT NOT NULL,
    staff_id INT NOT NULL,
    loan_date DATE NOT NULL,
    return_date DATE,
	FOREIGN KEY (member_id) REFERENCES Members(member_id),
    FOREIGN KEY (book_id) REFERENCES Books(book_id),
    FOREIGN KEY (staff_id) REFERENCES Staff(staff_id)
);

-- insert the data
-- members 
INSERT INTO Members (name, email, phone) VAlUES
('George Ndungu', 'georgendungu@gmail.com', '0769783579'),
('Alice Achieng', 'aliceachieng@gmail.com', '0769783579'),
('George Mandago', 'georgemandago@gmail.com', '0769783579'),
('Lucy Kibaki', 'lucykibaki@gmail.com', '0769783579');

-- books
INSERT INTO Books (title, author, published_year, isbn) VALUES
('Clean Code', 'Robert C. Martin', 2008, '9780132350884'),
('1984', 'George Orwell', 1949, '9780451524935'),
('The Pragmatic Programmer', 'Andrew Hunt', 1999, '9780201616224');

-- Staff
INSERT INTO Staff (name, role) VALUES
('David Kipkoech', 'Librarian'),
('Emily Aisha', 'Assistant');


-- Loans
INSERT INTO Loan (member_id, book_id, staff_id, loan_date, return_date) VALUES
(1, 1, 1, '2025-09-25', NULL), -- Ndungu borrowed Clean Code
(2, 2, 2, '2025-09-26', '2025-09-29'), -- Alice borrowed 1984 and returned
(3, 3, 1, '2025-09-27', NULL); -- Mandago loanborrowed Pragmatic Programmer

-- List all members and borrowed books
SELECT m.name AS Member, b.title AS Book, l.loan_date, l.return_date
FROM Loan l
JOIN Members m ON l.member_id = m.member_id
JOIN Books b ON l.book_id = b.book_id;

-- Find books not returned yet
 SELECT m.name, b.title, l.loan_date
FROM Loan l
JOIN Members m ON l.member_id = m.member_id
JOIN Books b ON l.book_id = b.book_id
WHERE l.return_date IS NULL;

-- count the books each member has borrowed
SELECT m.name, COUNT(l.loan_id) AS total_borrowed
FROM Members m
LEFT JOIN Loan l ON m.member_id = l.member_id
GROUP BY m.member_id;



 

