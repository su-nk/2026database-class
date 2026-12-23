SELECT
    category.name,
    SUM(
        FLOOR(DATE_PART ('epoch', rental.return_date) / 86400) - FLOOR(DATE_PART ('epoch', rental.rental_date) / 86400)
    ) / COUNT(rental.rental_id) AS avg_rental_duration
FROM
    payment
    LEFT JOIN rental USING (rental_id)
    LEFT JOIN inventory USING (inventory_id)
    LEFT JOIN film_category USING (film_id)
    LEFT JOIN category USING (category_id)
GROUP BY
    category.name;