<?php
	require "includes/header.php";
	try{
		require_once('../../pdo_connect_final.php'); //Connect to the database
		$sql = 'SELECT 
                e1.EmpFN AS Employee1, 
                e2.EmpFN AS Employee2, 
                e1.PayRate
            FROM 
                Employee e1
            JOIN 
                Employee e2 ON e1.PayRate = e2.PayRate
            WHERE e1.EmployeeID != e2.EmployeeID AND e1.EmpFN > e2.EmpFN;'; // SQL Query
		$result = $dbc-> query($sql);
	} catch (PDOException $e){
		echo $e->getMessage();
	}

    echo "<h2>Employees with the Same Pay Rate</h2>"; // SQL Query Title Here

    echo "<table>";
    echo "<tr>";
    echo "<th>Employee 1 First Name</th>"; // repeat this statement for each column name
    echo "<th>Employee 2 First Name</th>";
    echo "<th>Pay Rate</th>";
    echo "</tr>";

    foreach ($result as $row) {
        echo "<tr>";
        echo "<td>".$row['Employee1']."</td>"; // repeat this statement for each column
        echo "<td>".$row['Employee2']."</td>";
        echo "<td>".$row['PayRate']."</td>";
        echo "</tr>";
    }

    echo "</table></main></body></html>"; // close all remaining html tags
?>
