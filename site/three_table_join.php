<?php
	require "includes/header.php";
	try{
		require_once('../../pdo_connect_final.php'); //Connect to the database
		$sql = 'SELECT 
                    e.EmpFN AS EmployeeFirst,
                    e.EmpLN AS EmployeeLast,
                    a.Name AS AccessoryName,
                    c.CustFN AS CustomerFirst,
                    c.CustLN AS CustomerLast
                FROM 
                    SellsAccess sa
                JOIN 
                    Employee e ON sa.EmployeeID = e.EmployeeID
                JOIN 
                    Accessory a ON sa.AccessID = a.AccessID
                JOIN 
                    BuysAccess ba ON a.AccessID = ba.AccessID
                JOIN 
                    Customer c ON ba.CustomerID = c.CustomerID;'; // SQL Query
		$result = $dbc-> query($sql);
	} catch (PDOException $e){
		echo $e->getMessage();
	}

    echo "<h2>Employees to Customer Accessory Sales</h2>"; // SQL Query Title Here

    echo "<table>";
    echo "<tr>";
    echo "<th>Employee First Name</th>"; // repeat this statement for each column name
    echo "<th>Employee Last Name</th>";
    echo "<th>Accessory Name</th>";
    echo "<th>Customer First Name</th>";
    echo "<th>Customer Last Name</th>";
    echo "</tr>";

    foreach ($result as $row) {
        echo "<tr>";
        echo "<td>".$row['EmployeeFirst']."</td>"; // repeat this statement for each column
        echo "<td>".$row['EmployeeLast']."</td>";
        echo "<td>".$row['AccessoryName']."</td>";
        echo "<td>".$row['CustomerFirst']."</td>";
        echo "<td>".$row['CustomerLast']."</td>";
        echo "</tr>";
    }

    echo "</table></main></body></html>"; // close all remaining html tags
?>
