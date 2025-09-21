<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>About Us</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/about.css">
</head>
<body>

<!-- HEADER -->
<header>
    <h1>JobConnect</h1>
    <nav>
        <a href="<c:url value='/' />" class="${page eq 'home' ? 'active' : ''}">Home</a>
        <a href="<c:url value='/viewjob' />" class="${page eq 'viewjob' ? 'active' : ''}">All Jobs</a>
        <a href="<c:url value='/addjob' />" class="${page eq 'addjob' ? 'active' : ''}">Post a Job</a>
        <a href="#categories" class="${page eq 'categories' ? 'active' : ''}">Categories</a>
        <a href="<c:url value='/about' />" class="${page eq 'about' ? 'active' : ''}">About</a>
    </nav>

</header>
    
    <section class="hero">
        <h2>JobConnect Demo Project</h2>
        <p>Glad to see you here!</p>
    </section>

<!-- About  -->
<section class="about">
    <div class="lines">This is a demo project created only for learning purposes.
        <br>It does not intend to copy or represent any real organization.
    </div>
    
   
</section>


<!-- FOOTER -->
<footer>
    &copy; 2025 JobConnect. All rights reserved.
</footer>


</body>
</html>
