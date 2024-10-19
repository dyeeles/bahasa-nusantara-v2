<?php

error_reporting(-1);
ini_set('display_errors', 'On');
set_error_handler("var_dump");

// Get the text from the POST request
$text = $_POST['textbox'];

// Email configuration
$to = 'dave@yeel.es';
$subject = 'Subject Format: ' . $text;
$message = 'Email body';

mail($to, $subject, $message);

// Send the email
if (mail($to, $subject, $message)) {
    echo "Email sent successfully";
} else {
    echo "Email sending failed";
}

// Redirect back to the HTML page
header('Location: ../index.html');
exit();
?>

