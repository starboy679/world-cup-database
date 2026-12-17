# World Cup Database

A PostgreSQL database project that stores FIFA World Cup match results and explores tournament statistics using SQL queries and Bash scripts.

## Project Overview

The database is designed around two relational tables:

- **teams:** Stores unique team IDs and team names.
- **games:** Stores tournament years, rounds, winners, opponents, and goals scored.

The tables are connected using foreign keys to maintain data integrity and avoid duplicate team records.

## Technologies

- PostgreSQL
- SQL
- Bash
- psql CLI

## Project Files

| File | Description |
|---|---|
| `worldcup.sql` | Database schema, constraints, and sample data. |
| `insert_data.sh` | Imports match records from a CSV file into PostgreSQL. |
| `queries.sh` | Runs analytical SQL queries on World Cup matches. |

## Key Features

- Relational database design.
- CSV data import using Bash.
- Primary keys, foreign keys, and unique constraints.
- Duplicate prevention using `ON CONFLICT DO NOTHING`.
- SQL joins and aggregate functions.
- Tournament statistics and historical analysis.

## SQL Analysis

The project answers questions such as:

- Total goals scored by winning teams.
- Total goals scored by both teams.
- Average goals per match.
- Highest number of goals scored in a single game.
- Number of games where the winner scored more than two goals.
- Winner of the 2018 World Cup final.
- Teams participating in specific tournament rounds.
- Historical World Cup champions.

## Setup and Usage

Requirements: PostgreSQL and the `psql` command-line tool.

Clone the repository:

```bash
git clone https://github.com/starboy679/world-cup-database.git
cd world-cup-database
```

Restore the database:

```bash
psql -U postgres -f worldcup.sql
```

To import CSV data, place `games.csv` in the project directory and configure the database connection in `insert_data.sh`.

Run the scripts:

```bash
chmod +x insert_data.sh queries.sh
./insert_data.sh
./queries.sh
```

## Skills Demonstrated

- Relational database design
- SQL joins and aggregate functions
- Data insertion and CSV processing
- Database constraints and relationships
- Bash scripting
- Data analysis using PostgreSQL

## Author

**Abdalbagi Mokhtar**

GitHub: [@starboy679](https://github.com/starboy679)

Part of the [freeCodeCamp Relational Database Certification](https://www.freecodecamp.org/learn/relational-database/).
