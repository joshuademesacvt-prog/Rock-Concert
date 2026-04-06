<?php
include 'dbconfig.php';

$stmt = $pdo->prepare("SELECT * FROM rock_concerts WHERE concert_id = ?");
$stmt->execute([1]);
$result = $stmt->fetch(PDO::FETCH_ASSOC);

echo "<pre>";
print_r($result);
echo "</pre>";
?>