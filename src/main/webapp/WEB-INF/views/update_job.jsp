
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Post a Job</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/post_job.css">
</head>
<body>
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
    <div class="form-container">
        <h2>Post a Job</h2>
        <form action="updatejob" method="post">
            <div class="form-group">
                <label for="jobId">Job ID</label>
                <h4>${job.jobId}</h4>
            </div>
            <div class="form-group">
                <label for="jobTitle">Job Title</label>
                <input type="text" id="jobtitle" name="jobTitle" value= "${job.jobTitle}" required>
            </div>

            <div class="form-group">
                <label for="experience">Experience Range (in years)</label>
                <input type="text" id="experience" name="experience" placeholder="e.g., 2-5" value= "${job.experience}" required>
            </div>

            <div class="form-group">
                <label for="skills">Skills</label>
                <input type="text" id="skills" name="skills" placeholder="e.g., Java, Spring Boot, SQL" value= "${job.skills}" required>
            </div>

            <div class="form-group">
                <label for="companyName">Company Name</label>
                <input type="text" id="companyName" name="companyName" value= "${job.companyName}" required>
            </div>

            <div class="form-group">
                <label for="location">Location</label>
                <input type="text" id="location" name="location" value= "${job.location}" required>
            </div>

            <div class="form-group">
                <label for="salary">Pay Scale</label>
                <input type="text" id="salary" name="salary" placeholder="e.g., ₹5,00,000 - ₹8,00,000" value= "${job.salary}" required>
            </div>
            <div class="form-group">
                <label for="closingDate">Close Date</label>
                <input type="date" id="closingDate" name="closingDate" value= "${job.closingDate}" required>
            </div>
            

            <div class="form-group">
                
                <button type="Update">Update Job</button>
                    
            </div>
        </form>
    </div>

    <footer>
        <p>© 2025 JobConnect. All rights reserved.</p>
    </footer>
    
</body>
</html>
