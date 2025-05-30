<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Plataformas</title>
    <link href="/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body>
    <div class="container">
        <h1>Plataformas</h1>
        <a href="/plataformas/insert">Nova Plataforma</a>
        <table class="table">
            <tr>
                <th>Id</th>
                <th>Plataforma</th>
                <th>Editar</th>
                <th>Deletar</th>
            </tr>
            <c:forEach var="item" items="${plataformas}">
                <tr>
                    <td>${item.id}</td>
                    <td>${item.descricao}</td>
                    <td><a href="/plataformas/update/${item.id}">Editar</a></td>
                    <td><a href="/plataformas/delete/${item.id}">Deletar</a></td>
                </tr>
            </c:forEach>
        </table>
    </div>
</body>
</html>