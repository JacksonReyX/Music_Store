<!-- This file is the reusable navigation bar for each page -->
<?php 
    // get the filename of the current page
	$currentPage = basename($_SERVER['SCRIPT_FILENAME']); 
	?>
	<ul id="nav">
        <li>
            <a href="index.php"<?php if ($currentPage == "index.php"){echo" id=\"current\"";} ?>>Home</a>
        </li>
        <li>
            <a href="inventory.php"<?php if ($currentPage == "inventory.php"){echo" id=\"current\"";} ?>>Inventory</a>
        </li>
    </ul>