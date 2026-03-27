CREATE OR REPLACE PROCEDURE return_book (
    p_transaction_id NUMBER
) AS
    v_copy_id NUMBER;
BEGIN
    SELECT copy_id INTO v_copy_id
    FROM ISSUE_TRANSACTION
    WHERE transaction_id = p_transaction_id;

    UPDATE ISSUE_TRANSACTION
    SET return_date = SYSDATE
    WHERE transaction_id = p_transaction_id;

    UPDATE BOOK_COPY
    SET status = 'AVAILABLE'
    WHERE copy_id = v_copy_id;
END;
/
