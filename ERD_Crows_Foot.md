# ER Diagram – Crow's Foot Notation

Crow's Foot ERD showing the tables, primary keys, foreign keys and relationships of the database.

## Diagram

```mermaid
erDiagram
    TOURIST ||--o{ INQUIRY : ASKS
    REGION ||--o{ INQUIRY : ABOUT
    REGION ||--o{ TOUR_PLAN : HAS_PLAN
    REGION ||--o{ TOURIST_PLACE : HAS_PLACE
    REGION ||--o{ POPULAR_FOOD : HAS_FOOD

    TOURIST {
        int TouristID PK
        varchar Name
        varchar Nationality
        varchar Phone
        varchar Email
    }
    INQUIRY {
        int InquiryID PK
        varchar Question
        date InquiryDate
        int TouristID FK
        int RegionID FK
    }
    REGION {
        int RegionID PK
        varchar RegionName
        varchar Description
    }
    TOUR_PLAN {
        int PlanID PK
        int DurationDays
        varchar Itinerary
        varchar Notes
        int RegionID FK
    }
    TOURIST_PLACE {
        int PlaceID PK
        varchar PlaceName
        varchar City
        varchar Description
        int RegionID FK
    }
    POPULAR_FOOD {
        int FoodID PK
        varchar FoodName
        varchar Description
        int RegionID FK
    }
```

## Entities and Attributes

| Entity | Primary Key | Attributes |
|---|---|---|
| TOURIST | TouristID | Name, Nationality, Phone, Email |
| INQUIRY | InquiryID | Question, InquiryDate |
| REGION | RegionID | RegionName, Description |
| TOUR_PLAN | PlanID | DurationDays, Itinerary, Notes |
| TOURIST_PLACE | PlaceID | PlaceName, City, Description |
| POPULAR_FOOD | FoodID | FoodName, Description |

## Relationships

| Relationship | Entity (1) | Entity (N) | Cardinality | Meaning |
|---|---|---|---|---|
| ASKS | TOURIST | INQUIRY | 1:N | One tourist can ask many inquiries |
| ABOUT | REGION | INQUIRY | 1:N | One region can have many inquiries about it |
| HAS_PLAN | REGION | TOUR_PLAN | 1:N | One region can have many tour plans |
| HAS_PLACE | REGION | TOURIST_PLACE | 1:N | One region can have many tourist places |
| HAS_FOOD | REGION | POPULAR_FOOD | 1:N | One region can have many popular foods |

## Notes

- The diagram follows Crow's Foot Notation: each table is a box listing its attributes, and relationships are lines between the tables.
- `||` (two lines) means **exactly one**, and `o{` (circle with crow's foot) means **zero or many**.
- PK marks the primary key, and FK marks a foreign key that links the table to its parent table.
