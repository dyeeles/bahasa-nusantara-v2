$(document).ready(function() {
    // Initialize DataTable
    var AmbonToEnglish = $('#AmbonToEnglish').DataTable({
        "ajax": {
            "url": "./scripts/suggestions/fetch-data-amb.php",
            "dataSrc": ""
        },
        "columns": [
            {"data": "ambon"},
            {"data": "english"},
            {
                "data": null,
                "render": function(data, type, row) {
                    return '<input type="search" class="suggestTranslation" placeholder="✎ sarankan edit" data-id="' + row.id + '" data-ambon="' + row.ambon + '">';
                }
            }
        ],
	"dom": 'lr', // add i here for info display, add p for pagination display
	"orderFixed": [0, 'asc'],
	"search": {return: true},
	"pageLength": 50,
	"lengthChange": false,
        "scrollY": '50vh',
        "columnDefs": [
		{ "targets": [0], "searchable": true, "sortable": true },
	        { "targets": "_all", "searchable": false, "sortable": false },
	],
	"language": {
                emptyTable: "No data available in table",
                zeroRecords: "<div class='custom-no-records'>No results! Please tell us what word you were looking for in the box below, and we'll add it to the dictionary.<br><br><input type='search' class='suggestWord' placeholder='✎ sarankan kata baru' data-id='' + row.id + '' data-ambon='' + row.ambon + ''></div>"
        }
    });


	// custom search function that hides until search and if no search
	var ambTable = $('#AmbonToEnglish').DataTable();
	$('#tableSearchAmbEng').keyup(function(){
		ambTable.search($(this).val()).draw() ;
  		$('#tablecontainerAmbEng').css('display', 'block');
  		if (!this.value) { 
  			$('#tablecontainerAmbEng').css('display', 'none');
		};
	});




    // Add event listener for suggested translation
    $('#AmbonToEnglish').on('keypress', '.suggestTranslation', function(e) {
        if (e.which == 13) { // Enter key pressed
	    var id = $(this).data('id');
            var ambon = $(this).data('ambon');
            var value = $(this).val();
            // Call PHP script to save value to file
            $.ajax({
                type: "POST",
                url: "./scripts/suggestions/save-translation-suggestion-amb.php",
                data: {
                    id: id,
                    ambon: ambon,
                    value: value
                },
                success: function(response) {
                    // Clear input field on success
                    $('.suggestTranslation[data-id="' + id + '"]').val('');
                },
            });
        }
    });





    // Add event listener for new word
    $('#AmbonToEnglish').on('keypress', '.suggestWord', function(e) {
        if (e.which == 13) { // Enter key pressed
            var value = $(this).val();
            // Call PHP script to save value to file
            $.ajax({
                type: "POST",
                url: "./scripts/suggestions/save-word-suggestion.php",
                data: {
                    value: value
                },
                success: function(response) {
                    // Clear input field on success
                    $('.suggestWord').val('');
                },
            });
        }
    });




    // Add search functionality
    $('#tableSearchAmbEng').on('keyup', function() {
        AmbonToEnglish.search(this.value).draw();
    });







// ENGLISH TO AMBON

    // Initialize DataTable
    var EnglishToEnglish = $('#EnglishToAmbon').DataTable({
        "ajax": {
            "url": "./scripts/suggestions/fetch-data-eng.php",
            "dataSrc": ""
        },
        "columns": [
            {"data": "english"},
            {"data": "ambon"},
            {
                "data": null,
                "render": function(data, type, row) {
                    return '<input type="search" class="suggestTranslation" placeholder="✎ suggest an edit" data-id="' + row.id + '" data-english="' + row.english + '">';
                }
            }
        ],
	"dom": 'lr', // add i here for info display, add p for pagination display
	"orderFixed": [0, 'asc'],
	"search": {return: true},
	"pageLength": 50,
	"lengthChange": false,
        "scrollY": '50vh',
        "columnDefs": [
		{ "targets": [0], "searchable": true, "sortable": true },
	        { "targets": "_all", "searchable": false, "sortable": false },
	],
	"language": {
                emptyTable: "No data available in table",
                zeroRecords: "<div class='custom-no-records'>No results! Please tell us what word you were looking for in the box below, and we'll add it to the dictionary.<br><br><input type='search' class='suggestWord' placeholder='✎ suggest a new word' data-id='' + row.id + '' data-english='' + row.english + ''></div>"
        }
    });


	// custom search function that hides until search and if no search
	var engTable = $('#EnglishToAmbon').DataTable();
	$('#tableSearchEngAmb').keyup(function(){
		engTable.search($(this).val()).draw() ;
  		$('#tablecontainerEngAmb').css('display', 'block');
  		if (!this.value) { 
  			$('#tablecontainerEngAmb').css('display', 'none');
		};
	});




    // Add event listener for suggested translation
    $('#EnglishToAmbon').on('keypress', '.suggestTranslation', function(e) {
        if (e.which == 13) { // Enter key pressed
	    var id = $(this).data('id');
            var english = $(this).data('english');
            var value = $(this).val();
            // Call PHP script to save value to file
            $.ajax({
                type: "POST",
                url: "./scripts/suggestions/save-translation-suggestion-eng.php",
                data: {
                    id: id,
                    english: english,
                    value: value
                },
                success: function(response) {
                    // Clear input field on success
                    $('.suggestTranslation[data-id="' + id + '"]').val('');
                },
            });
        }
    });





    // Add event listener for new word
    $('#EnglishToAmbon').on('keypress', '.suggestWord', function(e) {
        if (e.which == 13) { // Enter key pressed
            var value = $(this).val();
            // Call PHP script to save value to file
            $.ajax({
                type: "POST",
                url: "./scripts/suggestions/save-word-suggestion.php",
                data: {
                    value: value
                },
                success: function(response) {
                    // Clear input field on success
                    $('.suggestWord').val('');
                },
            });
        }
    });




    // Add search functionality
    $('#tableSearchEngAmb').on('keyup', function() {
        EnglishToAmbon.search(this.value).draw();
    });









});

