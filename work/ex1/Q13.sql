SELECT
    *
FROM
    store
    LEFT JOIN address USING(address_id);