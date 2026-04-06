<?php
include 'dbconfig.php';

$stmt = $pdo->query("SELECT * FROM rock_concerts");
echo "<table border='1'>
<tr>
<th>ID</th><th>Band</th><th>Venue</th><th>Date</th><th>Tickets Sold</th><th>Price</th><th>Total Revenue</th>
</tr>";

while ($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
    echo "<tr>
    <td>{$row['concert_id']}</td>
    <td>{$row['band_name']}</td>
    <td>{$row['venue']}</td>
    <td>{$row['concert_date']}</td>
    <td>{$row['tickets_sold']}</td>
    <td>{$row['ticket_price']}</td>
    <td>{$row['total_revenue']}</td>
    </tr>";
}
echo "</table>";
?>