CREATE OR REPLACE TRIGGER calculate_fine
AFTER UPDATE OF return_date ON ISSUE_TRANSACTION
FOR EACH ROW
BEGIN
    IF :NEW.return_date > :NEW.due_date THEN
        INSERT INTO FINE
        VALUES (
            fine_seq.NEXTVAL,
            :NEW.transaction_id,
            (:NEW.return_date - :NEW.due_date) * 5,
            'UNPAID'
        );
    END IF;
END;
/
