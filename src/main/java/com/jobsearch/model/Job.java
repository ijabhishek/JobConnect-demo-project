package com.jobsearch.model;

import java.time.LocalDate;

import org.springframework.context.annotation.Scope;
import org.springframework.stereotype.Component;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data // by defining this we do not need to create manually, getters.. setters
        // toString, hashCode and so on.
@NoArgsConstructor
@AllArgsConstructor
@Component
@Entity
@Scope("prototype")
@Table(name="job_details")
public class Job {
    @Id
    private int jobId;
    @Column(name="job_title")
    private String jobTitle;
    @Column(name="company_name")
    private String companyName;
    private String experience;
    private String location;
    private String salary;

    @Column(name="closing_date")
    private LocalDate closingDate;
    private String skills;
    
   
    


    
    
}
