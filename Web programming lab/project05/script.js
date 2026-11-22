const form = document.getElementById("simpleForm");
const email = document.getElementById("email");
const errorMsg = document.getElementById("errorMsg");
const successMsg = document.getElementById("successMsg");

form.addEventListener("submit", function (event) {
    event.preventDefault();

    const val = email.value.trim();

    if (val === "" || !val.includes("@") || !val.includes(".")) {
        email.classList.add("invalid");
        errorMsg.textContent = "Please enter a valid email.";
        successMsg.textContent = "";
    }
    else {
        email.classList.remove("invalid"); 
        errorMsg.textContent = ""; 
        successMsg.textContent = "Success! Form submitted."; 
        form.reset();

    }
});