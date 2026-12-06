DROP DATABASE IF EXISTS barangay_medical_clinic;
CREATE DATABASE barangay_medical_clinic;
USE barangay_medical_clinic;

-- 1. DEPARTMENTS
CREATE TABLE departments (
  department_id INT AUTO_INCREMENT PRIMARY KEY,
  department_name VARCHAR(100) NOT NULL,
  location_room VARCHAR(50) NOT NULL,
  contact_ext VARCHAR(20),
  status VARCHAR(20) DEFAULT 'Active'
);

INSERT INTO departments VALUES
(1, 'General Medicine', 'Room 101 - Ground Floor', '101', 'Active'),
(2, 'Maternal & Child Health', 'Room 102 - Ground Floor', '102', 'Active'),
(3, 'Dental Care', 'Room 103 - Ground Floor', '103', 'Active'),
(4, 'Immunization & Vaccination', 'Room 104 - Ground Floor', '104', 'Active'),
(5, 'Laboratory & Diagnostics', 'Room 105 - Ground Floor', '105', 'Active');

-- 2. ROLES
CREATE TABLE roles (
  role_id INT AUTO_INCREMENT PRIMARY KEY,
  role_name VARCHAR(80) NOT NULL,
  description VARCHAR(255) NOT NULL,
  base_salary DECIMAL(10,2) NOT NULL
);

INSERT INTO roles VALUES
(1, 'Clinic Physician', 'Leads patient consultations, diagnoses, prescriptions, and hospital referrals', 48000.00),
(2, 'Registered Nurse', 'Assists consultations, records vital signs, and administers immunizations', 28000.00),
(3, 'Barangay Midwife', 'Provides prenatal, maternal, postnatal, and child wellness services', 24000.00),
(4, 'Medical Technologist', 'Performs basic laboratory tests and diagnostic specimen analysis', 26000.00),
(5, 'Barangay Health Worker', 'Handles patient intake, records, pharmacy dispensing, and community outreach', 14000.00);

-- 3. SUPPLIERS
CREATE TABLE suppliers (
  supplier_id INT AUTO_INCREMENT PRIMARY KEY,
  supplier_name VARCHAR(120) NOT NULL,
  contact_person VARCHAR(100) NOT NULL,
  phone VARCHAR(30) NOT NULL,
  email VARCHAR(100),
  address VARCHAR(200) NOT NULL
);

INSERT INTO suppliers VALUES
(1, 'Central Visayas Pharma Distributors', 'Ramon Villanueva', '0917-412-8801', 'orders@cvpharma.ph', 'C.P.G. Avenue, Tagbilaran City, Bohol'),
(2, 'Bohol Medical & Lab Supplies Inc.', 'Clarissa Mendoza', '0918-550-2214', 'sales@boholmedlab.ph', 'Calceta Street, Tagbilaran City, Bohol'),
(3, 'Provincial Health Office Supply Depot', 'Engr. Noel Bautista', '038-411-3092', 'supply@boholpho.gov.ph', 'New Capitol Site, Tagbilaran City, Bohol'),
(4, 'Visayan Vaccine & Cold Chain Corp.', 'Marites Soriano', '0920-784-1190', 'coldchain@visvac.ph', 'Mandaue City, Cebu'),
(5, 'Island Care Dental & Clinic Essentials', 'Jerick Tan', '0917-633-4902', 'support@islandcare.ph', 'Talibon Public Market Road, Talibon, Bohol');

-- 4. STAFF (Connects to: roles, departments)
CREATE TABLE staff (
  staff_id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(60) NOT NULL,
  last_name VARCHAR(60) NOT NULL,
  role_id INT NOT NULL,
  department_id INT NOT NULL,
  license_number VARCHAR(50),
  phone VARCHAR(30) NOT NULL,
  email VARCHAR(100),
  hire_date DATE NOT NULL,
  status VARCHAR(20) DEFAULT 'Active',
  FOREIGN KEY (role_id) REFERENCES roles(role_id),
  FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

INSERT INTO staff VALUES
(1, 'Elena', 'Reyes', 1, 1, 'PRC-MD-0084521', '0917-201-3341', 'elena.reyes@brgyclinic.ph', '2021-03-15', 'Active'),
(2, 'Marco', 'Dela Cruz', 2, 4, 'PRC-RN-0492187', '0918-334-9012', 'marco.delacruz@brgyclinic.ph', '2022-06-01', 'Active'),
(3, 'Lorna', 'Garcia', 3, 2, 'PRC-RM-0194823', '0919-552-7740', 'lorna.garcia@brgyclinic.ph', '2020-08-10', 'Active'),
(4, 'Paulo', 'Navarro', 4, 5, 'PRC-RMT-0318290', '0917-845-1129', 'paulo.navarro@brgyclinic.ph', '2023-01-20', 'Active'),
(5, 'Grace', 'Bautista', 5, 1, 'BHW-2021-014', '0927-619-4482', 'grace.bautista@brgyclinic.ph', '2021-09-05', 'Active');

-- 5. PATIENTS
CREATE TABLE patients (
  patient_id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(60) NOT NULL,
  last_name VARCHAR(60) NOT NULL,
  date_of_birth DATE NOT NULL,
  gender VARCHAR(15) NOT NULL,
  blood_type VARCHAR(10) DEFAULT 'Unknown',
  phone VARCHAR(30),
  purok_address VARCHAR(180) NOT NULL,
  philhealth_no VARCHAR(30),
  emergency_contact VARCHAR(120) NOT NULL,
  registered_date DATE NOT NULL
);

INSERT INTO patients VALUES
(1, 'Juan', 'Santos', '1985-04-12', 'Male', 'O+', '0917-512-0901', 'Purok 1, Barangay Poblacion', 'PH-12-084920112-4', 'Maria Santos (0917-512-0902)', '2025-01-10'),
(2, 'Ana', 'Mendoza', '1994-09-25', 'Female', 'A+', '0918-621-3345', 'Purok 3, Barangay San Jose', 'PH-12-093817264-1', 'Carlo Mendoza (0918-621-3346)', '2025-02-14'),
(3, 'Roberto', 'Lim', '1968-11-03', 'Male', 'B+', '0920-441-7821', 'Purok 2, Barangay Poblacion', 'PH-12-054192837-8', 'Teresa Lim (0920-441-7822)', '2025-03-02'),
(4, 'Sofia', 'Torres', '2021-07-19', 'Female', 'O+', '0927-889-1204', 'Purok 5, Barangay San Isidro', 'PH-12-119283746-3', 'Liza Torres (0927-889-1204)', '2025-04-18'),
(5, 'Danilo', 'Ramos', '1979-02-28', 'Male', 'AB+', '0916-773-5510', 'Purok 4, Barangay Bagacay', 'PH-12-071829345-9', 'Nora Ramos (0916-773-5511)', '2025-05-22');

-- 6. MEDICINES (Connects to: suppliers)
CREATE TABLE medicines (
  medicine_id INT AUTO_INCREMENT PRIMARY KEY,
  generic_name VARCHAR(100) NOT NULL,
  brand_name VARCHAR(100),
  dosage_form VARCHAR(50) NOT NULL,
  strength VARCHAR(40) NOT NULL,
  stock_quantity INT DEFAULT 0,
  unit_price DECIMAL(8,2) NOT NULL,
  expiry_date DATE NOT NULL,
  supplier_id INT NOT NULL,
  FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id)
);

INSERT INTO medicines VALUES
(1, 'Paracetamol', 'Biogesic', 'Tablet', '500mg', 450, 4.50, '2027-08-31', 1),
(2, 'Amoxicillin', 'Amoxil', 'Capsule', '500mg', 280, 9.00, '2027-05-15', 1),
(3, 'Losartan Potassium', 'Lifezar', 'Tablet', '50mg', 320, 7.50, '2027-11-30', 3),
(4, 'Ferrous Sulfate + Folic Acid', 'Hemarate', 'Tablet', '60mg/400mcg', 390, 5.00, '2027-09-20', 3),
(5, 'Oral Rehydration Salts', 'Hydrite', 'Sachet', '20.5g', 210, 12.00, '2027-07-10', 1);

-- 7. MEDICAL_SUPPLIES (Connects to: suppliers)
CREATE TABLE medical_supplies (
  supply_id INT AUTO_INCREMENT PRIMARY KEY,
  item_name VARCHAR(120) NOT NULL,
  category VARCHAR(60) NOT NULL,
  quantity_in_stock INT DEFAULT 0,
  unit VARCHAR(30) NOT NULL,
  reorder_level INT DEFAULT 20,
  supplier_id INT NOT NULL,
  last_restocked DATE NOT NULL,
  FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id)
);

INSERT INTO medical_supplies VALUES
(1, 'Disposable Syringe 3mL', 'Consumables', 500, 'pieces', 100, 2, '2026-10-15'),
(2, '3-Ply Surgical Face Masks', 'PPE', 40, 'boxes', 10, 5, '2026-10-20'),
(3, 'Isopropyl Alcohol 70% (1L)', 'Antiseptics', 35, 'bottles', 10, 5, '2026-11-01'),
(4, 'Sterile Gauze Pads 4x4', 'Wound Care', 120, 'packs', 30, 2, '2026-10-28'),
(5, 'Nitrile Examination Gloves (Medium)', 'PPE', 28, 'boxes', 10, 2, '2026-11-05');

-- 8. APPOINTMENTS (Connects to: patients, staff)
CREATE TABLE appointments (
  appointment_id INT AUTO_INCREMENT PRIMARY KEY,
  patient_id INT NOT NULL,
  staff_id INT NOT NULL,
  appointment_date DATE NOT NULL,
  appointment_time TIME NOT NULL,
  reason VARCHAR(200) NOT NULL,
  status VARCHAR(20) DEFAULT 'Scheduled',
  FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
  FOREIGN KEY (staff_id) REFERENCES staff(staff_id)
);

INSERT INTO appointments VALUES
(1, 1, 1, '2026-11-18', '08:30:00', 'Fever and persistent cough for 3 days', 'Completed'),
(2, 2, 3, '2026-11-18', '09:15:00', 'Routine second-trimester prenatal check-up', 'Completed'),
(3, 3, 1, '2026-11-19', '10:00:00', 'Hypertension follow-up and blood pressure monitoring', 'Completed'),
(4, 4, 2, '2026-11-20', '08:45:00', 'Pediatric wellness check and seasonal flu vaccination', 'Completed'),
(5, 5, 1, '2026-11-21', '13:30:00', 'Acute abdominal discomfort and mild dehydration', 'Completed');

-- 9. CONSULTATIONS (Connects to: appointments — 1-to-1)
CREATE TABLE consultations (
  consultation_id INT AUTO_INCREMENT PRIMARY KEY,
  appointment_id INT NOT NULL UNIQUE,
  consultation_date DATETIME NOT NULL,
  chief_complaint VARCHAR(255) NOT NULL,
  diagnosis VARCHAR(255) NOT NULL,
  treatment_notes TEXT,
  follow_up_date DATE,
  FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);

INSERT INTO consultations VALUES
(1, 1, '2026-11-18 08:40:00', 'Fever, sore throat, and productive cough', 'Acute Upper Respiratory Tract Infection', 'Prescribed antibiotic course and antipyretic; advised rest and fluids.', '2026-11-25'),
(2, 2, '2026-11-18 09:20:00', 'Scheduled prenatal monitoring at 22 weeks', 'Normal Intrauterine Pregnancy (22 weeks AOG)', 'Fetal heartbeat normal; issued iron and folic acid supplements.', '2026-12-16'),
(3, 3, '2026-11-19 10:10:00', 'Occasional dizziness and elevated home BP', 'Essential Hypertension, Stage 1', 'Adjusted maintenance Losartan; advised low-sodium diet and lab work.', '2026-12-03'),
(4, 4, '2026-11-20 08:55:00', 'Annual pediatric check-up and vaccination', 'Well Child - Cleared for Immunization', 'Administered quadrivalent influenza vaccine; no adverse reaction.', '2027-05-20'),
(5, 5, '2026-11-21 13:40:00', 'Loose stools and stomach cramps since morning', 'Acute Gastroenteritis with Mild Dehydration', 'Started oral rehydration therapy; ordered stool/urine check and monitoring.', '2026-11-24');

-- 10. VITAL_SIGNS (Connects to: consultations)
CREATE TABLE vital_signs (
  vital_id INT AUTO_INCREMENT PRIMARY KEY,
  consultation_id INT NOT NULL,
  blood_pressure VARCHAR(15) NOT NULL,
  temperature_c DECIMAL(4,1) NOT NULL,
  heart_rate_bpm INT NOT NULL,
  respiratory_rate INT NOT NULL,
  weight_kg DECIMAL(5,2) NOT NULL,
  height_cm DECIMAL(5,2) NOT NULL,
  recorded_at DATETIME NOT NULL,
  FOREIGN KEY (consultation_id) REFERENCES consultations(consultation_id)
);

INSERT INTO vital_signs VALUES
(1, 1, '120/80', 38.2, 88, 20, 68.50, 170.00, '2026-11-18 08:32:00'),
(2, 2, '110/70', 36.6, 78, 18, 59.20, 158.00, '2026-11-18 09:15:00'),
(3, 3, '145/92', 36.7, 82, 19, 74.00, 166.00, '2026-11-19 10:02:00'),
(4, 4, '95/60', 36.5, 102, 24, 18.40, 108.50, '2026-11-20 08:48:00'),
(5, 5, '118/76', 37.4, 90, 20, 71.30, 169.00, '2026-11-21 13:33:00');

-- 11. PRESCRIPTIONS (Connects to: consultations, medicines)
CREATE TABLE prescriptions (
  prescription_id INT AUTO_INCREMENT PRIMARY KEY,
  consultation_id INT NOT NULL,
  medicine_id INT NOT NULL,
  dosage VARCHAR(80) NOT NULL,
  frequency VARCHAR(80) NOT NULL,
  duration_days INT NOT NULL,
  quantity_dispensed INT NOT NULL,
  instructions VARCHAR(255),
  FOREIGN KEY (consultation_id) REFERENCES consultations(consultation_id),
  FOREIGN KEY (medicine_id) REFERENCES medicines(medicine_id)
);

INSERT INTO prescriptions VALUES
(1, 1, 2, '500mg (1 capsule)', 'Every 8 hours', 7, 21, 'Take after meals and finish full 7-day course.'),
(2, 1, 1, '500mg (1 tablet)', 'Every 6 hours as needed', 5, 12, 'Take only if fever is 37.8C or higher.'),
(3, 2, 4, '1 tablet', 'Once daily', 30, 30, 'Take after breakfast with water or vitamin C juice.'),
(4, 3, 3, '50mg (1 tablet)', 'Once daily in the morning', 30, 30, 'Take at the same time daily; monitor blood pressure.'),
(5, 5, 5, '1 sachet in 200mL water', 'After every loose stool', 3, 6, 'Sip slowly to replace lost fluids and electrolytes.');

-- 12. VACCINATIONS (Connects to: patients, staff)
CREATE TABLE vaccinations (
  vaccination_id INT AUTO_INCREMENT PRIMARY KEY,
  patient_id INT NOT NULL,
  staff_id INT NOT NULL,
  vaccine_name VARCHAR(100) NOT NULL,
  dose_number INT NOT NULL,
  batch_number VARCHAR(50) NOT NULL,
  date_administered DATE NOT NULL,
  next_due_date DATE,
  remarks VARCHAR(200),
  FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
  FOREIGN KEY (staff_id) REFERENCES staff(staff_id)
);

INSERT INTO vaccinations VALUES
(1, 4, 2, 'Quadrivalent Influenza Vaccine', 1, 'FLU-2026-089A', '2026-11-20', '2027-11-20', 'Administered on left deltoid; observed 15 mins.'),
(2, 2, 3, 'Tetanus Toxoid (TT2)', 2, 'TT-2026-441B', '2026-11-18', '2027-05-18', 'Prenatal maternal immunization schedule.'),
(3, 3, 2, 'Pneumococcal Polysaccharide (PPSV23)', 1, 'PNU-2026-312C', '2026-10-12', NULL, 'Senior preventive immunization; no side effects.'),
(4, 1, 2, 'Hepatitis B Adult Vaccine', 2, 'HEPB-2026-118D', '2026-09-14', '2027-03-14', 'Second dose completed on schedule.'),
(5, 5, 2, 'Anti-Rabies Post-Exposure (PVRV)', 1, 'RAB-2026-702E', '2026-08-05', '2026-08-08', 'Day 0 dose for minor dog scratch; Day 3 dose due on next_due_date.');

-- 13. LAB_TESTS (Connects to: consultations)
CREATE TABLE lab_tests (
  lab_test_id INT AUTO_INCREMENT PRIMARY KEY,
  consultation_id INT NOT NULL,
  test_name VARCHAR(100) NOT NULL,
  test_date DATE NOT NULL,
  result_summary VARCHAR(255) NOT NULL,
  status VARCHAR(20) DEFAULT 'Completed',
  FOREIGN KEY (consultation_id) REFERENCES consultations(consultation_id)
);

INSERT INTO lab_tests VALUES
(1, 1, 'Complete Blood Count (CBC)', '2026-11-18', 'Mildly elevated WBC (11.8 x10^9/L); normal platelets', 'Reviewed'),
(2, 2, 'Routine Urinalysis', '2026-11-18', 'Clear yellow, negative protein, negative glucose', 'Reviewed'),
(3, 3, 'Fasting Blood Sugar (FBS)', '2026-11-19', '104 mg/dL (borderline normal; lifestyle monitoring advised)', 'Reviewed'),
(4, 3, 'Lipid Profile', '2026-11-19', 'Total Cholesterol 218 mg/dL, LDL 138 mg/dL', 'Completed'),
(5, 5, 'Fecalysis (Stool Exam)', '2026-11-21', 'Soft brown, no ova or parasites seen', 'Reviewed');

-- 14. BILLING (Connects to: consultations — 1-to-1)
CREATE TABLE billing (
  bill_id INT AUTO_INCREMENT PRIMARY KEY,
  consultation_id INT NOT NULL UNIQUE,
  bill_date DATE NOT NULL,
  total_amount DECIMAL(10,2) NOT NULL,
  philhealth_discount DECIMAL(10,2) DEFAULT 0.00,
  net_amount DECIMAL(10,2) NOT NULL,
  payment_method VARCHAR(30) DEFAULT 'Cash',
  payment_status VARCHAR(20) DEFAULT 'Paid',
  FOREIGN KEY (consultation_id) REFERENCES consultations(consultation_id)
);

INSERT INTO billing VALUES
(1, 1, '2026-11-18', 350.00, 150.00, 200.00, 'Cash', 'Paid'),
(2, 2, '2026-11-18', 250.00, 250.00, 0.00, 'PhilHealth', 'Waived'),
(3, 3, '2026-11-19', 480.00, 200.00, 280.00, 'GCash', 'Paid'),
(4, 4, '2026-11-20', 150.00, 150.00, 0.00, 'Barangay Indigent', 'Waived'),
(5, 5, '2026-11-21', 220.00, 100.00, 120.00, 'Cash', 'Paid');

-- 15. REFERRALS (Connects to: consultations)
CREATE TABLE referrals (
  referral_id INT AUTO_INCREMENT PRIMARY KEY,
  consultation_id INT NOT NULL,
  referred_facility VARCHAR(150) NOT NULL,
  specialty VARCHAR(100) NOT NULL,
  referral_date DATE NOT NULL,
  reason VARCHAR(255) NOT NULL,
  urgency VARCHAR(20) DEFAULT 'Routine',
  FOREIGN KEY (consultation_id) REFERENCES consultations(consultation_id)
);

INSERT INTO referrals VALUES
(1, 1, 'Garcia Memorial Provincial Hospital - Talibon', 'Pulmonology / Radiology', '2026-11-18', 'Chest X-ray evaluation if cough persists beyond 7 days', 'Routine'),
(2, 2, 'Bohol Maternal & Birthing Center', 'Obstetrics & Gynecology', '2026-11-18', 'Second-trimester congenital anomaly ultrasound scan', 'Routine'),
(3, 3, 'Gov. Celestino Gallares Memorial Medical Center', 'Cardiology', '2026-11-19', 'Baseline ECG and specialist review for elevated lipids and BP', 'Urgent'),
(4, 4, 'Talibon Rural Health Unit - Dental Wing', 'Pediatric Dentistry', '2026-11-20', 'Routine fluoride application and pediatric oral check', 'Routine'),
(5, 5, 'Garcia Memorial Provincial Hospital - Talibon', 'Internal Medicine', '2026-11-21', 'Further evaluation if dehydration or abdominal pain worsens', 'Urgent');

-- REFRESH AND CHECK ROW COUNTS (15 tables x 5 rows = 75 records)
ANALYZE TABLE
  departments, roles, suppliers, staff, patients,
  medicines, medical_supplies, appointments, consultations, vital_signs,
  prescriptions, vaccinations, lab_tests, billing, referrals;

SELECT table_name, table_rows AS total_rows
FROM information_schema.tables
WHERE table_schema = 'barangay_medical_clinic';