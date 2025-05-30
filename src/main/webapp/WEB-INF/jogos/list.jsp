<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="/css/bootstrap.min.css" rel="stylesheet" />
    <title>Jogos</title>
</head>
<body>
    <div class="container">
        <h1>Jogos</h1>
        <a href="/jogos/insert" class="btn btn-dark">Novo Jogo</a>
        <table class="table">
            <tr>
                <th>Id</th>
                <th>Jogos</th>
                <th>Gâneros</th>
                <th>Plataformas</th>
                <th>Modo</th>
                <th>Editar</th>
                <th>Deletar</th>
            </tr>
            <c:forEach var="item" items="${jogos}">
                <tr>
                    <td>${item.id}</td>
                    <td>${item.titulo}</td>
                    <td>
                        <c:forEach var="g" items="${item.generos}">
                            ${g.nome}<br/>
                        </c:forEach>
                    </td>
                    <td>
                        <c:forEach var="p" items="${item.plataformas}">
                            ${p.descricao}<br/>
                        </c:forEach>
                    </td>
                    <td>${item.modos.descricao}</td>
                    <td><a href="/jogos/update/${item.id}" class="btn btn-dark">Editar</a></td>
                    <td><a href="/jogos/delete/${item.id}" class="btn btn-dark">Deletar</a></td>
                </tr>
            </c:forEach>
        </table>
    </div>
</body>
</html>