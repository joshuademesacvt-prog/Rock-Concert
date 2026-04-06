<?php
include 'dbconfig.php';

$stmt = $pdo->query("SELECT * FROM rock_concerts");
$results = $stmt->fetchAll(PDO::FETCH_ASSOC);

echo "<pre>";
print_r($results);
echo "</pre>";
?>