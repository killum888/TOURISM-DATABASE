# Southern Saudi Arabia Tourism Database

A relational database mini project designed to organize and manage tourism information in the southern region of Saudi Arabia, including tourists, inquiries, regions, tour plans, tourist places, and popular local food.

![Project Status](https://img.shields.io/badge/Status-Completed-brightgreen)
![Database](https://img.shields.io/badge/Database-SQL-blue)
![Notation](https://img.shields.io/badge/ERD-Chen%20Notation-orange)

## 1. Project Overview

The Southern Saudi Arabia Tourism Database is a relational database designed to store, manage, and retrieve tourism information in the southern region of Saudi Arabia.

The system manages information about tourists, the inquiries they ask, the regions they are interested in, and the tour plans, tourist places, and popular local food available in each region.

### Project Goal

To create an organized database that makes tourism information easier to store, manage, and retrieve.

## 2. Key Features

- Tourist information management
- Recording tourist inquiries about regions
- Region management
- Tour plans for each region
- Tourist places and attractions for each region
- Popular local food for each region
- Data integrity using Primary Keys and Foreign Keys
- Website mockups showing how the system could look in a real application

## 3. Database Design

The database consists of 6 main tables.

| No. | Table Name | Description |
|---|---|---|
| 1 | TOURIST | Stores tourist information |
| 2 | INQUIRY | Stores questions asked by tourists |
| 3 | REGION | Stores southern regions information |
| 4 | TOUR_PLAN | Stores travel plans for each region |
| 5 | TOURIST_PLACE | Stores tourist attractions for each region |
| 6 | POPULAR_FOOD | Stores popular local food for each region |

### Entity Relationship Diagram (ERD)

The ERD is drawn using Chen Notation and shows the entities, attributes, primary keys, relationships, and cardinality.

![ER Diagram - Southern Saudi Arabia Tourism](Southern_Saudi_Tourism_ERD.png)

## 4. Relationships & Cardinality

| Relationship | Entities | Cardinality | Meaning |
|---|---|---|---|
| ASKS | TOURIST – INQUIRY | One-to-Many (1:N) | One tourist can ask many inquiries |
| ABOUT | REGION – INQUIRY | One-to-Many (1:N) | One region can have many inquiries about it |
| HAS_PLAN | REGION – TOUR_PLAN | One-to-Many (1:N) | One region can have many tour plans |
| HAS_PLACE | REGION – TOURIST_PLACE | One-to-Many (1:N) | One region can have many tourist places |
| HAS_FOOD | REGION – POPULAR_FOOD | One-to-Many (1:N) | One region can have many popular foods |

## 5. Tables and Attributes

### TOURIST
| Attribute | Data Type | Key |
|---|---|---|
| TouristID | INT | PK |
| Name | VARCHAR(100) | |
| Nationality | VARCHAR(50) | |
| Phone | VARCHAR(20) | |
| Email | VARCHAR(100) | |

### INQUIRY
| Attribute | Data Type | Key |
|---|---|---|
| InquiryID | INT | PK |
| Question | VARCHAR(255) | |
| InquiryDate | DATE | |
| TouristID | INT | FK → TOURIST |
| RegionID | INT | FK → REGION |

### REGION
| Attribute | Data Type | Key |
|---|---|---|
| RegionID | INT | PK |
| RegionName | VARCHAR(100) | |
| Description | VARCHAR(255) | |

### TOUR_PLAN
| Attribute | Data Type | Key |
|---|---|---|
| PlanID | INT | PK |
| DurationDays | INT | |
| Itinerary | VARCHAR(255) | |
| Notes | VARCHAR(255) | |
| RegionID | INT | FK → REGION |

### TOURIST_PLACE
| Attribute | Data Type | Key |
|---|---|---|
| PlaceID | INT | PK |
| PlaceName | VARCHAR(100) | |
| City | VARCHAR(100) | |
| Description | VARCHAR(255) | |
| RegionID | INT | FK → REGION |

### POPULAR_FOOD
| Attribute | Data Type | Key |
|---|---|---|
| FoodID | INT | PK |
| FoodName | VARCHAR(100) | |
| Description | VARCHAR(255) | |
| RegionID | INT | FK → REGION |

## 6. SQL Implementation

```sql
CREATE TABLE TOURIST (
    TouristID   INT PRIMARY KEY,
    Name        VARCHAR(100),
    Nationality VARCHAR(50),
    Phone       VARCHAR(20),
    Email       VARCHAR(100)
);

CREATE TABLE REGION (
    RegionID    INT PRIMARY KEY,
    RegionName  VARCHAR(100),
    Description VARCHAR(255)
);

CREATE TABLE INQUIRY (
    InquiryID   INT PRIMARY KEY,
    Question    VARCHAR(255),
    InquiryDate DATE,
    TouristID   INT,
    RegionID    INT,
    FOREIGN KEY (TouristID) REFERENCES TOURIST(TouristID),
    FOREIGN KEY (RegionID)  REFERENCES REGION(RegionID)
);

CREATE TABLE TOUR_PLAN (
    PlanID       INT PRIMARY KEY,
    DurationDays INT,
    Itinerary    VARCHAR(255),
    Notes        VARCHAR(255),
    RegionID     INT,
    FOREIGN KEY (RegionID) REFERENCES REGION(RegionID)
);

CREATE TABLE TOURIST_PLACE (
    PlaceID     INT PRIMARY KEY,
    PlaceName   VARCHAR(100),
    City        VARCHAR(100),
    Description VARCHAR(255),
    RegionID    INT,
    FOREIGN KEY (RegionID) REFERENCES REGION(RegionID)
);

CREATE TABLE POPULAR_FOOD (
    FoodID      INT PRIMARY KEY,
    FoodName    VARCHAR(100),
    Description VARCHAR(255),
    RegionID    INT,
    FOREIGN KEY (RegionID) REFERENCES REGION(RegionID)
);
```

> REGION and TOURIST are created first because the other tables reference them through foreign keys.

## 7. App Mockups

The project includes illustrative mockups that show how the tourism website would look if it were built for real.

> All images used in the mockups were generated using AI.

## 8. Technology Stack

| Technology | Purpose |
|---|---|
| SQL | Database creation and table definitions |
| Chen Notation | ER diagram design |
| GitHub | Project version control and documentation |

## 9. Repository Structure

```text
TOURISM-DATABASE/
│
├── Southern_Saudi_Tourism_ERD.png
├── Tourism_Database.pdf
└── README.md
```

## 10. Team Members

- Mohammed Ali Aati (محمد علي عاتي)
- Abdulrahman Khalid Mohammed Haidar (عبدالرحمن خالد محمد حيدر)
- Akram Abdulrahman Khawaji (أكرم عبدالرحمن خواجي)
- Ali Ahmed Maashi (علي أحمد معشي)

**Course:** ITEC 211 – Database Concepts and Design

**Project Type:** Academic Mini Project
