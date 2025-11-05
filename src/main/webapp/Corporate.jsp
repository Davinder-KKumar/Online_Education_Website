<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Corporate Training - OnlineEdu</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f9f9f9;
        }
        .section-title {
            font-weight: bold;
            margin-top: 30px;
            color: #0d6efd;
        }
        .section-content {
            text-align: justify;
        }
        .highlight-box {
            background: white;
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 20px;
            box-shadow: 0px 3px 6px rgba(0,0,0,0.1);
        }
        .benefits-list li {
            margin-bottom: 8px;
        }
        .contact-box {
            background: #0d6efd;
            color: white;
            padding: 25px;
            border-radius: 10px;
        }
        .contact-box h4 {
            color: #fff;
        }
        .contact-box a {
            color: #ffd700;
            font-weight: bold;
            text-decoration: none;
        }
    </style>
</head>
<body>
<%@ include file = "NavBar.jsp" %>
    <!-- Header Section -->
    <div class="container mt-4">
        <div class="text-center">
            <h1 class="fw-bold">Employee Powered Corporate Training Program</h1>
            <p class="lead">
                In today’s fast-paced corporate world, continuous training is crucial for enhancing productivity and operational efficiency.
                Our corporate training programs aim to resolve workforce errors, boost skill levels, and introduce consistency within your organization, ultimately improving financial performance.
            </p>
        </div>

        <!-- What is Corporate Training -->
        <div class="highlight-box">
            <h3 class="section-title">What is Corporate Training?</h3>
            <p class="section-content">
                Corporate training involves a series of activities using various learning methods to enhance employee performance, reflecting overall business success.
                It’s not just about acquiring new skills but fostering a culture of continuous development.
                Corporate training improves engagement and productivity by ensuring employees have the necessary skills to do their jobs
                <a href="#">...read more...</a>
            </p>
        </div>

        <!-- Why Corporate Training is Important -->
        <div class="highlight-box">
            <h3 class="section-title">Why Corporate Training is Important?</h3>
            <p class="section-content">
                Corporate training is vital for organizational growth. It helps in improving individual skills and creates an environment for continuous development.
                By addressing the specific needs of your organization and its employees, corporate training ensures that the learning process is effective, interactive, and productive.
            </p>
        </div>

        <!-- What We Offer -->
        <div class="highlight-box">
            <h3 class="section-title">What We Offer in Corporate Training?</h3>
            <p class="section-content">
                Ducat India focuses on advancing your employees' skills and furthering your organization’s training and development goals.
                Before enrolling, understand how we stand out, the benefits we offer, and how we maximize the impact of corporate training.
                Our standards ensure quick and effective learning, tailored to meet your specific needs.
            </p>
        </div>

        <!-- Why Choose Us -->
        <div class="highlight-box">
            <h3 class="section-title">Why Choose Ducat India?</h3>
            <ul class="benefits-list">
                <li>Customized Training Programs: Tailored to your organization’s specific needs.</li>
                <li>Experienced Instructors: Over 17 years of expertise in corporate training.</li>
                <li>Proven Track Record: Success in various IT courses and corporate training programs.</li>
                <li>Interactive Learning: Ensuring that training is always engaging and productive.</li>
            </ul>
        </div>

        <!-- Development Benefits -->
        <div class="highlight-box">
            <h3 class="section-title">Benefits of Corporate Training</h3>
            <ul class="benefits-list">
                <li><strong>Changing Administration:</strong> Employees adapt quickly to changes and stay aligned with goals.</li>
                <li><strong>Grow Your Skills:</strong> Bridge the skills gap for industries and build future-ready workforces.</li>
                <li><strong>ROI:</strong> Training increases revenue and prepares staff for leadership roles.</li>
                <li><strong>Project-Based Learning:</strong> Combine theory with practical application.</li>
                <li><strong>Crack Certification Exams:</strong> High success rate in global certifications.</li>
                <li><strong>100% Assistance:</strong> Constant support anytime, anywhere.</li>
                <li><strong>Course Certification:</strong> Globally recognized completion certificate.</li>
            </ul>
        </div>

        <!-- Final Call to Action -->
        <div class="contact-box mt-4 text-center">
            <h4>Ducat For Corporates</h4>
            <p>Corporate Training Solution that Accelerates Business!  
               Interactive learning that is 7x more effective than passive learning.
               Get expert guidance—call or WhatsApp us today!
            </p>
            <p>
                📞 Call: <a href="tel:+917070905090">+91-7070905090</a> | 💬 WhatsApp: <a href="https://wa.me/918742993469">+91-8742993469</a>
            </p>
        </div>
    </div><br>

    <!-- Bootstrap JS -->
 <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <%@ include file = "Footer.jsp" %>
</body>
</html>