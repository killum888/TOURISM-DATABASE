-- =====================================================================
--  Southern Saudi Arabia Tourism Database
--  ITEC 211 - Database Concepts and Design (Mini Project)
--
--  Tables : TOURIST, REGION, INQUIRY, TOUR_PLAN, TOURIST_PLACE, POPULAR_FOOD
--  Relationships (all One-to-Many):
--    TOURIST 1 --< INQUIRY        (ASKS)
--    REGION  1 --< INQUIRY        (ABOUT)
--    REGION  1 --< TOUR_PLAN      (HAS_PLAN)
--    REGION  1 --< TOURIST_PLACE  (HAS_PLACE)
--    REGION  1 --< POPULAR_FOOD   (HAS_FOOD)
--
--  Note: Tourist names, emails and phone numbers are sample data only.
-- =====================================================================


-- =====================================================================
--  1. TABLE CREATION
--     Parent tables (TOURIST, REGION) are created first because
--     the other tables reference them through foreign keys.
-- =====================================================================

-- ---------------------------------------------------------------------
-- TOURIST: stores tourist information
-- ---------------------------------------------------------------------
CREATE TABLE TOURIST (
    TouristID    INT           PRIMARY KEY,
    Name         VARCHAR(100)  NOT NULL,
    Nationality  VARCHAR(50)   NOT NULL,
    Phone        VARCHAR(20),
    Email        VARCHAR(100)  UNIQUE
);

-- ---------------------------------------------------------------------
-- REGION: stores southern regions of Saudi Arabia
-- ---------------------------------------------------------------------
CREATE TABLE REGION (
    RegionID     INT           PRIMARY KEY,
    RegionName   VARCHAR(100)  NOT NULL UNIQUE,
    Description  VARCHAR(255)
);

-- ---------------------------------------------------------------------
-- INQUIRY: questions asked by tourists about a region
-- ---------------------------------------------------------------------
CREATE TABLE INQUIRY (
    InquiryID    INT           PRIMARY KEY,
    Question     VARCHAR(255)  NOT NULL,
    InquiryDate  DATE          NOT NULL,
    TouristID    INT           NOT NULL,
    RegionID     INT           NOT NULL,
    CONSTRAINT fk_inquiry_tourist FOREIGN KEY (TouristID) REFERENCES TOURIST(TouristID),
    CONSTRAINT fk_inquiry_region  FOREIGN KEY (RegionID)  REFERENCES REGION(RegionID)
);

-- ---------------------------------------------------------------------
-- TOUR_PLAN: travel plans available in each region
-- ---------------------------------------------------------------------
CREATE TABLE TOUR_PLAN (
    PlanID        INT           PRIMARY KEY,
    DurationDays  INT           NOT NULL,
    Itinerary     VARCHAR(255)  NOT NULL,
    Notes         VARCHAR(255),
    RegionID      INT           NOT NULL,
    CONSTRAINT chk_plan_duration CHECK (DurationDays > 0),
    CONSTRAINT fk_plan_region    FOREIGN KEY (RegionID) REFERENCES REGION(RegionID)
);

-- ---------------------------------------------------------------------
-- TOURIST_PLACE: tourist attractions in each region
-- ---------------------------------------------------------------------
CREATE TABLE TOURIST_PLACE (
    PlaceID      INT           PRIMARY KEY,
    PlaceName    VARCHAR(100)  NOT NULL,
    City         VARCHAR(100)  NOT NULL,
    Description  VARCHAR(255),
    RegionID     INT           NOT NULL,
    CONSTRAINT fk_place_region FOREIGN KEY (RegionID) REFERENCES REGION(RegionID)
);

-- ---------------------------------------------------------------------
-- POPULAR_FOOD: popular local dishes in each region
-- ---------------------------------------------------------------------
CREATE TABLE POPULAR_FOOD (
    FoodID       INT           PRIMARY KEY,
    FoodName     VARCHAR(100)  NOT NULL,
    Description  VARCHAR(255),
    RegionID     INT           NOT NULL,
    CONSTRAINT fk_food_region FOREIGN KEY (RegionID) REFERENCES REGION(RegionID)
);


-- =====================================================================
--  2. SAMPLE DATA
-- =====================================================================

-- ---------------------------------------------------------------------
-- REGION
-- ---------------------------------------------------------------------
INSERT INTO REGION VALUES (1, 'Asir',    'Mountain region known for its cool weather, green highlands and traditional villages. Capital city: Abha.');
INSERT INTO REGION VALUES (2, 'Jazan',   'Coastal region on the Red Sea known for its beaches, islands and mountain villages.');
INSERT INTO REGION VALUES (3, 'Najran',  'Historic region near the southern border known for ancient sites, mud palaces and farms.');
INSERT INTO REGION VALUES (4, 'Al Baha', 'Mountain region known for its forests, mild weather and heritage stone villages.');

-- ---------------------------------------------------------------------
-- TOURIST (sample names, phones and emails)
-- ---------------------------------------------------------------------
INSERT INTO TOURIST VALUES (1, 'Ahmed Saleh',     'Saudi',     '+966501234567', 'ahmed.saleh@example.com');
INSERT INTO TOURIST VALUES (2, 'Sara Khalid',     'Saudi',     '+966552345678', 'sara.khalid@example.com');
INSERT INTO TOURIST VALUES (3, 'Omar Hassan',     'Egyptian',  '+966563456789', 'omar.hassan@example.com');
INSERT INTO TOURIST VALUES (4, 'Fatimah Ali',     'Kuwaiti',   '+96550123456',  'fatimah.ali@example.com');
INSERT INTO TOURIST VALUES (5, 'John Smith',      'British',   '+447700123456', 'john.smith@example.com');
INSERT INTO TOURIST VALUES (6, 'Yusuf Rahman',    'Indonesian','+966574567890', 'yusuf.rahman@example.com');
INSERT INTO TOURIST VALUES (7, 'Noura Abdullah',  'Emirati',   '+971501234567', 'noura.abdullah@example.com');
INSERT INTO TOURIST VALUES (8, 'Maria Lopez',     'Spanish',   '+34612345678',  'maria.lopez@example.com');

-- ---------------------------------------------------------------------
-- INQUIRY
-- ---------------------------------------------------------------------
INSERT INTO INQUIRY VALUES (1,  'Best time to visit Abha?',                    DATE '2026-05-02', 1, 1);
INSERT INTO INQUIRY VALUES (2,  'Hotels near Al Soudah?',                      DATE '2026-05-03', 2, 1);
INSERT INTO INQUIRY VALUES (3,  'Family-friendly activities in Jazan?',        DATE '2026-05-05', 3, 2);
INSERT INTO INQUIRY VALUES (4,  'How can I get to Farasan Islands?',           DATE '2026-05-08', 5, 2);
INSERT INTO INQUIRY VALUES (5,  'Opening hours of Al-Ukhdood site?',           DATE '2026-05-10', 4, 3);
INSERT INTO INQUIRY VALUES (6,  'Is Rijal Almaa village open for visitors?',   DATE '2026-05-12', 8, 1);
INSERT INTO INQUIRY VALUES (7,  'Where can I try traditional food in Al Baha?',DATE '2026-05-15', 6, 4);
INSERT INTO INQUIRY VALUES (8,  'Best hiking trails in Al Baha?',              DATE '2026-05-18', 7, 4);
INSERT INTO INQUIRY VALUES (9,  'Is the weather in Jazan hot in summer?',      DATE '2026-05-20', 1, 2);
INSERT INTO INQUIRY VALUES (10, 'Guided tours available in Najran?',           DATE '2026-05-22', 5, 3);

-- ---------------------------------------------------------------------
-- TOUR_PLAN
-- ---------------------------------------------------------------------
INSERT INTO TOUR_PLAN VALUES (1, 3, 'Day 1: Abha city - Day 2: Al Soudah - Day 3: Rijal Almaa',
                              'Bring warm clothes for the mountains', 1);
INSERT INTO TOUR_PLAN VALUES (2, 5, 'Day 1: Abha - Day 2: Al Soudah - Day 3: Rijal Almaa - Day 4: Al Habala - Day 5: Local markets',
                              'Best in summer', 1);
INSERT INTO TOUR_PLAN VALUES (3, 4, 'Day 1: Jazan Corniche - Day 2-3: Farasan Islands - Day 4: Al-Arida mountains',
                              'Ferry booking needed for Farasan', 2);
INSERT INTO TOUR_PLAN VALUES (4, 2, 'Day 1: Al-Ukhdood archaeological site - Day 2: Emarah Palace and Najran Dam',
                              'Suitable for history lovers', 3);
INSERT INTO TOUR_PLAN VALUES (5, 3, 'Day 1: Raghadan Forest - Day 2: Thee Ain village - Day 3: Shada mountain',
                              'Comfortable shoes recommended', 4);

-- ---------------------------------------------------------------------
-- TOURIST_PLACE
-- ---------------------------------------------------------------------
INSERT INTO TOURIST_PLACE VALUES (1,  'Al Soudah',          'Abha',        'Highest mountain area in the Kingdom with forests and cable cars', 1);
INSERT INTO TOURIST_PLACE VALUES (2,  'Rijal Almaa',        'Rijal Almaa', 'Heritage village with colorful multi-storey stone buildings', 1);
INSERT INTO TOURIST_PLACE VALUES (3,  'Al Habala',          'Abha',        'Hanging village on a cliff reached by cable car', 1);
INSERT INTO TOURIST_PLACE VALUES (4,  'Jazan Corniche',     'Jazan',       'Sea front with parks, walkways and family areas', 2);
INSERT INTO TOURIST_PLACE VALUES (5,  'Al-Arida',           'Al-Arida',    'Green mountain area with terraces and viewpoints', 2);
INSERT INTO TOURIST_PLACE VALUES (6,  'Farasan Islands',    'Farasan',     'Group of islands with beaches, coral reefs and wildlife', 2);
INSERT INTO TOURIST_PLACE VALUES (7,  'Al-Ukhdood Site',    'Najran',      'Ancient archaeological site with historic ruins', 3);
INSERT INTO TOURIST_PLACE VALUES (8,  'Emarah Palace',      'Najran',      'Traditional mud palace that shows Najran architecture', 3);
INSERT INTO TOURIST_PLACE VALUES (9,  'Thee Ain Village',   'Al Makhwah',  'Marble heritage village on a rocky hill', 4);
INSERT INTO TOURIST_PLACE VALUES (10, 'Raghadan Forest',    'Al Baha',     'Forest park with walking paths and mountain views', 4);

-- ---------------------------------------------------------------------
-- POPULAR_FOOD
-- ---------------------------------------------------------------------
INSERT INTO POPULAR_FOOD VALUES (1, 'Al-Akeeda',    'Thick traditional dough dish served with ghee and honey', 1);
INSERT INTO POPULAR_FOOD VALUES (2, 'Haneeth',      'Slow-cooked lamb served over rice', 1);
INSERT INTO POPULAR_FOOD VALUES (3, 'Makshan Fish', 'Spiced fish cooked with onions and peppers', 2);
INSERT INTO POPULAR_FOOD VALUES (4, 'Maghash',      'Meat and vegetables cooked in a stone pot', 2);
INSERT INTO POPULAR_FOOD VALUES (5, 'Areeka',       'Bread mixed with dates, ghee and honey', 1);
INSERT INTO POPULAR_FOOD VALUES (6, 'Mandi',        'Rice and meat cooked with special spices', 3);
INSERT INTO POPULAR_FOOD VALUES (7, 'Najran Dates', 'Local dates grown in the farms of Najran', 3);
INSERT INTO POPULAR_FOOD VALUES (8, 'Dagabees',     'Dough balls cooked in meat broth', 4);
INSERT INTO POPULAR_FOOD VALUES (9, 'Al Baha Honey','Natural honey from the mountains of Al Baha', 4);

COMMIT;


-- =====================================================================
--  3. VIEWS
-- =====================================================================

-- Shows every inquiry with the tourist who asked it and the region
CREATE VIEW inquiryDetailsView AS
SELECT  i.InquiryID,
        i.Question,
        i.InquiryDate,
        t.Name        AS TouristName,
        t.Nationality,
        r.RegionName
FROM    INQUIRY i
JOIN    TOURIST t ON i.TouristID = t.TouristID
JOIN    REGION  r ON i.RegionID  = r.RegionID;

-- Shows every tourist place with its region
CREATE VIEW regionPlacesView AS
SELECT  r.RegionName,
        p.PlaceName,
        p.City,
        p.Description
FROM    TOURIST_PLACE p
JOIN    REGION r ON p.RegionID = r.RegionID;


-- =====================================================================
--  4. QUERIES
-- =====================================================================

-- Q1: Display all regions
SELECT * FROM REGION;

-- Q2: Display all tourists ordered by name
SELECT * FROM TOURIST
ORDER BY Name;

-- Q3: Display every inquiry with the tourist name and region (using the view)
SELECT * FROM inquiryDetailsView
ORDER BY InquiryDate;

-- Q4: Display tourist places in the Asir region
SELECT p.PlaceName, p.City, p.Description
FROM   TOURIST_PLACE p
JOIN   REGION r ON p.RegionID = r.RegionID
WHERE  r.RegionName = 'Asir';

-- Q5: Display popular food in the Jazan region
SELECT f.FoodName, f.Description
FROM   POPULAR_FOOD f
JOIN   REGION r ON f.RegionID = r.RegionID
WHERE  r.RegionName = 'Jazan';

-- Q6: Count the tourist places in each region
SELECT   r.RegionName, COUNT(p.PlaceID) AS NumberOfPlaces
FROM     REGION r
LEFT JOIN TOURIST_PLACE p ON r.RegionID = p.RegionID
GROUP BY r.RegionName
ORDER BY NumberOfPlaces DESC;

-- Q7: Count the inquiries about each region
SELECT   r.RegionName, COUNT(i.InquiryID) AS NumberOfInquiries
FROM     REGION r
LEFT JOIN INQUIRY i ON r.RegionID = i.RegionID
GROUP BY r.RegionName;

-- Q8: Display tour plans longer than 3 days with their region
SELECT t.PlanID, r.RegionName, t.DurationDays, t.Itinerary
FROM   TOUR_PLAN t
JOIN   REGION r ON t.RegionID = r.RegionID
WHERE  t.DurationDays > 3;

-- Q9: Display tourists who are not Saudi
SELECT Name, Nationality, Email
FROM   TOURIST
WHERE  Nationality <> 'Saudi';

-- Q10: Search inquiries that mention hotels or hiking
SELECT InquiryID, Question
FROM   INQUIRY
WHERE  Question LIKE '%Hotel%' OR Question LIKE '%hiking%';

-- Q11: Display tourists who asked more than one inquiry
SELECT   t.Name, COUNT(i.InquiryID) AS NumberOfInquiries
FROM     TOURIST t
JOIN     INQUIRY i ON t.TouristID = i.TouristID
GROUP BY t.Name
HAVING   COUNT(i.InquiryID) > 1;

-- Q12: Region summary: number of places, foods and tour plans in each region
SELECT r.RegionName,
       (SELECT COUNT(*) FROM TOURIST_PLACE p WHERE p.RegionID = r.RegionID) AS Places,
       (SELECT COUNT(*) FROM POPULAR_FOOD  f WHERE f.RegionID = r.RegionID) AS Foods,
       (SELECT COUNT(*) FROM TOUR_PLAN     t WHERE t.RegionID = r.RegionID) AS Plans
FROM   REGION r;

-- Q13: Average tour plan duration for each region
SELECT   r.RegionName, AVG(t.DurationDays) AS AverageDays
FROM     REGION r
JOIN     TOUR_PLAN t ON r.RegionID = t.RegionID
GROUP BY r.RegionName;

-- Q14: Display places from the view for Al Baha
SELECT * FROM regionPlacesView
WHERE  RegionName = 'Al Baha';


-- =====================================================================
--  5. UPDATE AND DELETE EXAMPLES
-- =====================================================================

-- Update a tourist's phone number
UPDATE TOURIST
SET    Phone = '+966509876543'
WHERE  TouristID = 1;

-- Update the notes of a tour plan
UPDATE TOUR_PLAN
SET    Notes = 'Best between June and August'
WHERE  PlanID = 2;

-- Delete an inquiry
DELETE FROM INQUIRY
WHERE  InquiryID = 10;

COMMIT;
