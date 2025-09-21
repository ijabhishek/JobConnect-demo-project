package com.jobsearch.model;

import java.time.LocalDate;

public class Recuiter extends User {
    private int id;
    private String companyName;
    private LocalDate createdAt;
    
    public Recuiter(int id, String companyName, LocalDate createdAt) {
        this.id = id;
        this.companyName = companyName;
        this.createdAt = createdAt;
    }
    public Recuiter(String firstName, String lastName, String userId, String password, String location, String email,
            String phoneNumber, int id, String companyName, LocalDate createdAt) {
        super(firstName, lastName, userId, password, location, email, phoneNumber);
        this.id = id;
        this.companyName = companyName;
        this.createdAt = createdAt;
    }
    public int getId() {
        return id;
    }
    public void setId(int id) {
        this.id = id;
    }
    public String getCompanyName() {
        return companyName;
    }
    public void setCompanyName(String companyName) {
        this.companyName = companyName;
    }
    public LocalDate getCreatedAt() {
        return createdAt;
    }
    public void setCreatedAt(LocalDate createdAt) {
        this.createdAt = createdAt;
    }

    

    
    
}
