function showToast(message) {
	  
	 let toast = document.querySelector(".toast");
     let toastMessage = document.querySelector(".toastMessage");
     
     toastMessage.textContent = message;
     toast.classList.add("showToast");

    setTimeout(function () {
    	toast.classList.remove("showToast");
    }, 3000); // Toast will disappear after 3 seconds
 }