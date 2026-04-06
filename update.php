<?php
include 'dbconfig.php';

$stmt = $pdo->prepare("UPDATE rock_concerts SET tickets_sold = ? WHERE concert_id = ?");
$stmt->execute([95000, 2]);

echo "Record updated successfully!";
?>