<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="/css/bootstrap.min.css" rel="stylesheet" />
    <title>Jogo</title>
</head>
<body>
    <div class="container">
            <h1>Novo Jogo</h1>
            <form action="/jogos/insert" method="post">
                <div>
                    <label for="nome" class="form-label">Nome:</label>
                    <input type ="text" name="titulo" class="form-control"/>
                </div>
                <div>
                    <label>Modos</label>
                    <select class="form-select" name="id_modo">
                        <option value="" disabled selected>Selecione um modo</option>
                        <c:forEach var="m" items="${modos}">
                            <option value="${m.id}">${m.descricao}</option>
                        </c:forEach>
                    </select>
                </div>
                <div>
                    <label>Gêneros</label>
                    <c:forEach var="g" items="${generos}">
                        <div class="form-check">
                            <input type="checkbox" name="generos" value="${g.id}" class="form-check-input"/>
                            <label>${g.nome}</label>
                        </div>
                    </c:forEach> 
                </div>
                <div>
                    <label>Plataformas</label>
                    <c:forEach var="p" items="${plataformas}">
                        <div class="form-check">
                            <input type="checkbox" name="plataformas" value="${p.id}" class="form-check-input"/>
                            <label>${p.descricao}</label>
                        </div>
                    </c:forEach>
                </div>
                <br><br>
                <button type="submit">Salvar</button>
            </form>
        </div>
</body>
</html>