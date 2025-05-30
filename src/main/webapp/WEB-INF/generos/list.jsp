<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="pt-br">
    <head>
        <meta charset="UTF-8">
        <title>Gêneros</title>
        <link href="/css/bootstrap.min.css" rel="stylesheet" />
    </head>
    <body>
        <div class="container">
            <h1>Gêneros</h1>
            <a href="/generos/insert" class="btn btn-primary">Novo Gênero</a>
            <table class="table">
                <tr>
                    <th>Id</th>
                    <th>Plataforma</th>
                    <th>Editar</th>
                    <th>Deletar</th>
                </tr>
                <c:forEach var="g" items="${generos}">
                    <tr>
                        <td>${g.id}</td>
                        <td>${g.nome}</td>
                        <td><a href="/generos/update" class="btn btn-warning">Editar Gêneros</a></td>
                        <td><a href="/generos/delete" class="btn btn-danger">Excluir Gêneros</a></td>
                    </tr>
                </c:forEach>
            </table>
        </div>
    </body>
</html>