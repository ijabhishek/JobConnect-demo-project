package com.jobsearch.service;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.jobsearch.model.Job;
import com.jobsearch.repository.JobRepository;

@Service
public class JobService {

    
    private final JobRepository repository;

    
    @Autowired
    public JobService(JobRepository repository){
        this.repository = repository;

    }
    public Job saveJob(Job job) {
        return repository.save(job);
    }

    public List<Job> getAllJobs(){
        return repository.findAll();
    }

    public Job getJobById(Integer id) {
        return repository.findById(id).orElse(new Job());
    }
    public List<Job> findAllJobsOrderById()  {
        return repository.findAllJobsOrderById();
    }

    public void deletJob(Job job){
        repository.delete(job);
    }
    public void deletJobById(int jobId){
        repository.deleteById(jobId);
    }

    public void updateJob(Job job){
        repository.save(job);
        
    }
    public List<Job> searchByKeyword(String keyword) {
        return repository.findByJobTitleContainingOrCompanyNameContaining(keyword, keyword);

        
       
    }

    
    
    
    
}
