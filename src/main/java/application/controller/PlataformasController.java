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
import application.repository.PlataformasRepository;

@Controller
@RequestMapping(value = "/plataformas")
public class PlataformasController {
    @Autowired
    private PlataformasRepository plataformasRepository;

    @RequestMapping(value = {"/", ""})
    public String select(Model ui){
        ui.addAttribute("plataformas", plataformasRepository.findAll());
        return "/plataformas/list";
    }

    @RequestMapping(value = "/insert")
    public String insert(){
        return "/plataformas/insert";
    }

    @RequestMapping(value = "/insert", method = RequestMethod.POST)
    public String insert(@RequestParam("descricao") String descricao){
        Plataformas data = new Plataformas();
        data.setDescricao(descricao);
        plataformasRepository.save(data);
        return "redirect:/plataformas";
    }

    @RequestMapping("/update/{id}")
    public String update(@PathVariable long id, Model ui){
        ui.addAttribute("plataformas", plataformasRepository.findById(id).get());
        return "/plataformas/update";
    }

    @RequestMapping(value = "/update", method = RequestMethod.POST)
    public String update(
        @RequestParam("id") long id,
        @RequestParam("descricao") String descricao){
            Optional<Plataformas> result_plataforma = plataformasRepository.findById(id);
            if(result_plataforma.isPresent()){
                Plataformas plataforma = result_plataforma.get();
                plataforma.setDescricao(descricao);
                plataformasRepository.save(plataforma);
                return "redirect:/plataformas"; 
            }
            return "redirect:/plataformas"; 
    }

    @RequestMapping("/delete/{id}")
    public String delete(@PathVariable long id, Model ui){
        Optional<Plataformas> result_plataforma = plataformasRepository.findById(id);
        if(result_plataforma.isPresent()){
                ui.addAttribute("plataformas", result_plataforma.get());
                return "/plataformas/delete"; 
            }
            return "redirect:/plataformas";
    }

    @RequestMapping(value = "/delete", method = RequestMethod.POST)
    public String delete(@RequestParam("id") long id){
        plataformasRepository.deleteById(id);
        return "redirect:/plataformas";
    }
}