// Load initial vote counts
window.onload = function() {
    var upvoteXhr = new XMLHttpRequest();
    upvoteXhr.open("GET", "../../../../scripts/voting/upvote_count.txt", true);
    upvoteXhr.onreadystatechange = function () {
        if (upvoteXhr.readyState === 4 && upvoteXhr.status === 200) {
            // Update the upvote count on the page
            document.getElementById("upvoteCount").textContent = upvoteXhr.responseText;
        }
    };
    upvoteXhr.send();

    var downvoteXhr = new XMLHttpRequest();
    downvoteXhr.open("GET", "./scripts/voting/downvote_count.txt", true);
    downvoteXhr.onreadystatechange = function () {
        if (downvoteXhr.readyState === 4 && downvoteXhr.status === 200) {
            // Update the downvote count on the page
            document.getElementById("downvoteCount").textContent = downvoteXhr.responseText;
        }
    };
    downvoteXhr.send();
}

// Function to handle button click for the upvote count
function castUpvote() {
    // Send a request to increment_upvote.php using AJAX
    var upvoteXhr = new XMLHttpRequest();
    upvoteXhr.open("POST", "./scripts/voting/increment_upvote.php", true);
    upvoteXhr.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");
    upvoteXhr.onreadystatechange = function () {
        if (upvoteXhr.readyState === 4 && upvoteXhr.status === 200) {
            // Update the upvote count on the page
            document.getElementById("upvoteCount").textContent = upvoteXhr.responseText;
        }
    };
    upvoteXhr.send("vote=1");
}

// Attach click event listener to the upvote button
document.getElementById("upvoteButton").addEventListener("click", castUpvote);

// Function to handle button click for the second vote count
function castDownvote() {
    // Send a request to increment_downvote.php using AJAX
    var downvoteXhr = new XMLHttpRequest();
    downvoteXhr.open("POST", "./scripts/voting/increment_downvote.php", true);
    downvoteXhr.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");
    downvoteXhr.onreadystatechange = function () {
        if (downvoteXhr.readyState === 4 && downvoteXhr.status === 200) {
            // Update the downvote count on the page
            document.getElementById("downvoteCount").textContent = downvoteXhr.responseText;
        }
    };
    downvoteXhr.send("vote=1");
}

// Attach click event listener to the downvote button
document.getElementById("downvoteButton").addEventListener("click", castDownvote);


