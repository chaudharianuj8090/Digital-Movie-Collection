package com.moviecollection.servlet; // <<< CORRECTED PACKAGE

import com.moviecollection.Movie; // Import the Movie model class
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/ViewMoviesServlet")
public class ViewMoviesServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Database connection details (UPDATE THESE)
    private static final String JDBC_URL = "jdbc:mysql://localhost:3306/movie_collection_db";
    private static final String JDBC_USER = "root"; 
    private static final String JDBC_PASSWORD = "password"; 

    // SQL query to select all movies, ordered by ID
    private static final String SELECT_ALL_MOVIES = 
        "SELECT id, title, director, release_year, genre, rating FROM movies ORDER BY id ASC";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Ensure the Movie class is available in this scope
        List<Movie> movieList = new ArrayList<>();

        try (Connection connection = DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASSWORD);
             PreparedStatement preparedStatement = connection.prepareStatement(SELECT_ALL_MOVIES);
             ResultSet rs = preparedStatement.executeQuery()) {

            // Iterate over the result set
            while (rs.next()) {
                int id = rs.getInt("id");
                String title = rs.getString("title");
                String director = rs.getString("director");
                int releaseYear = rs.getInt("release_year");
                String genre = rs.getString("genre");
                String rating = rs.getString("rating");

                // Create a new Movie object and add it to the list
                Movie movie = new Movie(id, title, director, releaseYear, genre, rating);
                movieList.add(movie);
            }

            // Set the list as a request attribute
            request.setAttribute("movieList", movieList);

            // Forward the request to the JSP page for display
            request.getRequestDispatcher("viewMovies.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            // If an error occurs, you might want to redirect to an error page or the home page
            response.sendRedirect("index.jsp?status=db_error");
        }
    }
}