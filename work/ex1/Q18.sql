SELECT
    country.country,
    COUNT(DISTINCT customer.customer_id) AS customer_count,
    SUM(payment.amount) AS total_payment
FROM
    payment
    LEFT JOIN customer USING (customer_id)
    LEFT JOIN address USING (address_id)
    LEFT JOIN city USING (city_id)
    LEFT JOIN country USING (country_id)
GROUP BY
    country.country;