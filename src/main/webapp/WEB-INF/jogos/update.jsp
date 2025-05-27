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
            <h1>Editar Jogo</h1>
            <form action="/jogos/update" method="post">
                <input type="hidden" name="id" value="${jogos.id}" class="form-input"/>
                <input type ="text" name="titulo" value="${jogos.titulo}" class="form-input"/>
                <br><br>
                <button type="submit" class="btn btn-dark">Salvar</button>
            </form>
        </div>
</body>
</html>