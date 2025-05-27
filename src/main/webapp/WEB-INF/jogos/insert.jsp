<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Jogo</title>
</head>
<body>
    <div class="container">
            <h1>Novo Jogo</h1>
            <form action="/jogos/insert" method="post">
                <div>
                    <label for="nome" class="form-label">Nome:</label>
                    <input type ="text" name="titulo"/>
                </div>
                    <br><br>
                    <button type="submit">Salvar</button>
            </form>
        </div>
</body>
</html>