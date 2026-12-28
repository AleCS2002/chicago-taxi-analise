-- Consultas do projeto Zuber (corridas de táxi em Chicago)
-- Sprint 7 do bootcamp de Análise de Dados da TripleTen

-- 1. Corridas por empresa em 15 e 16 de novembro de 2017
SELECT c.company_name, COUNT(t.trip_id) trips_amount
FROM cabs c
INNER JOIN trips t ON t.cab_id = c.cab_id
WHERE
    t.start_ts >= '2017-11-15' AND t.start_ts < '2017-11-17'
GROUP BY
    c.company_name
ORDER BY
    trips_amount DESC;

-- 2. Empresas com "Yellow" ou "Blue" no nome, de 1 a 7 de novembro
SELECT c.company_name, COUNT(t.trip_id) trips_amount
FROM cabs c
INNER JOIN trips t ON t.cab_id = c.cab_id
WHERE
    (company_name LIKE '%Yellow%' OR company_name LIKE '%Blue%')
    AND t.start_ts >= '2017-11-01'
    AND t.start_ts < '2017-11-08'
GROUP BY
    c.company_name
ORDER BY
    trips_amount DESC;

-- 3. Flash Cab, Taxi Affiliation Services e demais empresas, de 1 a 7 de novembro
SELECT
    CASE
        WHEN c.company_name = 'Flash Cab' THEN 'Flash Cab'
        WHEN c.company_name = 'Taxi Affiliation Services' THEN 'Taxi Affiliation Services'
        ELSE 'Other'
    END company,  COUNT(t.trip_id) trips_amount
FROM cabs c
INNER JOIN trips t ON t.cab_id = c.cab_id
WHERE
    t.start_ts >= '2017-11-01'
    AND t.start_ts < '2017-11-08'
GROUP BY
    company
ORDER BY
    trips_amount DESC;

-- 5. Classificação do clima por hora
SELECT
    ts,
    CASE
        WHEN description LIKE '%rain%' THEN 'Bad'
        WHEN description LIKE '%storm%' THEN 'Bad'
        ELSE 'Good'
    END weather_conditions
FROM weather_records;

-- 6. Corridas de sábado do Loop ao O'Hare, com o clima e a duração
SELECT
    t.start_ts,
    CASE
        WHEN w.description LIKE '%rain%' THEN 'Bad'
        WHEN w.description LIKE '%storm%' THEN 'Bad'
        ELSE 'Good'
    END weather_conditions, t.duration_seconds
FROM trips t
INNER JOIN weather_records w ON w.ts = t.start_ts
WHERE
    EXTRACT(DOW FROM start_ts) = 6
    AND pickup_location_id = 50
    AND dropoff_location_id = 63
    AND w.description IS NOT NULL
ORDER BY
    t.trip_id;
