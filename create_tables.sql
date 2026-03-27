

CREATE TABLE BOOK (
    book_id NUMBER PRIMARY KEY,
    title VARCHAR2(100) NOT NULL,
    author VARCHAR2(100),
    publisher VARCHAR2(100),
    category VARCHAR2(50),
    isbn VARCHAR2(20) UNIQUE
);

CREATE TABLE BOOK_COPY (
    copy_id NUMBER PRIMARY KEY,
    book_id NUMBER REFERENCES BOOK(book_id),
    status VARCHAR2(20) CHECK (status IN ('AVAILABLE','ISSUED'))
);

CREATE TABLE MEMBER (
    member_id NUMBER PRIMARY KEY,
    name VARCHAR2(100),
    email VARCHAR2(100) UNIQUE,
    phone VARCHAR2(15),
    membership_date DATE,
    member_type VARCHAR2(20) CHECK (member_type IN ('STUDENT','FACULTY'))
);

CREATE TABLE LIBRARIAN (
    librarian_id NUMBER PRIMARY KEY,
    name VARCHAR2(100),
    email VARCHAR2(100) UNIQUE
);

CREATE TABLE ISSUE_TRANSACTION (
    transaction_id NUMBER PRIMARY KEY,
    copy_id NUMBER REFERENCES BOOK_COPY(copy_id),
    member_id NUMBER REFERENCES MEMBER(member_id),
    issue_date DATE,
    due_date DATE,
    return_date DATE,
    librarian_id NUMBER REFERENCES LIBRARIAN(librarian_id)
);

CREATE TABLE FINE (
    fine_id NUMBER PRIMARY KEY,
    transaction_id NUMBER REFERENCES ISSUE_TRANSACTION(transaction_id),
    fine_amount NUMBER(6,2),
    paid_status VARCHAR2(10) CHECK (paid_status IN ('PAID','UNPAID'))
);
