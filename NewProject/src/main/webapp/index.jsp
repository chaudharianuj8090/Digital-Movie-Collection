<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Digital Movie Collection Manager</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500;700&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Roboto', sans-serif;
            background-color: #f0f4f8; /* Light blue-grey background */
            color: #2c3e50;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        .navbar {
            background-color: #34495e; /* Darker blue-grey */
            color: #ecf0f1;
        }
        .navbar-brand, .nav-link {
            color: #ecf0f1 !important;
            transition: color 0.2s;
        }
        .navbar-brand:hover, .nav-link:hover {
            color: #bdc3c7 !important;
        }
        .hero-section {
            background: linear-gradient(135deg, #1abc9c, #2ecc71); /* Cinematic gradient */
            color: white;
            padding: 100px 0;
            text-align: center;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
            margin-bottom: 30px;
        }
        .hero-section h1 {
            font-weight: 700;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
        }
        .feature-card {
            background-color: white;
            border: none;
            border-radius: 12px;
            padding: 30px;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            text-align: center;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
            height: 100%;
        }
        .feature-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
        }
        .feature-card i {
            font-size: 3rem;
            margin-bottom: 15px;
        }
        .btn-cinematic {
            background-color: #e74c3c; /* Red, like a play button */
            border: none;
            color: white;
            padding: 10px 25px;
            border-radius: 25px;
            font-weight: 500;
            transition: background-color 0.2s;
        }
        .btn-cinematic:hover {
            background-color: #c0392b;
            color: white;
        }
        .footer {
            background-color: #34495e;
            color: #ecf0f1;
            text-align: center;
            padding: 20px 0;
            margin-top: auto;
        }
    </style>
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg">
        <div class="container">
            <a class="navbar-brand" href="index.jsp"><i class="fas fa-video"></i> Movie Collection</a>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="nav-link active" href="index.jsp"><i class="fas fa-home"></i> Home</a></li>
                    <li class="nav-item"><a class="nav-link" href="addMovie.jsp"><i class="fas fa-plus"></i> Add Movie</a></li>
                    <li class="nav-item"><a class="nav-link" href="ViewMoviesServlet"><i class="fas fa-list"></i> View Collection</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Hero Section -->
    <header class="hero-section">
        <div class="container">
            <h1 class="display-2"><i class="fas fa-film"></i> My Digital Movie Collection</h1>
            <p class="lead mt-4">Organize, track, and manage your entire film library with ease.</p>
        </div>
    </header>

    <!-- Feature Cards Section -->
    <div class="container my-5 flex-grow-1">
        <div class="row justify-content-center">
            
            <div class="col-md-5 mb-4">
                <div class="feature-card">
                    <i class="fas fa-plus-circle text-success"></i>
                    <h4 class="card-title mb-3">Add a New Film</h4>
                    <p class="card-text">Quickly input details for a new movie, including director, genre, and rating.</p>
                    <a href="addMovie.jsp" class="btn btn-cinematic mt-3"><i class="fas fa-plus"></i> Start Adding</a>
                </div>
            </div>

            <div class="col-md-5 mb-4">
                <div class="feature-card">
                    <i class="fas fa-list-ul text-primary"></i>
                    <h4 class="card-title mb-3">View Collection</h4>
                    <p class="card-text">Browse your entire library, search, and manage your film entries.</p>
                    <a href="ViewMoviesServlet" class="btn btn-cinematic mt-3"><i class="fas fa-eye"></i> View Films</a>
                </div>
            </div>

        </div>
    </div>

    <!-- Footer -->
    <footer class="footer">
        <div class="container">
            <p>&copy; 2025 Digital Movie Collection Manager. All rights reserved.</p>
        </div>
    </footer>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>