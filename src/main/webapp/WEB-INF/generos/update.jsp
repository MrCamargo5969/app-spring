<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="pt-br">
    <head>
        <meta charset="UTF-8">
        <title>Atualizar Gêneros</title>
        <link href="/css/bootstrap.min.css" rel="stylesheet" />
    </head>
    <body>
        <div class="container">
            <h1>Atualizar Gêneros</h1>
            <a href="/generos" class="btn btn-secondary mb-3">Voltar à Lista</a>
            <table class="table table-bordered">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Nome</th>
                        <th>Ações</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="g" items="${generos}">
                        <tr>
                            <form action="/generos/update" method="post">
                                <td>${g.id}</td>
                                <td>
                                    <input type="hidden" name="id" value="${g.id}" />
                                    <input type="text" name="nome" class="form-control" value="${g.nome}" />
                                </td>
                                <td>
                                    <button type="submit" class="btn btn-primary btn-sm">Atualizar</button>
                                </td>
                            </form>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </body>
</html>