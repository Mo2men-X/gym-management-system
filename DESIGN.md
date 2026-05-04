# Design Document

By Momen Mohamed Galal

Video overview: <https://youtu.be/yMod-UJLwxY>

## Scope

Gym managment system for collecting all aspects of data in modern a gym, such as: current members, staff, equipment, training sessions log, and more.
* __The scope of the database includes__: people who want to have a membership in the gym, one who is a regular member that has an ongoing subscription, staff and coaches managing the gym, items and workout equipments bought buy the gym, and recorded training logs.
* __The database is out of scope of__: whether members are willing to come back if they have an ongoing membership, how members reach the gym and other marketing strategies, the basic criteria of which a staff member is chosen to represent the gym, and the overall buget and the physical landscape itself of the gym.

## Functional Requirements

This database __supports__:

* Members purchasing a membership under the supervision of a staff member.
* Members reaching out a private trainer — who is also a coach in the gym — by searching the database based on years of experience and price per month.
* Members logging their sessions using their ID cards on entering — or similar.
* Members looking up a certain workout plan in which they can follow for their training session.
* Staff members adding a new purchased item or workout equipment to the database.
* Staff members viewing memberships details and managing them.

This database __does not yet include__:

* Complete details and thorough explanations for all exercises for workout plans.
* Deep analysis and reports for tracking each member's fitness wellbeing, such as: nutrition habits, mental health, focus areas, sleep habits, and — most importanly — during the exercise session.

## Representation

### Entities

This SQLite database includes the following entities:

#### 1. Items


The `items` table includes the following attributes:

* `id`, which represents the unique ID of each item, with an `INTEGER` data type affinity. This column represents the `PRIMARY KEY` of this table as the column uniquely identifies this tables' rows.
* `name`, which represents the name of each item, with a `TEXT` data type affinity. This column is required so we apply the `NOT NULL` constraint to assure each item must have a name. It is also important to strict the number of characters to suit an item name length — 2 to 50 characters — using a `CHECK` constraint.
* `description`, which represents the description — if available — of each item, with a `TEXT` data type affinity. It is also important to strict the number of characters to suit an item description length — up to 1000 characters — using a `CHECK` constraint.
* `gym_equipment`, which represents a flag, whether an item is a gym equipment or not, with a `TEXT` data type affinity. This column is required so we apply the `NOT NULL` constraint to assure each item must have this column. It is also important to strict the input only to correspond to `'Yes'` or `'No'` using a `CHECK` constraint — where `'Yes'` means this item is flagged as a gym equipment and `'No'` means otherwise.
* `managing_employee_id`, which represents the employee ID who is managing and responsible for this particular item, with an `INTEGER` data type affinity. This column represents a `FOREIGN KEY` of this table referencing the `id` column in the `staff` table.
* `quantity`, which represents the number of items purchased, with an `INTEGER` data type affinity. This column is required for costs calculations so we apply the `NOT NULL` constraint to assure each the number of items purchased is present. Perhaps the most common number of items purchased would be 1 item, so we apply `DEFAULT 1` constriant. We cannot have a negative value here, so we apply the `CHECK(quantity > 0)` constraint to make sure it is valid.
* `costs`, which represents the amount payed by the gym for this item, with a `NUMERIC` data type affinity. This column is required for knowing the amount payed by the gym for this item, so we apply the `NOT NULL` constraint to assure each item must have this column. We cannot have a negative value here, so we apply the `CHECK(costs > 0)` constraint to make sure it is valid.
* `acquired_date_time`, which represents the acquired date and time for this item — the time this item is added to our database, with a `NUMERIC` data type affinity as SQLite uses the `NUMERIC` data type for dates and time. This column is required for knowing the exact date and time in which this item is added to our database, so we apply the `NOT NULL` constraint to assure each item must have this column. Perhaps the most logical value for this item is the time which this item is actually added into our database, so we apply `DEFAULT CURRENT_TIMESTAMP` constriant — `CURRENT_TIMESTAMP` is a built-in SQLite keyword which automatically displays the current date and time.
* `expiry_date_time`, which represents the expiration date and time — if available — for this item, with a `NUMERIC` data type affinity.

#### Table-level constraints:

* `PRIMARY KEY`: The `id` column is the primary key of this table, as it uniquely identifies the each row and it cannot be null.
* `FOREIGN KEY`: The `managing_employee_id` column is a foreign key of this table, referencing the column `id` in table `staff`.
* `CHECK`:
    * A check condition assures that `acquired_date_time` column must always be older than `expiry_date_time` column.
    * A check condition, combined with `CASE` statement assures that when the `gym_equipment` column has the value `'Yes'`, then this row must also have a description, that is, a gym equipment must always have a description.

#### 2. Equipments

The `equipments` table includes the following attributes:

* `id`, which represents the unique ID of each equipment ID with an `INTEGER` data type affinity. This column represents the `PRIMARY KEY` of this table as the column uniquely identifies this tables' rows.
* `item_id`, which represents the item ID who for this particular equipment, with an `INTEGER` data type affinity. This column represents a `FOREIGN KEY` of this table referencing the `id` column in the `items` table.
* `equipment_name`, which represents the name of each equipment, with a `TEXT` data type affinity. This column is required so we apply the `NOT NULL` constraint to assure each equipment must have a name. It is also important to strict the number of characters to suit an equipment name length — 2 to 50 characters — using a `CHECK` constraint.
* `equipment_description`, which represents the description of each equipment, with a `TEXT` data type affinity. This column is required so we apply the `NOT NULL` constraint to assure each equipment must have a description. It is also important to strict the number of characters to suit an equipment description length — up to 1000 characters — using a `CHECK` constraint.
* `catigory`, which represents the catigory of each equipment, with a `TEXT` data type affinity. It is also important to strict the number of characters to suit a catigory name length — 2 to 20 characters — using a `CHECK` constraint.
* `target_muscle`, which represents the target muscle of each equipment, with a `TEXT` data type affinity. It is also important to strict the number of characters to suit a muscle name length — 2 to 40 characters — using a `CHECK` constraint.
* `setup_guide` which represents the setup guide — in case of assembling or maintenance — of each equipment, with a `TEXT` data type affinity. It is also important to strict the number of characters to suit an length — up to 1000 characters — using a `CHECK` constraint.
* `under_maintenance` which represents a flag, whether this equipment is under maintenance or not, with a `TEXT` data type affinity. Perhaps the most common state for this equipment is that it is not under maintenance, so we apply `DEFAULT 'No'` constriant. It is also important to strict the input only to correspond to `'Yes'` or `'No'` using a `CHECK` constraint — where `'Yes'` means this item is under maintenance and `'No'` means otherwise.

#### Table-level constraints:

* `PRIMARY KEY`: The `id` column is the primary key of this table, as it uniquely identifies the each row and it cannot be null.
* `FOREIGN KEY`: The `item_id`, `equipment_name`, and `equipment_description` are treated as a composite foreign key of this table, with the `item_id` column referencing the column `id` in table `items`, the `equipment_name` column referencing the column `name` in table `equipments`, and the `equipment_description` column referencing the column `description` in table `equipments`.

#### 3. Memberships

The `memberships` table includes the following attributes:

* `id`, which represents the unique ID of each membership with an `INTEGER` data type affinity. This column represents the `PRIMARY KEY` of this table as the column uniquely identifies this tables' rows.
* `trainee_id`, which represents the trainee ID for this membership, with an `INTEGER` data type affinity. This column is required so we apply the `NOT NULL` constraint to assure each membership is associated with a trainee. This column represents a `FOREIGN KEY` of this table referencing the `id` column in the `trainees` table. This row must be deleted if a trainee is deleted — we cannot have a membership that is associated with nobody, so we apply `ON DELETE CASCADE` in the table-level constraint.
* `membership_plan`, which represents the current membership plan — in this case "Basic", "Premium", "Gold", or "VIP" — this member is having for exactly one month, with a `TEXT` data type affinity. This column is required for membership price calculation, so we apply the `NOT NULL` constraint to assure we have a specific plan here. Perhaps the most common plan is the "Basic" plan, so we apply `DEFAULT 'Basic'` constriant. It is also important to strict the input only to correspond to `'Basic'`, `'Premium'`, `'Gold'`, or `'VIP'` using a `CHECK` constraint.
* `managing_employee_id`, which represents the employee ID who is managing and responsible for this particular membership, with an `INTEGER` data type affinity. This column is required as any membership must be managed by at least one employee, so we apply the `NOT NULL` constraint to assure this plan is being managed by an employee. This column represents a `FOREIGN KEY` of this table referencing the `id` column in the `staff` table.
* `coach_id`, which represents the coach ID of a certain coach. This row will be `NULL` if the owner of this membership has not hired a specific coach for private training, but if the owner actually hired a coach, the ID of that coach is set here, with an `INTEGER` data type affinity. This column represents a `FOREIGN KEY` of this table referencing the `id` column in the `coaches` table.
* `coach_fee_paid`, which represents the amount paid by the trainee to a private coach if the owner of this membership has hired a specific coach for private training, with an `NUMERIC` data type affinity. This column is required for total membership price calculation, if a trainee paid a coach, it is added to the total price, so we apply the `NOT NULL` constraint to assure we always know how much is paid. But what if a member has not hired a coach? They pay nothing extra, so we apply `DEFAULT 0` constriant. We cannot have a negative value here, so we apply the `CHECK(coach_fee_paid >= 0)` constraint to make sure it is valid. We must make sure we do not accidentally make a member pay `0` if the owner has already hired a coach, so we must apply a `CASE` statement in a table-level constraint to make sure: if the member has hired a coach (`coach_id` column is `NOT NULL`), then, they cannot pay `0`, otherwise (`coach_id` column is `NULL`), then `DEFAULT 0` will be set.
* `membership_plan_price`, which represents a price of a certain plan — in this case "Basic", "Premium", "Gold", or "VIP" are the plans available, with an `NUMERIC` data type affinity. This column is required for total membership price calculation, so we apply the `NOT NULL` constraint to assure we know the specific price. We cannot have a negative value here, so we apply the `CHECK(membership_plan_price > 0)` constraint to make sure it is valid.
* `membership_months_renewed`, which represents the number of months renewed per this plan, with an `INTEGER` data type affinity. This column is required for total membership price calculation, so we apply the `NOT NULL` constraint to assure we know the exact number of months. Perhaps the most common number of months renewed would be 1, so we apply `DEFAULT 1` constriant. We cannot have a negative value here, so we apply the `CHECK(membership_months_renewed > 0)` constraint to make sure it is valid.
* `total`, which represents the total amount paid by the trainee for this membership. This column includes: the number of months multipled by the plan type — in this case "Basic", "Premium", "Gold", or "VIP", and the coach fee — which is `0` if no coach is associated. With a `NUMERIC` data type affinity. This column is required for total membership price calculation, so we apply the `NOT NULL` constraint to assure we always know how much is paid. We cannot have a negative value here, so we apply the `CHECK(total > 0)` constraint to make sure it is valid.
* `renewal_date_time`, which represents the renewal date and time for this membership, with a `NUMERIC` data type affinity as SQLite uses the `NUMERIC` data type for dates and time. This column is required for knowing the exact date and time in which this membership is added to our database, so we apply the `NOT NULL` constraint to assure each membership must have this column. Perhaps the most logical value for this membership is the time which this membership is actually added into our database, so we apply `DEFAULT CURRENT_TIMESTAMP` constriant — `CURRENT_TIMESTAMP` is a built-in SQLite keyword which automatically displays the current date and time.
* `expiry_date_time`, which represents the expiry date and time for this membership, with a `NUMERIC` data type affinity as SQLite uses the `NUMERIC` data type for dates and time. This column is required for knowing the exact date and time in which this membership will expire, so we apply the `NOT NULL` constraint to assure each membership must have this column.
* `locker_id`, which represents the ID of a locker — if available with a membership plan — for this trianee, with an `INTEGER` data type affinity. An ID for a locker must always be unique, as one locker cannot be assigned to more than one trainee, so we apply the `UNIQUE` constraint to assure each locker ID cannot be assigned to more than one trainee. We cannot have a negative value here, so we apply the `CHECK(locker_id > 0)` constraint to make sure it is valid.
* `invitations`, which represents the number of invitaions — if available with a membership plan — this trainee has got, with an `INTEGER` data type affinity. This column is required for knowing the number of invitaions this trainee has got, so we apply the `NOT NULL` constraint to assure each trainee must have this column. Perhaps the most common number of invitaions for a trainee would be `0`, so we apply `DEFAULT 0` constriant. We cannot have a negative value here, so we apply the `CHECK(invitations >= 0)` constraint to make sure it is valid.
* `inbody_sessions`, which represents the number of inbody sessions — if available with a membership plan — this trainee has got, with an `INTEGER` data type affinity. This column is required for knowing the number of inbody sessions this trainee has got, so we apply the `NOT NULL` constraint to assure each trainee must have this column. Perhaps the most common number of inbody sessions for a trainee would be `0`, so we apply `DEFAULT 0` constriant. We cannot have a negative value here, so we apply the `CHECK(inbody_sessions >= 0)` constraint to make sure it is valid.
* `sauna_sessions`, which represents the number of sauna sessions — if available with a membership plan — this trainee has got, with an `INTEGER` data type affinity. This column is required for knowing the number of sauna sessions this trainee has got, so we apply the `NOT NULL` constraint to assure each trainee must have this column. Perhaps the most common number of sauna sessions for a trainee would be `0`, so we apply `DEFAULT 0` constriant. We cannot have a negative value here, so we apply the `CHECK(sauna_sessions >= 0)` constraint to make sure it is valid.
* `massage_sessions`, which represents the number of massage sessions — if available with a membership plan — this trainee has got, with an `INTEGER` data type affinity. This column is required for knowing the number of massage sessions this trainee has got, so we apply the `NOT NULL` constraint to assure each trainee must have this column. Perhaps the most common number of massage sessions for a trainee would be `0`, so we apply `DEFAULT 0` constriant. We cannot have a negative value here, so we apply the `CHECK(massage_sessions >= 0)` constraint to make sure it is valid.
* `spa_sessions`, which represents the number of spa sessions — if available with a membership plan — this trainee has got, with an `INTEGER` data type affinity. This column is required for knowing the number of spa sessions this trainee has got, so we apply the `NOT NULL` constraint to assure each trainee must have this column. Perhaps the most common number of spa sessions for a trainee would be `0`, so we apply `DEFAULT 0` constriant. We cannot have a negative value here, so we apply the `CHECK(spa_sessions >= 0)` constraint to make sure it is valid.
* `ice_sessions`, which represents the number of ice sessions — if available with a membership plan — this trainee has got, with an `INTEGER` data type affinity. This column is required for knowing the number of ice sessions this trainee has got, so we apply the `NOT NULL` constraint to assure each trainee must have this column. Perhaps the most common number of ice sessions for a trainee would be `0`, so we apply `DEFAULT 0` constriant. We cannot have a negative value here, so we apply the `CHECK(ice_sessions >= 0)` constraint to make sure it is valid.
* `parking_slots`, which represents the number of parking slots — if available with a membership plan — this trainee has got, with an `INTEGER` data type affinity. This column is required for knowing the number of parking slots this trainee has got, so we apply the `NOT NULL` constraint to assure each trainee must have this column. Perhaps the most common number of parking slots for a trainee would be `0`, so we apply `DEFAULT 0` constriant. We cannot have a negative value here, so we apply the `CHECK(parking_slots >= 0)` constraint to make sure it is valid.

#### Table-level constraints:

* `PRIMARY KEY`: The `id` column is the primary key of this table, as it uniquely identifies the each row and it cannot be null.
* `FOREIGN KEY`:
    * The `managing_employee_id` column is a foreign key of this table, referencing the column `id` in table `staff`.
    * The `trainee_id` column is a foreign key of this table, referencing the column `id` in table `trainees`. __Note__: this constraint also has `ON DELETE CASCADE` which indicated if a trainee got deleted from the primary table (`trainees`), it should be deleted from this table (`memberships`) too.
    * The `coach_id` column is a foreign key of this table, referencing the column `id` in table `coaches`.
* `CHECK`:
    * A check condition, combined with `CASE` statement assures that each membership plan has its own independent price per month — in this case: `'Basic'` for `2000`, `'Premium'` for `3500`, `'Gold'` for `6000`, `'VIP'` for `8000`.
    * A check condition, combined with `CASE` statement assures that when there is a coach ID associated, then the coach fee to pay must not be `0`, this prevents the database from storing any `0` if the trainee hired a coach.
    * A check condition assures that all paid amounts must add up, and all of which must be equal to the column `total`.
    * A check condition assures that `renewal_date_time` column must always be older than `expiry_date_time` column.

#### 4. Staff

The `staff` table includes the following attributes:

* `id`, which represents the unique ID of each staff member with an `INTEGER` data type affinity. This column represents the `PRIMARY KEY` of this table as the column uniquely identifies this tables' rows.
* `first_name`, which represents the first name of each staff member, with a `TEXT` data type affinity. This column is required so we apply the `NOT NULL` constraint to assure each staff member must have a first name. It is also important to strict the number of characters to suit an individual's name length — 2 to 30 characters — using a `CHECK` constraint.
* `last_name`, which represents the last name of each staff member, with a `TEXT` data type affinity. This column is required so we apply the `NOT NULL` constraint to assure each staff member must have a last name. It is also important to strict the number of characters to suit an individual's name length — 2 to 30 characters — using a `CHECK` constraint.
* `phone_number`, which represents the phone number of each staff member, with an `TEXT` data type affinity. This column is required so we apply the `NOT NULL` constraint to assure each staff member must have a phone number. A phone number — in general —  must always be unique, so we apply the `UNIQUE` constraint to assure each phone number cannot be assigned to more than one staff member. It is also important to strict the number of characters to suit a phone number length — 10 to 20 characters inclusive — using a `CHECK` constraint.
* `previous_experience`, which represents the previous experience — if any — of each staff member, with a `TEXT` data type affinity. It is also important to strict the number of characters to suit an length — up to 500 characters — using a `CHECK` constraint.
* `bank_account`, which represents the bank account — if this employee wants their salary automatically deposited to their bank account — of each staff member, with an `TEXT` data type affinity. A bank account — in general —  must always be unique, so we apply the `UNIQUE` constraint to assure each bank account cannot be assigned to more than one staff member. It is also important to strict the number of characters to suit a bank account length — up to 40 characters inclusive — using a `CHECK` constraint.
* `social_security_number`, which represents the social security number of each staff member, with an `TEXT` data type affinity. This column is required so we apply the `NOT NULL` constraint to assure each staff member must have a social security number. A social security number — in general —  must always be unique, so we apply the `UNIQUE` constraint to assure each social security number cannot be assigned to more than one trainee. It is also important to strict the number of characters to suit an social security number length — up to 40 characters inclusive — using a `CHECK` constraint.
* `work_email`, which represents the professional email of each staff member, with an `TEXT` data type affinity. This column is required so we apply the `NOT NULL` constraint to assure each staff member must have an email. An email — in general — must always be unique, so we apply the `UNIQUE` constraint to assure each email cannot be assigned to more than one trainee. It is also important to strict the number of characters to suit a professional email length — 8 to 40 characters inclusive — using a `CHECK` constraint.
* `gender`, which represents the gender of each staff member, with an `TEXT` data type affinity. This column is required so we apply the `NOT NULL` constraint to assure we know each staff member's gender. It is also important to strict the input only to correspond to `'Male'` and `'Female'` using a `CHECK` constraint.
* `salary`, which represents the salary of a staff member, with an `NUMERIC` data type affinity. This column is required, so we apply the `NOT NULL` constraint to assure we know the exact salary given to a staff member. We cannot have a negative value here, so we apply the `CHECK(salary >= 0)` constraint to make sure it is valid. Note: some staff members may be under training, therefore they may not be given any salary, so in this case their salary is `0`.
* `hire_date_time`, which represents the hire date and time for this staff member, with a `NUMERIC` data type affinity as SQLite uses the `NUMERIC` data type for dates and time. This column is required for knowing the exact hire date in which this staff member got hired, so we apply the `NOT NULL` constraint to assure each staff member must have this column. Perhaps the most logical hire date for this member is the time which this member is actually added into our database, so we apply `DEFAULT CURRENT_TIMESTAMP` constriant — `CURRENT_TIMESTAMP` is a built-in SQLite keyword which automatically displays the current date and time.

#### Table-level constraints:

* `PRIMARY KEY`: The `id` column is the primary key of this table, as it uniquely identifies the each row and it cannot be null.

#### 5. Trainees

The `trainees` table includes the following attributes:

* `id`, which represents the unique ID of each trainee with an `INTEGER` data type affinity. This column represents the `PRIMARY KEY` of this table as the column uniquely identifies this tables' rows.
* `first_name`, which represents the first name of each trainee member, with a `TEXT` data type affinity. This column is required so we apply the `NOT NULL` constraint to assure each trainee member must have a first name. It is also important to strict the number of characters to suit an individual's name length — 2 to 30 characters — using a `CHECK` constraint.
* `last_name`, which represents the last name of each trainee member, with a `TEXT` data type affinity. This column is required so we apply the `NOT NULL` constraint to assure each trainee member must have a last name. It is also important to strict the number of characters to suit an individual's name length — 2 to 30 characters — using a `CHECK` constraint.
* `phone_number`, which represents the contact phone number of each trainee member, with an `TEXT` data type affinity. This column is required so we apply the `NOT NULL` constraint to assure each member must have a phone number. A phone number — in general —  must always be unique, so we apply the `UNIQUE` constraint to assure each phone number cannot be assigned to more than one trainee. It is also important to strict the number of characters to suit a phone number length — 10 to 20 characters inclusive — using a `CHECK` constraint.
* `bank_account`, which represents the bank account — if this member wants to add funds for automatic memberships renewal, private coach trainings, etc. — of each trainee member, with an `TEXT` data type affinity. A bank account — in general —  must always be unique, so we apply the `UNIQUE` constraint to assure each bank account cannot be assigned to more than one trainee member. It is also important to strict the number of characters to suit a bank account length — up to 40 characters inclusive — using a `CHECK` constraint.
* `bank_account_password`, which represents the bank account password — if this member already added their bank account (`bank_account` should not be `NULL`) — of each trainee member, with an `TEXT` data type affinity. It is also important to strict the number of characters to suit a bank account password length — up to 40 characters inclusive — using a `CHECK` constraint.
* `email`, which represents the contact email — if available — of each trainee member, with an `TEXT` data type affinity. An email — in general — must always be unique, so we apply the `UNIQUE` constraint to assure each email cannot be assigned to more than one trainee. It is also important to strict the number of characters to suit a contact email length — 8 to 40 characters inclusive — using a `CHECK` constraint.
* `gender`, which represents the gender — if preferred to mention — of each trainee member, with an `TEXT` data type affinity. It is also important to strict the input only to correspond to `'Male'` and `'Female'` using a `CHECK` constraint.
* `birth_date`, which represents the birth date — if preferred to mention —  for this member, with a `NUMERIC` data type affinity as SQLite uses the `NUMERIC` data type for dates and time.
* `workout_goal`, which represents the workout goal — if specified — for this trainee, with a `TEXT` data type affinity. Perhaps the most common goal for any member would be to "stay fit", so we apply `DEFAULT 'Stay Fit'` constriant. It is also important to strict the number of characters to suit a goal length — up to 20 characters — using a `CHECK` constraint.

#### Table-level constraints:

* `PRIMARY KEY`: The `id` column is the primary key of this table, as it uniquely identifies the each row and it cannot be null.
* `CHECK`: check condition assures that both `bank_account`, and `bank_account_password` columns must either both of them exist together or not — you cannot have one of them columns exist alone. This condition is created because some users prefer to pay cash only and do not want to associate their bank accounts, it is up to them.

#### 6. Coaches

The `coaches` table includes the following attributes:

* `id`, which represents the unique ID of each coach with an `INTEGER` data type affinity. This column represents the `PRIMARY KEY` of this table as the column uniquely identifies this tables' rows.
* `staff_id`, which represents the staff ID for this coach, as each coach is essentially a staff member too, with an `INTEGER` data type affinity. This column is required as any coach must also be an employee, so we apply the `NOT NULL` constraint to assure we know who is this employee. This column represents a `FOREIGN KEY` of this table referencing the `id` column in the `staff` table. INTEGER,
* `specialty`, which represents the specialty (the area of focus in which this coach has the most experience in) for this coach, with a `TEXT` data type affinity. If a coach does not have a specific specialty, they are categorized as a "Fitness" coach; any coach must be already familiar with fitness, so we apply `DEFAULT 'Fitness'` constriant. It is also important to strict the number of characters to suit a specialty length — up to 20 characters — using a `CHECK` constraint.
* `fee_per_month`, which represents the charging fees per month this coach offers for their service to a trainee member, with an `NUMERIC` data type affinity. This column is required, so we apply the `NOT NULL` constraint to assure we always know the amount charged by a coach. We cannot have a negative value here, so we apply the `CHECK(fee_per_month >= 0)` constraint to make sure it is valid.
* `years_of_experience`, which represents the years of experience — if any — for this coach, with an `INTEGER` data type affinity. We cannot have a negative value here, so we apply the `CHECK(years_of_experience >= 0)` constraint to make sure it is valid.

#### Table-level constraints:

* `PRIMARY KEY`: The `id` column is the primary key of this table, as it uniquely identifies the each row and it cannot be null.
* `FOREIGN KEY`: The `staff_id` column is foreign key of this table, referencing the column `id` in table `staff`.

#### 7. Plans

The `plans` table includes the following attributes:

* `id`, which represents the unique ID of each workout plan with an `INTEGER` data type affinity. This column represents the `PRIMARY KEY` of this table as the column uniquely identifies this tables' rows.
* `name`, which represents the name of the workout plan, with a `TEXT` data type affinity. This column is required so we apply the `NOT NULL` constraint to assure each plan must have a name. It is also important to strict the number of characters to suit a plan name length — 2 to 30 characters — using a `CHECK` constraint.
* `description`, which represents the description — if available — of each workout plan, with a `TEXT` data type affinity. It is also important to strict the number of characters to suit a plan description length — up to 1000 characters — using a `CHECK` constraint.
* `nutrition_type`, which represents the nutrition type this workout plan needs to follow — if specified, with a `TEXT` data type affinity. Perhaps the most common nutrition type for any plan would be to "Healthy", so we apply `DEFAULT 'Healthy'` constriant. It is also important to strict the number of characters to suit a nutrition type length — 2 to 25 characters — using a `CHECK` constraint.
* `workout_days_per_week`, which represents the number of days in a week a trainee should visit the gym for this workout plan, with an `INTEGER` data type affinity. This column is required so we apply the `NOT NULL` constraint to assure each plan must have a specified number of days. It is also important to strict the input only to include numbers from `1` to `7` inclusive, as these represents the number of days in a week, so we apply a `CHECK` constraint.
* `rest_days_per_week`, which represents the number of days in a week a trainee should take a rest from the gym for this workout plan, with an `INTEGER` data type affinity. This column is required so we apply the `NOT NULL` constraint to assure each plan must have a specified number of rest days. It is also important to strict the input only to include numbers from `1` to `7` inclusive, as these represents the number of days in a week, so we apply a `CHECK` constraint.
* `main_target_muscle`, which represents the main muscle this workout plan tends to targer, with a `TEXT` data type affinity. This column is required as we need to know exactly what muscle is this plan targeting, so we apply the `NOT NULL` constraint to assure each plan must have a target muscle. It is also important to strict the number of characters to suit a muscle name length — 2 to 25 characters — using a `CHECK` constraint.

#### Table-level constraints:

* `PRIMARY KEY`: The `id` column is the primary key of this table, as it uniquely identifies the each row and it cannot be null.
* `CASE`: check condition assures that both the columns `rest_days_per_week`, and `workout_days_per_week` must together always be equal to `7`, as both of them combined should include the number of days of the week.

#### 8. Training

The `training` table includes the following attributes:

* `session_id`, which represents the unique ID of each training session with an `INTEGER` data type affinity. This column represents the `PRIMARY KEY` of this table as the column uniquely identifies this tables' rows.
* `trainee_id`, which represents the trainee ID for this training session — if logged, with an `INTEGER` data type affinity. This column represents a `FOREIGN KEY` of this table referencing the `id` column in the `trainees` table. This row must be deleted if a trainee is deleted — we cannot have a membership that is associated with nobody, so we apply `ON DELETE CASCADE` in the table-level constraint.
* `coach_id`, which represents the coach ID — if hired — of a certain coach. This row will be `NULL` if the owner of this membership has not hired a specific coach for private training, with an `INTEGER` data type affinity. This column represents a `FOREIGN KEY` of this table referencing the `id` column in the `coaches` table.
* `plan_id`, which represents the plan ID of a certain training session, with an `INTEGER` data type affinity. This column represents a `FOREIGN KEY` of this table referencing the `id` column in the `plans` table.
* `trainees_invited`, which represents the number of other participants — who got a free workout session — this member has invited with him/her in this training session, with an `INTEGER` data type affinity. This column is required for knowing the number of invitaions this trainee has consumed from their membership plan, so we apply the `NOT NULL` constraint to assure we know how many invitaions this trainee used. Perhaps the most common number of invitaions in a session is `0`, so we apply `DEFAULT 0` constriant. We cannot have a negative value here, so we apply the `CHECK(invitations >= 0)` constraint to make sure it is valid.
* `inbody_sessions_used`, which represents the number of inbody analysis sessions this member has used in this training session, with an `INTEGER` data type affinity. This column is required for knowing the number of inbody sessions this trainee has consumed from their membership plan, so we apply the `NOT NULL` constraint to assure we know how many inbody sessions this trainee used. Perhaps the most common number of inbody sessions in a training session is `0`, so we apply `DEFAULT 0` constriant. We cannot have a negative value here, so we apply the `CHECK(inbody_sessions_used >= 0)` constraint to make sure it is valid.
* `sauna_sessions_used`, which represents the number of sauna recovery sessions this member has used in this training session, with an `INTEGER` data type affinity. This column is required for knowing the number of sauna sessions this trainee has consumed from their membership plan, so we apply the `NOT NULL` constraint to assure we know how many sauna sessions this trainee used. Perhaps the most common number of sauna sessions in a training session is `0`, so we apply `DEFAULT 0` constriant. We cannot have a negative value here, so we apply the `CHECK(sauna_sessions_used >= 0)` constraint to make sure it is valid.
* `spa_sessions_used`, which represents the number of spa sessions this member has used in this training session, with an `INTEGER` data type affinity. This column is required for knowing the number of spa sessions this trainee has consumed from their membership plan, so we apply the `NOT NULL` constraint to assure we know how many spa sessions this trainee used. Perhaps the most common number of spa sessions in a training session is `0`, so we apply `DEFAULT 0` constriant. We cannot have a negative value here, so we apply the `CHECK(spa_sessions_used >= 0)` constraint to make sure it is valid.
* `massage_sessions_used`, which represents the number of massage sessions this member has used in this training session, with an `INTEGER` data type affinity. This column is required for knowing the number of massage sessions this trainee has consumed from their membership plan, so we apply the `NOT NULL` constraint to assure we know how many massage sessions this trainee used. Perhaps the most common number of massage sessions in a training session is `0`, so we apply `DEFAULT 0` constriant. We cannot have a negative value here, so we apply the `CHECK(massage_sessions_used >= 0)` constraint to make sure it is valid.
* `ice_sessions`, which represents the number of ice recovery sessions this member has used in this training session, with an `INTEGER` data type affinity. This column is required for knowing the number of ice sessions this trainee has consumed from their membership plan, so we apply the `NOT NULL` constraint to assure we know how many ice sessions this trainee used. Perhaps the most common number of ice sessions in a training session is `0`, so we apply `DEFAULT 0` constriant. We cannot have a negative value here, so we apply the `CHECK(ice_sessions_used >= 0)` constraint to make sure it is valid.
* `parked`, which represents whether trainee parked their car in the gym garage during this session or not, with a `TEXT` data type affinity. Perhaps the most common state that a member did not park their car during this session, so we apply `DEFAULT 'No'` constriant. It is also important to strict the input only to correspond to `'Yes'` or `'No'` using a `CHECK` constraint — where `'Yes'` means this this member has parked their car and `'No'` means otherwise.
* `start_date_time`, which represents the start date and time — if logged — for this workout session, with a `NUMERIC` data type affinity as SQLite uses the `NUMERIC` data type for dates and time. Perhaps the most logical start date and time for this member is the time which this session is actually added into our database, so we apply `DEFAULT CURRENT_TIMESTAMP` constriant — `CURRENT_TIMESTAMP` is a built-in SQLite keyword which automatically displays the current date and time.
* `end_date_time`, which represents the end date and time — if logged — for this workout session, with a `NUMERIC` data type affinity as SQLite uses the `NUMERIC` data type for dates and time.

#### Table-level constraints:

* `PRIMARY KEY`: The `session_id` column is the primary key of this table, as it uniquely identifies the each row and it cannot be null.
* `FOREIGN KEY`:
    * The `trainee_id` column is a foreign key of this table, referencing the column `id` in table `trainees`. __Note__: this constraint also has `ON DELETE CASCADE` which indicated if a trainee got deleted from the primary table (`trainees`), it should be deleted from this table (`training`) too.
    * The `coach_id` column is a foreign key of this table, referencing the column `id` in table `coaches`.
    * The `plan_id` column is a foreign key of this table, referencing the column `id` in table `plans`.

### Relationships

![Gym ER Diagram](diagram.png)

As detailed by the diagram:

* __A staff member can manage zero or many items.__ Depending on the role, a staff member manages items, and become responsible for any damages or maintenance this item needs. This relation represents a __`[0:n]`__ relationship.
* __An item is always managed by only one staff member.__ We cannot leave any item unmanaged, all items must be managed and keep track of. This relation represents a __`[1:1]`__ relationship.
* __An item is always either a gym equipment or not.__ We can catigorize items based on logic, items can be a workout item (dumbbells, machines, etc.) or not (decoratives, fans, etc.). This relation represents a __`[0:1]`__ relationship.
* __A gym equipment is always an item.__ We chose to represent workout equipments as an entity for making them easier to manage, as these items represent a major part of any gym. This relation represents a __`[1:1]`__ relationship.
* __A staff member is always either a coach or not.__ Depending on the role, a staff member may be a coach, or any other role. It is important to represent coaches as an entity for making them easier to manage, as coaches are a major part of any gym. This relation represents a __`[0:1]`__ relationship.
* __A coach is always a staff member.__ A coach is a essentially a staff member too, but not necessarily vice versa. This relation represents a __`[1:1]`__ relationship.
* __A staff member can manage zero or many memberships.__ Depending on the role, some staff members may be authorized and be able to manage multiple gym members' memberships at once (managers, supervisors, etc.), or none at all (marketing, gaurd, etc.). Managing a trainee's membership often means to keep track of any inquiries or concerns for a certain member, often includes feedback and back and forth communication between the staff member and the trainee. For example: a staff employee, who manages a certain membership, can send a reminder for a trainee who is associated with that membership, to notify them that their membership has been expired. This relation represents a __`[0:n]`__ relationship.
* __A membership is always managed by only one staff member.__ We cannot leave any membership unmanaged, all items must be managed and keep track of. This relation represents a __`[1:1]`__ relationship.
* __A membership is associated with zero or one coaches.__ A trainee may or may not hire a certain coach for private training, it is up to them. This relation represents a __`[0:1]`__ relationship.
* __A coach is associated with zero or many memberships .__ One gym coach can be hired by none, or multiple, trainees at once for private training. This relation represents a __`[0:n]`__ relationship.
* __A membership is always associated with only one trainee.__ Logically, each membership can only be tied up to one trainee, we cannot have multiple trainees all in one membership. This relation represents a __`[1:1]`__ relationship.
* __A trainee is always associated with one membership.__ Each trainee can only be having one membership, we cannot have multiple memberships for one trainee. This relation represents a __`[1:1]`__ relationship.
* __A trainee trains zero or many trainings.__ One trainee might come to the gym and sign up, their data is recorded in our database, but we do not guarantee if they will ever have at least one training, in this case, perhaps we the employee managing their membership should send them a reminder. This relation represents a __`[0:n]`__ relationship.
* __A training is done by at least one or many trainees.__ A training can be called a training only if someone actually had a training; the trainee is the core entity here, therefore we cannot represent a training with no trainees. This relation represents a __`[1:n]`__ relationship.
* __A coach trains one or many trainings.__ A coach can be called a coach only if they actually ever trained someone before, therefore we cannot represent a coach with no past trainings associated. This relation represents a __`[1:n]`__ relationship.
* __A training is associated with zero or one coach.__ A trainee may or may not hire a certain coach for private training, it is up to them. In a case of no coaches hired, a trainee perform their training alone independent of any coach. This relation represents a __`[0:1]`__ relationship
* __A trianing is always associated with only one plan.__ Each trainee must always follow one plan; a trainee cannot train without a clear plan in mind, also a trainee cannot follow multiple plans at once per training. This relation represents a __`[1:1]`__ relationship.
* __A plan is associated with zero or many trainings.__ A plan can be set, but no trainee actually follows this particular plan, or this plan is followed by multiple trainees at once. This relation represents a __`[0:n]`__ relationship.

## Optimizations

Listed below are the optimizations used in this database:

#### Views

1. __`recovery_sessions`__: outputs the training session ID, member's name, session date, and each recovery session used.

__Reason__: Trainees may ask authorized staff members to look up their number of recovery sessions (e.g. massage sessions, inbody sessions, etc.) used on a certain day. It is important to limit what trainees can see, so this view is implemented only allow permitted data to be seen by the trainees.

2. __`items_expiration`__: outputs the name, description, whether the item is a gym equipment or not, costs of each item, and whether this item has expired or not using dates calculations with `CURRENT_TIMESTAMP`.

__Reason__: On a regular basis, this view is shown to specific authorized employees who can make the right decision (e.g. apply maintenance, dismantle, sell, etc.) on what to do if an item has expired. It is important to focus on the important details that would matter to these employees, and show them what they only need to see.

3. __`expiration_check`__: outputs the trainee ID, employee managing this membership — most probably the manager, membership plan (e.g. "Basic", "Premium", "Gold", or "VIP"), number of months renewed, renewal date, expiry date of the last membership a trainee has activated, in other words, ignores all past memberships and only checks the current active — or in somecases inactive — memberships, and whether or not this current memership has expired or is still ongoing using dates calculations with `CURRENT_TIMESTAMP`.

__Reason__: This is perhaps one of the most importnant queries that runs very frequently on this database; it ensures if a membership for a specific trainee has expired or not. This view is shown to specific authorized employees who can make the right decision (e.g. notify them, automatic renewal if authorized, etc.) on what to do if a trainee got their membership expired.

#### Indexes

1. __`plans_index`__: used on columns `name`, and `main_target_muscle` on table `plans`.

__Reason__: apply faster searching on the `plans` table. A member often searches for certain plans or the main target muscle by these columns, they might want to see the name, exact description, and the main target muscle this plan focuses on.

2. __`memberships_index`__: used on columns `trainee_id`, `renewal_date_time`, and `expiry_date_time` on table `memberships`.

__Reason__: apply faster searching on the `memberships` table. A member often searches for their membership renewal and expiration date as they want to get a reminder of when would their membership expire, thus they might reference these columns on their search.

3. __`trainees_index`__: used on columns `first_name`, `last_name`, and `phone_number` on table `trainees`.

__Reason__: apply faster searching on the `trainees` table. A member often look up their information using these columns.

4. __`catigory_equipments`__: used on column `catigory` on table `equipments`.

__Reason__: apply faster searching on the `equipments` table. A member often wants to know some details of some equipments based on their catigory.

5. __`costs_items`__: used on columns `name`, `costs`, and `acquired_date_time` on table `items`.

__Reason__: apply faster searching on the `items` table. This optimization is crucial for authorized staff members as they always tend to revise, analyse, and search each item very frequently.

6. __`training_index`__: used on columns `trainee_id`, `coach_id`, and `start_date_time` on table `training`.

__Reason__: apply faster searching on the `training` table. Trainees asks authorized staff members to look up their logs data, perhaps to check the number of recovery sessions (e.g. massage sessions, inbody sessions, etc.) used on a certain day.

7. __`coaches_index`__: used on columns `specialty`, and `fee_per_month` on table `coaches`.

__Reason__: apply faster searching on the `coaches` table. Members can find coaches available for private training based on their specialty and fee per month.


#### Vacuuming

__`VACUUM;`__ queries are included in both `schema.sql`, and `queries.sql` at the very end of the files, to always optimize the memory usage of each file.

## Limitations

* This database does not yet have a detailed "exercises" section, where each trainee can view all workout exercises in details, and which exercises to follow and preform in the most optimal way.
* This database does not yet have a detailed "muscles" section, where each trainee can view all boy muscles details, and know how to develop each muscle in the most optimal way.
* This database does not yet have withdraw or deposite functions, where any can be changed from associated bank account.
* This database might not be able to represent a "balance" feature very well, where a trainee can deposite funds — cash or bank transactions — that can facilitate the memberships renewals, as well as other products that are available for purchase within the gym itself, such as: supplements, protien bars, equipments, etc.
