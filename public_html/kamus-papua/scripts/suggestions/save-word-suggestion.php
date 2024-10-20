<?php

$value = $_POST['value'];

// Sanitize the user-entered data
$value = filter_var($value, FILTER_SANITIZE_STRING); // Sanitize Value as string

// Save the input to a file
$file = fopen("../../suggestions-list-words.txt", "a");
fwrite($file, "$value\n");
fclose($file);

?>

