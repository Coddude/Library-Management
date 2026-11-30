<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, java.io.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>College Library System</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f1f1f1;
            padding: 20px;
        }
        h1 {
            text-align: center;
        }
        .book-table {
            width: 80%;
            margin: auto;
            border-collapse: collapse;
        }
        .book-table th, .book-table td {
            border: 1px solid #ccc;
            padding: 10px;
        }
        .book-table th {
            background-color: #0077cc;
            color: white;
        }
        .search-form, .issue-form {
            width: 50%;
            margin: 20px auto;
        }
        .form-control {
            padding: 10px;
            width: 100%;
            margin: 10px 0;
        }
        .btn {
            padding: 10px;
            background-color: #28a745;
            color: white;
            border: none;
            cursor: pointer;
        }
    </style>
</head>
<body>
    <h1>College Library</h1>

    <!-- Search Form -->
    <div class="search-form">
        <form method="get">
            <input type="text" name="search" placeholder="Search by book title" class="form-control" />
            <input type="submit" value="Search" class="btn" />
        </form>
    </div>

    <!-- Display Book List -->
    <%
        class Book {
            String id, title, author;
            Book(String id, String title, String author) {
                this.id = id; this.title = title; this.author = author;
            }
        }

        List<Book> books = new ArrayList<>();
        books.add(new Book("1", "Introduction to Java", "James Gosling"));
        books.add(new Book("2", "Web Development with JSP", "John Doe"));
        books.add(new Book("3", "Database Systems", "C.J. Date"));

        String search = request.getParameter("search");
        if (search != null && !search.trim().isEmpty()) {
            books.removeIf(book -> !book.title.toLowerCase().contains(search.toLowerCase()));
        }
    %>

    <table class="book-table">
        <tr>
            <th>ID</th>
            <th>Title</th>
            <th>Author</th>
        </tr>
        <%
            for (Book book : books) {
        %>
        <tr>
            <td><%= book.id %></td>
            <td><%= book.title %></td>
            <td><%= book.author %></td>
        </tr>
        <%
            }
        %>
    </table>

    <!-- Issue Book Form (Mock) -->
    <div class="issue-form">
        <form method="post">
            <input type="text" name="bookId" placeholder="Enter Book ID to issue" class="form-control" />
            <input type="submit" value="Issue Book" class="btn" />
        </form>

        <%
            if ("POST".equalsIgnoreCase(request.getMethod())) {
                String bookId = request.getParameter("bookId");
                if (bookId != null && !bookId.trim().isEmpty()) {
        %>
        <p>Book with ID <strong><%= bookId %></strong> has been issued (mock).</p>
        <%
                }
            }
        %>
    </div>
</body>
</html>
