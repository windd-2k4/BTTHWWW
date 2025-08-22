<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>JSP - Hello World</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/Style/style.css" />
</head>
<body>
<br/>
<a href="${pageContext.request.contextPath}/hello-servlet">Registration Form</a>
<br/>
<div class="container">
    <form method="post"
          action="${pageContext.request.contextPath}/hello-servlet"
          name="registrationForm">
        <div class="field">
            <label> Name <span class="req">*</span></label>
            <div class="row">
                <input type="text" name="firstName" placeholder="First" required />
                <input type="text" name="lastName"  placeholder="Last"  required />
            </div>
        </div>

        <div class="field">
            <label> Username </label>
            <input type="text" name="username" placeholder="yourusername"
                   pattern="^[A-Za-z0-9_\\.\\-]{3,30}$" />
        </div>

        <div class="field">
            <label> E-mail <span class="req">*</span></label>
            <input type="email" name="email" placeholder="you@example.com" required />
        </div>

        <div class="field">
            <label> Password <span class="req">*</span></label>
            <input type="password" name="password" placeholder="••••••••" minlength="6" required />
        </div>

        <div class="field">
            <label> Facebook </label>
            <input type="url" name="facebook" placeholder="https://facebook.com/your.profile" />
            <small>Enter your Facebook profile URL</small>
        </div>

        <div class="field">
            <label> Short Bio </label>
            <textarea name="bio" placeholder="Share a little information about yourself."></textarea>
            <small>Share a little information about yourself.</small>
        </div>

        <div class="actions">
            <button type="submit">Submit</button>
        </div>
    </form>
</div>
</body>
</html>

