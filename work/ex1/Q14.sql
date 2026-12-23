SELECT
    store.store_id,
    address.address,
    city.city
FROM
    store
    LEFT JOIN address USING(address_id)
    LEFT JOIN city USING(city_id);