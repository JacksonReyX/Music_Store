<?php
// This file uses the filename of the page to generate a title for the current page
$title = basename($_SERVER['SCRIPT_FILENAME'], '.php');
$title = str_replace('_', ' ', $title); // assume snake case naming scheme

// index will default to the home page
if ($title == 'index'){
	$title = 'home';
}
$title = ucwords($title); // capitalize the first letter of each word