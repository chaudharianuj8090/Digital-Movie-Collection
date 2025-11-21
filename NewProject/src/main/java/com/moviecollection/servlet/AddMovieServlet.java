package com.moviecollection.servlet; 

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/AddMovieServlet")
public class AddMovieServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Database connection details (MUST MATCH YOUR SETUP)
    private static final String JDBC_URL = "jdbc:mysql://localhost:3306/movie_collection_db";
    private static final String JDBC_USER = "root"; // CHANGE THIS
    private static final String JDBC_PASSWORD = "2004"; // CHANGE THIS

    // SQL query to insert a new movie record
    private static final String INSERT_MOVIE_SQL = 
        "INSERT INTO movies (title, director, release_year, genre, rating) VALUES (?, ?, ?, ?, ?)";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        // Set character encoding for proper handling of special characters
        request.setCharacterEncoding("UTF-8");

        // 1. Retrieve form parameters
        String title = request.getParameter("title");
        String director = request.getParameter("director");
        // We parse year as an integer, handling potential errors
        String releaseYearStr = request.getParameter("releaseYear");
        String genre = request.getParameter("genre");
        String rating = request.getParameter("rating");

        // Database connection and resource setup
        try (Connection connection = DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASSWORD);
             PreparedStatement preparedStatement = connection.prepareStatement(INSERT_MOVIE_SQL)) {

            // Validate and convert release year
            int releaseYear = 0;
            try {
                releaseYear = Integer.parseInt(releaseYearStr);
            } catch (NumberFormatException e) {
                System.err.println("Error parsing release year: " + e.getMessage());
                // If parsing fails, redirect to failed status
                response.sendRedirect("addMovie.jsp?status=failed");
                return; 
            }

            // 2. Set parameters for the SQL statement
            preparedStatement.setString(1, title);
            preparedStatement.setString(2, director);
            preparedStatement.setInt(3, releaseYear);
            preparedStatement.setString(4, genre);
            preparedStatement.setString(5, rating);

            // 3. Execute the SQL statement
            int rowsAffected = preparedStatement.executeUpdate();

            if (rowsAffected > 0) {
                // Success: Redirect back to the form with a success message
                response.sendRedirect("addMovie.jsp?status=success");
            } else {
                // Failure: Redirect with a failed message (e.g., DB constraints failed)
                response.sendRedirect("addMovie.jsp?status=failed");
            }

        } catch (Exception e) {
            // Catch all other exceptions (like SQL exceptions)
            e.printStackTrace();
            // Redirect to failed status
            response.sendRedirect("addMovie.jsp?status=failed");
        }
    }
}