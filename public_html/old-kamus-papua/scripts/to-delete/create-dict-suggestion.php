<?php
$servername = "localhost";
$username = "root";
$password = "H0rbentlydav";
$dbname = "PapuaDict";

try {
  $conn = new PDO("mysql:host=$servername;dbname=$dbname", $username, $password);
  // set the PDO error mode to exception
  $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

  // sql to create table
  $sql = "
	CREATE TABLE PapEng (
	id	INT AUTO_INCREMENT NOT NULL,
	papua TEXT,
	english TEXT,
	vote TEXT,
	primary key (id)
  );
";

  // use exec() because no results are returned
  $conn->exec($sql);
  echo 'Empty dictionary created successfully.';
} catch(PDOException $e) {
  echo $sql . "<br>" . $e->getMessage();
}

$conn = null;
?>
