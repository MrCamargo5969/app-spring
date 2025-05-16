package application.repository;

import org.springframework.data.repository.CrudRepository;

import application.model.Modos;


public interface ModoRepository extends CrudRepository<Modos, Long>{
    public Modos findByNome(String nome);
}