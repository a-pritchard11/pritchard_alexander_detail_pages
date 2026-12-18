<?php

require_once __DIR__ . '/includes/scripts/database.php';

// step 1: connect to database
// mysqli_connect() - just in a different file
$connection = getConnection();

$id = $_GET['id'] ?? null;

if ($id === null) {
    // set the response code
    http_response_code(404);
    // exit out with an error and print it to the browser
    echo '<a href="index.php">Go home</a>';
    exit('Error! page not found');
}

if (!$book) {
    http_response_code(404);
    echo '<a href="index.php">Go home</a><br>';
    exit('Error! Issue not found');
}