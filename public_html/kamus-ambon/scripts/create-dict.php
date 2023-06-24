<?php
$servername = "localhost";
$username = "root";
$password = "H0rbentlydav";
$dbname = "AmbonDict";

try {
    // Connect without specifying the database
    $conn = new PDO("mysql:host=$servername", $username, $password);

    // Delete old db, make new empty db
    $conn->exec("DROP DATABASE IF EXISTS `$dbname`;");
    $conn->exec("CREATE DATABASE `$dbname`;");
    
    // Set the PDO error mode to exception
    $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

    // Now connect to the newly created database
    $conn->exec("USE `$dbname`;");

    // SQL to create tables
    $sql = "
        CREATE TABLE AmbEng (
            id INT AUTO_INCREMENT PRIMARY KEY,
            ambon TEXT,
            english TEXT
        );

        CREATE TABLE EngAmb (
            id INT AUTO_INCREMENT PRIMARY KEY,
            english TEXT,
            ambon TEXT
        );
    ";

    // Use exec() to create each table
    $conn->exec($sql);

    echo 'Empty dictionary created successfully.';
} catch(PDOException $e) {
    echo "Error: " . $e->getMessage();
}

$conn = null;
?>

