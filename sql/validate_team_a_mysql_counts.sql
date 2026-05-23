USE ford_team_a;

SELECT 'regions' AS table_name, COUNT(*) AS row_count FROM regions
UNION ALL
SELECT 'booking_channels', COUNT(*) FROM booking_channels
UNION ALL
SELECT 'service_types', COUNT(*) FROM service_types
UNION ALL
SELECT 'service_centers', COUNT(*) FROM service_centers
UNION ALL
SELECT 'customers', COUNT(*) FROM customers
UNION ALL
SELECT 'vehicles', COUNT(*) FROM vehicles
UNION ALL
SELECT 'bookings', COUNT(*) FROM bookings;

SELECT booking_status, COUNT(*) AS total_bookings
FROM bookings
GROUP BY booking_status
ORDER BY total_bookings DESC;

SELECT bc.channel_group, bc.channel_name, COUNT(*) AS total_bookings
FROM bookings b
JOIN booking_channels bc ON b.channel_id = bc.channel_id
GROUP BY bc.channel_group, bc.channel_name
ORDER BY total_bookings DESC;

SELECT r.region_name, COUNT(*) AS total_bookings
FROM bookings b
JOIN service_centers sc ON b.service_center_id = sc.service_center_id
JOIN regions r ON sc.region_id = r.region_id
GROUP BY r.region_name
ORDER BY total_bookings DESC;
