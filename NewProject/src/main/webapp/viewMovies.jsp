<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.moviecollection.Movie" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Digital Movie Collection - View</title>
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
            background: linear-gradient(to right, #3498db, #2980b9); /* Blue gradient */
            color: white;
            padding: 60px 0;
            text-align: center;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }
        .hero-header h1 {
            font-weight: 700;
            text-shadow: 1px 1px 3px rgba(0, 0, 0, 0.2);
        }
        .container-main {
            padding-top: 30px;
            padding-bottom: 50px;
        }
        .table-responsive {
            background-color: white;
            border-radius: 8px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.05);
            overflow-x: auto;
        }
        .table th {
            background-color: #34495e;
            color: white;
            vertical-align: middle;
            font-weight: 500;
        }
        .table td {
            vertical-align: middle;
        }
        .btn-edit {
            background-color: #f39c12; /* Orange */
            border: none;
            color: white;
        }
        .btn-delete {
            background-color: #e74c3c; /* Red */
            border: none;
            color: white;
        }
        .btn-edit:hover, .btn-delete:hover {
            opacity: 0.8;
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
                    <li class="nav-item"><a class="nav-link" href="index.jsp"><i class="fas fa-home"></i> Home</a></li>
                    <li class="nav-item"><a class="nav-link" href="addMovie.jsp"><i class="fas fa-plus"></i> Add Movie</a></li>
                    <li class="nav-item"><a class="nav-link active" href="#"><i class="fas fa-list"></i> View Collection</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Hero Header -->
    <section class="hero-header">
        <div class="container">
            <h1 class="display-4"><i class="fas fa-list-alt"></i> Your Digital Movie Collection</h1>
            <p class="lead">A complete list of all films in your library.</p>
        </div>
    </section>

    <!-- Main Content Table -->
    <div class="container container-main flex-grow-1">
        <div class="row justify-content-center">
            <div class="col-lg-12">
                
                <%-- Retrieve the list of movies from the servlet request attribute --%>
                <% List<Movie> movieList = (List<Movie>) request.getAttribute("movieList"); %>

                <%-- Check if the list is null or empty --%>
                <% if (movieList == null || movieList.isEmpty()) { %>
                    <div class="alert alert-warning text-center mt-4" role="alert">
                        <i class="fas fa-exclamation-triangle"></i> No movies found in your collection. 
                        <a href="addMovie.jsp" class="alert-link">Add a film now!</a>
                    </div>
                <% } else { %>
                    <div class="table-responsive">
                        <table class="table table-striped table-hover movie-table align-middle">
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Title</th>
                                    <th>Director</th>
                                    <th>Year</th>
                                    <th>Genre</th>
                                    <th>Rating</th>
                                    <th class="text-center">Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% for (Movie movie : movieList) { %>
                                    <tr>
                                        <td><%= movie.getId() %></td>
                                        <td><strong><%= movie.getTitle() %></strong></td>
                                        <td><%= movie.getDirector() %></td>
                                        <td><%= movie.getReleaseYear() %></td>
                                        <td><%= movie.getGenre() %></td>
                                        <td><span class="badge bg-primary"><%= movie.getRating() %></span></td>
                                        <td class="text-center">
                                            <%-- These links will point to the Servlets we will create next --%>
                                            <a href="EditMovieServlet?id=<%= movie.getId() %>" class="btn btn-sm btn-edit me-2" title="Edit Film">
                                                <i class="fas fa-edit"></i> Edit
                                            </a>
                                            <a href="DeleteMovieServlet?id=<%= movie.getId() %>" class="btn btn-sm btn-delete" title="Delete Film"
                                               onclick="return confirm('Are you sure you want to delete <%= movie.getTitle() %>?');">
                                                <i class="fas fa-trash-alt"></i> Delete
                                            </a>
                                        </td>
                                    </tr>
                                <% } %>
                            </tbody>
                        </table>
                    </div>
                <% } %>
                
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