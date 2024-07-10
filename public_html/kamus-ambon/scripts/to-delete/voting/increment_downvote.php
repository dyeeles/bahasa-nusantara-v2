<?php
$file = 'downvote_count.txt';

// Check if the vote button is clicked
if (isset($_POST['vote']) && $_POST['vote'] == 1) {
    // Read the current count from the file
    $current_count = (int)file_get_contents($file);
    
    if ($current_count !== false) {
        // Increment the count
        $new_count = $current_count + 1;
        
        // Write the new count back to the file
        $result = file_put_contents($file, $new_count);
        
        if ($result !== false) {
            // Return the new count
            echo $new_count;
        } else {
            echo "Failed to update second vote count.";
        }
    } else {
        echo "Failed to read second vote count from file.";
    }
} else {
    echo "No vote submitted for the second count.";
}
?>

