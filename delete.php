<?php
include 'dbconfig.php';

$stmt = $pdo->prepare("DELETE FROM rock_concerts WHERE concert_id = ?");
$stmt->execute([3]);

echo "Record deleted successfully!";
?>