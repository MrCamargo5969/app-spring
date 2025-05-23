<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Jogos</title>
</head>
<body>
    <div class="container">
        <h1>Jogos</h1>
        <a href="/jogos/insert">Novo Jogo</a>
        <table class="table">
            <tr>
                <th>Id</th>
                <th>Jogos</th>
                <th>Editar</th>
                <th>Deletar</th>
            </tr>
            <c:forEach var="item" items="${jogos}">
                <tr>
                    <td>${item.id}</td>
                    <td>${item.titulo}</td>
                    <td><a href="/jogos/update/${item.id}">Editar</a></td>
                    <td><a href="/jogos/delete/${item.id}">Deletar</a></td>
                </tr>
            </c:forEach>
        </table>
    </div>
</body>
</html>