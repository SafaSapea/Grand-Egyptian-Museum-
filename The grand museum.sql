create database GrandEgyptionMuseum 
use GrandEgyptionMuseum 
create table Artifacts( 
artifactID int primary key,
artifactName varchar(50) not null unique, 
artifactEra varchar(50) not null, 
condition_status varchar(50) not null, 
hallID int, 
foreign key (hallID) references Halls(hallID) on update cascade on delete cascade 
) 

create table Halls( 
hallID int primary key, 
hallName varchar(50) not null, 
Section varchar(50), 
capacity int, 
managerID int, 
foreign key (managerID) references Staff(staffID) on update cascade on delete set null 
) 

create table Staff( 
staffID int primary key, 
firstName varchar(50) not null,
secondName varchar(50) not null, 
staffRole varchar(50) not null, 
salary int, 
labID int, 
foreign key (labID) references ConservationLabs(labID) on update cascade on delete set null 
) 

create table ConservationLabs( 
labID int primary key, 
LabName varchar(50), 
specialization varchar(50) not null 
) 

create table RestorationRecords( 
RestorationID int primary key, 
notes varchar(50), 
cost int, 
artifactID int, 
labID int, 
StaffID int, 
foreign key (artifactID) references Artifacts(artifactID), 
foreign key (labID) references ConservationLabs(labID), 
foreign key (staffID) references Staff(staffID) 
) 

create table MuseumEvents( 
eventID int primary key, 
eventName varchar(50), 
eventDate datetime not null, 
hallID int, 
foreign key (hallID) references Halls(hallID) on update cascade on delete cascade 
) 

create table Event_staff( 
eventID int, 
staffID int, 
primary key (eventID,staffID), 
foreign key (eventID) references MuseumEvents(eventID) on update cascade on delete cascade, 
foreign key (staffID) references Staff(staffID) 
) 

create table Event_Artifacts( 
eventID int, 
artifactID int, 
primary key (eventID,artifactID), 
foreign key (eventID) references MuseumEvents(eventID) on update cascade on delete cascade, 
foreign key (artifactID) references Artifacts(artifactID) 
) 

alter table Staff add hallID int 

alter table staff add constraint FK_Staff_Halls foreign key (hallID) references Halls(hallID)

ALTER TABLE Event_Artifacts
DROP CONSTRAINT FK__Event_Art__artif__03F0984C

ALTER TABLE Event_Artifacts
ADD CONSTRAINT FK_Event_Artifacts_Artifacts
FOREIGN KEY (artifactID)
REFERENCES Artifacts(artifactID)
ON DELETE NO ACTION
ON UPDATE NO ACTION

insert into ConservationLabs (labID, LabName, specialization) values
(1, 'Ancient Textiles Lab', 'Textiles Restoration'),
(2, 'Stone Artifacts Lab', 'Stone Conservation'),
(3, 'Papyrus Lab', 'Papyrus Preservation'),
(4, 'Metal Artifacts Lab', 'Metal Conservation'),
(5, 'Ceramics Lab', 'Ceramics Restoration'),
(6, 'Wood & Furniture Lab', 'Wood Conservation'),
(7, 'Jewelry Lab', 'Jewelry Preservation'),
(8, 'Painting Lab', 'Painting Restoration'),
(9, 'Mummy Lab', 'Mummy Conservation'),
(10, 'Sculpture Lab', 'Sculpture Restoration'),
(11, 'Glass Lab', 'Glass Artifacts Conservation'),
(12, 'Organic Materials Lab', 'Organic Artifacts Preservation')

insert into Halls (hallID, hallName, Section, capacity, managerID) values
(1, 'Pharaohs Hall', 'Ancient Egypt', 200, NULL),
(2, 'Dynasties Hall', 'Ancient Egypt', 150, NULL),
(3, 'Mummies Hall', 'Ancient Egypt', 120, NULL),
(4, 'Sculptures Hall', 'Art & Sculpture', 180, NULL),
(5, 'Jewelry Hall', 'Treasures', 100, NULL),
(6, 'Papyrus Hall', 'Writing & Literature', 80, NULL),
(7, 'Metal Artifacts Hall', 'Artifacts', 90, NULL),
(8, 'Textiles Hall', 'Daily Life', 70, NULL),
(9, 'Pottery Hall', 'Ceramics', 60, NULL),
(10, 'Painting Hall', 'Art & Culture', 100, NULL),
(11, 'Furniture Hall', 'Daily Life', 50, NULL),
(12, 'Glass Hall', 'Art & Decoration', 40, NULL),
(13, 'Weapons Hall', 'Military', 120, NULL),
(14, 'Religion Hall', 'Culture & Religion', 150, NULL),
(15, 'Trade & Economy Hall', 'Daily Life', 80, NULL),
(16, 'Royal Tombs Hall', 'Ancient Egypt', 130, NULL),
(17, 'Funerary Objects Hall', 'Ancient Egypt', 100, NULL),
(18, 'Ceremonial Items Hall', 'Culture & Religion', 90, NULL),
(19, 'Coins & Currency Hall', 'Trade & Economy', 60, NULL),
(20, 'Tools & Instruments Hall', 'Daily Life', 70, NULL);

insert into Staff (staffID, firstName, secondName, staffRole, salary, labID, hallID) values
(1, 'Ahmed', 'Morsi', 'Curator', 9000, 1, 1),
(2, 'Sara', 'Hassan', 'Guide', 5000, NULL, 1),
(3, 'Khaled', 'Omar', 'Technician', 6500, 2, 4),
(4, 'Mona', 'Ali', 'Restorer', 7000, 3, 6),
(5, 'Nada', 'Fathy', 'Guide', 4800, NULL, 2),
(6, 'Mohamed', 'Hany', 'Curator', 8800, 4, 3),
(7, 'Yasmine', 'Sami', 'Technician', 6000, 5, 5),
(8, 'Hassan', 'Tamer', 'Security', 4500, NULL, 10),
(9, 'Reem', 'Farid', 'Guide', 5000, NULL, 7),
(10, 'Omar', 'Mahmoud', 'Curator', 9200, 6, 8),
(11, 'Salma', 'Nabil', 'Restorer', 7000, 7, 5),
(12, 'Ali', 'Hussein', 'Technician', 6300, 2, 3),
(13, 'Dina', 'Salah', 'Guide', 4800, NULL, 12),
(14, 'Tamer', 'Fouad', 'Curator', 9100, 8, 4),
(15, 'Rania', 'Khalil', 'Restorer', 7200, 3, 2),
(16, 'Fadi', 'Mohsen', 'Technician', 6100, 1, 9),
(17, 'Hala', 'Samir', 'Guide', 4900, NULL, 6),
(18, 'Karim', 'Yousef', 'Security', 4500, NULL, 11),
(19, 'Laila', 'Adel', 'Curator', 8900, 5, 10),
(20, 'Maged', 'Ibrahim', 'Technician', 6200, 4, 7),
(21, 'Rehab', 'Essam', 'Restorer', 7000, 6, 3),
(22, 'Sami', 'Nasser', 'Guide', 5000, NULL, 1),
(23, 'Mariam', 'Tarek', 'Technician', 6400, 7, 5),
(24, 'Hany', 'Yahia', 'Curator', 9000, 8, 2),
(25, 'Sara', 'Fouad', 'Guide', 4800, NULL, 6),
(26, 'Omar', 'Nabil', 'Restorer', 7100, 9, 4),
(27, 'Dina', 'Mansour', 'Technician', 6300, 3, 12),
(28, 'Khaled', 'Adel', 'Security', 4500, NULL, 7),
(29, 'Reem', 'Samir', 'Curator', 9200, 10, 1),
(30, 'Ali', 'Fathy', 'Restorer', 7000, 5, 8),
(31, 'Nada', 'Hassan', 'Technician', 6100, 2, 3),
(32, 'Mohamed', 'Tamer', 'Guide', 5000, NULL, 9),
(33, 'Salma', 'Omar', 'Curator', 9100, 4, 6),
(34, 'Hassan', 'Sami', 'Technician', 6200, 6, 5),
(35, 'Yasmine', 'Mahmoud', 'Guide', 4800, NULL, 11),
(36, 'Ahmed', 'Farid', 'Restorer', 7000, 7, 12),
(37, 'Rania', 'Nabil', 'Technician', 6400, 1, 2),
(38, 'Fadi', 'Hussein', 'Curator', 9000, 8, 3),
(39, 'Laila', 'Khalil', 'Guide', 4900, NULL, 4),
(40, 'Maged', 'Samir', 'Technician', 6100, 5, 7),
(41, 'Hala', 'Essam', 'Restorer', 7200, 9, 10),
(42, 'Karim', 'Nasser', 'Guide', 5000, NULL, 1),
(43, 'Mariam', 'Fouad', 'Technician', 6300, 2, 5),
(44, 'Sami', 'Tarek', 'Curator', 8900, 3, 6),
(45, 'Sara', 'Mahmoud', 'Guide', 4800, NULL, 8),
(46, 'Omar', 'Adel', 'Restorer', 7000, 4, 7),
(47, 'Dina', 'Yousef', 'Technician', 6100, 5, 9),
(48, 'Khaled', 'Samir', 'Security', 4500, NULL, 2),
(49, 'Reem', 'Fouad', 'Curator', 9200, 6, 3),
(50, 'Ali', 'Mansour', 'Restorer', 7100, 7, 12),
(51, 'Nada', 'Hussein', 'Technician', 6300, 8, 5),
(52, 'Mohamed', 'Adel', 'Guide', 5000, NULL, 10),
(53, 'Salma', 'Yahia', 'Curator', 9000, 1, 1),
(54, 'Hassan', 'Khalil', 'Technician', 6200, 2, 6),
(55, 'Yasmine', 'Samir', 'Guide', 4800, NULL, 4),
(56, 'Ahmed', 'Essam', 'Restorer', 7000, 3, 8),
(57, 'Rania', 'Nasser', 'Technician', 6400, 9, 2),
(58, 'Fadi', 'Fouad', 'Curator', 8900, 10, 5),
(59, 'Laila', 'Tarek', 'Guide', 4900, NULL, 7),
(60, 'Maged', 'Mahmoud', 'Technician', 6100, 5, 3)

insert into Artifacts (artifactID, artifactName, artifactEra, condition_status, hallID) values
(1, 'Tutankhamun Golden Mask', 'New Kingdom', 'Excellent', 1),
(2, 'Rosetta Stone Replica', 'Ptolemaic Period', 'Good', 2),
(3, 'Sarcophagus of Seti I', 'New Kingdom', 'Fair', 3),
(4, 'Statue of Ramses II', 'New Kingdom', 'Good', 4),
(5, 'Canopic Jars Set', 'Old Kingdom', 'Good', 3),
(6, 'Ancient Papyrus Scroll', 'Middle Kingdom', 'Fair', 6),
(7, 'Golden Necklace', 'New Kingdom', 'Excellent', 5),
(8, 'Bronze Dagger', 'Late Period', 'Good', 7),
(9, 'Funerary Mask', 'New Kingdom', 'Excellent', 1),
(10, 'Hieroglyphic Tablet', 'Old Kingdom', 'Good', 6),
(11, 'Wooden Statue of Anubis', 'New Kingdom', 'Good', 4),
(12, 'Stone Relief of Pharaoh', 'Middle Kingdom', 'Fair', 4),
(13, 'Ceramic Vase', 'Old Kingdom', 'Good', 9),
(14, 'Jewelry Box', 'New Kingdom', 'Excellent', 5),
(15, 'Mummy of Priest', 'New Kingdom', 'Fair', 3),
(16, 'Painted Cartonnage', 'New Kingdom', 'Good', 10),
(17, 'Sculpture of Bastet', 'Late Period', 'Excellent', 4),
(18, 'Gold Bracelet', 'New Kingdom', 'Excellent', 5),
(19, 'Ancient Coins', 'Ptolemaic Period', 'Good', 19),
(20, 'Papyrus Manuscript', 'Middle Kingdom', 'Fair', 6),
(21, 'Wooden Chair', 'New Kingdom', 'Good', 11),
(22, 'Glass Vase', 'Late Period', 'Excellent', 12),
(23, 'Ceremonial Spear', 'Middle Kingdom', 'Good', 13),
(24, 'Mummy of Child', 'New Kingdom', 'Fair', 3),
(25, 'Ancient Textile', 'New Kingdom', 'Good', 8),
(26, 'Sphinx Sculpture', 'Old Kingdom', 'Excellent', 4),
(27, 'Funerary Boat Model', 'New Kingdom', 'Good', 17),
(28, 'Golden Amulet', 'New Kingdom', 'Excellent', 5),
(29, 'Stone Obelisk Replica', 'Middle Kingdom', 'Good', 4),
(30, 'Painted Stela', 'New Kingdom', 'Fair', 10),
(31, 'Bronze Statue of Horus', 'Late Period', 'Good', 4),
(32, 'Papyrus Scroll Fragment', 'Middle Kingdom', 'Fair', 6),
(33, 'Mummy Mask', 'New Kingdom', 'Excellent', 1),
(34, 'Ceramic Bowl', 'Old Kingdom', 'Good', 9),
(35, 'Jewelry Set', 'New Kingdom', 'Excellent', 5),
(36, 'Stone Tablet', 'Middle Kingdom', 'Good', 6),
(37, 'Wooden Statuette', 'New Kingdom', 'Good', 4),
(38, 'Glass Beads', 'Late Period', 'Excellent', 12),
(39, 'Funerary Shabtis', 'New Kingdom', 'Good', 17),
(40, 'Bronze Knife', 'Late Period', 'Good', 7),
(41, 'Textile Fragment', 'New Kingdom', 'Fair', 8),
(42, 'Sculpted Relief', 'Middle Kingdom', 'Good', 4),
(43, 'Canopic Chest', 'New Kingdom', 'Excellent', 3),
(44, 'Painted Sarcophagus', 'New Kingdom', 'Good', 3),
(45, 'Jewelry Pendant', 'New Kingdom', 'Excellent', 5),
(46, 'Ancient Coin Hoard', 'Ptolemaic Period', 'Good', 19),
(47, 'Stone Scarab', 'Middle Kingdom', 'Good', 4),
(48, 'Mummy of Noble', 'New Kingdom', 'Fair', 3),
(49, 'Ceramic Figurine', 'Old Kingdom', 'Good', 9),
(50, 'Golden Collar Necklace', 'New Kingdom', 'Excellent', 5),
(51, 'Papyrus Scroll of Thutmose', 'New Kingdom', 'Good', 6),
(52, 'Statue of Ptah', 'Old Kingdom', 'Excellent', 4),
(53, 'Ceramic Cup', 'Middle Kingdom', 'Good', 9),
(54, 'Gold Ring', 'New Kingdom', 'Excellent', 5),
(55, 'Stone Relief Fragment', 'Late Period', 'Fair', 4),
(56, 'Mummy of Scribe', 'New Kingdom', 'Good', 3),
(57, 'Ancient Necklace', 'New Kingdom', 'Excellent', 5),
(58, 'Glass Bowl', 'Late Period', 'Good', 12),
(59, 'Wooden Statue of Isis', 'New Kingdom', 'Excellent', 4),
(60, 'Painted Cartonnage Fragment', 'New Kingdom', 'Fair', 10)

insert into RestorationRecords (RestorationID, notes, cost, artifactID, labID, StaffID) values
(1, 'Polishing gold surface', 1500, 1, 1, 1),
(2, 'Repairing papyrus tears', 800, 6, 3, 4),
(3, 'Cleaning sarcophagus', 1200, 3, 2, 6),
(4, 'Stabilizing bronze dagger', 900, 8, 7, 7),
(5, 'Restoring jewelry', 1300, 7, 5, 11),
(6, 'Fixing painted stela', 1000, 30, 10, 14),
(7, 'Conserving textile fragment', 700, 25, 8, 16),
(8, 'Repairing wooden statue', 1100, 37, 4, 12),
(9, 'Glass artifact cleaning', 950, 22, 12, 36),
(10, 'Mummy wrapping restoration', 1400, 33, 9, 1)

insert into MuseumEvents (eventID, eventName, eventDate, hallID) values
(1, 'Ancient Egypt Exhibition', '2024-05-12', 1),
(2, 'Treasures of Pharaohs', '2024-06-20', 5),
(3, 'Papyrus and Writing', '2024-07-15', 6),
(4, 'Mummies Revealed', '2024-08-10', 3),
(5, 'Jewelry Showcase', '2024-09-05', 5),
(6, 'Ceramic Arts', '2024-10-18', 9),
(7, 'Bronze Artifacts Display', '2024-11-22', 7),
(8, 'Painting Masterpieces', '2025-01-12', 10),
(9, 'Sculpture Exhibition', '2025-02-20', 4),
(10, 'Daily Life in Ancient Egypt', '2025-03-18', 15)

insert into Event_Staff (eventID, staffID) values
(1, 1), (1, 2), (1, 3),
(2, 4), (2, 5), (2, 6),
(3, 7), (3, 8), (3, 9),
(4, 10), (4, 11), (4, 12)

insert into Event_Artifacts (eventID, artifactID) values
(1, 1), (1, 2), (1, 3),
(2, 7), (2, 8), (2, 14),
(3, 6), (3, 10), (3, 20),
(4, 3), (4, 15), (4, 24)


-- Update statments
UPDATE Artifacts
SET condition_status = 'Excellent'
WHERE artifactID = 3

UPDATE RestorationRecords
SET notes = 'Condition updated to Excellent'
WHERE artifactID = 3

UPDATE Staff
SET salary = salary + 500
WHERE staffID = 8

UPDATE Halls
SET managerID = 8
WHERE hallID = (SELECT hallID FROM Staff WHERE staffID = 8)


UPDATE Halls
SET managerID = 5
WHERE hallID = 3

UPDATE Staff
SET staffRole = 'Manager'
WHERE staffID = 5

UPDATE Artifacts
SET hallID = 4
WHERE artifactID = 13

UPDATE Artifacts
SET condition_status = 'Fair'
WHERE artifactEra = 'Middle Kingdom' AND hallID = 6

UPDATE Artifacts
SET hallID = 4
WHERE artifactID IN (13, 34, 49)

UPDATE Staff
SET staffRole = 'Senior Technician',salary = salary + 800
WHERE staffID IN (12, 20, 34, 40)

UPDATE ConservationLabs
SET specialization = 'Advanced Stone Conservation'
WHERE labID = 2

UPDATE Staff
SET staffRole = 'Conservator'
WHERE labID = 2

UPDATE MuseumEvents
SET eventDate = '2025-11-01'
WHERE eventID = 3

UPDATE Event_Staff
SET staffID = staffID
WHERE eventID = 3

UPDATE RestorationRecords
SET cost = 2000
WHERE RestorationID = 1

UPDATE Artifacts
SET condition_status = 'Excellent'
WHERE artifactID = (SELECT artifactID FROM RestorationRecords WHERE RestorationID = 1)

UPDATE Artifacts
SET artifactName = 'Golden Pharaoh Amulet'
WHERE artifactID = 28

UPDATE RestorationRecords
SET notes = 'Artifact name updated'
WHERE artifactID = 28

--Delete statments
DELETE FROM Staff
WHERE staffID = 52

DELETE FROM Artifacts
WHERE artifactID = 45

DELETE FROM RestorationRecords
WHERE RestorationID = 9

DELETE FROM MuseumEvents
WHERE eventID = 8

DELETE FROM Event_Staff
WHERE eventID = 2 AND staffID = 6

DELETE FROM Halls
WHERE hallID = 18

DELETE FROM ConservationLabs
WHERE labID = 12

DELETE FROM Artifacts
WHERE condition_status = 'Fair'

DELETE FROM Event_Artifacts 
WHERE eventID = 3 AND artifactID = 6 

DELETE FROM Event_Staff
WHERE eventID IN (SELECT eventID FROM MuseumEvents WHERE eventDate < '2024-08-01')

DELETE FROM Event_Artifacts
WHERE eventID IN (SELECT eventID FROM MuseumEvents WHERE eventDate < '2024-08-01')

DELETE FROM MuseumEvents
WHERE eventDate < '2024-08-01'

-- Select statements
-- Query 1:
SELECT * FROM Artifacts
-- Query 2:
SELECT firstName, secondName, staffRole FROM Staff
-- Query 3: 
SELECT hallName, capacity FROM Halls WHERE Section = 'Ancient Egypt'
-- Query 4:
SELECT artifactName, artifactEra FROM Artifacts WHERE condition_status = 'Excellent'
-- Query 5:
SELECT firstName, secondName, salary FROM Staff WHERE staffRole = 'Curator' AND salary > 9000
-- Query 6:
SELECT LabName, specialization FROM ConservationLabs WHERE specialization LIKE '%Restoration%'
-- Query 7: 
SELECT RestorationID, notes, cost FROM RestorationRecords WHERE cost > 1000
-- Query 8: 
SELECT eventName, eventDate FROM MuseumEvents WHERE YEAR(eventDate) = 2024
-- Query 9:
SELECT artifactName, condition_status FROM Artifacts WHERE artifactEra = 'New Kingdom'
-- Query 10: Get staff working in hall 3
SELECT firstName, secondName, staffRole FROM Staff WHERE hallID = 3

--  SELECT with DISTINCT
-- Query 1: 
SELECT DISTINCT artifactEra FROM Artifacts
-- Query 2:
SELECT DISTINCT staffRole FROM Staff
-- Query 3:
SELECT DISTINCT Section FROM Halls
-- Query 4: 
SELECT DISTINCT condition_status FROM Artifacts
-- Query 5:
SELECT DISTINCT specialization FROM ConservationLabs
-- Query 6: 
SELECT DISTINCT salary FROM Staff WHERE staffRole = 'Guide'
-- Query 7: 
SELECT DISTINCT labID FROM Staff WHERE labID IS NOT NULL
-- Query 8: 
SELECT DISTINCT hallID FROM Artifacts
-- Query 9:
SELECT DISTINCT YEAR(eventDate) AS EventYear FROM MuseumEvents
-- Query 10: 
SELECT DISTINCT artifactEra FROM Artifacts WHERE hallID = 1

-- SELECT with ORDER BY
-- Query 1:
SELECT firstName, secondName, salary FROM Staff ORDER BY salary DESC
-- Query 2: 
SELECT artifactName, artifactEra FROM Artifacts ORDER BY artifactName ASC
-- Query 3: 
SELECT hallName, capacity FROM Halls ORDER BY capacity DESC
-- Query 4: 
SELECT RestorationID, notes, cost FROM RestorationRecords ORDER BY cost DESC
-- Query 5:
SELECT eventName, eventDate FROM MuseumEvents ORDER BY eventDate ASC
-- Query 6: 
SELECT firstName, secondName, staffRole, salary FROM Staff ORDER BY staffRole,salary DESC
-- Query 7: 
SELECT LabName, specialization FROM ConservationLabs ORDER BY LabName ASC
-- Query 8: 
SELECT artifactName, artifactEra, condition_status FROM Artifacts ORDER BY artifactEra, condition_status
-- Query 9: 
SELECT firstName, secondName, salary FROM Staff WHERE staffRole = 'Curator' ORDER BY salary DESC
-- Query 10: 
SELECT hallName, Section, capacity FROM Halls ORDER BY Section, hallName

-- SELECT with DISTINCT + ORDER BY
-- Query 1: 
SELECT DISTINCT staffRole FROM Staff ORDER BY staffRole ASC
-- Query 2: 
SELECT DISTINCT artifactEra FROM Artifacts ORDER BY artifactEra
-- Query 3: 
SELECT DISTINCT Section FROM Halls ORDER BY Section
-- Query 4: 
SELECT DISTINCT condition_status FROM Artifacts ORDER BY condition_status DESC
-- Query 5: 
SELECT DISTINCT salary FROM Staff WHERE staffRole = 'Curator' ORDER BY salary DESC
-- Query 6: 
SELECT DISTINCT specialization FROM ConservationLabs ORDER BY specialization
-- Query 7:
SELECT DISTINCT capacity FROM Halls ORDER BY capacity DESC;
-- Query 8: 
SELECT DISTINCT YEAR(eventDate) AS EventYear FROM MuseumEvents ORDER BY EventYear;
-- Query 9: 
SELECT DISTINCT hallID FROM Artifacts ORDER BY hallID
-- Query 10: 
SELECT DISTINCT labID FROM Staff WHERE labID IS NOT NULL ORDER BY labID

-- SELECT WITH JOIN
-- Query 1:
SELECT a.artifactName, a.artifactEra, a.condition_status, h.hallName
FROM Artifacts a
INNER JOIN Halls h
ON a.hallID = h.hallID
-- Query 2:
SELECT s.firstName, s.secondName, s.staffRole, l.LabName
FROM Staff s
LEFT JOIN ConservationLabs l
ON s.labID = l.labID
-- Query 3:
SELECT e.eventName, s.firstName, s.secondName, s.staffRole
FROM MuseumEvents e
INNER JOIN Event_Staff es
ON e.eventID = es.eventID
INNER JOIN Staff s
ON es.staffID = s.staffID
-- Query 4:
SELECT r.RestorationID, r.notes, r.cost, a.artifactName, s.firstName, s.secondName, l.LabName
FROM RestorationRecords r
INNER JOIN Artifacts a
ON r.artifactID = a.artifactID
INNER JOIN Staff s
ON r.staffID = s.staffID
INNER JOIN ConservationLabs l
ON r.labID = l.labID
-- Query 5:
SELECT a.artifactName, e.eventName, e.eventDate
FROM Artifacts a
INNER JOIN Event_Artifacts ea
ON a.artifactID = ea.artifactID
INNER JOIN MuseumEvents e
ON ea.eventID = e.eventID
ORDER BY e.eventDate
-- Query 6:
SELECT s.firstName, s.secondName, s.staffRole, h.hallName
FROM Staff s
INNER JOIN Halls h
ON s.hallID = h.hallID
WHERE h.capacity > (SELECT AVG(capacity) FROM Halls)
-- Query 7:
SELECT h.hallName, COUNT(a.artifactID) AS NumArtifacts
FROM Halls h
LEFT JOIN Artifacts a
ON h.hallID = a.hallID
GROUP BY h.hallName
-- Query 8:
SELECT s.firstName, s.secondName, s.staffRole, l.LabName
FROM Staff s
INNER JOIN ConservationLabs l
ON s.labID = l.labID
WHERE l.specialization = 'Textiles Restoration'

--Multiple join
-- Query 1: 
SELECT r.RestorationID, r.notes, r.cost, a.artifactName, c.LabName,
s.firstName, s.secondName
FROM RestorationRecords r
INNER JOIN Artifacts a ON r.artifactID = a.artifactID
INNER JOIN ConservationLabs c ON r.labID = c.labID
INNER JOIN Staff s ON r.StaffID = s.staffID
-- Query 2:
SELECT a.artifactName, a.artifactEra, a.condition_status, h.hallName,
h.Section
FROM Artifacts a
INNER JOIN Halls h ON a.hallID = h.hallID
-- Query 3: 
SELECT s.firstName, s.secondName, s.staffRole, h.hallName, c.LabName
FROM Staff s
LEFT JOIN Halls h ON s.hallID = h.hallID
LEFT JOIN ConservationLabs c ON s.labID = c.labID
-- Query 4: 
SELECT e.eventName, e.eventDate, h.hallName, a.artifactName
FROM MuseumEvents e
INNER JOIN Halls h ON e.hallID = h.hallID
LEFT JOIN Event_Artifacts ea ON e.eventID = ea.eventID
LEFT JOIN Artifacts a ON ea.artifactID = a.artifactID
-- Query 5: 
SELECT r.RestorationID, a.artifactName, h.hallName, r.cost
FROM RestorationRecords r
INNER JOIN Artifacts a ON r.artifactID = a.artifactID
INNER JOIN Halls h ON a.hallID = h.hallID
-- Query 6:
SELECT s.firstName, s.secondName, e.eventName, h.hallName
FROM Staff s
INNER JOIN Event_Staff es ON s.staffID = es.staffID
INNER JOIN MuseumEvents e ON es.eventID = e.eventID
INNER JOIN Halls h ON e.hallID = h.hallID
-- Query 7: 
SELECT a.artifactName, e.eventName, r.notes, r.cost
FROM Artifacts a
INNER JOIN Event_Artifacts ea ON a.artifactID = ea.artifactID
INNER JOIN MuseumEvents e ON ea.eventID = e.eventID
LEFT JOIN RestorationRecords r ON a.artifactID = r.artifactID
-- Query 8: 
SELECT h.hallName, s.firstName, s.secondName, c.LabName
FROM Halls h
INNER JOIN Staff s ON h.managerID = s.staffID
LEFT JOIN ConservationLabs c ON s.labID = c.labID
-- Query 9: 
SELECT s.firstName, s.secondName, h.hallName, COUNT(a.artifactID) AS
ArtifactCount
FROM Staff s
INNER JOIN Halls h ON s.staffID = h.managerID
LEFT JOIN Artifacts a ON h.hallID = a.hallID
GROUP BY s.firstName, s.secondName, h.hallName
-- Query 10: 
SELECT r.RestorationID, a.artifactName, h.hallName, c.LabName, s.firstName + '
' + s.secondName AS Restorer, r.cost
FROM RestorationRecords r
INNER JOIN Artifacts a ON r.artifactID = a.artifactID
INNER JOIN Halls h ON a.hallID = h.hallID
INNER JOIN ConservationLabs c ON r.labID = c.labID
INNER JOIN Staff s ON r.StaffID = s.staffID

-- Aggregation functions
-- Query 1:
SELECT COUNT(*) AS TotalArtifacts FROM Artifacts
-- Query 2: 
SELECT AVG(salary) AS AverageSalary FROM Staff
-- Query 3:
SELECT SUM(cost) AS TotalCost FROM RestorationRecords
-- Query 4: 
SELECT MAX(capacity) AS MaxCapacity FROM Halls
-- Query 5: 
SELECT MIN(salary) AS MinSalary FROM Staff
-- Query 6:
SELECT condition_status, COUNT(*) AS Count
FROM Artifacts
GROUP BY condition_status
-- Query 7: 
SELECT staffRole, AVG(salary) AS AvgSalary
FROM Staff
GROUP BY staffRole
-- Query 8: 
SELECT c.LabName, SUM(r.cost) AS TotalCost
FROM ConservationLabs c
INNER JOIN RestorationRecords r ON c.labID = r.labID
GROUP BY c.LabName
-- Query 9: 
SELECT h.hallName, COUNT(s.staffID) AS StaffCount
FROM Halls h
LEFT JOIN Staff s ON h.hallID = s.hallID
GROUP BY h.hallName
-- Query 10: 
SELECT h.hallName, COUNT(e.eventID) AS EventCount
FROM Halls h
LEFT JOIN MuseumEvents e ON h.hallID = e.hallID
GROUP BY h.hallName

-- HAVING Clause
-- Query 1:
SELECT h.hallName, COUNT(a.artifactID) AS ArtifactCount
FROM Halls h
INNER JOIN Artifacts a ON h.hallID = a.hallID
GROUP BY h.hallName
HAVING COUNT(a.artifactID) > 5
-- Query 2: 
SELECT staffRole, AVG(salary) AS AvgSalary
FROM Staff
GROUP BY staffRole
HAVING AVG(salary) > 6000
-- Query 3: 
SELECT c.LabName, SUM(r.cost) AS TotalCost
FROM ConservationLabs c
INNER JOIN RestorationRecords r ON c.labID = r.labID
GROUP BY c.LabName
HAVING SUM(r.cost) > 2000
-- Query 4: 
SELECT condition_status, COUNT(*) AS Count
FROM Artifacts
GROUP BY condition_status
HAVING COUNT(*) > 10
-- Query 5: 
SELECT Section, AVG(capacity) AS AvgCapacity
FROM Halls
GROUP BY Section
HAVING AVG(capacity) > 100
-- Query 6: 
SELECT c.LabName, COUNT(s.staffID) AS StaffCount
FROM ConservationLabs c
INNER JOIN Staff s ON c.labID = s.labID
GROUP BY c.LabName
HAVING COUNT(s.staffID) > 3
-- Query 7: 
SELECT artifactEra, COUNT(*) AS Count
FROM Artifacts
GROUP BY artifactEra
HAVING COUNT(*) > 15
-- Query 8:
SELECT h.hallName, COUNT(e.eventID) AS EventCount
FROM Halls h
INNER JOIN MuseumEvents e ON h.hallID = e.hallID
GROUP BY h.hallName
HAVING COUNT(e.eventID) > 1
-- Query 9: 
SELECT staffRole, MAX(salary) AS MaxSalary
FROM Staff
GROUP BY staffRole
HAVING MAX(salary) > 9000
-- Query 10: 
SELECT Section, SUM(capacity) AS TotalCapacity
FROM Halls
GROUP BY Section
HAVING SUM(capacity) > 500

-- SUBQUERIES in WHERE
-- Query 1: 
SELECT artifactName, artifactEra
FROM Artifacts
WHERE hallID IN (SELECT hallID FROM Halls WHERE capacity > 100)
-- Query 2: 
SELECT firstName, secondName, salary
FROM Staff
WHERE salary > (SELECT AVG(salary) FROM Staff)
-- Query 3: 
SELECT LabName, specialization
FROM ConservationLabs
WHERE labID IN (SELECT DISTINCT labID FROM RestorationRecords)
-- Query 4: 
SELECT artifactName, condition_status
FROM Artifacts
WHERE artifactID NOT IN (SELECT artifactID FROM RestorationRecords WHERE artifactID IS NOT NULL);
-- Query 5: 
SELECT firstName, secondName, staffRole
FROM Staff
WHERE hallID IN (SELECT hallID FROM Halls WHERE capacity > 150)
-- Query 6: 
SELECT artifactName, condition_status
FROM Artifacts
WHERE artifactEra = (SELECT artifactEra FROM Artifacts WHERE artifactName = 'Tutankhamun Golden Mask')
-- Query 7: 
SELECT hallName, Section
FROM Halls
WHERE hallID IN (SELECT DISTINCT hallID FROM MuseumEvents)
-- Query 8: 
SELECT firstName, secondName, salary
FROM Staff
WHERE staffRole = 'Curator'
AND salary = (SELECT MAX(salary) FROM Staff WHERE staffRole = 'Curator')
-- Query 9: 
SELECT firstName, secondName, staffRole
FROM Staff
WHERE labID IN (SELECT labID FROM ConservationLabs WHERE specialization LIKE '%Stone%')
-- Query 10: 
SELECT artifactName, artifactEra
FROM Artifacts
WHERE hallID IN (SELECT hallID FROM Halls WHERE managerID IN (SELECT staffID FROM Staff WHERE staffRole = 'Curator'))

-- SUBQUERIES in SELECT
-- Query 1: 
SELECT h.hallName,
(SELECT COUNT(*) FROM Artifacts a WHERE a.hallID = h.hallID) AS
ArtifactCount
FROM Halls h
-- Query 2: 
SELECT s.firstName, s.secondName,
(SELECT specialization FROM ConservationLabs c WHERE c.labID = s.labID)
AS LabSpecialization
FROM Staff s
-- Query 3: 
SELECT a.artifactName,
(SELECT COUNT(*) FROM RestorationRecords r WHERE r.artifactID = a.artifactID) 
AS RestorationCount
FROM Artifacts a
-- Query 4: 
SELECT c.LabName,
(SELECT COUNT(*) FROM Staff s WHERE s.labID = c.labID) AS StaffCount
FROM ConservationLabs c
-- Query 5: 
SELECT h.hallName,
(SELECT COUNT(*) FROM MuseumEvents e WHERE e.hallID = h.hallID) AS
EventCount
FROM Halls h
-- Query 6:
SELECT s.firstName, s.secondName,
(SELECT capacity FROM Halls h WHERE h.hallID = s.hallID) AS
HallCapacity
FROM Staff s
-- Query 7: 
SELECT a.artifactName,
(SELECT Section FROM Halls h WHERE h.hallID = a.hallID) AS HallSection
FROM Artifacts a
-- Query 8: 
SELECT r.RestorationID, r.cost,
(SELECT artifactEra FROM Artifacts a WHERE a.artifactID = r.artifactID)
AS ArtifactEra FROM RestorationRecords r
-- Query 9: 
SELECT e.eventName,
(SELECT capacity FROM Halls h WHERE h.hallID = e.hallID) AS HallCapacity
FROM MuseumEvents e
-- Query 10: 
SELECT s.firstName, s.secondName, s.salary,
(SELECT AVG(salary) FROM Staff s2 WHERE s2.staffRole = s.staffRole) AS RoleAvgSalary FROM Staff s

-- View statements
create view v1_artifactInEachHall
AS
SELECT a.artifactName, a.artifactEra, a.condition_status, h.hallName
FROM Artifacts a
INNER JOIN Halls h
ON a.hallID = h.hallID

create view v2_allStaffWorkOnLabs
AS
SELECT s.firstName, s.secondName, s.staffRole, l.LabName
FROM Staff s
LEFT JOIN ConservationLabs l
ON s.labID = l.labID

create view v3_staffOrganizeEvent
AS
SELECT e.eventName, s.firstName, s.secondName, s.staffRole
FROM MuseumEvents e
INNER JOIN Event_Staff es
ON e.eventID = es.eventID
INNER JOIN Staff s
ON es.staffID = s.staffID

create view v4_allStaffWorksOnHalls
AS
SELECT s.firstName, s.secondName, s.staffRole, h.hallName
FROM Staff s
INNER JOIN Halls h
ON s.hallID = h.hallID

create view v5_numberOfArtifactInEachHall
AS
SELECT h.hallName, COUNT(a.artifactID) AS NumArtifacts
FROM Halls h
LEFT JOIN Artifacts a
ON h.hallID = a.hallID
GROUP BY h.hallName


SELECT * FROM v1_artifactInEachHall
SELECT * FROM v2_allStaffWorkOnLabs
SELECT * FROM v3_staffOrganizeEvent
SELECT * FROM v4_allStaffWorksOnHalls
SELECT * FROM v5_numberOfArtifactInEachHall