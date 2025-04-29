<?php
ini_set('display_errors', '1');
	require "includes/header.php";
    $word = $_GET['word'];
    $word = '%'.$word.'%';
	try{
		require_once('../../pdo_connect_final.php'); //Connect to the database
		$sql = 'SELECT *
                FROM Accessory
                WHERE Name LIKE ?'; // SQL Query
        $stmt = $dbc->prepare($sql);
        $stmt->bindParam(1, $word);
		$stmt->execute();	
        $result = $stmt->fetchAll();
	} catch (PDOException $e){
		echo $e->getMessage();
	}

    echo "<h2>Accessory Search</h2>"; // SQL Query Title Here

    echo "<table>";
    echo "<tr>";
    echo "<th>Accessory ID</th>"; // repeat this statement for each column name
    echo "<th>Name</th>";
    echo "<th>Price</th>";
    echo "</tr>";

    foreach ($result as $row) {
        echo "<tr>";
        echo "<td>".$row['AccessID']."</td>"; // repeat this statement for each column
        echo "<td>".$row['Name']."</td>";
        echo "<td>".$row['Price']."</td>";
        echo "</tr>";
    }

    echo "</table></main></body></html>"; // close all remaining html tags
?>
