<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Digital Movie Collection - Add Film</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500;700&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Roboto', sans-serif;
            background-color: #f0f4f8; 
            color: #2c3e50;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        .navbar {
            background-color: #34495e; 
            color: #ecf0f1;
        }
        .navbar-brand, .nav-link {
            color: #ecf0f1 !important;
        }
        .hero-header {
            background-color: #ffffff;
            padding: 60px 0;
            text-align: center;
            border-bottom: 1px solid #dee2e6;
        }
        .hero-header h1 {
            color: #1abc9c; /* Green color for add action */
            font-weight: 500;
        }
        .form-card {
            background-color: #ffffff;
            border: 1px solid #dee2e6;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            padding: 30px;
            margin: 20px 0;
        }
        .form-card h2 {
            color: #34495e;
            text-align: center;
            margin-bottom: 20px;
        }
        .btn-cinematic {
            background-color: #1abc9c; 
            border: none;
            color: #ffffff;
            padding: 10px 25px;
            border-radius: 25px;
            transition: background-color 0.3s ease;
        }
        .btn-cinematic:hover {
            background-color: #16a085;
            color: #ffffff;
        }
        .footer {
            background-color: #34495e;
            color: #ecf0f1;
            text-align: center;
            padding: 20px 0;
            margin-top: auto;
        }
        .icon-box {
            color: #1abc9c;
            font-size: 1.5rem;
            margin-right: 8px;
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
                    <li class="nav-item"><a class="nav-link" href="index.jsp"><i class="fas fa-home"></i> Home</a></li>
                    <li class="nav-item"><a class="nav-link active" href="#"><i class="fas fa-plus"></i> Add Movie</a></li>
                    <li class="nav-item"><a class="nav-link" href="ViewMoviesServlet"><i class="fas fa-list"></i> View Collection</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Hero Header -->
    <section class="hero-header">
        <div class="container">
            <h1 class="display-4"><i class="fas fa-plus-circle"></i> Log a New Film</h1>
            <p class="lead">Enter the details of the movie you are adding to your collection.</p>
        </div>
    </section>

    <!-- Main Form Section -->
    <div class="container my-5">
        <div class="row justify-content-center">
            <div class="col-lg-8">
                <div class="form-card">
                    <h2 class="mb-4"><i class="fas fa-clapperboard"></i> New Movie Entry</h2>
                    
                    <%-- Form submits data to AddMovieServlet --%>
                    <form action="AddMovieServlet" method="post">
                        
                        <div class="mb-3">
                            <label for="title" class="form-label"><span class="icon-box"><i class="fas fa-tag"></i></span> Movie Title</label>
                            <input type="text" class="form-control" id="title" name="title" placeholder="e.g., The Shawshank Redemption" required>
                        </div>
                        
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label for="director" class="form-label"><span class="icon-box"><i class="fas fa-user-tie"></i></span> Director</label>
                                <input type="text" class="form-control" id="director" name="director" placeholder="e.g., Steven Spielberg" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label for="releaseYear" class="form-label"><span class="icon-box"><i class="fas fa-calendar-alt"></i></span> Release Year</label>
                                <input type="number" class="form-control" id="releaseYear" name="releaseYear" placeholder="e.g., 1994" required>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label for="genre" class="form-label"><span class="icon-box"><i class="fas fa-mask"></i></span> Genre</label>
                                <input type="text" class="form-control" id="genre" name="genre" placeholder="e.g., Drama, Sci-Fi" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label for="rating" class="form-label"><span class="icon-box"><i class="fas fa-star-half-alt"></i></span> Rating</label>
                                <select class="form-select" id="rating" name="rating" required>
                                    <option value="" selected disabled>Select Rating</option>
                                    <option value="G">G (General Audiences)</option>
                                    <option value="PG">PG (Parental Guidance Suggested)</option>
                                    <option value="PG-13">PG-13 (Parents Strongly Cautioned)</option>
                                    <option value="R">R (Restricted)</option>
                                    <option value="NC-17">NC-17 (Adults Only)</option>
                                    <option value="Unrated">Unrated</option>
                                </select>
                            </div>
                        </div>

                        <div class="text-center mt-4">
                            <button type="submit" class="btn btn-cinematic btn-lg"><i class="fas fa-save"></i> Add Movie to Collection</button>
                        </div>
                    </form>
                    
                    <%-- Status Messages from Servlet Redirect --%>
                    <% String status = request.getParameter("status");
                       if ("success".equals(status)) { %>
                        <div class="alert alert-success mt-3 text-center">
                            <i class="fas fa-check-circle"></i> Movie added successfully!
                        </div>
                    <% } else if ("failed".equals(status)) { %>
                        <div class="alert alert-danger mt-3 text-center">
                            <i class="fas fa-exclamation-triangle"></i> Error adding movie. Please check the form and try again.
                        </div>
                    <% } %>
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