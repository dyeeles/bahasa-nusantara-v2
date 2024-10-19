// Get all text input elements with the class 'text-input'
var textInputs = document.querySelectorAll('.text-input');

// Loop through each text input element
textInputs.forEach(function(input) {
  // Add event listener for key press
  input.addEventListener('keypress', function(event) {
    // Check if Enter key is pressed (key code 13)
    if (event.keyCode === 13) {
      // Prevent the default behavior of the Enter key (form submission)
      event.preventDefault();
      // Get the content of the first column (Column 1) for the corresponding row
      var row = this.getAttribute('data-row');
      var firstColumnContent = document.querySelector('#myTable tbody tr:nth-child(' + row + ') td:first-child').textContent;
      // Prepend the content of the first column to the input value
      var updatedText = firstColumnContent + ' ' + this.value;
      // Send the updated text to the server
      sendDataToServer(updatedText);
      // Empty the text field
      this.value = '';
    }
  });
});

// Function to send data to the server
function sendDataToServer(data) {
  var xhr = new XMLHttpRequest();
  xhr.open('POST', './scripts/save-suggestion.php', true);
  xhr.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded');
  xhr.onreadystatechange = function() {
    if (xhr.readyState === 4 && xhr.status === 200) {
      console.log(xhr.responseText); // Logging the server response (optional)
    }
  };
  xhr.send('data=' + encodeURIComponent(data));
}

