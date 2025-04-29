<?php
	require "includes/header.php";
	try{
		require_once('../../pdo_connect_final.php'); //Connect to the database
		$sql = 'SELECT Price, COUNT(*) AS AccessoryCount
            FROM 
                Accessory
            GROUP BY 
                Price
            HAVING 
                COUNT(*) > 1;'; // SQL Query
		$result = $dbc-> query($sql);
	} catch (PDOException $e){
		echo $e->getMessage();
	}

    echo "<h2>Count of Accessories with Duplicate Prices</h2>"; // SQL Query Title Here

    echo "<table>";
    echo "<tr>";
    echo "<th>Price</th>"; // repeat this statement for each column name
    echo "<th>Accessory Count</th>";
    echo "</tr>";

    foreach ($result as $row) {
        echo "<tr>";
        echo "<td>".$row['Price']."</td>"; // repeat this statement for each column
        echo "<td>".$row['AccessoryCount']."</td>";
        echo "</tr>";
    }

    echo "</table></main></body></html>"; // close all remaining html tags
?>
