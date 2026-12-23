SELECT
    city.city
FROM
    city
    LEFT JOIN address USING(city_id)
WHERE
    address.address_id IS NULL;