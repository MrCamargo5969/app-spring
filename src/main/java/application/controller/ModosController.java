package application.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import application.model.Modos;
import application.repository.ModosRepository;

@Controller
@RequestMapping("/modos")
public class ModosController {
    @Autowired
    private ModosRepository ModosRepo;

     @RequestMapping({"/", ""})
    public String list(Model ui) {
        ui.addAttribute("modos", ModosRepo.findAll());

        return "/modos/list";
    }

    @RequestMapping("/insert")
    public String insert() {
        return "/modos/insert";
    
    }
     @RequestMapping(value = "/insert", method = RequestMethod.POST)
    public String insert(@RequestParam("descricao") String descricao) {
        Modos modos = new Modos();
        modos.setDescricao(descricao);

        ModosRepo.save(modos);

        return "redirect:/modos/list";
    }
    // @RequestMapping({"/", ""})
    // public String list(Model ui) {
    //     ui.addAttribute("modos", ModosRepo.findAll());

    //     return "/modos/list";
    // }         
}
