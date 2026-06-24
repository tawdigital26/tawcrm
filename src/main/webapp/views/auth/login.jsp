<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>TAW CRM Login</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="stylesheet" href="assets/css/login.css">

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css"/>

<link rel="stylesheet"
href="${pageContext.request.contextPath}/assets/css/login.css">

<script defer
src="${pageContext.request.contextPath}/assets/js/login.js">
</script>

<script>

function showToast(message,type){

    let toast=document.createElement("div");

    toast.className="toast "+type;

    toast.innerHTML=
    type==="success"
    ?
    '<i class="fa-solid fa-circle-check"></i> '+message
    :
    '<i class="fa-solid fa-circle-xmark"></i> '+message;

    document
    .getElementById("toastBox")
    .appendChild(toast);

    setTimeout(()=>{
        toast.remove();
    },3000);
}

const params =
new URLSearchParams(
window.location.search
);

if(params.get("success")){

    showToast(
        "Login Successful",
        "success"
    );

    setTimeout(()=>{

        window.location.href=
        "${pageContext.request.contextPath}/views/dashboard/dashboard.jsp";

    },1500);

}

if(params.get("error")){

    showToast(
        "Invalid Email or Password",
        "error"
    );

}

</script>

</head>

<body>

<!-- Toast -->

<div id="toastBox"></div>

<div class="login-container">

<div class="glass-card">

<div class="left-panel">

<img
src="${pageContext.request.contextPath}/assets/images/crm-bot.png"
class="robot">

<h2>TAW CRM</h2>

<p>CRM Management System</p>

</div>

<div class="right-panel">

<div class="badge-box">
Welcome Back
</div>

<h3>Login Your Account</h3>

<form id="loginForm"
action="${pageContext.request.contextPath}/login"
method="post">

<div class="input-group-custom">

<i class="fa fa-envelope"></i>

<input
type="email"
name="email"
placeholder="Email Address"
required>

</div>

<div class="input-group-custom">

<i class="fa fa-lock"></i>

<input
type="password"
name="password"
id="password"
placeholder="Password"
required>

<span class="eye">

<i
class="fa fa-eye"
id="togglePassword">
</i>

</span>

</div>

<button
type="submit"
class="login-btn">

<span id="btnText">
Login
</span>

<span
id="loader"
class="spinner-border spinner-border-sm d-none">
</span>

</button>

<a href="#" id="forgotLink" class="fgt d-block text-center mt-3">
        Forgot Password?
    </a>

</form>


<!-- Forgot Password Form -->
<form id="forgotForm"
      action="${pageContext.request.contextPath}/forgot-password"
      method="post"
      style="display:none;">

    <div class="input-group-custom">
        <i class="fa fa-user"></i>
        <input type="text"
               name="username"
               placeholder="Username"
               required>
    </div>

    <div class="input-group-custom">
        <i class="fa fa-envelope"></i>
        <input type="email"
               name="email"
               placeholder="Email Address"
               required>
    </div>

    <button type="submit" class="login-btn">
        <span>Reset Your Password</span>
    </button>

    <a href="#" id="backToLogin" class="fgt d-block text-center mt-3">
        Back to Login
    </a>

</form>

</div>

</div>

</div>

<script src="assets/js/login.js"></script>

</body>
</html>