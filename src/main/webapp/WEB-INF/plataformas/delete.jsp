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
            <h1>Deletar?</h1>
            <p>Tem certeza que deseja remover a plataforma: ${plataformas.descricao} ?</p>
            <form action="/plataformas/delete" method="post">
                <input type ="hidden" name="id" value="${plataformas.id}" class="form-input"/>
                <button type="submit" class="btn btn-dark">Deletar</button>
            </form>
        </div>
    </body>
</html>