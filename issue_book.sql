CREATE OR REPLACE PROCEDURE issue_book (
    p_copy_id NUMBER,
    p_member_id NUMBER,
    p_librarian_id NUMBER
) AS
    v_status BOOK_COPY.status%TYPE;
BEGIN
    SELECT status INTO v_status
    FROM BOOK_COPY
    WHERE copy_id = p_copy_id;
    FOR UPDATE;
   
    IF v_status = 'AVAILABLE' THEN
        INSERT INTO ISSUE_TRANSACTION
        VALUES (
            issue_seq.NEXTVAL,
            p_copy_id,
            p_member_id,
            SYSDATE,
            SYSDATE + 14,
            NULL,
            p_librarian_id
        );

        UPDATE BOOK_COPY
        SET status = 'ISSUED'
        WHERE copy_id = p_copy_id;
    ELSE
        RAISE_APPLICATION_ERROR(-20001, 'Book not available');
    END IF;
END;
/





