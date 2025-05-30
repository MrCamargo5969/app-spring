<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<!DOCTYPE html>
<html lang="pt-br">
    <head>
        <meta charset="UTF-8">
        <title>Remover Modo</title>
        <link href="/css/bootstrap.min.css" rel="stylesheet" />
    </head>
        <body>
            <div class="container"><h1>Remover Modo!</h1>
                <p>Modo a ser Removido: ${modos.descricao}!</p>
                <form action="/modos/delete" method="post">
                <input type="hidden" name="id" value="${modos.id}" class="form-input"/>
                    <button type="submit" class="btn btn-dark">Remover</button>
                </form>
            </div>    
        </body>
</html>