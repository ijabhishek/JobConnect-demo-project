package com.jobsearch.repository;



import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import com.jobsearch.model.Job;

@Repository
public interface JobRepository extends JpaRepository<Job, Integer> {

    List<Job> findByJobTitleContainingOrCompanyNameContaining(String jobtitle, String companyName);
    
    @Query("SELECT j FROM Job j ORDER BY j.jobId ASC")
    List<Job> findAllJobsOrderById();
    



    
    

    // public List<Job> getAllJobs(){
    //     return jobs;

    // }
    
        
   

        
    
}
