SELECT
    city.city
FROM
    city
    LEFT JOIN address USING(city_id)
where
    address.city_id IS NULL;