const togglePassword = document.getElementById("togglePassword");
const password = document.getElementById("password");

if (togglePassword && password) {

    togglePassword.addEventListener("click", () => {

        const type =
            password.type === "password"
                ? "text"
                : "password";

        password.type = type;

        togglePassword.classList.toggle("fa-eye");
        togglePassword.classList.toggle("fa-eye-slash");

    });

}

const loginForm = document.getElementById("loginForm");
const forgotForm = document.getElementById("forgotForm");

document.getElementById("forgotLink")
.addEventListener("click", function(e){

    e.preventDefault();

    loginForm.style.display = "none";
    forgotForm.style.display = "block";

});

document.getElementById("backToLogin")
.addEventListener("click", function(e){

    e.preventDefault();

    forgotForm.style.display = "none";
    loginForm.style.display = "block";

});