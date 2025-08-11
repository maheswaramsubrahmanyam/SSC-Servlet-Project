<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%
    String email = (String) session.getAttribute("email");
    if (email == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
        <meta charset="ISO-8859-1">
    
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SSC - Student Service Community</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: #333;
            line-height: 1.6;
        }

        /* Navbar */
        .navbar {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            padding: 1rem 2rem;
            position: fixed;
            top: 0;
            width: 100%;
            z-index: 1000;
            box-shadow: 0 2px 20px rgba(0, 0, 0, 0.1);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .logo {
            font-size: 1.8rem;
            font-weight: 700;
            background: linear-gradient(45deg, #667eea, #764ba2);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            display: flex;
            align-items: center;
        }

        .logo img {
            height: 70px;
            width: auto;
            margin-right: 10px;
            border-radius: 5px;
        }

        .nav-links {
            list-style: none;
            display: flex;
            gap: 2rem;
            align-items: center;
        }

        .nav-links a {
            color: #333;
            text-decoration: none;
            font-weight: 500;
            transition: all 0.3s ease;
            padding: 0.5rem 1rem;
            border-radius: 25px;
        }

        .nav-links a:hover {
            background: linear-gradient(45deg, #667eea, #764ba2);
            color: white;
            transform: translateY(-2px);
        }

        .nav-controls {
            display: flex;
            gap: 1rem;
            align-items: center;
        }

        .auth-btn {
            padding: 0.8rem 1.5rem;
            border: none;
            border-radius: 25px;
            background: linear-gradient(45deg, #667eea, #764ba2);
            color: white;
            cursor: pointer;
            transition: all 0.3s ease;
            font-weight: 600;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
        }

        .auth-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
        }

        /* Hero Section */
        .hero {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            color: white;
            padding: 2rem;
            position: relative;
            overflow: hidden;
        }

        .hero::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100"><defs><pattern id="grain" width="100" height="100" patternUnits="userSpaceOnUse"><circle cx="50" cy="50" r="1" fill="white" opacity="0.1"/></pattern></defs><rect width="100" height="100" fill="url(%23grain)"/></svg>');
            opacity: 0.3;
        }

        .hero-content {
            position: relative;
            z-index: 2;
            max-width: 800px;
        }

        .hero h1 {
            font-size: 3.5rem;
            font-weight: 700;
            margin-bottom: 1rem;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
        }

        .hero p {
            font-size: 1.3rem;
            margin-bottom: 2rem;
            opacity: 0.9;
        }

        .cta-buttons {
            display: flex;
            gap: 1rem;
            justify-content: center;
            flex-wrap: wrap;
        }

        .btn {
            padding: 1rem 2rem;
            border: none;
            border-radius: 50px;
            font-weight: 600;
            text-decoration: none;
            transition: all 0.3s ease;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
        }

        .btn-primary {
            background: linear-gradient(45deg, #ff6b6b, #ee5a24);
            color: white;
            box-shadow: 0 4px 15px rgba(255, 107, 107, 0.4);
        }

        .btn-secondary {
            background: rgba(255, 255, 255, 0.2);
            color: white;
            border: 2px solid rgba(255, 255, 255, 0.3);
        }

        .btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.2);
        }

        /* Modal */
        .modal {
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(0, 0, 0, 0.8);
            display: flex;
            justify-content: center;
            align-items: center;
            z-index: 9999;
            backdrop-filter: blur(5px);
        }

        .modal-content {
            background: white;
            padding: 2rem;
            border-radius: 20px;
            width: 90%;
            max-width: 400px;
            max-height: 85vh;
            position: relative;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            overflow-y: auto;
        }

        .modal-content .close {
            position: absolute;
            right: 20px;
            top: 20px;
            cursor: pointer;
            font-size: 1.5rem;
            color: #666;
            transition: color 0.3s ease;
        }

        .modal-content .close:hover {
            color: #667eea;
        }

        .modal.hidden {
            display: none;
        }

        .modal h2 {
            font-size: 1.5rem;
            font-weight: 600;
            color: #333;
            margin-bottom: 1.5rem;
            text-align: center;
        }

        .form-group {
            margin-bottom: 1.2rem;
        }

        .form-group label {
            display: block;
            margin-bottom: 0.4rem;
            font-weight: 500;
            color: #333;
            font-size: 0.9rem;
        }

        .form-group input, .form-group select {
            width: 100%;
            padding: 0.8rem;
            border: 2px solid #e1e5e9;
            border-radius: 10px;
            font-size: 0.95rem;
            transition: border-color 0.3s ease;
        }

        .form-group input:focus, .form-group select:focus {
            outline: none;
            border-color: #667eea;
        }

        .modal button[type="submit"] {
            width: 100%;
            padding: 0.8rem;
            border: none;
            border-radius: 10px;
            background: linear-gradient(45deg, #667eea, #764ba2);
            color: white;
            font-weight: 600;
            font-size: 0.95rem;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 1rem;
        }

        .modal button[type="submit"]:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .hero h1 {
                font-size: 2.5rem;
            }

            .nav-links {
                gap: 1rem;
            }

            .cta-buttons {
                flex-direction: column;
                align-items: center;
            }
        }

        @media (max-width: 480px) {
            .navbar {
                padding: 1rem;
            }

            .logo {
                font-size: 1.5rem;
            }

            .hero h1 {
                font-size: 2rem;
            }

            .nav-links {
                display: none;
            }
        }
    </style>
</head>
<body>
<%
    out.println("<p>Welcome, " + email + "</p>");
%>
    <!-- Navbar -->
    <nav class="navbar">
        <div class="logo">
            <img src="https://res.cloudinary.com/divvthkh8/image/upload/v1754664754/SSClogo_h6ao2r-removebg-preview_ydrf3h.png" alt="SSC Logo" style="height: 70px; width: auto; margin-right: 10px; border-radius: 5px;">
            STUDENT SERVICE COMMUNITY
        </div>
        <ul class="nav-links">
            <li><a href="index.jsp"><i class="fas fa-home"></i> Home</a></li>
            <li><a href="events.html"><i class="fas fa-calendar-alt"></i> Events</a></li>
            <li><a href="jobs.html"><i class="fas fa-briefcase"></i> Jobs</a></li>
            <li><a href="learning.html"><i class="fas fa-graduation-cap"></i> Learning</a></li>
            <li><a href="mentors.html"><i class="fas fa-chalkboard-teacher"></i> Mentors</a></li>
            <li><a href="about.html"><i class="fas fa-info-circle"></i> About</a></li>
            <li><a href="userprofile.html"><i class="fas fa-info-user"></i> Profile</a></li>
            
        </ul>
        
    </nav>
<!-- Show welcome text -->


<!-- Voice greeting script -->
<script>
    window.onload = function() {
        // Get full email from session
        let fullEmail = "<%= email %>";
        
        if (fullEmail) {
            // Extract the part before "@"
            let userName = fullEmail.split("@")[0];
            
            // Create speech message
            const message = userName+ "Welcome to Student Service Community, " ;
            const speech = new SpeechSynthesisUtterance(message);
            speech.lang = "en-US";
            speech.pitch = 1.5; // Higher pitch for a more feminine tone
            speech.rate = 0.9;  // Slightly slower speech
            speech.volume = 1;

            // Try to set a female voice
            speechSynthesis.onvoiceschanged = function () {
                const voices = speechSynthesis.getVoices();
                const femaleVoice = voices.find(voice =>
                    voice.name.toLowerCase().includes("female") ||
                    voice.name.toLowerCase().includes("woman") ||
                    voice.name.toLowerCase().includes("samantha") || // Mac
                    voice.name.toLowerCase().includes("google uk english female") // Chrome
                );
                if (femaleVoice) {
                    speech.voice = femaleVoice;
                }
                window.speechSynthesis.speak(speech);
            };
        }
    }
</script>

    <!-- Hero Section -->
    <section class="hero">
        <div class="hero-content">         
            <h1><i class="fas fa-star"></i> Student Service Community</h1>
             <h2>Welcome, <%= email %>!</h2>
            <p>Empowering students through technology, learning, and opportunities. Join our community to access job opportunities, events, hackathons, and learning resources.</p>
            
        </div>
    </section>
    <!-- Middle Section -->
<section style="padding: 4rem 2rem; background: #f4f4f4; text-align: center;">
    <h2 style="font-size: 2rem; margin-bottom: 1.5rem; color: #333;">Why Join SSC?</h2>
    <div style="display: flex; flex-wrap: wrap; justify-content: center; gap: 2rem;">
        <div style="background: white; padding: 2rem; border-radius: 15px; width: 250px; box-shadow: 0 4px 10px rgba(0,0,0,0.1);">
            <i class="fas fa-briefcase" style="font-size: 2rem; color: #667eea;"></i>
            <h3 style="margin: 1rem 0 0.5rem;">Jobs & Internships</h3>
            <p style="font-size: 0.95rem;">Find curated job and internship opportunities tailored for students and freshers.</p>
        </div>
        <div style="background: white; padding: 2rem; border-radius: 15px; width: 250px; box-shadow: 0 4px 10px rgba(0,0,0,0.1);">
            <i class="fas fa-calendar-alt" style="font-size: 2rem; color: #667eea;"></i>
            <h3 style="margin: 1rem 0 0.5rem;">Events & Hackathons</h3>
            <p style="font-size: 0.95rem;">Participate in exciting tech events, coding challenges, and community-driven hackathons.</p>
        </div>
        <div style="background: white; padding: 2rem; border-radius: 15px; width: 250px; box-shadow: 0 4px 10px rgba(0,0,0,0.1);">
            <i class="fas fa-graduation-cap" style="font-size: 2rem; color: #667eea;"></i>
            <h3 style="margin: 1rem 0 0.5rem;">Learn & Grow</h3>
            <p style="font-size: 0.95rem;">Access curated content to master Python, Java, C++, and other career-oriented technologies.</p>
        </div>
        <div style="background: white; padding: 2rem; border-radius: 15px; width: 250px; box-shadow: 0 4px 10px rgba(0,0,0,0.1);">
            <i class="fas fa-podcast" style="font-size: 2rem; color: #667eea;"></i>
            <h3 style="margin: 1rem 0 0.5rem;">Podcasts & Talks</h3>
            <p style="font-size: 0.95rem;">Tune into inspiring podcasts from mentors, professionals, and student leaders.</p>
        </div>
    </div>
</section>

<!-- Footer -->
<footer style="background: #222; color: #fff; padding: 2rem 1rem; text-align: center;">
    <div style="max-width: 800px; margin: auto;">
        <h3 style="font-size: 1.8rem; margin-bottom: 1rem;">Student Service Community (SSC)</h3>
        <p style="font-size: 1rem; opacity: 0.8;">Building a powerful network of learners, innovators, and leaders.</p>
        <div style="margin: 1.5rem 0;">
            <a href="mailto:ssc@example.com" style="color: #aaa; margin: 0 1rem; text-decoration: none;"><i class="fas fa-envelope"></i> ssc@example.com</a>
            <a href="#" style="color: #aaa; margin: 0 1rem; text-decoration: none;"><i class="fab fa-linkedin"></i> LinkedIn</a>
            <a href="#" style="color: #aaa; margin: 0 1rem; text-decoration: none;"><i class="fab fa-instagram"></i> Instagram</a>
        </div>
        <p style="font-size: 0.85rem; color: #888;">&copy; 2025 SSC. All rights reserved.</p>
    </div>
</footer>
    
    

</body>
</html>
