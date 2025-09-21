<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Job Created</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/confirmation.css">
</head>
<body>
    <div class="confirmation-container">
        <h2>✅ Job Created Successfully!</h2>
        <p>Your job posting has been saved.</p>

        <h4>${job.jobTitle}</h4>
        <p><strong>Company:</strong> ${job.companyName}</p>
        <p><strong>Location:</strong> ${job.location}</p>
        <p><strong>Experience:</strong> ${job.experience}</p>
        <p><strong>Salary:</strong> ${job.salary}</p>
        <p><strong>Skills:</strong> ${job.skills}</p>
        <p><strong>Closing Date:</strong> ${job.closingDate}</p>

        <a href="${pageContext.request.contextPath}/">Go Back to Home</a>
    </div>
</body>
</html>
