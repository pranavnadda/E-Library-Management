CREATE OR REPLACE VIEW available_books AS
SELECT b.title, COUNT(*) AS copies_available
FROM BOOK b
JOIN BOOK_COPY bc ON b.book_id = bc.book_id
WHERE bc.status = 'AVAILABLE'
GROUP BY b.title;
