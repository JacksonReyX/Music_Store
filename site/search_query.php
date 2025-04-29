<?php
	require "includes/header.php";
    echo '<h2>Search for an Accessory:</h2>';
	echo '<form method = "get" action = "process_search.php">';
	echo '<label for="word">Enter all of an accessory\'s name: </label>';
	echo '<input type="text" word = "word" id = "word">';
	echo '<input type="submit" name="submit" value="Submit" id = "submit">';
	echo '</form>';

    echo "</table></main></body></html>"; // close all remaining html tags
?>