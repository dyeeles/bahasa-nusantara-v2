<?php

// Include your MySQL connection code here

// MySQL database credentials
$host = 'localhost';  // Replace 'localhost' with your MySQL host
$username = 'root';  // Replace 'your_username' with your MySQL username
$password = 'H0rbentlydav';  // Replace 'your_password' with your MySQL password
$database = 'PapuaDict';  // Replace 'your_database' with the name of your MySQL database

// Establish MySQL database connection
$connection = mysqli_connect($host, $username, $password, $database);

// Check connection
if (mysqli_connect_errno()) {
    die("Failed to connect to MySQL: " . mysqli_connect_error());
}

// Fetch data from MySQL table
$query = "SELECT id, english, papua FROM EngPap";
$result = mysqli_query($connection, $query);

$data = array();

while ($row = mysqli_fetch_assoc($result)) {
    $data[] = $row;
}

echo json_encode($data);

?>

