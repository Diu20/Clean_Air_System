package com.cleanAir.model;

import javax.persistence.Entity;
import javax.persistence.Id;
import javax.persistence.Table;

import org.springframework.stereotype.Component;

@Entity
@Table(name="citizen")
@Component
public class Citizen_03_RegisterCitizen {
	
	@Id
	private String contact;  // Primary key
    private String name;
    private String email;
    private String address;
    private String password;
	public String getContact() {
		return contact;
	}
	public void setContact(String contact) {
		this.contact = contact;
	}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	public String getAddress() {
		return address;
	}
	public void setAddress(String address) {
		this.address = address;
	}
	public String getPassword() {
		return password;
	}
	public void setPassword(String password) {
		this.password = password;
	}
	public Citizen_03_RegisterCitizen(String contact, String name, String email, String address, String password) {
		super();
		this.contact = contact;
		this.name = name;
		this.email = email;
		this.address = address;
		this.password = password;
	}
	public Citizen_03_RegisterCitizen() {
		super();
		// TODO Auto-generated constructor stub
	}
	@Override
	public String toString() {
		return "Citizen_03_RegisterCitizen [contact=" + contact + ", name=" + name + ", email=" + email + ", address="
				+ address + ", password=" + password + "]";
	}
    
    

}
