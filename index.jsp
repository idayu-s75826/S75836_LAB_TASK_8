<%-- 
    Document   : index
    Created on : Jun 2, 2026, 4:06:40 PM
    Author     : Alia Idayu
--%>


<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>Employee Management System</title>

    <style>
        body{
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 0;
        }

        .container{
            width: 80%;
            margin: 50px auto;
            text-align: center;
        }

        h1{
            color: #333;
        }

        ul{
            list-style: none;
            padding: 0;
        }

        li{
            margin: 15px 0;
        }

        a{
            display: inline-block;
            width: 250px;
            padding: 12px;
            background-color: tomato;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            font-weight: bold;
        }

        a:hover{
            background-color: #e74c3c;
        }
    </style>
</head>

<body>

<div class="container">
    <h1>Application MVC System for Employee Management</h1>

    <ul>
        <li>
            <a href="<%=request.getContextPath()%>/list">
                All Employee List
            </a>
        </li>

        <li>
            <a href="<%=request.getContextPath()%>/new">
                Add a New Employee
            </a>
        </li>

        <li>
            <a href="<%=request.getContextPath()%>/list">
                Edit Employee
            </a>
        </li>
    </ul>
</div>

</body>
</html>