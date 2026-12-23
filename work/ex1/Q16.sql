SELECT
    category.name,
    SUM(payment.amount)
FROM
    payment
    LEFT JOIN rental USING (rental_id)
    LEFT JOIN inventory USING (inventory_id)
    LEFT JOIN film_category USING (film_id)
    LEFT JOIN category USING (category_id)
GROUP BY
    category.name;