-- Failed query:
-- -- Failed query:
CREATE EXTENSION hstore;
-- -- 
CREATE TYPE Human AS(
  name TEXT,
  birthday DATE,
  dna CHAR[4][4],
  bio JSON,
  skills hstore,
);

CREATE table programmers(
  id SERIAL PRIMARY KEY,
  details Human
);

CREATE table designers(
  id SERIAL PRIMARY KEY,
  details Human
);



INSERT INTO programmers(details)
VALUES (
  ROW(
    'Jeff',
    '1969-08-15',
    ARRAY['A', 'T', 'G', 'C'],
    '{"about": "Jeff is 10x dev"}'::json,
    'java=>expert,js=>noob'::hstore
  )
)

SELECT 
  (details).dna,
  (details).bio,
  (details).skills -> 'java' as java_skill

FROM 
  programmers
WHERE
  (details).name = 'Jeff';

CREATE TABLE lambo(
  id SERIAL PRIMARY KEY,
  model TEXT,
  programmer_id INT,
  FOREIGN KEY (programmer_id) REFERENCES programmers(id)
);

SELECT p.id, lambo.model 
FROM programmers p
LEFT JOIN lambo ON p.id = lambo.programmer_id;