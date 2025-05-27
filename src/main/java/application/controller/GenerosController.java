package application.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import application.model.Generos;
import application.repository.GenerosRepository;

@Controller
@RequestMapping("/generos")
public class GenerosController {
    @Autowired
    private GenerosRepository generoRepo;

    @RequestMapping("/insert")
    public String insert() {
        return "/generos/insert";
    }

    @RequestMapping(value = "/insert", method = RequestMethod.POST)
    public String insert(@RequestParam("nome") String nome) {
        Generos genero = new Generos();
        genero.setNome(nome);

        generoRepo.save(genero);

        return "redirect:/generos/list";
    }

    @RequestMapping(value = {"/", ""})
    public String list(Model ui) {
        ui.addAttribute("generos", generoRepo.findAll());

        return "/generos/list";
    }
}
