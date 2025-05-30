<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>Confirmar Exclusão</title>
    <link href="/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body>
    <div class="container mt-5">
        <h1>Deletar Gênero</h1>

        <c:if test="${g != null}">
            <p>Tem certeza que deseja remover o gênero: <strong>${g.nome}</strong>?</p>
            <form action="/generos/delete" method="post">
                <input type="hidden" name="id" value="${g.id}" />
                <button type="submit" class="btn btn-danger">deletar</button>
                <a href="/generos" class="btn btn-secondary">Cancelar</a>
            </form>
        </c:if>

        <c:if test="${g == null}">
            <div class="alert alert-danger">
                Gênero não encontrado.
            </div>
            <a href="/generos" class="btn btn-secondary">Voltar</a>
        </c:if>
    </div>
</body>
</html>
