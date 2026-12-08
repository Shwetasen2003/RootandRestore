/*
-- 1. Create the clinic_slots table
CREATE TABLE IF NOT EXISTS clinic_slots (
    slot_id SERIAL UNIQUE,
    slot_date DATE NOT NULL,
    slot_time TIME NOT NULL,
    CONSTRAINT clinic_slots_pkey PRIMARY KEY (slot_id),
    CONSTRAINT unique_date_time UNIQUE (slot_date, slot_time)
);

-- 2. Insert appointment slots for six months
-- From today through six months from today
-- Monday to Friday only

INSERT INTO clinic_slots (slot_date, slot_time)
SELECT
    d::DATE AS slot_date,
    t::TIME AS slot_time
FROM generate_series(
    CURRENT_DATE,
    (CURRENT_DATE + INTERVAL '6 months')::DATE,
    INTERVAL '1 day'
) AS dates(d)
CROSS JOIN (
    VALUES
        ('09:00'::TIME),
        ('10:00'::TIME),
        ('11:00'::TIME),
        ('12:00'::TIME),
        ('14:00'::TIME),
        ('15:00'::TIME),
        ('16:00'::TIME)
) AS times(t)
WHERE EXTRACT(ISODOW FROM d) BETWEEN 1 AND 5
ON CONFLICT (slot_date, slot_time) DO NOTHING;

-- 3. Verify inserted data
SELECT *
FROM clinic_slots
ORDER BY slot_date, slot_time;



-- 2. Create the hair_treatments table
CREATE TABLE IF NOT EXISTS hair_treatments (
    treatment_name VARCHAR(150) PRIMARY KEY,
    price NUMERIC(10,2) NOT NULL CHECK (price >= 0),
    duration_minutes INTEGER NOT NULL CHECK (duration_minutes > 0),
    description TEXT NOT NULL
);

-- 2. Insert sample hair treatment data
INSERT INTO hair_treatments
    (treatment_name, price, duration_minutes, description)
VALUES
    (
        'PRP Hair Therapy',
        5000.00,
        60,
        'A platelet-rich plasma treatment designed to support hair growth. Suitability should be assessed by a qualified clinician.'
    ),
    (
        'FUE hair transplant',
        3500.00,
        45,
        'A scalp treatment involving targeted delivery of selected substances. Treatment suitability depends on clinical assessment.'
    ),
    (
        'Scalp health therapy',
        1000.00,
        30,
        'A consultation to discuss hair loss, transplant suitability, expected results, and treatment options.'
    ),
    (
        'Medical hair-loss care',
        2500.00,
        30,
        'A low-level light therapy session intended to support hair growth in suitable patients.'
    ),
    (
        'Hair & Scalp consultation',
        1500.00,
        30,
        'A scalp care session focused on scalp cleansing and addressing selected scalp concerns.'
    ),
    (
        'Low-level laser therapy',
        4000.00,
        20,
        'A consultation to assess hair fall concerns and discuss possible causes and next steps.'
    ),
     (
        'Hair Fall Consultation',
        500.00,
        20,
        'A consultation to assess hair fall concerns and discuss possible causes and next steps.'
    ),
	(
        'FUT hair transplant',
        15000.00,
        20,
        'A consultation to assess hair fall concerns and discuss possible causes and next steps.'
    ),
	 (
        'Scalp Micropigmentation',
        10000.00,
        20,
        'A consultation to assess hair fall concerns and discuss possible causes and next steps.'
    )
ON CONFLICT (treatment_name) DO NOTHING;

-- 3. Verify the data
SELECT
    treatment_name,
    price,
    duration_minutes,
    description
FROM hair_treatments
ORDER BY treatment_name;



-- 1. Create booked_appointments table
CREATE TABLE IF NOT EXISTS booked_appointments (
    booking_id SERIAL UNIQUE PRIMARY KEY,
    slot_id INTEGER NOT NULL,
    name VARCHAR(150) NOT NULL,
    email VARCHAR(255) NOT NULL,
    phone_no VARCHAR(20) NOT NULL,
    treatment_name VARCHAR(150) NOT NULL,
    slot_date DATE NOT NULL,
    slot_time TIME NOT NULL,
    booking_status VARCHAR(20) NOT NULL DEFAULT 'Booked'
        CHECK (booking_status IN ('Booked', 'Cancelled', 'Completed'))
);

-- 2. Prevent two active bookings for the same slot
CREATE UNIQUE INDEX IF NOT EXISTS unique_active_appointment_slot
ON booked_appointments (slot_id)
WHERE booking_status = 'Booked';

-- 3. Connect slot_id to clinic_slots
ALTER TABLE booked_appointments
ADD CONSTRAINT fk_appointment_slot
FOREIGN KEY (slot_id)
REFERENCES clinic_slots(slot_id);

-- 4. Connect treatment_name to hair_treatments
ALTER TABLE booked_appointments
ADD CONSTRAINT fk_appointment_treatment
FOREIGN KEY (treatment_name)
REFERENCES hair_treatments(treatment_name);
*/

select * from booked_appointments;