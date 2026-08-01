# Assignment 5 - Musicana Records Database Design

## Overview
This assignment involves designing a database for Musicana Records to store information about musicians, instruments, albums, and songs.

## Files Included

1. **ERD_Diagram.md** - Part 1: Entity Relationship Diagram design
2. **schema.sql** - Part 2: Database schema with SQL DDL statements

## Part 1: ERD Diagram

The ERD includes:
- **4 Main Entities**: Musician, Instrument, Album, Song
- **4 Relationships**:
  - Musician ↔ Instrument (Many-to-Many)
  - Album → Song (One-to-Many)
  - Song ↔ Musician (Many-to-Many)
  - Album → Musician (Many-to-One for Producer)

See `ERD_Diagram.md` for detailed entity attributes and relationship descriptions.

## Part 2: Database Schema

The schema includes:
- **6 Tables**: 4 main entity tables + 2 junction tables for many-to-many relationships
- **Primary Keys**: Defined for all entities
- **Foreign Keys**: Properly established for all relationships
- **Constraints**: UNIQUE constraints on title fields, NOT NULL where required
- **Indexes**: Added for foreign keys to improve query performance

See `schema.sql` for the complete SQL DDL statements.

## Database Design Decisions

1. **Musician ID**: Used INT as primary key (could be auto-increment in production)
2. **Instrument Name**: Used VARCHAR as primary key since it's described as "unique name"
3. **Album ID**: Used INT as primary key
4. **Song ID**: Used INT as primary key
5. **Junction Tables**: Created `Musician_Instrument` and `Song_Musician` to handle many-to-many relationships
6. **Producer Relationship**: Implemented as foreign key in Album table (many-to-one)

## How to Use

1. Review the ERD diagram in `ERD_Diagram.md`
2. Execute the SQL schema in `schema.sql` to create the database structure
3. The schema is ready for data insertion and queries

## Notes

- All relationships from the requirements are properly implemented
- The constraint "no song may appear on more than one album" is enforced by the foreign key relationship (one-to-many)
- The producer relationship ensures each album has exactly one producer
- Many-to-many relationships are properly normalized using junction tables
