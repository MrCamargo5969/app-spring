package application.controller;

import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.PathVariable;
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
        return "redirect:/modos";
    }

    @RequestMapping("/update/{id}")
    public String update(@PathVariable long id, Model ui){
        ui.addAttribute("modos", ModosRepo.findById(id).get());
        return "/modos/update";
    }

     @RequestMapping(value = "/update", method = RequestMethod.POST)
    public String update(
        @RequestParam("id") long id,
        @RequestParam("descricao") String descricao){
            Optional<Modos> result_modos = ModosRepo.findById(id);
            if(result_modos.isPresent()){
                Modos modos = result_modos.get();
                modos.setDescricao(descricao);
                ModosRepo.save(modos);
                return "redirect:/modos"; 
            }
            return "redirect:/modos"; 
    }


    @RequestMapping("/delete/{id}")
    public String delete(@PathVariable long id, Model ui){
        Optional<Modos> result_modos = ModosRepo.findById(id);
        if(result_modos.isPresent()){
                ui.addAttribute("modos", result_modos.get());
                return "/modos/delete"; 
            }
            return "redirect:/modos";
    }

    @RequestMapping(value = "/delete", method = RequestMethod.POST)
    public String delete(@RequestParam("id") long id){
        ModosRepo.deleteById(id);
        return "redirect:/modos";
    }
}