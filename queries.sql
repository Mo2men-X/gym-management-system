-- A member searching for certain plans that targets a specific muscle.
SELECT name
FROM plans
WHERE main_target_muscle LIKE 'Chest';

-- A member searching for their membership renewal and expiration date.
SELECT first_name, last_name, renewal_date_time, expiry_date_time
FROM trainees AS t
INNER JOIN memberships AS m
ON t.id = m.trainee_id
WHERE trainee_id = (
    SELECT id
    FROM trainees
    WHERE email = 'exampleemail@ginger.com'
    OR phone_number = '+0123456789'
);

-- A member searching for details of some equipments based on their category.
SELECT category, equipment_name, equipment_description, target_muscle
FROM equipments
WHERE category LIKE 'Cabel';

-- Top coaches available based on their years of experience and monthly package.
SELECT CONCAT(first_name, ' ', last_name) AS coach, work_email AS email, phone_number
years_of_experience, gender, specialty, fee_per_month AS monthly_package
FROM coaches AS c
INNER JOIN staff AS s
ON s.id = c.staff_id
ORDER BY years_of_experience DESC, monthly_package DESC;

-- Check current equipments that needs maintenance as soon as possible.
SELECT equipment_name, equipment_description, category, setup_guide
FROM equipments
WHERE under_maintenance = 'Yes';

-- How many active members are on each membership plan with the overall percentages of each plan.
-- Ordered by the highest number of active members and the percentage for each plan.
SELECT membership_plan, COUNT(*) AS no_of_members,
    ((COUNT(*)*100)/(SELECT COUNT(*) FROM memberships)) AS percentage
FROM memberships
GROUP BY membership_plan
ORDER BY no_of_members DESC, percentage DESC;


-- Adding a new staff member.
INSERT INTO staff(first_name, last_name, phone_number, work_email, gender, hire_date_time,
previous_experience, social_security_number, salary, role)
VALUES
('Larry', 'Thomas', '+0123456788', 'example2email@ginger.com', 'Male', CURRENT_TIMESTAMP,
'Professional Player', '111-222-333', 5000, 'Coach');

-- A query transaction for adding a new member.
-- A transaction must be used here as each trainee must also have a corresponding membership. (1 to 1 relationship).
BEGIN TRANSACTION;
INSERT INTO trainees(first_name, last_name, phone_number, email, gender, birth_date)
VALUES
('Larry', 'Thomas', '+0123456789', 'exampleemail@ginger.com', 'Male', '2000-01-01');

INSERT INTO memberships(trainee_id, membership_plan, managing_employee_id, membership_plan_price,
    membership_months_renewed, total, renewal_date_time, expiry_date_time, locker_id, invitations,
    inbody_sessions, sauna_sessions, massage_sessions, spa_sessions, ice_sessions, parking_slots)
VALUES
((
    SELECT id
    FROM trainees
    WHERE first_name = 'Larry'
    AND last_name = 'Thomas'
    AND phone_number = '+0123456789'
), 'Basic', (
    SELECT id
    FROM staff
    WHERE first_name = 'Larry'
    AND last_name = 'Thomas'
    AND phone_number = '+0123456788'
), 2000, 1, 2000, '2000-01-01 10:00:00', '2000-02-01 10:00:00', 1, 0, 0, 0, 0, 0, 0, 0);
COMMIT;

-- Deleting data of members who did not visit the gym for a year and have no ongoing subscription.
-- All other instances of these members are deleted from all tables
-- using the foreign key constraint "ON DELETE CASCADE".
DELETE FROM trainees
WHERE id IN (
    SELECT t.trainee_id
    FROM training AS t
    INNER JOIN memberships AS m
    USING(trainee_id)
    WHERE DATE(CURRENT_TIMESTAMP) - DATE(start_date_time) > 365
    AND CURRENT_TIMESTAMP > expiry_date_time
);
-- Check view of customers' latest expired membership.
SELECT *
FROM expiration_check;

-- Checking recovery sessions, from the recovery_sessions view, in a specific date range.
SELECT *
FROM recovery_sessions
WHERE date BETWEEN '2000-01-01' AND '2000-02-01';

-- Checking expiration of the gym items.
SELECT *
FROM items_expiration;

VACUUM;
