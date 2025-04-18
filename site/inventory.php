<?php
//This is the page where all SQL Queries can be accessed

// load the html header and navigation bar from another file
require "includes/header.php";
?>
<h2>Explore Our Inventory!</h2>
        <a href="two_table_join.php"><button type="button">Two-Table Join</button></a><br>
        <a href="three_table_join.php"><button type="button">Three-Table Join</button></a><br>
        <a href="self_join.php"><button type="button">Self Join</button></a><br>
        <a href="aggregate_simple.php"><button type="button">Aggregate</button></a><br>
        <a href="aggregate_complex.php"><button type="button">Complex Aggregate</button></a><br>
        <a href="search_query.php"><button type="button">Search Query</button></a><br>
        <a href="subquery.php"><button type="button">Subquery</button></a><br>
        <a href="stored_function.php"><button type="button">Stored Function</button></a><br>
        <a href="stored_procudere.php"><button type="button">Stored Procedure</button></a><br>
        <a href="stored_trigger.php"><button type="button">Stored Trigger</button></a>
</main>
</body>
</html>