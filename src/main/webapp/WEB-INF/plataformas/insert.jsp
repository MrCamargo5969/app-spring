<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Plataforma</title>
    <link href="/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body>
    <div class="container">
            <h1>Nova Plataforma</h1>
            <form action="/plataformas/insert" method="post">
                <div>
                    <label for="nome" class="form-label">Nome:</label>
                    <input type ="text" name="descricao"/>
                </div>
                    <br><br>
                    <button type="submit">Salvar</button>
            </form>
        </div>
</body>
</html>