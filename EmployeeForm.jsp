<%-- 
    Document   : EmployeeForm
    Created on : Jun 2, 2026, 4:03:33 PM
    Author     : Alia Idayu
--%>

<%@ page language="java"
         contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core"
           prefix="c"%>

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

        .container{
            width: 500px;
            margin: 40px auto;
        }

        .card{
            background: white;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0px 2px 10px rgba(0,0,0,0.2);
        }

        h2{
            text-align: center;
        }

        label{
            display: block;
            margin-top: 10px;
            font-weight: bold;
        }

        input{
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            margin-bottom: 15px;
            box-sizing: border-box;
        }

        button{
            background-color: tomato;
            color: white;
            border: none;
            padding: 10px 20px;
            cursor: pointer;
            width: 100%;
            border-radius: 5px;
        }

        button:hover{
            background-color: #e74c3c;
        }
    </style>
</head>

<body>

<div class="header">
    <h2>Employee Management System</h2>
</div>

<div class="container">

    <div class="card">

        <c:if test="${employee != null}">
            <form action="update" method="post">
                <input type="hidden"
                       name="id"
                       value="${employee.id}">
        </c:if>

        <c:if test="${employee == null}">
            <form action="insert" method="post">
        </c:if>

        <h2>
            <c:if test="${employee == null}">
                Add New Employee
            </c:if>

            <c:if test="${employee != null}">
                Edit Employee
            </c:if>
        </h2>

        <label>Name</label>

        <input type="text"
               name="name"
               value="${employee.name}"
               required>

        <label>Email</label>

        <input type="email"
               name="email"
               value="${employee.email}"
               required>

        <label>Position</label>

        <input list="positionList"
               name="position"
               value="${employee.position}"
               required>

        <datalist id="positionList">
            <option value="Manager">
            <option value="Head of Dept">
            <option value="Supervisor">
            <option value="Director">
        </datalist>

        <button type="submit">
            Save Employee
        </button>

        </form>

    </div>

</div>

</body>
</html>