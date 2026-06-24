<%
String userName =
(String)session.getAttribute("userName");

if(userName == null){

response.sendRedirect(
"../auth/login.jsp");

return;
}
%>

<!DOCTYPE html>
<html>

<head>

<title>Dashboard</title>

<link
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">

</head>

<body>

<nav class="navbar navbar-dark bg-success">

<div class="container-fluid">

<span class="navbar-brand">

TAW CRM Dashboard

</span>

</div>

</nav>

<div class="container mt-4">

<h3>

Welcome,
<%= userName %>

</h3>

<div class="row">

<div class="col-md-3">

<div class="card">

<div class="card-body">

Leads

</div>

</div>

</div>

<div class="col-md-3">

<div class="card">

<div class="card-body">

Enquiry

</div>

</div>

</div>

<div class="col-md-3">

<div class="card">

<div class="card-body">

Calls

</div>

</div>

</div>

<div class="col-md-3">

<div class="card">

<div class="card-body">

Service

</div>

</div>

</div>

</div>

</div>

</body>

</html>