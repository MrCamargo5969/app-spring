<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<!DOCTYPE html>
<html lang="pt-br">
    <head>
        <meta charset="UTF-8">
        <title>Novo Modo</title>
        <link href="/css/bootstrap.min.css" rel="stylesheet" />
        <form action="/modos/insert" method="post">
    </head>
    <body>
        <div class="container">
            <h1>Novo Modos</h1>
            <form action="/modos/insert" method="post">
                <div>
                    <label for="descricao" class="form-label">Descrição:</label>
                    <input type="text" name="descricao" class="form-control" />
                </div>
                <br />
                <button type="submit" class="btn btn-success">Salvar</button>
            </form>
        </div>
    </body>
</html>