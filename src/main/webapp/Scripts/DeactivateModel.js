// Get modal and button elements
const deleteModal = document.getElementById("deleteModal");
const deleteButton = document.getElementById("openDeleteModalButton");
const closeButton = document.getElementById("closeDeleteModelButton");

// Open modal when delete button is clicked
deleteButton.addEventListener("click", function() {
    deleteModal.style.display = "flex"; // Display modal as flex to center content
});

// Close modal when 'X' button is clicked
closeButton.addEventListener("click", function() {
    deleteModal.style.display = "none";
});

// Close modal when clicking outside of modal content
window.addEventListener("click", function(event) {
    if (event.target == deleteModal) {
        deleteModal.style.display = "none";
    }
});