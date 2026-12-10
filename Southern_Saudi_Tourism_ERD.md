# ER Diagram – Southern Saudi Arabia Tourism

Chen Notation ERD for the Southern Saudi Arabia Tourism Database (ITEC 211 – Database Concepts and Design).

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

- The diagram follows Chen Notation: entities are rectangles, relationships are diamonds, and attributes are ovals.
- Primary keys are underlined in the original diagram.
- Foreign keys (FK) are not drawn in Chen Notation; they are added here to show how each relationship is implemented in SQL.
