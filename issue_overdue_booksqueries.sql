-- Issued books
SELECT b.title, m.name, i.due_date
FROM ISSUE_TRANSACTION i
JOIN BOOK_COPY bc ON i.copy_id = bc.copy_id
JOIN BOOK b ON bc.book_id = b.book_id
JOIN MEMBER m ON i.member_id = m.member_id
WHERE i.return_date IS NULL;

-- Overdue books
SELECT m.name, b.title
FROM ISSUE_TRANSACTION i
JOIN BOOK_COPY bc ON i.copy_id = bc.copy_id
JOIN BOOK b ON bc.book_id = b.book_id
JOIN MEMBER m ON i.member_id = m.member_id
WHERE i.due_date < SYSDATE
AND i.return_date IS NULL;




