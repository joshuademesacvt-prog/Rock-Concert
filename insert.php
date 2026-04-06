<?php
include 'dbconfig.php';

$stmt = $pdo->prepare("INSERT INTO rock_concerts (band_name, venue, concert_date, tickets_sold, ticket_price) VALUES (?, ?, ?, ?, ?)");
$stmt->execute(['Nirvana', 'Seattle Center', '2025-11-12', 25000, 100.00]);

echo "Record inserted successfully!";
?>