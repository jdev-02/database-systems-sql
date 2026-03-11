CREATE TABLE Messages (
  Message_ID NUMBER PRIMARY KEY,
  Message VARCHAR2(30) NOT NULL
);

CREATE SEQUENCE Messages_seq
  START WITH 1
  INCREMENT BY 1;
  
INSERT INTO Messages (Message_ID, Message)
VALUES (Messages_seq.NEXTVAL, 'First row');

INSERT INTO Messages (Message_ID, Message)
VALUES (Messages_seq.NEXTVAL, 'Second row');

INSERT INTO Messages (Message_ID, Message)
VALUES (Messages_seq.NEXTVAL, 'Third row');

COMMIT;

SELECT * FROM Messages;

UPDATE Messages
SET Message = 'Updated from SQL Dev (run #2)'
WHERE Message_ID = 1;
COMMIT;

SELECT message_id, message
FROM messages
ORDER BY message_id;
UPDATE messages
SET message = 'Updated from SQL Dev (run #2)'
WHERE message_id = 1;

COMMIT;

SELECT * FROM 