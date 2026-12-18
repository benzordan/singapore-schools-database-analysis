# Singapore Local Schools Database and Analysis

CM3010 Databases and Advanced Data Techniques mid-term coursework (BSc Computer Science, University of London).

## Overview

This project designs a relational database of Singapore primary and secondary schools to study differences between "elite" and "neighbourhood" schools. The analysis looks at public transport (MRT and bus) accessibility, leadership-to-staff ratios, Special Assistance Plan schools, clustering of elite programmes such as the Integrated Programme and Gifted Education Programme, and how prestige is spread across planning areas.

The source data is the public "General information of schools" dataset from data.gov.sg.

## Contents

- `RelationalTables.sql`: SQL statements that create the database schema (16 tables).

## Design

1. Identified the attributes needed to answer the research questions.
2. Modelled the data as an entity-relationship diagram and relational schema.
3. Normalised the tables to Boyce-Codd Normal Form (BCNF).
4. Resolved many-to-many relationships with three junction tables: `SchoolNiches`, `SchoolBusService` and `SchoolMRTStation`.

Tables: SchoolType, Nature, Session, MainLevel, DGPArea, Zone, School, Address, BusService, MRTStation, Staff, StaffRole, Niche, SchoolNiches, SchoolBusService, SchoolMRTStation.

## Findings

Elite pathways cluster geographically in mature residential areas, and schools with more elite programmes have a higher average leadership count.

## Tech stack

SQL (MySQL)

## Running

    mysql -u <user> -p < RelationalTables.sql

## Author

Ben Zordan
