<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="pt-br">
    <head>
        <meta charset="UTF-8">
        <title>Deletar Gêneros</title>
        <link href="/css/bootstrap.min.css" rel="stylesheet" />
    </head>
    <body>
        <div class="container">
            <h1>Deletar Gêneros</h1>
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
                            <td>${g.id}</td>
                            <td>${g.nome}</td>
                            <td>
                                <form action="/generos/delete" method="post" onsubmit="return confirm('Tem certeza que deseja excluir este gênero?');">
                                    <input type="hidden" name="id" value="${g.id}" />
                                    <button type="submit" class="btn btn-danger btn-sm">Deletar</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </body>
</html>