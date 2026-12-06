create schema if not exists bronze;
create schema if not exists silver;
create schema if not exists gold;

drop table if exists bronze.occupations cascade;
create table bronze.occupations (
    occupationid text,
    name text,
    _source_file text default 'occupations.csv',
    _loaded_at timestamptz default now()
);

drop table if exists bronze.education_levels cascade;
create table bronze.education_levels (
    educationid text,
    name text,
    _source_file text default 'education_levels.csv',
    _loaded_at timestamptz default now()
);

drop table if exists bronze.users cascade;
create table bronze.users (
    userid text,
    fname text,
    lname text,
    age text,
    gender text,
    occupationid text,
    educationid text,
    _source_file text default 'users.csv',
    _loaded_at timestamptz default now()
);

drop table if exists bronze.books cascade;
create table bronze.books (
    isbn text,
    title text,
    author text,
    release_year text,
    publisher text,
    _source_file text default 'books.csv',
    _loaded_at timestamptz default now()
);

drop table if exists bronze.ratings cascade;
create table bronze.ratings (
    ratingid bigint generated always as identity,
    isbn text,
    userid text,
    rating text,
    datetime text,
    _source_file text default 'ratings.csv',
    _loaded_at timestamptz default now()
);

\copy bronze.occupations (occupationid, name) from 'ingestion/data/occupations.csv' with (format csv, header true, delimiter ',')
\copy bronze.education_levels (educationid, name) from 'ingestion/data/education_levels.csv' with (format csv, header true, delimiter ',')
\copy bronze.users (userid, fname, lname, age, gender, occupationid, educationid) from 'ingestion/data/users.csv' with (format csv, header true, delimiter ',')
\copy bronze.books (isbn, title, author, release_year, publisher) from 'ingestion/data/books.csv' with (format csv, header true, delimiter ',')
\copy bronze.ratings (isbn, userid, rating, datetime) from 'ingestion/data/ratings.csv' with (format csv, header true, delimiter ',')