package com.tp.servlets;

import java.sql.*;

public class DBConnector {
    // We connect to the default 'postgres' database first to create the new one
    private static final String DEFAULT_URL = "jdbc:postgresql://localhost:5432/postgres";
    private static final String SMART_URL = "jdbc:postgresql://localhost:5432/smartlibrary";
    private static final String USER = "postgres";
    private static final String PASS = "pw2025";

    public static Connection getConnection() throws SQLException {
        try {
            Class.forName("org.postgresql.Driver");
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
        return DriverManager.getConnection(SMART_URL, USER, PASS);
    }

    public static void initializeDatabase() {
        // Step 1: Connect to default postgres to create 'smartlibrary' database
        try (Connection tempConn = DriverManager.getConnection(DEFAULT_URL, USER, PASS);
             Statement stmt = tempConn.createStatement()) {
            
            // Check if database exists
            ResultSet rs = stmt.executeQuery("SELECT 1 FROM pg_database WHERE datname = 'smartlibrary'");
            if (!rs.next()) {
                stmt.execute("CREATE DATABASE smartlibrary");
                System.out.println("Database 'smartlibrary' created!");
            }
        } catch (SQLException e) {
            System.out.println("Note: Database might already exist or creation skipped: " + e.getMessage());
        }

        // Step 2: Connect to the new smartlibrary DB and create tables
        try (Connection conn = getConnection(); Statement stmt = conn.createStatement()) {
            
            // 1. Admin Table
            stmt.execute("CREATE TABLE IF NOT EXISTS admin (" +
                    "id SERIAL PRIMARY KEY, " +
                    "username VARCHAR(50) UNIQUE NOT NULL, " +
                    "password VARCHAR(50) NOT NULL)");

            // 2. Book Table
            stmt.execute("CREATE TABLE IF NOT EXISTS book (" +
                    "id SERIAL PRIMARY KEY, " +
                    "title VARCHAR(100) NOT NULL, " +
                    "author VARCHAR(100) NOT NULL, " +
                    "status VARCHAR(20) DEFAULT 'AVAILABLE')");

            // 3. Member Table
            stmt.execute("CREATE TABLE IF NOT EXISTS member (" +
                    "id SERIAL PRIMARY KEY, " +
                    "name VARCHAR(100) NOT NULL, " +
                    "email VARCHAR(100) UNIQUE NOT NULL, " +
                    "password VARCHAR(50) NOT NULL)");

            // 4. Borrow Record Table
            stmt.execute("CREATE TABLE IF NOT EXISTS borrow_record (" +
                    "id SERIAL PRIMARY KEY, " +
                    "member_id INT REFERENCES member(id), " +
                    "book_id INT REFERENCES book(id), " +
                    "borrow_date DATE DEFAULT CURRENT_DATE, " +
                    "return_date DATE, " +
                    "status VARCHAR(20) DEFAULT 'BORROWED')");

            // 5. Insert Sample Data
            stmt.execute("INSERT INTO admin (username, password) VALUES ('admin', 'admin123') ON CONFLICT DO NOTHING");
            stmt.execute("INSERT INTO book (title, author) VALUES ('The Great Gatsby', 'F. Scott Fitzgerald') ON CONFLICT DO NOTHING");
            stmt.execute("INSERT INTO member (name, email, password) VALUES ('John Doe', 'john@example.com', 'member123') ON CONFLICT DO NOTHING");

            System.out.println("All tables created and sample data inserted successfully!");
            
        } catch (SQLException e) {
            System.err.println("Error creating tables: " + e.getMessage());
        }
    }

    public static void main(String[] args) {
        initializeDatabase();
    }
}