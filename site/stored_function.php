<?php
	require "includes/header.php";
	try{
		require_once('../../pdo_connect_final.php'); //Connect to the database
		$sql = 'SELECT getFullName(CustomerID) as CustomerName
                FROM Customer;'; // SQL Query
		$result = $dbc-> query($sql);
	} catch (PDOException $e){
		echo $e->getMessage();
	}

    echo "<h2>Customer Full Names</h2>"; // SQL Query Title Here

    echo "<table>";
    echo "<tr>";
    echo "<th>Customer Full Name</th>"; // repeat this statement for each column name
    echo "</tr>";

    foreach ($result as $row) {
        echo "<tr>";
        echo "<td>".$row['CustomerName']."</td>"; // repeat this statement for each column
        echo "</tr>";
    }

    echo "</table></main></body></html>"; // close all remaining html tags
?>
