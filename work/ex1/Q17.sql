SELECT
    category.name,
    AVG(
        DATE_PART (
            'day',
            DATE_TRUNC ('day', return_date) - DATE_TRUNC ('day', rental_date)
        )
    ) AS avg_rental_duration
FROM
    payment
    LEFT JOIN rental USING (rental_id)
    LEFT JOIN inventory USING (inventory_id)
    LEFT JOIN film_category USING (film_id)
    LEFT JOIN category USING (category_id)
GROUP BY
    category.name;