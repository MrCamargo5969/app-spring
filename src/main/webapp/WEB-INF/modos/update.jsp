<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<!DOCTYPE html>
<html lang="pt-br">
    <head>
        <meta charset="UTF-8">
        <title>Nova Modo</title>
        <link href="/css/bootstrap.min.css" rel="stylesheet" />
    </head>
        <body>
            <h1>Novo Modos!</h1>
           <form action="/modos/update" method="post">
            <input type="hidden" name="id" value="${modos.id}" class="form-input"/>
                <label>Descrição</label>
                <input type="text" name="descricao" value="${modos.descricao}" class="form-input"/>
                <button type="submit" class="btn btn-dark">Salvar</button>
           </form>
        </body>
</html>