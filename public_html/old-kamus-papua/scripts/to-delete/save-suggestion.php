<?php
// Get the updated text from the POST request
$text = $_POST['data'];

// Specify the file path
$file_path = '../suggestions-list.txt';

// Open the file in append mode
$file_handle = fopen($file_path, 'a');

// Write the text to the file
fwrite($file_handle, $text . PHP_EOL);

// Close the file handle
fclose($file_handle);

// Log success message
error_log('Data saved successfully: ' . $text);

// Send a response back to the client
echo 'Data saved successfully';
?>

