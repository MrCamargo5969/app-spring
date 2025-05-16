package application.repository;

import java.util.List;

import org.springframework.data.repository.CrudRepository;

import application.model.Jogos;

public interface JogosRepository extends CrudRepository<Jogos, Long>{
    public List<Jogos> findByTitulo(String titulo);    
}
