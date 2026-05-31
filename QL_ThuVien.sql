CREATE DATABASE library_management;
CREATE SCHEMA library;
CREATE TABLE Genre(
    Genre_id SERIAL PRIMARY KEY ,
    Genre_name VARCHAR(30),
    describe VARCHAR(50)
);
CREATE TABLE Authors(
    Author_id SERIAL PRIMARY KEY ,
    Author_name VARCHAR(50),
    biography VARCHAR(100)
);
CREATE TABLE Books(
    Book_id SERIAL PRIMARY KEY ,
    Genre_id INT NOT NULL ,
    ISBN VARCHAR(20) NOT NULL UNIQUE ,
    Titile VARCHAR(50),
    Year_of_manufacture INT CHECK ( Year_of_manufacture>0 ),
    Publisher VARCHAR(50),
    FOREIGN KEY (Genre_id) REFERENCES Genre(Genre_id)
);
CREATE TABLE Role_of_the_Author(
    Book_id SERIAL,
    Author_id SERIAL,
    Role VARCHAR(50),
    PRIMARY KEY (Book_id,Author_id),
    FOREIGN KEY (Book_id) REFERENCES Books(Book_id),
    FOREIGN KEY (Author_id) REFERENCES  Authors(Author_id)
);
CREATE TABLE Users(
    User_id SERIAL PRIMARY KEY ,
    Fullname VARCHAR(50) NOT NULL ,
    email VARCHAR(50) NOT NULL UNIQUE ,
    NumberPhone INT,
    birth_date DATE,
    Address VARCHAR(50),
    Status varchar(50) check ( Status in ('active', 'inactive') ),
    Create_date DATE
);
CREATE TABLE Borrowing_slip(
    Slip_id SERIAL PRIMARY KEY ,
    User_id INT NOT NULL ,
    Borrow_date DATE,
    Due_date DATE CHECK ( Due_date>=Borrow_date ),
    FOREIGN KEY (User_id) REFERENCES Users(User_id)
);

CREATE TABLE BorrowingSlipDetails(
    Book_id INT,
    Slip_id INT,
    ActualReturnDate DATE,
    BookStatus VARCHAR(50),
    PRIMARY KEY (Book_id,Slip_id),
    FOREIGN KEY (Book_id) REFERENCES Books(Book_id),
    FOREIGN KEY (Slip_id) REFERENCES Borrowing_slip(Slip_id)
);
