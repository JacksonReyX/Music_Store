<?php
	require "includes/header.php";
	try{
		require_once('../../pdo_connect_final.php'); //Connect to the database
		$sql = 'SELECT
                    c.CustFN AS FirstName,
                    c.CustLN AS LastName,
                    a.Name AS AccessoryName,
                    a.Price
                FROM 
                    BuysAccess ba
                JOIN 
                    Customer c ON ba.CustomerID = c.CustomerID
                JOIN 
                    Accessory a ON ba.AccessID = a.AccessID;';
		$result = $dbc-> query($sql);
	} catch (PDOException $e){
		echo $e->getMessage();
	}

    echo "<h2>Customers Who Bought Accessories</h2>"; // SQL Query Title Here

    echo "<table>";
    echo "<tr>";
    echo "<th>First Name</th>"; // repeat this statement for each column name
    echo "<th>Last Name</th>";
    echo "<th>Accessory Name</th>";
    echo "<th>Price</th>";
    echo "</tr>";

    foreach ($result as $row) {
        echo "<tr>";
        echo "<td>".$row['FirstName']."</td>"; // repeat this statement for each column
        echo "<td>".$row['LastName']."</td>";
        echo "<td>".$row['AccessoryName']."</td>";
        echo "<td>".$row['Price']."</td>";
        echo "</tr>";
    }

    echo "</table></main></body></html>"; // close all remaining html tags
?>
