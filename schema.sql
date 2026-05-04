-- List of all items the gym owns.
CREATE TABLE items (
    id INTEGER,
    name TEXT NOT NULL CHECK(LENGTH(name) BETWEEN 2 AND 50),
    description TEXT CHECK(LENGTH(description) <= 1000),
    gym_equipment TEXT NOT NULL CHECK(gym_equipment IN('Yes', 'No')),
    managing_employee_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL DEFAULT 1 CHECK(quantity > 0),
    costs NUMERIC NOT NULL CHECK(costs > 0),
    acquired_date_time NUMERIC NOT NULL DEFAULT CURRENT_TIMESTAMP,
    expiry_date_time NUMERIC,
    PRIMARY KEY(id),
    FOREIGN KEY(managing_employee_id) REFERENCES staff(id),
    CHECK(acquired_date_time < expiry_date_time),
    CHECK(
        CASE
        WHEN gym_equipment = 'Yes' THEN description NOT NULL
        END
    )
);
-- List of all workout equipments the gym owns.
CREATE TABLE equipments (
    id INTEGER,
    item_id INTEGER,
    equipment_name TEXT NOT NULL CHECK(LENGTH(equipment_name) BETWEEN 2 AND 50),
    equipment_description TEXT NOT NULL CHECK(LENGTH(equipment_description) <= 1000),
    category TEXT CHECK(LENGTH(category) BETWEEN 2 AND 20),
    target_muscle TEXT CHECK(LENGTH(target_muscle) BETWEEN 2 AND 40),
    setup_guide TEXT CHECK(LENGTH(setup_guide) <= 1000),
    under_maintenance TEXT DEFAULT 'No' CHECK(under_maintenance IN('Yes', 'No')),
    PRIMARY KEY(id),
    FOREIGN KEY(item_id, equipment_name, equipment_description) REFERENCES items(id, name, description) ON DELETE CASCADE
);
-- Memberships table for all members' memberships details.
CREATE TABLE memberships (
    id INTEGER,
    trainee_id INTEGER NOT NULL,
    membership_plan TEXT NOT NULL DEFAULT 'Basic' CHECK(membership_plan IN('Basic', 'Premium', 'Gold', 'VIP')),
    managing_employee_id INTEGER NOT NULL,
    coach_id INTEGER,
    coach_fee_paid NUMERIC NOT NULL DEFAULT 0 CHECK(coach_fee_paid >= 0),
    membership_plan_price NUMERIC NOT NULL CHECK(membership_plan_price > 0),
    membership_months_renewed INTEGER NOT NULL DEFAULT 1 CHECK(membership_months_renewed > 0),
    total NUMERIC NOT NULL CHECK(total > 0),
    renewal_date_time NUMERIC NOT NULL DEFAULT CURRENT_TIMESTAMP,
    expiry_date_time NUMERIC NOT NULL,
    locker_id INTEGER UNIQUE CHECK(locker_id > 0),
    invitations INTEGER NOT NULL DEFAULT 0 CHECK(invitations >= 0),
    inbody_sessions INTEGER NOT NULL DEFAULT 0 CHECK(inbody_sessions >= 0),
    sauna_sessions INTEGER NOT NULL DEFAULT 0 CHECK(sauna_sessions >= 0),
    massage_sessions INTEGER NOT NULL DEFAULT 0 CHECK(massage_sessions >= 0),
    spa_sessions INTEGER NOT NULL DEFAULT 0 CHECK(spa_sessions >= 0),
    ice_sessions INTEGER NOT NULL DEFAULT 0 CHECK(ice_sessions >= 0),
    parking_slots INTEGER NOT NULL DEFAULT 0 CHECK(parking_slots >= 0),
    PRIMARY KEY(id),
    FOREIGN KEY(managing_employee_id) REFERENCES staff(id),
    FOREIGN KEY(trainee_id) REFERENCES trainees(id) ON DELETE CASCADE,
    FOREIGN KEY(coach_id) REFERENCES coaches(id),
    CHECK(
        CASE
        WHEN membership_plan = 'Basic' THEN membership_plan_price = 2000
        WHEN membership_plan = 'Premium' THEN membership_plan_price = 3500
        WHEN membership_plan = 'Gold' THEN membership_plan_price = 6000
        WHEN membership_plan = 'VIP' THEN membership_plan_price = 8000
        END
    ),
    CHECK(
        CASE
        WHEN coach_id IS NOT NULL THEN coach_fee_paid <> 0
        END
    ),
    CHECK((coach_fee_paid + (membership_months_renewed * membership_plan_price)) = total),
    CHECK(expiry_date_time > renewal_date_time)
);
-- Details of staff currently working at the gym.
CREATE TABLE staff (
    id INTEGER,
    first_name TEXT NOT NULL CHECK(LENGTH(first_name) BETWEEN 2 AND 30),
    last_name TEXT NOT NULL CHECK(LENGTH(last_name) BETWEEN 2 AND 30),
    phone_number TEXT NOT NULL UNIQUE CHECK(LENGTH(phone_number) BETWEEN 10 AND 20),
    previous_experience TEXT CHECK(LENGTH(previous_experience) BETWEEN 2 AND 500),
    bank_account TEXT UNIQUE CHECK(LENGTH(bank_account) BETWEEN 1 AND 40),
    social_security_number TEXT NOT NULL UNIQUE CHECK(LENGTH(social_security_number) BETWEEN 1 AND 40),
    work_email TEXT NOT NULL UNIQUE CHECK(LENGTH(work_email) BETWEEN 8 AND 40),
    gender TEXT NOT NULL CHECK(gender IN('Male', 'Female')),
    salary NUMERIC NOT NULL CHECK(salary >= 0),
    hire_date_time NUMERIC NOT NULL DEFAULT CURRENT_TIMESTAMP,
    role TEXT NOT NULL CHECK(role IN('Coach', 'Trainer', 'Supervisor', 'Manager', 'Marketing', 'Cleansing', 'Guide', 'Recovery', 'Gaurd', 'Cashier', 'Data Analyst')),
    PRIMARY KEY(id)
);
-- Names of all the current members.
CREATE TABLE trainees (
    id INTEGER,
    first_name TEXT NOT NULL CHECK(LENGTH(first_name) BETWEEN 2 AND 30),
    last_name TEXT NOT NULL CHECK(LENGTH(last_name) BETWEEN 2 AND 30),
    phone_number TEXT NOT NULL UNIQUE CHECK(LENGTH(phone_number) BETWEEN 10 AND 20),
    bank_account TEXT UNIQUE CHECK(LENGTH(bank_account) BETWEEN 1 AND 40),
    bank_account_password TEXT CHECK(LENGTH(bank_account) BETWEEN 1 AND 40),
    email TEXT UNIQUE CHECK(LENGTH(email) BETWEEN 8 AND 40),
    gender TEXT CHECK(gender IN('Male', 'Female')),
    birth_date NUMERIC,
    workout_goal TEXT DEFAULT 'Stay Fit' CHECK(LENGTH(workout_goal) <= 20),
    PRIMARY KEY(id),
    CHECK(
        (bank_account IS NULL AND bank_account_password IS NULL)
        OR
        (bank_account IS NOT NULL AND bank_account_password IS NOT NULL)
    )
);
-- Current coaches at the gym.
CREATE TABLE coaches (
    id INTEGER,
    staff_id INTEGER NOT NULL,
    specialty TEXT DEFAULT 'Fitness' CHECK(LENGTH(specialty) BETWEEN 2 AND 20),
    fee_per_month NUMERIC NOT NULL CHECK(fee_per_month >= 0),
    years_of_experience INTEGER CHECK(years_of_experience >= 0),
    PRIMARY KEY(id),
    FOREIGN KEY(staff_id) REFERENCES staff(id) ON DELETE CASCADE
);
-- Gym plans the trainees can follow for thier workout.
CREATE TABLE plans (
    id INTEGER,
    name TEXT NOT NULL CHECK(LENGTH(name) BETWEEN 2 AND 30),
    description TEXT CHECK(LENGTH(description) <= 1000),
    nutrition_type TEXT DEFAULT 'Healthy' CHECK(LENGTH(nutrition_type) BETWEEN 2 AND 25),
    workout_days_per_week INTEGER NOT NULL CHECK(workout_days_per_week BETWEEN 1 AND 7),
    rest_days_per_week INTEGER NOT NULL CHECK(rest_days_per_week BETWEEN 1 AND 7),
    main_target_muscle TEXT NOT NULL CHECK(LENGTH(main_target_muscle) BETWEEN 2 AND 25),
    PRIMARY KEY(id),
    CHECK(rest_days_per_week + workout_days_per_week = 7)
);
-- Training table represents a workout for one trainee in a specific day.
CREATE TABLE training (
    session_id INTEGER,
    trainee_id INTEGER,
    coach_id INTEGER,
    plan_id INTEGER NOT NULL,
    trainees_invited INTEGER NOT NULL DEFAULT 0 CHECK(trainees_invited >= 0),
    inbody_sessions_used INTEGER NOT NULL DEFAULT 0 CHECK(inbody_sessions_used >= 0),
    sauna_sessions_used INTEGER NOT NULL DEFAULT 0 CHECK(sauna_sessions_used >= 0),
    spa_sessions_used INTEGER NOT NULL DEFAULT 0 CHECK(spa_sessions_used >= 0),
    massage_sessions_used INTEGER NOT NULL DEFAULT 0 CHECK(massage_sessions_used >= 0),
    ice_sessions INTEGER NOT NULL DEFAULT 0 CHECK(ice_sessions >= 0),
    parked TEXT DEFAULT 'No' CHECK(parked IN('Yes', 'No')),
    start_date_time NUMERIC DEFAULT CURRENT_TIMESTAMP,
    end_date_time NUMERIC,
    PRIMARY KEY(session_id),
    FOREIGN KEY(trainee_id) REFERENCES trainees(id) ON DELETE CASCADE,
    FOREIGN KEY(coach_id) REFERENCES coaches(id),
    FOREIGN KEY(plan_id) REFERENCES plans(id)
);
-- A view of all recovery sessions used.
CREATE VIEW recovery_sessions AS
SELECT session_id, CONCAT(first_name, ' ', last_name) AS member, start_date_time AS date,
inbody_sessions_used, sauna_sessions_used, spa_sessions_used,
massage_sessions_used, ice_sessions
FROM training AS n
INNER JOIN trainees AS t
ON n.trainee_id = t.id;

-- A view of expiration of the gym items.
CREATE VIEW items_expiration AS
SELECT name, description, gym_equipment, costs,
    CASE
    WHEN CURRENT_TIMESTAMP >= expiry_date_time THEN 'Yes'
    ELSE 'No'
    END AS expired
FROM items;

-- A view for checking customers' latest expired membership.
CREATE VIEW expiration_check AS
SELECT m1.trainee_id, managing_employee_id, membership_plan,
membership_months_renewed, renewal_date_time, m1.expiry_date_time,
CASE
    WHEN CURRENT_TIMESTAMP > m1.expiry_date_time THEN 'Yes'
    ELSE 'No'
    END AS expired
FROM memberships AS m1
INNER JOIN (
    SELECT trainee_id, MAX(expiry_date_time) AS expiry_date_time
    FROM memberships
    GROUP BY trainee_id
    ) AS m2
USING(trainee_id, expiry_date_time)
ORDER BY expired DESC, m1.expiry_date_time DESC;

-- Indexes for name, and main_target_muscle columns for faster plans searching.
CREATE INDEX plans_index
ON plans(name, main_target_muscle);

-- Indexes for trainee_id, renewal_date_time, and expiry_date_time columns for faster memberships searching.
CREATE INDEX memberships_index
ON memberships(trainee_id, renewal_date_time, expiry_date_time);

-- Indexes for first_name, last_name and phone_number columns for faster trainees searching.
CREATE INDEX trainees_index
ON trainees(first_name, last_name, phone_number);

-- Index for category column for faster equipments searching.
CREATE INDEX category_equipments
ON equipments(category);

-- Indexes for name, acquired_date_time, and costs column for faster items searching.
CREATE INDEX costs_items
ON items(name, costs, acquired_date_time);

-- Indexes for trainee_id, coach_id, and start_date_time columns for faster training searching.
CREATE INDEX training_index
ON training(trainee_id, coach_id, start_date_time);

-- Indexes for specialty and fee_per_month columns for faster coaches searching.
CREATE INDEX coaches_index
ON coaches(specialty, fee_per_month);

VACUUM;
