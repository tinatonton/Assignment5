# Assignment 5 - Part 1: ERD Diagram

## Musicana Database - Entity Relationship Diagram

### Entities

1. **Musician**
   - Attributes:
     - `musician_id` (Primary Key)
     - `name`
     - `street`
     - `city`
     - `phone_number`

2. **Instrument**
   - Attributes:
     - `instrument_name` (Primary Key)
     - `musical_key`

3. **Album**
   - Attributes:
     - `album_id` (Primary Key)
     - `title` (Unique)
     - `copyright_date`
     - `producer_id` (Foreign Key to Musician)

4. **Song**
   - Attributes:
     - `song_id` (Primary Key)
     - `title` (Unique)
     - `author`
     - `album_id` (Foreign Key to Album)

### Relationships

1. **Musician ↔ Instrument** (Many-to-Many)
   - Relationship Name: `Plays`
   - A musician can play several instruments
   - An instrument can be played by several musicians
   - **Junction Table**: `Musician_Instrument`

2. **Album → Song** (One-to-Many)
   - Relationship Name: `Contains`
   - Each album has a number of songs
   - No song may appear on more than one album
   - **Foreign Key**: `song.album_id` references `album.album_id`

3. **Song ↔ Musician** (Many-to-Many)
   - Relationship Name: `Performs`
   - Each song is performed by one or more musicians
   - A musician may perform a number of songs
   - **Junction Table**: `Song_Musician`

4. **Album → Musician** (Many-to-One)
   - Relationship Name: `Produced_By`
   - Each album has exactly one musician who acts as its producer
   - A producer may produce several albums
   - **Foreign Key**: `album.producer_id` references `musician.musician_id`

### ERD Visual Representation

```
┌─────────────┐
│  Musician   │
├─────────────┤
│ musician_id │ PK
│ name        │
│ street      │
│ city        │
│ phone_number│
└──────┬──────┘
       │
       │ 1
       │
       │ N
       │
┌──────▼──────┐      ┌──────────────┐
│    Album    │      │  Instrument  │
├─────────────┤      ├──────────────┤
│ album_id    │ PK   │instrument_name│ PK
│ title       │ UQ   │ musical_key  │
│copyright_date│     └──────┬───────┘
│ producer_id │ FK          │
└──────┬──────┘             │
       │                    │
       │ 1                  │ N
       │                    │
       │ N                  │ N
       │                    │
┌──────▼──────┐      ┌──────┴───────┐
│    Song     │      │   Plays      │
├─────────────┤      │(Junction)    │
│ song_id     │ PK   ├──────────────┤
│ title       │ UQ   │ musician_id  │ FK
│ author      │      │instrument_name│ FK
│ album_id    │ FK   └──────────────┘
└──────┬──────┘
       │
       │ N
       │
       │ N
       │
┌──────▼──────┐
│  Performs   │
│ (Junction)  │
├─────────────┤
│ song_id     │ FK
│ musician_id │ FK
└─────────────┘
```

### Relationship Summary Table

| Relationship | Type | Cardinality | Description |
|-------------|------|-------------|-------------|
| Musician - Instrument | Many-to-Many | N:N | Musicians play instruments |
| Album - Song | One-to-Many | 1:N | Albums contain songs |
| Song - Musician | Many-to-Many | N:N | Musicians perform songs |
| Album - Musician | Many-to-One | N:1 | Musicians produce albums |
