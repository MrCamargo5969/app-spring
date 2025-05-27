package application.repository;

import org.springframework.data.repository.CrudRepository;

import application.model.Modos;


public interface ModosRepository extends CrudRepository<Modos, Long>{
    public Modos findByDescricao (String descricao);
}