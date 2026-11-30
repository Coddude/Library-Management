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
    <h1>User Dashboard</h1>

    <!-- Display Book List -->
    <%
    	Date d1 = new Date();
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
            <th>ISBN</th>
            <th>Title</th>
            <th>Author</th>
            <th>Date of Issue</th>
        </tr>
        <%
            for (Book book : books) {
        %>
        <tr>
            <td><%= book.id %></td>
            <td><%= book.title %></td>
            <td><%= book.author %></td>
            <td><%= d1 %></td>
        </tr>
        <%
            }
        %>
    </table>

</body>
</html>
