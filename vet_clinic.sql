CREATE TABLE Owners (
owner_id INT AUTO_INCREMENT PRIMARY KEY,
contact_num VARCHAR(20) UNIQUE,
owner_name VARCHAR(100) NOT NULL,
address TEXT
);

CREATE TABLE Pets (
pet_id INT AUTO_INCREMENT PRIMARY KEY,
pet_name VARCHAR(100),
age INT,
owner_id INT NOT NULL,
specie VARCHAR(100),
breed VARCHAR(100),
FOREIGN KEY (owner_id) REFERENCES Owners(owner_id)
);

CREATE TABLE Vets (
vet_id INT AUTO_INCREMENT PRIMARY KEY,
vet_name VARCHAR(100) NOT NULL
);

CREATE TABLE Appointments (
appointment_id INT AUTO_INCREMENT PRIMARY KEY,
pet_id INT NOT NULL,
vet_id INT NOT NULL,
appointment_date DATETIME NOT NULL,
appointment_status VARCHAR(20),
FOREIGN KEY (pet_id) REFERENCES Pets(pet_id),
FOREIGN KEY (vet_id) REFERENCES Vets(vet_id)
);

CREATE TABLE Invoice (
invoice_id INT AUTO_INCREMENT PRIMARY KEY,
appointment_id INT NOT NULL UNIQUE,
total_invoice_amount DECIMAL(10,2) NOT NULL,
invoice_status VARCHAR(20),
FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id)
);

CREATE TABLE Pet_Notes (
note_id INT AUTO_INCREMENT PRIMARY KEY,
pet_id INT NOT NULL,
note_type VARCHAR(100) NOT NULL,
note_text TEXT NOT NULL,
created_at DATETIME,
vet_id INT,
FOREIGN KEY (pet_id) REFERENCES Pets(pet_id),
FOREIGN KEY (vet_id) REFERENCES Vets(vet_id)
);

CREATE TABLE Allergies(
allergy_id INT AUTO_INCREMENT PRIMARY KEY,
allergy_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Pets_Allergies(
pet_id INT,
allergy_id INT,
severity VARCHAR(20),
PRIMARY KEY (pet_id, allergy_id),
FOREIGN KEY (pet_id) REFERENCES Pets(pet_id),
FOREIGN KEY (allergy_id) REFERENCES 	Allergies(allergy_id)
);

CREATE TABLE Pets_Operations(
operation_id INT AUTO_INCREMENT PRIMARY KEY,
pet_id INT NOT NULL,
operation VARCHAR(100) NOT NULL,
explanation TEXT,
operation_date DATE NOT NULL,
vet_id INT,
FOREIGN KEY (pet_id) REFERENCES Pets(pet_id),
FOREIGN KEY (vet_id) REFERENCES Vets(vet_id)
);

CREATE TABLE Prescription (
prescription_id INT AUTO_INCREMENT PRIMARY KEY,
appointment_id INT NOT NULL UNIQUE,
prescription_date DATE,
FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id)
);

CREATE TABLE Medicine (
medication_id INT AUTO_INCREMENT PRIMARY KEY,
prescription_id INT NOT NULL,
medication_name VARCHAR(100) NOT NULL,
dosage VARCHAR(50) NOT NULL,
quantity INT NOT NULL,
instructions VARCHAR(200) NOT NULL,
FOREIGN KEY (prescription_id) REFERENCES Prescription(prescription_id)
);

INSERT INTO Owners
(contact_num ,owner_name ,address )
 VALUE
(NULL,'Mehmet','kadıköy,istanbul'),
('06641833','Mert',NULL),
('04283732','Kadriye','ümraniye,istanbul'),
('09423842','İrem','başakşehir,istanbul'),
('09263782','Merve','başakşehir,istanbul');

INSERT INTO Pets
(pet_name ,age ,owner_id, specie ,breed )
 VALUE
('Haydar',3,1,'Iguana','Green Iguana'),
('Kara',1,1,'Dog','Labrador Retriever'),
('Prenses',8,1,'Dog','Husky'),
('Memati',10,2,'Dog','St. Bernard'),
('Köpük',1,2,'Dog','Samoyed'),
('Kınalı',13,3,'Cat','Calico'),
('Toraman',2,3,'Cat','Tabby'),
('Bekir',4,3,'Cat','Domestic Shorthair'),
('Elizabeth',6,3,'Cat','Domestic Shorthair'),
('Sissy',3,4,'Cat','Domestic Longhair'),
('Augustine',2,4,'Bird','Quaker Parrot'),
('Mavi',4,5,'Bird','Macaw'),
('Cankuş',2,5,'Bird','Parakeet'),
('Gri',15,5,'Bird','African Grey Parrot');

INSERT INTO Vets
(vet_name)
 VALUE
('Emre Büyük'),
('Esma Büyük'),
('Ekin Büyük');

INSERT INTO Appointments 
(pet_id ,vet_id ,appointment_date, appointment_status)
VALUE
(1,2,'2026-1-10 09:00:00', 'completed'),
(2,2,'2025-1-10 09:30:00', 'completed'),
(3,1,'2025-1-11 15:30:00', 'cancelled'),
(4,3,'2025-1-12 16:30:00', 'cancelled'),
(5,3,'2025-1-12 09:30:00', 'completed'),
(6,3,'2025-1-12 10:30:00', 'completed'),
(1,2,'2025-1-13 09:30:00', 'completed'),
(7,1,'2025-1-13 11:30:00', 'completed'),
(8,3,'2025-1-14 09:30:00', 'completed'),
(4,2,'2025-2-11 14:00:00', 'scheduled'),
(9,2,'2025-2-11 09:30:00', 'scheduled'),
(10,1,'2025-2-12 09:30:00', 'scheduled'),
(11,1,'2025-2-12 16:00:00', 'scheduled'),
(12,2,'2025-2-12 11:30:00', 'scheduled'),
(3,1,'2025-2-12 11:00:00', 'scheduled'),
(13,3,'2025-2-12 10:30:00', 'scheduled'),
(14,2,'2025-2-12 14:30:00', 'scheduled'),
(9,2,'2025-2-12 16:00:00', 'scheduled');

INSERT INTO Invoice
(appointment_id, total_invoice_amount, invoice_status)
VALUE
(1,3000.00,'paid'),
(2,550.00,'paid'),
(5,800.00,'paid'),
(6,1500.00,'not_paid'),
(7,750.00,'paid'),
(8,1000.00,'not_paid'),
(9,2000.00,'not_paid');

INSERT INTO Pet_Notes
(pet_id,note_type,note_text,created_at ,vet_id )
VALUE
(1,'WARNING','Haydar kuyruğuna dokunulmasını sevmiyor.','2026-1-10 09:10:32',2),
(5,'HANDLING','Tırnak kesiminde sahip desteği gerekiyor.','2025-1-12 09:40:00',3)
;
/*
WARNING	
HANDLING	
MEDICAL*/

INSERT INTO Allergies
(allergy_name)
VALUE
('Chicken'),
('Beef'),
('Pollen'),
('Dairy'),
('Dust'),
('Grass'),
('Nuts'),
('Mealworm'),
('Flea bites'),
('Fish');

INSERT INTO Pets_Allergies
(pet_id, allergy_id , severity)
VALUE
(1,5,'not severe'),
(1,8,'mild'),
(6,9,'mild'),
(7,10,'mild'),
(8,4,'very severe');

INSERT INTO Pets_Operations
(pet_id,operation,explanation , operation_date,vet_id)
VALUE
(5,'Sprain','Ön sağ ayakta burkulma, sabitlenip sarıldı.','2025-1-12',3);

INSERT INTO Prescription 
( appointment_id, prescription_date)
VALUE
(6,'2025-1-12');

INSERT INTO Medicine 
(prescription_id, medication_name, dosage, quantity , instructions )
VALUE
(1,'Eye drops','günde 3 kere 1 damla',3,'Sabah öğle akşam 1 damla olmak üzere düzenli göz içine damltın.');