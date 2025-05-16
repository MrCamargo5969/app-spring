package application.repository;

import org.springframework.data.repository.CrudRepository;

import application.model.Generos;

public interface GeneroRepository extends CrudRepository<Generos, Long> {
    public Generos findByNome(String nome);
}
