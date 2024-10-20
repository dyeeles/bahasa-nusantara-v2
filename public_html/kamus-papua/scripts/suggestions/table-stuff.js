$(document).ready(function() {
    // Initialize DataTable
    var PapuaToEnglish = $('#PapuaToEnglish').DataTable({
        "ajax": {
            "url": "./scripts/suggestions/fetch-data-pap.php",
            "dataSrc": ""
        },
        "columns": [
            {"data": "papua"},
            {"data": "english"},
            {
                "data": null,
                "render": function(data, type, row) {
                    return '<input type="search" class="suggestTranslation" placeholder="✎ sarankan edit" data-id="' + row.id + '" data-papua="' + row.papua + '">';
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
                zeroRecords: "<div class='custom-no-records'>No results! Please tell us what word you were looking for in the box below, and we'll add it to the dictionary.<br><br><input type='search' class='suggestWord' placeholder='✎ sarankan kata baru' data-id='' + row.id + '' data-papua='' + row.papua + ''></div>"
        }
    });


	// custom search function that hides until search and if no search
	var papTable = $('#PapuaToEnglish').DataTable();
	$('#tableSearchPapEng').keyup(function(){
		papTable.search($(this).val()).draw() ;
  		$('#tablecontainerPapEng').css('display', 'block');
  		if (!this.value) { 
  			$('#tablecontainerPapEng').css('display', 'none');
		};
	});




    // Add event listener for suggested translation
    $('#PapuaToEnglish').on('keypress', '.suggestTranslation', function(e) {
        if (e.which == 13) { // Enter key pressed
	    var id = $(this).data('id');
            var papua = $(this).data('papua');
            var value = $(this).val();
            // Call PHP script to save value to file
            $.ajax({
                type: "POST",
                url: "./scripts/suggestions/save-translation-suggestion-pap.php",
                data: {
                    id: id,
                    papua: papua,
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
    $('#PapuaToEnglish').on('keypress', '.suggestWord', function(e) {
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
    $('#tableSearchPapEng').on('keyup', function() {
        PapuaToEnglish.search(this.value).draw();
    });







// ENGLISH TO AMBON

    // Initialize DataTable
    var EnglishToEnglish = $('#EnglishToPapua').DataTable({
        "ajax": {
            "url": "./scripts/suggestions/fetch-data-eng.php",
            "dataSrc": ""
        },
        "columns": [
            {"data": "english"},
            {"data": "papua"},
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
	var engTable = $('#EnglishToPapua').DataTable();
	$('#tableSearchEngPap').keyup(function(){
		engTable.search($(this).val()).draw() ;
  		$('#tablecontainerEngPap').css('display', 'block');
  		if (!this.value) { 
  			$('#tablecontainerEngPap').css('display', 'none');
		};
	});




    // Add event listener for suggested translation
    $('#EnglishToPapua').on('keypress', '.suggestTranslation', function(e) {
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
    $('#EnglishToPapua').on('keypress', '.suggestWord', function(e) {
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
    $('#tableSearchEngPap').on('keyup', function() {
        EnglishToPapua.search(this.value).draw();
    });









});

