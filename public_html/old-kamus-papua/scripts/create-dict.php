<?php
$servername = "localhost";
$username = "root";
$password = "H0rbentlydav";
$dbname = "PapuaDict";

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
        CREATE TABLE PapEng (
            id INT AUTO_INCREMENT PRIMARY KEY,
            papua TEXT,
            english TEXT
        );

        CREATE TABLE EngPap (
            id INT AUTO_INCREMENT PRIMARY KEY,
            english TEXT,
            papua TEXT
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

