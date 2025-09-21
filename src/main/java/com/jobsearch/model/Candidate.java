package com.jobsearch.model;

import java.time.LocalDate;


public class Candidate extends User {
    private int candidateId;
    private String highestEducation;
    private LocalDate dateOfBirth;

    
    public Candidate(String firstName, String lastName, String userId, String password, String location , String email, String phoneNumber, int candidateId, String highestEducation, LocalDate dateOfBirth) {

        super(firstName,lastName,userId,password,location,phoneNumber,email);
        this.candidateId = candidateId;
        this.highestEducation = highestEducation;
        this.dateOfBirth = dateOfBirth;
    }


    public int getCandidateId() {
        return candidateId;
    }


    public void setCandidateId(int candidateId) {
        this.candidateId = candidateId;
    }


    public String getHighestEducation() {
        return highestEducation;
    }


    public void setHighestEducation(String highestEducation) {
        this.highestEducation = highestEducation;
    }


    public LocalDate getDateOfBirth() {
        return dateOfBirth;
    }


    public void setDateOfBirth(LocalDate dateOfBirth) {
        this.dateOfBirth = dateOfBirth;
    }
    



    

    

    

    
}
