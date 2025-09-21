<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Job Listings</title>
    <link rel="stylesheet" href="<c:url value='/css/view_all.css' />">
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

            <!-- Search bar inside navbar -->
            <form action="viewjob" method="get" class="nav-search">
                <input type="text" name="query" placeholder="Search jobs..." value="${param.query}">
                <button type="submit">Search</button>
            </form>
        </nav>
    </header>

    <!-- Jobs Section with background -->
    <div class="jobs-wrapper">
        <h1>Available Jobs</h1>

        <div class="jobs-grid">
            <!-- Loop through jobs dynamically -->
            <c:forEach var="job" items="${jobs}">
                <div class="job-card">
                    <h4>${job.jobTitle}</h4>
                    <p><strong>Company:</strong> ${job.companyName}</p>
                    <p><strong>Location:</strong> ${job.location}</p>
                    <p><strong>Experience:</strong> ${job.experience}</p>
                    <p><strong>Salary:</strong> ${job.salary}</p>
                    <p><strong>Skills:</strong> ${job.skills}</p>
                    <p><strong>Closing Date:</strong> ${job.closingDate}</p>

                    <!-- Apply button -->
                    <form action="<c:url value='/apply' />" method="post">
                        <input type="hidden" name="jobId" value="${job.jobId}" />
                        <button type="submit">Apply Now</button>
                    </form>

                    <!-- Edit button -->
                    <form action="<c:url value='editjob' />" method="get" style="display:inline-block;">
                        <input type="hidden" name="jobId" value="${job.jobId}" />
                        <button type="submit">Edit</button>
                    </form>

                    <!-- Delete button -->
                    <form action="<c:url value='viewjob/delete' />" method="get" style="display:inline-block;"
                          onsubmit="return confirm('Are you sure you want to delete this job?');">
                        <input type="hidden" name="jobId" value="${job.jobId}" />
                        <button type="submit">Delete</button>
                    </form>
                </div>
            </c:forEach>
        </div>
    </div>

    <footer>
        <p>© 2025 JobConnect. All rights reserved.</p>
    </footer>
</body>
</html>
