<%-- 
    Document   : EmployeeList
    Created on : Jun 2, 2026, 4:05:11 PM
    Author     : Alia Idayu
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
    <title>Employee Management Application</title>

    <style>
        body{
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
        }

        .header{
            background-color: tomato;
            color: white;
            padding: 15px;
        }

        .header h2{
            margin: 0;
        }

        .container{
            width: 90%;
            margin: 20px auto;
        }

        .btn{
            background-color: green;
            color: white;
            padding: 10px 15px;
            text-decoration: none;
            border-radius: 5px;
        }

        table{
            width: 100%;
            border-collapse: collapse;
            background: white;
            margin-top: 20px;
        }

        table th{
            background-color: tomato;
            color: white;
            padding: 12px;
        }

        table td{
            padding: 10px;
            text-align: center;
            border: 1px solid #ddd;
        }

        .edit{
            color: blue;
            text-decoration: none;
        }

        .delete{
            color: red;
            text-decoration: none;
        }
    </style>
</head>

<body>

<div class="header">
    <h2>Employee Management System</h2>
</div>

<div class="container">

    <h2>Employee List</h2>

    <a href="<%=request.getContextPath()%>/new" class="btn">
        Add New Employee
    </a>

    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Email</th>
                <th>Position</th>
                <th>Action</th>
            </tr>
        </thead>

        <tbody>
            <c:forEach var="employee" items="${listEmployee}">
                <tr>
                    <td>${employee.id}</td>
                    <td>${employee.name}</td>
                    <td>${employee.email}</td>
                    <td>${employee.position}</td>

                    <td>
                        <a class="edit"
                           href="edit?id=${employee.id}">
                            Edit
                        </a>

                        |

                        <a class="delete"
                           href="delete?id=${employee.id}">
                            Delete
                        </a>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>

</div>

</body>
</html>