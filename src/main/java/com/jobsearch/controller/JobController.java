package com.jobsearch.controller;

import java.util.List;

import org.eclipse.tags.shaded.org.apache.regexp.recompile;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.stereotype.Controller;

import com.jobsearch.model.Job;
import com.jobsearch.service.JobService;

@Controller
public class JobController {

    @Autowired
    private JobService service;

    @RequestMapping({"/", "home"})
    public String home(Model model){
        System.out.println("Server strted at: ");
        List<Job> jobs = service.findAllJobsOrderById();
        model.addAttribute("jobs",jobs);
        model.addAttribute("page", "home");
        return "index";
    }
    @GetMapping("addjob")
    public String addJob(Model model){
        model.addAttribute("page", "addjob");
        return "post_job";
    }

    @PostMapping("handleForm")
    public String handleForm(Job jobPost){
        service.saveJob(jobPost);
        return "confirmation";

    }
    @GetMapping("viewjob")
    public String viewjob(Model model){
        List<Job> jobs = service.findAllJobsOrderById();
        model.addAttribute("jobs",jobs);
        model.addAttribute("page", "viewjob");
        return "view_all_job";
    }
    @GetMapping("viewjob/keyword/{keyword}")
    public List<Job> searchByKeyword(@PathVariable("keyword") String keyword){
        return service.searchByKeyword(keyword);
    }

    @GetMapping("viewjob/delete")
    public String deleteJob(@RequestParam("jobId") int jobId) {
        service.deletJobById(jobId);
        return "redirect:/viewjob";
      
    }
    @GetMapping("/editjob")
    public String updateJob(@RequestParam("jobId") int jobId, Model model) {
        Job job = service.getJobById(jobId);
        model.addAttribute("job", job);
        return "update_job";
       

    }
    @PostMapping("/updatejob")
    public String updatedJob(Job job) {
        service.updateJob(job);
        return "redirect:/viewjob";
    }
    @PostMapping("apply")
    public String applyJob() {
        return "apply";
    }

    @GetMapping("about")
    public String about(Model model) {
        model.addAttribute("page", "about");
        return "about";
    }
    




    
}
