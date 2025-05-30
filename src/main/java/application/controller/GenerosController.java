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

        return "redirect:/generos";
    }

    @RequestMapping(value = {"/", ""})
    public String list(Model ui) {
        ui.addAttribute("generos", generoRepo.findAll());

        return "/generos/list";
    }

    @RequestMapping(value = "/delete", method = RequestMethod.GET)
    public String showDeletePage(@RequestParam("id") Long id, Model ui) {
        Generos genero = generoRepo.findById(id).orElse(null);
        ui.addAttribute("g", genero);
        return "/generos/delete";
    }

    @RequestMapping(value = "/delete", method = RequestMethod.POST)
    public String delete(@RequestParam("id") Long id) {
        generoRepo.deleteById(id);

        return "redirect:/generos";
    }

    @RequestMapping("/update")
    public String showUpdatePage(Model ui) {
        ui.addAttribute("generos", generoRepo.findAll());
        return "/generos/update";
    }

    @RequestMapping(value = "/update", method = RequestMethod.POST)
    public String update(@RequestParam("id") Long id, @RequestParam("nome") String nome) {
        Generos genero = generoRepo.findById(id).orElse(null);
        if (genero != null) {
            genero.setNome(nome);
            generoRepo.save(genero);
        }
        return "redirect:/generos/update";
    }


}