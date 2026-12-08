CREATE TABLE job_applied(
    job_id INT,
    application_sent_date DATE,
    custom_resume BOOLEAN,
    resume_file_name VARCHAR(255),
    cover_letter_sent BOOLEAN,
    cover_letter_file_name VARCHAR(255),
    status VARCHAR(50)
    );

INSERT INTO job_applied (job_id, application_sent_date, custom_resume, resume_file_name,
 cover_letter_sent, cover_letter_file_name, status)
 VALUES (1, '2023-01-15', TRUE, 'resume_1.pdf', TRUE, 'cover_letter_1.pdf', 'Applied'),
        (2, '2023-02-20', FALSE, 'resume_2.pdf', FALSE, NULL, 'Applied'),   
        (3, '2023-03-10', TRUE, 'resume_3.pdf', TRUE, 'cover_letter_3.pdf', 'Interview Scheduled'),
        (4, '2023-04-05', FALSE, 'resume_4.pdf', FALSE, NULL, 'Rejected'),
        (5, '2023-05-12', TRUE, 'resume_5.pdf', TRUE, 'cover_letter_5.pdf', 'Offer Received');

ALTER TABLE job_applied
ADD contact VARCHAR(50);

ALTER TABLE job_applied
RENAME COLUMN contact TO contact_Name;

UPDATE job_applied
SET contact_name='John Doe'
WHERE job_id=1;

UPDATE job_applied
SET contact_name='Mr Beast'
WHERE job_id=2;

UPDATE job_applied
SET contact_name='Aravind Sha'
WHERE job_id=3;

ALTER TABLE job_applied
DROP COLUMN contact_name;

DROP TABLE job_applied;

SELECT * FROM job_applied;