<?php
	require "includes/header.php";
	try{
		require_once('../../pdo_connect_final.php'); //Connect to the database
		$sql = 'SELECT AVG(Price) AS AveragePrice
                FROM Accessory;'; // SQL Query
		$result = $dbc-> query($sql);
	} catch (PDOException $e){
		echo $e->getMessage();
	}

    echo "<h2>Average Accessory Price</h2>"; // SQL Query Title Here

    echo "<table>";
    echo "<tr>";
    echo "<th>Average Price</th>"; // repeat this statement for each column name
    echo "</tr>";

    foreach ($result as $row) {
        echo "<tr>";
        echo "<td>".$row['AveragePrice']."</td>"; // repeat this statement for each column
        echo "</tr>";
    }

    echo "</table></main></body></html>"; // close all remaining html tags
?>
