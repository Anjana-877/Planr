function validateForm() {
    const password = document.getElementById("password").value;
    const confirmPassword = document.getElementById("confirmPassword").value;

    if (password !== confirmPassword) {
        // Trigger error toast for mismatching passwords
        showToast("Passwords Do Not Match!");
        return false; // Prevents form submission
    } else {
        return true; // Allows form submission
    }
}

function validateUpdateForm() {
    const password = document.getElementById("newPassword").value;
    const confirmPassword = document.getElementById("confirmNewPassword").value;

    if (password !== confirmPassword) {
        // Trigger error toast for mismatching passwords
        showToast("Passwords Do Not Match!");
        return false; // Prevents form submission
    } else {
        return true; // Allows form submission
    }
}