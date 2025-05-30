<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="pt-br">
    <head>
        <meta charset="UTF-8">
        <title>Modos</title>
        <!-- <link href="/css/bootstrap.min.css" rel="stylesheet" /> -->
    </head>
    <body>
        <div class="container">
            <h1>Modos de Jogo</h1>
            <a href="/modos/insert" class="btn btn-primary">Novo Modo</a>
            <table class="table">
                <tr>
                    <th>Id</th>
                    <th>Descricao</th>
                    <th>Deletar</th>
                    <th>Salvar</th>
                </tr>
                <c:forEach var="m" items="${modos}">
                    <tr>
                        <td>${m.id}</td>
                        <td>${m.descricao}</td>
                        <td><a href = "/modos/update/${m.id}">Editar</a></td>
                        <td><a href = "/modos/delete/${m.id}">Deletar</a></td>
                    </tr>
                </c:forEach>
            </table>
        </div>
    </body>
</html>