package application.controller;

import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import application.model.Plataformas;
import application.model.Modos;
import application.model.Generos;
import application.model.Jogos;
import application.repository.GenerosRepository;
import application.repository.JogosRepository;
import application.repository.ModosRepository;
import application.repository.PlataformasRepository;

@Controller
@RequestMapping(value = "/jogos")
public class JogosController {
    @Autowired
    private PlataformasRepository plataformasRepository;

    @Autowired
    private ModosRepository modosRepository;

    @Autowired
    private GenerosRepository generosRepository;

    @Autowired
    private JogosRepository jogosRepository;

    @RequestMapping(value = {"/", ""})
    public String select(Model ui){
        ui.addAttribute("jogos", jogosRepository.findAll());
        return "/jogos/list";
    }

    @RequestMapping(value = "/insert")
    public String insert(Model ui){
        ui.addAttribute("plataformas", plataformasRepository.findAll());
        ui.addAttribute("generos", generosRepository.findAll());
        ui.addAttribute("modos", modosRepository.findAll());
        ui.addAttribute("jogos", jogosRepository.findAll());
        return "/jogos/insert";
    }

    @RequestMapping(value = "/insert", method = RequestMethod.POST)
    public String insert(
        @RequestParam("titulo") String titulo,
        @RequestParam("id_modo") long id_modo,
        @RequestParam("generos") long[] generos,
        @RequestParam("plataformas") long[] plataformas){
        Optional<Modos> modos = modosRepository.findById(id_modo);

        if (modos.isPresent()){
            Jogos jogo = new Jogos();
            jogo.setTitulo(titulo);
            jogo.setModos(modos.get());
            for (long id : generos) {
                Optional<Generos> genero = generosRepository.findById(id);
                if (genero.isPresent()) {
                    jogo.getGeneros().add(genero.get());
                }
            }
            for (long id : plataformas) {
                Optional<Plataformas> plataforma = plataformasRepository.findById(id);
                if (plataforma.isPresent()) {
                    jogo.getPlataformas().add(plataforma.get());
                }
            }
            jogosRepository.save(jogo);
            return "redirect:/jogos";
        }
        
        return "redirect:/jogos";
    }

    @RequestMapping("/update/{id}")
    public String update(@PathVariable long id, Model ui){
        ui.addAttribute("plataformas", plataformasRepository.findAll());
        ui.addAttribute("generos", generosRepository.findAll());
        ui.addAttribute("modos", modosRepository.findAll());
        ui.addAttribute("jogos", jogosRepository.findById(id).get());
        return "/jogos/update";
    }

    @RequestMapping(value = "/update", method = RequestMethod.POST)
    public String update(
        @RequestParam("id") long id,
        @RequestParam("titulo") String titulo,
        @RequestParam("id_modo") long id_modo,
        @RequestParam("generos") long[] generos,
        @RequestParam("plataformas") long[] plataformas){
        Optional<Jogos> jogos = jogosRepository.findById(id);
        if (jogos.isPresent()){
            Jogos jogo = jogos.get();
            Optional<Modos> modos = modosRepository.findById(id_modo);

        if (modos.isPresent()){
            jogo.setTitulo(titulo);
            jogo.setModos(modos.get());
            for (long id_g : generos) {
                Optional<Generos> genero = generosRepository.findById(id_g);
                if (genero.isPresent()) {
                    jogo.getGeneros().add(genero.get());
                }
            }
            for (long id_p : plataformas) {
                Optional<Plataformas> plataforma = plataformasRepository.findById(id_p);
                if (plataforma.isPresent()) {
                    jogo.getPlataformas().add(plataforma.get());
                }
            }
            jogosRepository.save(jogo);
            return "redirect:/jogos";
        }
        
        return "redirect:/jogos";
        }
        return "redirect:/jogos";
    }
        @RequestMapping(value = "/delete/{id}", method = RequestMethod.GET)
    public String delete(@PathVariable long id, Model ui){
        Optional<Jogos> resultado = jogosRepository.findById(id);
        if(resultado.isPresent()) {
            ui.addAttribute("jogos", resultado.get());
            return "jogos/delete";
        }
        return "redirect:/jogos/list";
    }

    @RequestMapping(value = "/delete", method = RequestMethod.POST)
    public String delete(@RequestParam("id") long id){
        jogosRepository.deleteById(id);
        return "redirect:/jogos/list";
    }
}
