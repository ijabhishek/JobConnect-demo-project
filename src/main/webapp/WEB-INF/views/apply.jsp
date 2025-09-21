<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Apply for Job</title>
  <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/apply.css">
  
</head>
<body>
  <div class="container">
    <h1>Apply for This Job</h1>
    <form action="/apply" method="post" enctype="multipart/form-data">
      
      <!-- Personal Info -->
      <div class="form-group-inline">
        <div class="form-group">
          <label for="fullname">Full Name</label>
          <input type="text" id="fullname" name="fullname" required>
        </div>
        <div class="form-group">
          <label for="email">Email Address</label>
          <input type="email" id="email" name="email" required>
        </div>
      </div>

      <div class="form-group-inline">
        <div class="form-group">
          <label for="phone">Phone Number</label>
          <input type="tel" id="phone" name="phone" required>
        </div>
        <div class="form-group">
          <label for="location">Current Location</label>
          <input type="text" id="location" name="location">
        </div>
      </div>

      <!-- Resume -->
      <div class="form-group">
        <label for="resume">Upload Resume (PDF/DOC)</label>
        <input type="file" id="resume" name="resume" accept=".pdf,.doc,.docx" required>
        <p class="note">Max file size: 5MB</p>
      </div>

      <!-- Cover Letter -->
      <div class="form-group">
        <label for="coverLetter">Cover Letter / Message</label>
        <textarea id="coverLetter" name="coverLetter" placeholder="Write a short message to the recruiter..."></textarea>
      </div>

      <!-- Links -->
      <div class="form-group-inline">
        <div class="form-group">
          <label for="linkedin">LinkedIn Profile</label>
          <input type="url" id="linkedin" name="linkedin" placeholder="https://linkedin.com/in/yourprofile">
        </div>
        <div class="form-group">
          <label for="portfolio">Portfolio / Website</label>
          <input type="url" id="portfolio" name="portfolio" placeholder="https://yourportfolio.com">
        </div>
      </div>

      <!-- Submit -->
      <button type="submit">Submit Application</button>
    </form>
  </div>
</body>
</html>
